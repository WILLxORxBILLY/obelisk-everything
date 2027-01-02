from relation import *
from fold import find,key
from collections import Counter
def arr(z):return '{'+','.join(hex(x)+'ULL' for x in z)+'}'
def wrap(name,lines):
    return '__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(lines)+'\n}'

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
class Fold:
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
        lo=p['low']*(64//len(p['low']))
        a=op('pin','_mm512_set1_epi8(x)')
        b=op('pin',f'_mm512_set1_epi8(x>>{p["l"]})')
        z=op('pin','_mm512_set1_epi8(x>>4)')
        c=op('map',f'_mm512_permutexvar_epi8({a},{vec(lo)})')
        d=op('map',f'_mm512_permutexvar_epi8({b},{vec(p["high"])})')
        size=op('map',f'_mm512_permutexvar_epi8({a},{vec(p["lengths"]*4)})')
        i=op('index',f'_mm512_xor_si512({c},{d})')
        L.append(f'__mmask16 high=_mm512_movepi32_mask({i}), active=_mm512_cmplt_epu32_mask({z},{size});')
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


