#!/usr/bin/env python3
"""Generate routable leaf cells + hierarchical, routed block layouts for MAGIC (SCN6M_DEEP, lambda units).

Routing scheme (all rules: width>=3, spacing>=4, vias 5x5):
  metal1 : inside leaf cells + VDD/GND rails/straps only
  metal2 : vertical stubs from each pin to a track in the channel next to the row
  metal3 : horizontal tracks in the channels (pitch 9)
  metal4 : vertical trunks joining tracks of the same net in different channels
"""
import sys, os, re, collections

SRC, OUT = sys.argv[1], sys.argv[2]
os.makedirs(OUT, exist_ok=True)
TS = 1763000000

# ---------------------------------------------------------------- leaf cells
WIDTH = {'inv': 26, 'nand2': 36, 'nand3': 46, 'nand4': 56, 'nand5': 66,
         'and2': 62, 'xor2': 128, 'dff': 124}

def nand_edit(n):
    pins = [(9 + 10 * k, 64, 13 + 10 * k, 68) for k in range(n)]
    ox = {2: 28, 3: 38, 4: 48, 5: 58}[n]
    return dict(pc_remove=pins, pm12=[(x0, 63, x0 + 5, 68) for (x0, _, _, _) in pins],
                m2c=[(ox, 30, ox + 5, 35)])

EDIT = {
    'inv':  dict(pc_remove=[(9, 64, 13, 68)], pm12=[(9, 63, 14, 68)], m2c=[(18, 30, 23, 35)]),
    'nand2': nand_edit(2), 'nand3': nand_edit(3), 'nand4': nand_edit(4), 'nand5': nand_edit(5),
    'and2': dict(pc_remove=[(9, 64, 13, 68), (19, 64, 23, 68)],
                 pm12=[(9, 63, 14, 68), (19, 63, 24, 68)], m2c=[(54, 30, 59, 35)]),
    'xor2': dict(pc_remove=[], pm12=[], m2c=[(56, 64, 61, 69)]),
    'dff':  dict(pc_remove=[(2, 50, 6, 54)], pm12=[(1, 49, 6, 54)], m2c=[(116, 30, 121, 35)]),
}

# pin -> (x0, x1, y_from, dir). 'u': stub runs from y_from upward; 'd': from y_from downward
PINS = {
    'inv': {'in': (9, 14, 63, 'u'), 'out': (18, 23, 30, 'u')},
    'and2': {'a': (9, 14, 63, 'u'), 'b': (19, 24, 63, 'u'), 'out': (54, 59, 30, 'u')},
    'xor2': {'a': (8, 13, 55, 'u'), 'b': (34, 39, 31, 'd'), 'out': (56, 61, 64, 'u')},
    'dff': {'d': (1, 6, 49, 'u'), 'clk': (16, 21, 53, 'u'), 'q': (116, 121, 30, 'u')},
}
for n in (2, 3, 4, 5):
    d = {'abcde'[k]: (9 + 10 * k, 14 + 10 * k, 63, 'u') for k in range(n)}
    ox = {2: 28, 3: 38, 4: 48, 5: 58}[n]
    d['out'] = (ox, ox + 5, 30, 'u')
    PINS['nand%d' % n] = d

def read_mag(path):
    layers, labels, cur = collections.OrderedDict(), [], None
    for line in open(path):
        line = line.strip()
        m = re.match(r'<< (\S+) >>', line)
        if m:
            cur = m.group(1)
            if cur not in ('labels', 'end'):
                layers.setdefault(cur, [])
            continue
        if line.startswith('rect') and cur not in (None, 'labels', 'end'):
            layers[cur].append(tuple(map(int, line.split()[1:5])))
        elif line.startswith('rlabel'):
            labels.append(line)
    return layers, labels

def write_mag(path, layers, labels, uses=()):
    with open(path, 'w', newline='\n') as f:
        f.write('magic\ntech scmos\ntimestamp %d\n' % TS)
        for L, rects in layers.items():
            if rects:
                f.write('<< %s >>\n' % L)
                for r in rects:
                    f.write('rect %d %d %d %d\n' % tuple(r))
        for u in uses:
            f.write(u)
        if labels:
            f.write('<< labels >>\n' + '\n'.join(labels) + '\n')
        f.write('<< end >>\n')

BBOX = {}
for cell, e in EDIT.items():
    layers, labels = read_mag(os.path.join(SRC, cell + '.mag'))
    for r in e['pc_remove']:
        layers['polycontact'].remove(r)
        if r in layers.get('metal1', []):
            layers['metal1'].remove(r)
    if e['pm12']:
        layers['pm12contact'] = list(e['pm12'])
    layers.setdefault('m2contact', []).extend(e['m2c'])
    write_mag(os.path.join(OUT, cell + '.mag'), layers, labels)
    allr = [r for rs in layers.values() for r in rs]
    BBOX[cell] = (min(r[0] for r in allr), min(r[1] for r in allr),
                  max(r[2] for r in allr), max(r[3] for r in allr))

# ---------------------------------------------------------------- router
PITCH, TW, SP = 9, 5, 5            # track pitch, wire width, min same-track gap
CELL_TOP, ROWGAP = 118, 24
# Over-the-cell routing: metal3 is not used inside the leaf cells, so tracks may run over them.
# Up tracks start just above the highest pin contact (y=69); down tracks sit over the NMOS area.
OVER_CELL = os.environ.get('OVER_CELL', '1') == '1'
UP0, DN0 = 74, 17          # DN0 keeps the via2 clear of the xor2 'b' via1 at y=26

def build(name, rows, port_nets=None, label_all=True):
    """rows: list (bottom->top) of lists of (inst, cell, {pin: net})."""
    # placement
    place, pins = {}, collections.defaultdict(list)   # net -> [(row, x0, x1, yfrom, dir)]
    rowW = []
    for r, row in enumerate(rows):
        x = 0
        for inst, cell, conn in row:
            place[inst] = (cell, r, x)
            for pin, net in conn.items():
                if net is None:
                    continue
                x0, x1, yf, d = PINS[cell][pin]
                pins[net].append((r, x + x0, x + x1, yf, d))
            x += WIDTH[cell]
        rowW.append(x)
    Wmax = max(rowW)

    # trunks for nets present in >1 (row,dir) group
    trunks = {}
    used = []                                     # trunk x intervals
    def free(x):
        return all(x + TW + 4 <= a or x >= b + 4 for a, b in used)
    for net in sorted(pins, key=lambda n: -len(pins[n])):
        groups = {(p[0], p[4]) for p in pins[net]}
        if len(groups) < 2:
            continue
        xs = sorted(p[1] for p in pins[net])
        want = xs[len(xs) // 2] + 12
        own = [(p[1], p[2]) for p in pins[net]]
        for k in range(0, 4000):
            for x in (want + k, want - k):
                if x < 0 or not free(x):
                    continue
                if any(not (x + TW + 4 <= a or x >= b + 4) for a, b in own):
                    continue
                trunks[net] = x
                used.append((x, x + TW))
                break
            if net in trunks:
                break

    # track assignment per group (left-edge packing)
    groups = collections.defaultdict(dict)        # (row,dir) -> net -> [lo,hi]
    for net, pl in pins.items():
        if len(pl) == 1 and net not in trunks:
            continue                              # single-pin net: no routing
        for (r, x0, x1, yf, d) in pl:
            iv = groups[(r, d)].setdefault(net, [x0, x1])
            iv[0], iv[1] = min(iv[0], x0), max(iv[1], x1)
        if net in trunks:
            for key in {(p[0], p[4]) for p in pl}:
                iv = groups[key][net]
                iv[0], iv[1] = min(iv[0], trunks[net]), max(iv[1], trunks[net] + TW)
    tracks = {}                                   # (row,dir,net) -> track index
    ntr = {}
    for key, nets in groups.items():
        ends = []
        for net, (lo, hi) in sorted(nets.items(), key=lambda kv: kv[1][0]):
            for t, e in enumerate(ends):
                if e + SP <= lo:
                    ends[t] = hi
                    break
            else:
                t = len(ends)
                ends.append(hi)
            tracks[key + (net,)] = t
        ntr[key] = len(ends)

    # vertical stacking: [down tracks r][row r][up tracks r] ...
    rowY, ty = [], {}
    cur = 0
    if OVER_CELL:
        for r in range(len(rows)):
            nd = ntr.get((r, 'd'), 0)
            nu = ntr.get((r, 'u'), 0)
            below = max(0, (nd - 1) * PITCH - DN0)          # down tracks that do not fit over the cell
            y = cur + below
            if r > 0:
                y = max(y, rowY[-1] + CELL_TOP + ROWGAP)
            rowY.append(y)
            for (rr, d, net), t in tracks.items():
                if rr != r:
                    continue
                if d == 'd':
                    ty[(rr, d, net)] = y + DN0 - t * PITCH        # t=0 nearest the pin
                else:
                    ty[(rr, d, net)] = y + UP0 + t * PITCH
            cur = max(y + CELL_TOP, y + UP0 + nu * PITCH) + 4
    for r in range(len(rows) if not OVER_CELL else 0):
        nd = ntr.get((r, 'd'), 0)
        base_down = cur
        y = cur + nd * PITCH + 6 if nd else cur
        if r > 0:
            y = max(y, rowY[-1] + CELL_TOP + ROWGAP)
            if nd:   # keep down tracks just below this row
                base_down = y - 6 - nd * PITCH
        rowY.append(y)
        for (rr, d, net), t in tracks.items():
            if rr != r:
                continue
            if d == 'd':
                ty[(rr, d, net)] = base_down + (nd - 1 - t) * PITCH   # t=0 nearest the row
            else:
                ty[(rr, d, net)] = y + CELL_TOP + 4 + t * PITCH
        nu = ntr.get((r, 'u'), 0)
        cur = y + CELL_TOP + 4 + nu * PITCH + 4

    L = collections.defaultdict(list)
    labels = []
    labelled = set()
    def lab(layer, rect, text):
        labels.append('rlabel %s %d %d %d %d 0 %s' % ((layer,) + tuple(rect) + (text,)))

    for net, pl in pins.items():
        routed = not (len(pl) == 1 and net not in trunks)
        for (r, x0, x1, yf, d) in pl:
            y0 = rowY[r] + yf
            if not routed:
                rect = (x0, y0, x1, y0 + 5) if d == 'u' else (x0, y0 - 5, x1, y0)
                L['metal2'].append(rect)
                if (port_nets is None or net in port_nets or label_all) and net not in labelled:
                    lab('metal2', rect, net); labelled.add(net)
                continue
            t = ty[(r, d, net)]
            if d == 'u':
                L['metal2'].append((x0, y0, x1, t + TW))
            else:
                L['metal2'].append((x0, t, x1, y0))
            L['m3contact'].append((x0, t, x1, t + TW))
            if net not in labelled:
                lab('metal3', (x0, t, x1, t + TW), net); labelled.add(net)
        if not routed:
            continue
        keys = {(p[0], p[4]) for p in pl}
        for key in keys:
            lo, hi = groups[key][net]
            t = ty[key + (net,)]
            L['metal3'].append((lo, t, hi, t + TW))
        if net in trunks:
            x = trunks[net]
            ys = [ty[k + (net,)] for k in keys]
            L['metal4'].append((x, min(ys), x + TW, max(ys) + TW))
            for yy in ys:
                L['m4contact'].append((x, yy, x + TW, yy + TW))

    # power: GND strap left, VDD strap right (metal1)
    ytop = rowY[-1] + 112
    gx0, gx1 = -24, -14
    vx0 = max(Wmax, max([x + TW for x in trunks.values()] + [0])) + 14
    vx1 = vx0 + 10
    L['metal1'].append((gx0, rowY[0], gx1, ytop))
    L['metal1'].append((vx0, rowY[0], vx1, ytop))
    for r, y in enumerate(rowY):
        L['metal1'].append((gx0, y, 0, y + 4))
        L['metal1'].append((rowW[r], y + 108, vx1, y + 112))
    lab('metal1', (gx0, rowY[0], gx1, rowY[0] + 4), 'gnd')
    lab('metal1', (vx0, ytop - 4, vx1, ytop), 'vdd')

    uses = []
    for inst, (cell, r, x) in place.items():
        bb = BBOX[cell]
        uses.append('use %s %s\ntimestamp %d\ntransform 1 0 %d 0 1 %d\nbox %d %d %d %d\n'
                    % ((cell, inst, TS, x, rowY[r]) + bb))
    layers = collections.OrderedDict((k, L[k]) for k in
                                     ('metal1', 'metal2', 'm3contact', 'metal3', 'm4contact', 'metal4'))
    write_mag(os.path.join(OUT, name + '.mag'), layers, labels, uses)
    info = dict(rows=len(rows), rowY=rowY, rowW=rowW, trunks=len(trunks),
                tracks={'%d%s' % k: v for k, v in sorted(ntr.items())},
                width=vx1 - gx0, height=ytop - min(rowY[0], 0))
    print('%-14s %s' % (name, info))
    import json
    json.dump({'insts': [[inst, cell, conn] for row in rows for inst, cell, conn in row],
               'info': info}, open(os.path.join(OUT, name + '.json'), 'w'), indent=1)
    return info

# ---------------------------------------------------------------- netlists (same as NGSPICE decks)
def pg_row(pf, a, b, p, g):
    row = []
    for i in range(4):
        row.append((pf + 'xp%d' % i, 'xor2', {'a': a[i], 'b': b[i], 'out': p[i]}))
        row.append((pf + 'ag%d' % i, 'and2', {'a': a[i], 'b': b[i], 'out': g[i]}))
    return row

def cla_row(pf, p, g, c0, c):
    gb = [pf + 'g%d_bar' % i for i in range(4)]
    t = lambda k, j: pf + 't_c%d_%d' % (k, j)
    nd = lambda n, ins, out: (pf + 'n_' + out.replace(pf, ''), 'nand%d' % n,
                               dict(zip('abcde', ins), out=out))
    inv = lambda i: (pf + 'inv_g%d' % i, 'inv', {'in': g[i], 'out': gb[i]})
    return [inv(0), nd(2, [p[0], c0], t(1, 1)), nd(2, [gb[0], t(1, 1)], c[0]),
            inv(1), nd(2, [p[1], g[0]], t(2, 1)), nd(3, [p[1], p[0], c0], t(2, 2)),
            nd(3, [gb[1], t(2, 1), t(2, 2)], c[1]),
            inv(2), nd(2, [p[2], g[1]], t(3, 1)), nd(3, [p[2], p[1], g[0]], t(3, 2)),
            nd(4, [p[2], p[1], p[0], c0], t(3, 3)), nd(4, [gb[2], t(3, 1), t(3, 2), t(3, 3)], c[2]),
            inv(3), nd(2, [p[3], g[2]], t(4, 1)), nd(3, [p[3], p[2], g[1]], t(4, 2)),
            nd(4, [p[3], p[2], p[1], g[0]], t(4, 3)), nd(5, [p[3], p[2], p[1], p[0], c0], t(4, 4)),
            nd(5, [gb[3], t(4, 1), t(4, 2), t(4, 3), t(4, 4)], c[3])]

def sum_row(pf, p, cin, s):
    return [(pf + 'xs%d' % i, 'xor2', {'a': p[i], 'b': cin[i], 'out': s[i]}) for i in range(4)]

V = lambda pfx, n=4, off=0: ['%s%d' % (pfx, i + off) for i in range(n)]
A, B, P, G = V('a'), V('b'), V('p'), V('g')
C = ['c1', 'c2', 'c3', 'c4']

if __name__ == '__main__':
    info = {}
    # stand-alone blocks (Task 5)
    info['pg_block'] = build('pg_block', [pg_row('', A, B, P, G)])
    info['cla_block'] = build('cla_block', [cla_row('', P, G, 'c0', C)])
    info['sum_block'] = build('sum_block', [sum_row('', P, ['c0', 'c1', 'c2', 'c3'], V('s'))])
    info['dff_row'] = build('dff_test', [[('d%d' % i, 'dff', {'d': 'd%d' % i, 'clk': 'clk', 'q': 'q%d' % i})
                                          for i in range(2)]])

    # full registered 4-bit CLA (Task 8)
    r0 = []
    for i in range(4):
        r0.append(('dff_a%d' % i, 'dff', {'d': 'a%d_in' % i, 'clk': 'clk', 'q': A[i]}))
        r0.append(('dff_b%d' % i, 'dff', {'d': 'b%d_in' % i, 'clk': 'clk', 'q': B[i]}))
    r0.append(('dff_c0', 'dff', {'d': 'c0_in', 'clk': 'clk', 'q': 'c0'}))
    r4 = []
    for i in range(4):
        r4.append(('dff_s%d' % i, 'dff', {'d': 's%d_d' % i, 'clk': 'clk', 'q': 'sum%d' % i}))
        r4.append(('ld_s%d' % i, 'inv', {'in': 'sum%d' % i, 'out': 'sum%d_load' % i}))
    r4.append(('dff_c4', 'dff', {'d': 'c4', 'clk': 'clk', 'q': 'cout'}))
    r4.append(('ld_c4', 'inv', {'in': 'cout', 'out': 'cout_load'}))
    info['cla_full'] = build('cla_full', [r0, pg_row('', A, B, P, G), cla_row('', P, G, 'c0', C),
                                          sum_row('', P, ['c0', 'c1', 'c2', 'c3'],
                                                  ['s0_d', 's1_d', 's2_d', 's3_d']), r4])

    # Part 2: carry-gating cell, SIMD 8-bit and baseline 8-bit (combinational, with loads)
    info['carry_gate'] = build('carry_gate', [[('inv_m', 'inv', {'in': 'simd_mode', 'out': 'simd_b'}),
                                               ('and_g', 'and2', {'a': 'cout0', 'b': 'simd_b', 'out': 'cin1'})]])
    def adder8(name, gated):
        A8, B8, S8 = V('a', 8), V('b', 8), V('s', 8)
        P0, G0, P1, G1 = V('l_p'), V('l_g'), V('u_p'), V('u_g')
        lc, uc = ['l_c1', 'l_c2', 'l_c3', 'cout0'], ['u_c1', 'u_c2', 'u_c3', 'cout1']
        cin1 = 'cin1' if gated else 'cout0'
        mid = [('ld%d' % i, 'inv', {'in': S8[i], 'out': S8[i] + '_l'}) for i in range(4)]
        mid.append(('ldc0', 'inv', {'in': 'cout0', 'out': 'cout0_l'}))
        if gated:
            mid += [('inv_m', 'inv', {'in': 'simd_mode', 'out': 'simd_b'}),
                    ('and_g', 'and2', {'a': 'cout0', 'b': 'simd_b', 'out': 'cin1'})]
        top = [('ld%d' % i, 'inv', {'in': S8[i], 'out': S8[i] + '_l'}) for i in range(4, 8)]
        top.append(('ldc1', 'inv', {'in': 'cout1', 'out': 'cout1_l'}))
        rows = [pg_row('l_', A8[:4], B8[:4], P0, G0), cla_row('l_', P0, G0, 'cin0', lc),
                sum_row('l_', P0, ['cin0'] + lc[:3], S8[:4]), mid,
                pg_row('u_', A8[4:], B8[4:], P1, G1), cla_row('u_', P1, G1, cin1, uc),
                sum_row('u_', P1, [cin1] + uc[:3], S8[4:]), top]
        return build(name, rows)
    info['simd_8bit'] = adder8('simd_8bit', True)
    info['baseline_8bit'] = adder8('baseline_8bit', False)
