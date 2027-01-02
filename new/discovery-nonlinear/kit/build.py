"""Recover a controller's residuals from an unannotated packed relation."""
from pathlib import Path
import struct
def read(path):
    return struct.unpack('<8192Q',Path(path).read_bytes())
def extract(Y):
    groups={}
    for i,y in enumerate(Y):groups.setdefault(y,[]).append(i)
    dif={x^y for g in groups.values() for x in g for y in g}
    q=len(dif)
    assert dif==set(range(q)) and q&(q-1)==0
    R=[Y[j::q] for j in range(q)]
    idle,={r for r in R if R.count(r)>1}
    n=len(idle)
    shift,=[j for j in range(65-n.bit_length()+1) if all((y>>j)&(n-1)==x for x,y in enumerate(idle))]
    D=[tuple(y^(x<<shift) for y in row) for x,row in enumerate(zip(*R))]
    return D,shift,R.index(idle)

from itertools import combinations
from collections import Counter
def pack(x,m):
    return sum(((x>>j)&1)<<k for k,j in enumerate(j for j in range(10) if m>>j&1))
def arr(z):return '{'+','.join(hex(x)+'ULL' for x in z)+'}'
def wrap(name,lines):
    return '__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(lines)+'\n}'
def quotient(Y):
    # One vector of offsets. Enumerate all admissible partitions for six-bit addressing.
    D,shift,b=extract(Y)
    live=[x for x,r in enumerate(D) if any(r)]
    zero=(0,)*len(D[0])
    counts=Counter(D[x] for x in live)
    cuts=[];tried=0
    for J in combinations(range(10),4):
        tried+=1
        m=sum(1<<j for j in J)
        groups=[{} for _ in range(64)]
        for x in live:groups[pack(x,1023^m)][pack(x,m)]=x
        if any(set(g)!=set(range(len(g))) for g in groups):continue
        # Repeated classes may overlap if the entire banks agree.
        banks=[tuple(D[g[j]] for j in range(len(g))) for g in groups]
        R=[zero];off=[];starts={}
        for bank in banks:
            if bank not in starts:
                starts[bank]=len(R) if bank else 0
                R.extend(bank)
            off.append(starts[bank])
        if len(R)==len(counts)+1:cuts.append((m,R,off,list(map(len,banks))))
    m,R,offset,size=cuts[0]
    idx=[]
    for x,r in enumerate(D):
        u,v=pack(x,m),pack(x,1023^m)
        idx.append(u+offset[v] if u<size[v] else 0)
        assert R[idx[-1]]==r
    assert len(set(R))==len(R)<=256
    base=[r[b] for r in R]
    diff=[[r[j]^v for r,v in zip(R,base)] for j in range(len(R[0]))]
    plan=dict(shift=shift,idle=b,classes=len(R),request_changes=[j for j,u in enumerate(diff) if any(u)],
              pins=m,cuts=[t[0] for t in cuts],tried=tried,size=size,offset=offset,labels=idx)
    return plan,idx,R,base,diff,None

class Tree:
    def compile(self,name,Y):
        p,idx,R,B,diff,abc=quotient(Y)
        L=[];counts=Counter();vectors=set()
        def op(kind,e):
            v='v'+str(len(L));L.append('V '+v+'='+e+';');counts[kind]+=1
            return v
        def vec(z):
            data=bytes(z)
            assert len(data)<=64
            v=struct.unpack('<8Q',data.ljust(64,b'\0'))
            vectors.add(v)
            return '_mm512_set_epi64('+arr(v[::-1])[1:-1]+')'
        def lookup(z,i,high):
            assert len(z)<=256
            u=[vec(z[j:j+64]) for j in range(0,256,64)]
            t=[op('pair',f'_mm512_permutex2var_epi8({u[j]},{i},{u[j+1]})') for j in (0,2)]
            return op('join',f'_mm512_mask_blend_epi32({high},{t[0]},{t[1]})')
        def combine(terms):
            while len(terms)>1:
                terms=[(m|n,op('move',f'_mm512_mask_blend_epi64({n},{x},{y})')) for (m,x),(n,y) in zip(terms[::2],terms[1::2])]+(terms[-1:] if len(terms)%2 else [])
            return terms[0][1]
        def unpack(z,i,high):
            return [(1<<j,lookup([(x>>(8*j))&255 for x in z],i,high)) for j in range(8) if any(x>>(j*8)&255 for x in z)]
        m=p['pins']
        t,u=[op('pins',f'_mm512_set1_epi8(_pext_u32(x,{j}))') for j in (m,1023^m)]
        size,off=[op('prefix',f'_mm512_permutexvar_epi8({u},{vec(p[k])})') for k in ['size','offset']]
        i=op('index',f'_mm512_add_epi8({t},{off})')
        L.append(f'__mmask16 high=_mm512_movepi32_mask({i}), active=_mm512_cmplt_epu32_mask({t},{size});')
        stat=unpack(B,i,'high')
        base=combine(stat+[(255^sum(m for m,_ in stat),'_mm512_setzero_si512()')])
        def lit(d):
            # Equal bit columns need only one wire. Copy to their support.
            cols={}
            for j in range(64):
                column=tuple(v>>j&1 for v in d)
                if any(column):cols[column]=cols.get(column,0)|(1<<j)
            return list(cols.items())
        def expand(d):
            cols=lit(d);terms=[]
            for b in range(0,len(cols),8):
                group=cols[b:b+8]
                z=[sum(col[k]<<j for j,(col,_) in enumerate(group)) for k in range(len(R))]
                u=lookup(z,i,'high')
                mat=vec([sum(((mask>>(8*lane+7-j))&1)<<k for k,(_,mask) in enumerate(group)) for lane in range(8) for j in range(8)])
                terms.append(op('copy',f'_mm512_gf2p8affine_epi64_epi8({u},{mat},0)'))
            return xor(terms)
        def xor(terms):
            while len(terms)>=3:
                x,y,z=terms[:3];terms=terms[3:]+[op('xor3',f'_mm512_ternarylogic_epi32({x},{y},{z},0x96)')]
            return terms[0] if len(terms)==1 else op('xor',f'_mm512_xor_si512({terms[0]},{terms[1]})')
        p['distinct']=[len(lit(d)) for d in diff]
        terms=[expand(d) if any(d) else '_mm512_setzero_si512()' for d in diff]
        for bit in (1,2,4):
            terms=[op('mask',f'_mm512_mask_blend_epi32(-!!(a&{bit}),{x},{y})') if x!=y else x for x,y in zip(terms[::2],terms[1::2])]
        delta=terms[0]
        r=op('gate',f'_mm512_maskz_xor_epi32(active,{base},{delta})')
        L.append(f'return ((uint64_t)x<<{p["shift"]})^(uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({r}));')
        p.update(ops=counts,vectors=len(vectors))
        return wrap(name,L),p


import sys,ctypes,time,hashlib,subprocess,json
if not __debug__:raise RuntimeError("Assertions must be enabled")
def main(path,out):
    start=time.perf_counter()
    Y=read(path)
    fn,plan=Tree().compile("obelisk_step",Y)
    body="#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n"+fn.replace("static uint64_t","uint64_t")+"\n"
    dest=Path(out).resolve()
    dest.mkdir()
    h=dest/"tree.h"
    h.write_text(body)
    (dest/"plan.json").write_text(json.dumps(plan,sort_keys=True,indent=1)+"\n")
    emit=time.perf_counter()
    lib=dest/"step.so"
    subprocess.run(["gcc","-O3","-march=native","-std=gnu11","-x","c","-shared","-fPIC",h,"-o",lib],check=True)
    step=ctypes.CDLL(str(lib)).obelisk_step
    step.restype=ctypes.c_uint64
    step.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p]
    compiled=time.perf_counter()
    for i,y in enumerate(Y):assert step(i>>3,i&7,None)==y,i
    print("Verified",len(Y),"replies",hashlib.sha256(h.read_bytes()).hexdigest())
    print("Emit, compile, verify seconds",emit-start,compiled-emit,time.perf_counter()-compiled)
if __name__=="__main__":main(*sys.argv[1:])
