#!/usr/bin/env python3
"""Mini-LVS: compare MAGIC-extracted flat netlist of a block against the intended netlist
(built from the extracted leaf cells + the generator's instance list).
Uses iterative (Weisfeiler-Lehman) refinement on the device/net graph; named nets are anchored."""
import sys, os, re, json, collections, hashlib

D = sys.argv[1]
tops = sys.argv[2:]

def parse(path):
    devs = []
    lines = open(path).read().replace('\n+', ' ').splitlines()
    for ln in lines:
        if not ln.startswith('M'):
            continue
        f = ln.split()
        d, g, s, b, typ = f[1:6]
        kv = dict(x.split('=') for x in f[6:] if '=' in x)
        devs.append((typ, int(float(kv['w'])), int(float(kv['l'])), d, g, s, b))
    return devs

LEAFPORTS = {'inv': ['in', 'out'], 'and2': ['a', 'b', 'out'], 'xor2': ['a', 'b', 'out'],
             'dff': ['d', 'clk', 'q'], 'nand2': list('ab') + ['out'], 'nand3': list('abc') + ['out'],
             'nand4': list('abcd') + ['out'], 'nand5': list('abcde') + ['out']}
GLOBAL = {'vdd': 'vdd', 'gnd': 'gnd', 'Gnd': 'gnd'}   # substrate node Gnd == gnd in ngspice

def norm(n):
    return GLOBAL.get(n, n)

def golden(top):
    js = json.load(open(os.path.join(D, top + '.json')))
    devs = []
    for inst, cell, conn in js['insts']:
        for (typ, w, l, d, g, s, b) in parse(os.path.join(D, cell + '.spice')):
            def m(n):
                if n in GLOBAL: return GLOBAL[n]
                if n in conn and conn[n] is not None: return conn[n]
                return inst + '/' + n
            devs.append((typ, w, l, m(d), m(g), m(s), m(b)))
    named = {n for _, _, c in js['insts'] for n in c.values() if n}
    return devs, named | {'vdd', 'gnd'}

def extracted(top):
    return [(t, w, l, norm(d), norm(g), norm(s), norm(b)) for (t, w, l, d, g, s, b)
            in parse(os.path.join(D, top + '.spice'))]

H = lambda *a: hashlib.md5(repr(a).encode()).hexdigest()[:16]

def signature(devs, named):
    nets = collections.defaultdict(list)
    for i, (t, w, l, d, g, s, b) in enumerate(devs):
        for role, n in (('g', g), ('sd', d), ('sd', s), ('b', b)):
            nets[n].append((i, role))
    ncol = {n: (n if n in named else 'X') for n in nets}
    dcol = [H(t, w, l) for (t, w, l, *_r) in devs]
    for _ in range(12):
        dcol = [H(dcol[i], ncol[g], tuple(sorted((ncol[d], ncol[s]))), ncol[b])
                for i, (t, w, l, d, g, s, b) in enumerate(devs)]
        ncol = {n: (n if n in named else H(ncol[n], tuple(sorted((dcol[i], r) for i, r in lst))))
                for n, lst in nets.items()}
    return collections.Counter(dcol), ncol

ok_all = True
for top in tops:
    g, named = golden(top)
    e = extracted(top)
    enets = {x for dv in e for x in dv[3:]}
    missing = sorted(n for n in named if n not in enets)
    sg, ng = signature(g, named)
    se, ne = signature(e, named)
    match = (sg == se) and not missing
    ok_all &= match
    print('%-14s devices golden=%d extracted=%d  nets golden=%d extracted=%d  named-missing=%s  => %s'
          % (top, len(g), len(e), len(ng), len(ne), missing[:6], 'MATCH' if match else 'MISMATCH'))
    if not match:
        # report named nets whose neighbourhood differs
        diff = [n for n in named if ng.get(n) is not None and ne.get(n) is not None]
        dd = collections.Counter(sg) - collections.Counter(se)
        print('   devices only in golden:', sum(dd.values()), ' only in layout:',
              sum((collections.Counter(se) - collections.Counter(sg)).values()))
        # simple direct check: per named net, degree comparison
        degg = collections.Counter(x for dv in g for x in dv[3:6])
        dege = collections.Counter(x for dv in e for x in dv[3:6])
        bad = [(n, degg[n], dege[n]) for n in sorted(named) if degg[n] != dege[n]]
        print('   named nets with different terminal count (golden, layout):', bad[:15])
sys.exit(0 if ok_all else 1)
