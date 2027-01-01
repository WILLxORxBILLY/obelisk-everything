"""Lower affine wiring to fixed GFNI matrices. One request per call."""
from search import *
from machine import netcode
import os, subprocess, statistics, tempfile, hashlib
from collections import Counter
def readnet(path):return json.loads(Path(path).read_text())
def swap(g):
    def idx(i):return i if i<2 or i>=15 else (i-2-3)%13+2
    return dict(g,nodes=[[op,idx(a),idx(b)] for op,a,b in g['nodes']],roots=list(map(idx,g['roots'])))
def lower(g):
    r,n=flatten(g); p=n-14
    scope=[0]+[1<<i for i in range(13)]
    for a,b in zip(r[:2*p:2],r[1:2*p:2]):
        scope.append(functools.reduce(int.__or__,(scope[j] for j in bitlist(a|b)),0))
    # Full local and split mask banks. Determine their pin sets from the net.
    sides={i for i in scope if i.bit_count()==5 and not i&7}
    assert len(sides)==2
    A,B=sorted(sides);assert A^B==8184
    blocks=[A,B,7]
    pure=[i for i,s in enumerate(scope) if any(s&~w==0 for w in blocks)]
    basis={};bins={};N=0
    for w in blocks:
        pins=list(bitlist(w))
        for j in pure:
            if j in basis or scope[j]&~w:continue
            if j==0:z=(1<<32)-1
            elif j<14:z=pack(x>>pins.index(j-1)&1 for x in range(1<<len(pins)))<<N
            else:
                def form(x):return functools.reduce(int.__xor__,(basis[k] for k in bitlist(x)),0)
                z=form(r[2*(j-14)])&form(r[2*(j-14)+1])
                # The constant is a unit on each separate block.
                if N:
                    def form(x):return functools.reduce(int.__xor__,(basis[k] for k in bitlist(x&~1)),0)^((((1<<(1<<len(pins)))-1)<<N) if x&1 else 0)
                    z=form(r[2*(j-14)])&form(r[2*(j-14)+1])
            basis[j]=z
        N+=1<<len(pins)
    depth={j:0 for j in basis}
    for j in range(14,n):
        if j in basis:continue
        a,b=r[2*(j-14):2*(j-14)+2]
        dep=1+max(depth[t] for t in bitlist(a|b))
        depth[j]=dep;bins.setdefault(dep,[]).append(j)
    layers=[]
    def rewrite(x):return functools.reduce(int.__xor__,(basis[k] for k in bitlist(x)),0)
    for dep,ids in sorted(bins.items()):
        rows=[(rewrite(r[(j-14)*2]),rewrite(r[(j-14)*2+1])) for j in ids]
        layers.append(rows)
        for j in ids:basis[j]=1<<N;N+=1
        N=(N+7)//8*8
    roots=list(map(rewrite,r[-64:]))
    assert len(pure)-14+sum(map(len,layers))==p
    return blocks,layers,roots,len(pure)-14

class Code:
    def __init__(self):
        self.lines=[];self.counts=Counter();self.consts=set()
    def op(self,kind,e):
        v='w'+str(len(self.lines));self.lines.append('V '+v+'='+e+';');self.counts[kind]+=1
        return v
    def vec(self,x):
        assert len(x)==8
        self.consts.add(tuple(x))
        return '_mm512_set_epi64('+','.join(hex(u)+'ULL' for u in x[::-1])+')'
    def xor(self,terms):
        terms=list(terms)
        if not terms:return '_mm512_setzero_si512()'
        while len(terms)>2:
            a,b,c=terms[:3];terms=terms[3:]+[self.op('xor3',f'_mm512_ternarylogic_epi32({a},{b},{c},0x96)')]
        return terms[0] if len(terms)==1 else self.op('xor',f'_mm512_xor_si512({terms[0]},{terms[1]})')
    def linear(self,rows,inputs):
        terms=[]
        for offset,width,u in inputs:
            parts=[]
            for j in range(8):
                block=rows[8*j:8*j+8]
                row=[]
                for i in range(width):
                    coeff=sum(((r>>(offset+8*i))&255)<<(56-8*t) for t,r in enumerate(block))
                    if coeff:row.append((i*8,coeff))
                parts.append(row)
            for step in itertools.zip_longest(*parts,fillvalue=(0,0)):
                perm=self.vec([i for i,c in step]);mat=self.vec([c for i,c in step])
                v=self.op('perm',f'_mm512_permutexvar_epi8({perm},{u})')
                terms.append(self.op('gf',f'_mm512_gf2p8affine_epi64_epi8({v},{mat},0)'))
        return self.xor(terms)
    def compile(self,name,g):
        blocks,layers,roots,pure=lower(g)
        inputs=[];N=0
        for i,w in enumerate(blocks):
            code='a' if w==7 else f'_pext_u32(x,{w>>3})'
            v=self.op('decode',f'_mm512_cvtepu8_epi64(_mm_cvtsi32_si128(1u<<({code})))')
            width=(1<<w.bit_count())//8
            inputs.append((N,width,v));N+=8*width
        for layer in layers:
            prev=list(inputs)
            for i in range(0,len(layer),64):
                a,b=zip(*layer[i:i+64])
                x=self.linear(a,prev);y=self.linear(b,prev)
                v=self.op('and',f'_mm512_and_si512({x},{y})')
                width=(len(a)+7)//8;inputs.append((N,width,v));N+=width*8
        res=self.linear(roots,inputs)
        out=f'return (uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,layers)),pins=blocks,ops=self.counts,vectors=len(self.consts)))
def scalar(name,g):
    return netcode(name,swap(g),False).replace('static inline','__attribute__((noinline,noclone)) static')
def header(nets,refs):
    names=[];body=['#include <immintrin.h>','typedef __m512i V;'];stats={}
    for key in refs:
        names.append('scalar_'+key);body.append(scalar(names[-1],nets[key]))
    for key,g in nets.items():
        names.append('packed_'+key);s,stats[key]=Code().compile(names[-1],g);body.append(s)
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',stats
def bank():
    return {'ref':readnet('../discovery-compact/shared/net.json'),'equal':readnet('initial/pulse3.json'),'small':readnet('initial/pulse5.json')}
if __name__=='__main__':
    names,s,stats=header(bank(),['ref','equal'])
    print(stats)
    (Path(os.environ['OUT'])/'logic.h').write_text(s)
