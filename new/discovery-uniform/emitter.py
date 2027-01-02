"""Specialize the earlier byte-lane backend for a one-product address and a paid domain guard."""
from pathlib import Path
s=Path('../discovery-nonlinear/kit/build.py').read_text()
t='''from relation import *
from fold import find,key
from collections import Counter
'''+s[s.index('def arr'):s.index('def quotient')]+'''
def quotient(Y):
    D,shift,b=extract(Y)
    A=[x for x,r in enumerate(D) if any(r)]
    p=find(A,10);assert p
    R=[(0,)*8 for _ in range(256)]
    for x in A:R[key(p,x)]=D[x]
    # Byte maps for the chosen physical lowering must be additive across this cut.
    choices=[]
    for l in range(4,7):
        lo=[key(p,x) for x in range(1<<l)]
        hi=[key(p,x<<l) for x in range(1<<(10-l))]
        if all(lo[x%len(lo)]^hi[x>>l]==key(p,x) for x in range(1024)):choices.append((l,lo,hi))
    l,lo,hi=choices[0]
    # Recover an independent domain predicate from the raw set.
    lengths=[sum(x%16==j for x in A) for j in range(16)]
    assert all((x in A)==(x>>4<lengths[x%16]) for x in range(1024))
    B=[r[b] for r in R]
    diff=[[r[j]^v for r,v in zip(R,B)] for j in range(8)]
    p.update(shift=shift,low=lo,high=hi,l=l,lengths=lengths)
    return p,None,R,B,diff,None
''' +s[s.index('class Tree:'):s.index('        m=p[')].replace('class Tree:', 'class Fold:')+'''        lo=p['low']*(64//len(p['low']))
        a=op('pin','_mm512_set1_epi8(x)')
        b=op('pin',f'_mm512_set1_epi8(x>>{p["l"]})')
        z=op('pin','_mm512_set1_epi8(x>>4)')
        c=op('map',f'_mm512_permutexvar_epi8({a},{vec(lo)})')
        d=op('map',f'_mm512_permutexvar_epi8({b},{vec(p["high"])})')
        size=op('map',f'_mm512_permutexvar_epi8({a},{vec(p["lengths"]*4)})')
        i=op('index',f'_mm512_xor_si512({c},{d})')
        L.append(f'__mmask16 high=_mm512_movepi32_mask({i}), active=_mm512_cmplt_epu32_mask({z},{size});')
''' +s[s.index('        stat=unpack'):s.index('import sys,ctypes')]
Path(__import__('sys').argv[1]).write_text(t)
