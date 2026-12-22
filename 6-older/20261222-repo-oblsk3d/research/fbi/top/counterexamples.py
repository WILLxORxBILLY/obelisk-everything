#!/usr/bin/env python3
"""Counterexamples for the illustrative shadow rule; imports same radial integrator."""
import itertools, math
from build_top_map import profile

def pt(h,theta,d): return {'h':h,'theta_deg':theta,'d':d}
# Keep angles fixed and contrast high-cell extension with low-cell contraction.
for ah,bh,al,bl in itertools.product([.1,.3,.5,1.0],[.1,.3,.5,1.0],[.1,.3,.5,1.0],[.1,.3,.5,1.0]):
    if bh<=ah or bl>=al: continue
    before=[pt(.82,0,ah),pt(.20,180,al)]
    after=[pt(.82,0,bh),pt(.20,180,bl)]
    a=profile(before,36,108,32); b=profile(after,36,108,32)
    if b['bands']['upper']-a['bands']['upper']>.002 and b['bands']['lower']-a['bands']['lower']<-.002:
        a=profile(before,72,216,60); b=profile(after,72,216,60)
        if b['bands']['upper']>a['bands']['upper'] and b['bands']['lower']<a['bands']['lower']:
            print('BAND COUNTEREXAMPLE',before,after,'BEFORE',a,'AFTER',b)
            break
else: print('no counterexample found')
# Symmetric rotation preserves shadow volume, but not sector interpretation.
original=[pt(.8,330,.56),pt(.25,125,.95),pt(.34,210,.36)]
rotated=[dict(p,theta_deg=(p['theta_deg']+90)%360) for p in original]
a=profile(original,72,216,60); b=profile(rotated,72,216,60)
print('ROTATION COUNTEREXAMPLE',original,rotated,'BEFORE',a,'AFTER',b,'DIFF',b['total']-a['total'])
