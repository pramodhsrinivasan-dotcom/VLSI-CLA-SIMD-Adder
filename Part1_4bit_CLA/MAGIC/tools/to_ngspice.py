#!/usr/bin/env python3
"""MAGIC ext2spice output -> ngspice-ready netlist (flat node names, TSMC model names)."""
import sys, re
src, dst = sys.argv[1], sys.argv[2]
out = []
for ln in open(src):
    ln = ln.replace('/', '_').replace('#', '')
    ln = re.sub(r'\bnfet\b', 'CMOSN', ln)
    ln = re.sub(r'\bpfet\b', 'CMOSP', ln)
    ln = re.sub(r'(\d)fF\b', r'\1f', ln)
    out.append(ln)
open(dst, 'w', newline='\n').writelines(out)
