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
"""Uniform one-product compression. Input is an explicit set of distinct n-bit keys."""
import itertools
def parity(x):return x.bit_count()&1
def at(L,x):return sum(parity(x&m)<<i for i,m in enumerate(L))
def key(p,x):
    u,v,w=p['product']
    return at(p['rows'],x) | ((parity(x&w)^(parity(x&u)&parity(x&v)))<<len(p['rows']))
def spaces(A,n):
    # Standard least-representative order. Lines forbidden by actual triples.
    N=1<<n;bad=[0]*N
    for x in A:
        star=sum(1<<(x^y) for y in A if x!=y)
        for y in A:
            if x!=y:bad[x^y]|=star^(1<<(x^y))
    for a in range(1,N):
        for b in range(a+1,N):
            if (a^b)<b or (bad[a]>>b)&1:continue
            for c in range(b+1,N):
                if min(a^c,b^c,a^b^c)<c:continue
                if ((bad[a]|bad[b]|bad[a^b])>>c)&1:continue
                if (bad[a]>>(c^b)|bad[b]>>(c^a)|bad[a^b]>>(c^a))&1:continue
                yield a,b,c
def basis(G,n):
    rows=[];span={0}
    for m in sorted(range(1,1<<n),key=int.bit_count):
        if m in span or any(parity(m&t) for t in G):continue
        span|={s^m for s in span};rows.append(m)
        if len(rows)==n-len(G):break
    return rows
def find(A,n):
    assert len(set(A))==len(A) and all(0<=x<1<<n for x in A)
    # Search the first survivor. If needed continue to subsequent spaces.
    probes=0
    for ordinal,G in enumerate(spaces(A,n),1):
        L=basis(G,n)
        buckets={}
        for x in A:buckets.setdefault(at(L,x),[]).append(x)
        assert max(map(len,buckets.values()))<=2
        pairs=[g for g in buckets.values() if len(g)==2]
        target=(1<<len(pairs))-1
        S=[(0,0)]
        for j in range(n):
            u,v=[sum(((x>>j)&1)<<i for i,x in enumerate(t)) for t in zip(*pairs)] if pairs else (0,0)
            S.extend([(x^u,y^v) for x,y in S])
        lin={x^y:k for k,(x,y) in reversed(list(enumerate(S)))}
        for u,(x,y) in enumerate(S):
            for v in range(u):
                a,b=S[v];probes+=1
                w=lin.get(target^(x&a)^(y&b))
                if w is not None:
                    p=dict(n=n,kernel=G,rows=L,product=[u,v,w],pairs=len(pairs),tests=probes,space=ordinal)
                    assert len({key(p,x) for x in A})==len(A)
                    return p
    return None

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



import json,ctypes,time,sys,subprocess
class P(ctypes.Structure):
    _fields_=[('y',ctypes.c_uint64),('p',ctypes.c_uint64)]
def inverse(Y):
    D,shift,_=extract(Y)
    inv=[]
    for i,y in enumerate(Y):
        x=i>>3;z=y>>shift&1023
        if z==x:t=i&7
        else:t,=[j for j in range(8) if (Y[z*8+j]>>shift&1023)==x]
        inv.append(z*8+t)
    assert all(inv[k]==i for i,k in enumerate(inv))
    return inv
def generate(Y,inv,mode):
    records={};bodies={}
    def emit(name,s,stats):
        prefix='__attribute__((noinline,noclone)) static P '+name+'(unsigned x,unsigned a){\n'
        bodies[name]=prefix+s+'\n}'
        records[name]=stats
    # Use the grade XOR and success bit to read a 3-bit correction.
    codes={}
    for i,y in enumerate(Y):
        m=((y>>47)^((i>>3)<<1))&31
        m=(m>>1)^(m&1)
        assert codes.setdefault(m,(i^inv[i])&7)==(i^inv[i])&7
    def augment(e):
        word=sum(v<<(4*j) for j,v in codes.items())
        assert max(codes)<16
        return 'uint64_t y='+e+';\nunsigned t=(((y>>48)^x)^((y>>47)&1))&15;\nreturn (P){y,(((y>>48)&1023)<<3) | (a^(('+hex(word)+'ULL>>(4*t))&7))};'
    for name,cls in ([('one',Fold)] if mode=='one' else []):
        s,p=cls().compile(name,Y)
        content=s.split('{\n',1)[1].split('return ')[0]
        emit(name,content+augment(s.split('return ')[1].split(';')[0]),p)
    if mode=='raw64':emit('raw64','static const uint64_t z[]='+arr(Y)+';\n'+augment('z[x*8+a]'),dict(payload=len(Y)*8))
    if mode in ('one','raw64'):return bodies,records
    D,s,b=extract(Y)
    classes=list(dict.fromkeys(D));index=[classes.index(r) for r in D]
    base=[r[b] for r in classes];moves=[]
    for r in classes:
        x=D.index(r)
        for j,v in enumerate(r):
            u=v^r[b]
            assert u&((1<<47)-1)==0
            moves.append((u>>47)|(((j^inv[x*8+j])&7)<<17))
    for x,r in enumerate(D):
        for j,v in enumerate(r):
            u=moves[index[x]*8+j]
            assert (((u&131071)<<47)^base[index[x]]^(x<<s))==Y[x*8+j]
            assert (u>>17)^j==inv[x*8+j]&7
    abc=sorted(set(moves));assert len(abc)<=256
    for name in (mode,):
        z=[];bytes_used=0
        def table(k,W,bits):
            nonlocal bytes_used
            bytes_used+=len(W)*(bits//8)
            z.append(f'static const uint{bits}_t {k}[]='+arr(W)+';')
        table('id',index,8);table('base',base,64)
        if name=='split':table('movement',moves,32);expr='movement[j]'
        else:
            table('movement',abc,32);table('tags',[abc.index(u) for u in moves],8)
            expr='movement[tags[j]]'
        z.extend(['unsigned i=id[x],j=i*8+a;','uint64_t u='+expr+';',f'uint64_t y=((uint64_t)x<<{s})^base[i]^(u<<47);','return (P){y,(((y>>48)&1023)<<3)|(a^(u>>17))};'])
        emit(name,'\n'.join(z),dict(payload=bytes_used,alphabet=len(abc)))
    return bodies,records

def run(mode,path,out):
    start=time.perf_counter()
    Y=read(path);inv=inverse(Y)
    stage=time.perf_counter()
    bodies,plans=generate(Y,inv,mode)
    dest=Path(out).resolve();dest.mkdir()
    h=dest/(mode+'.h')
    h.write_text('#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\ntypedef struct {uint64_t y,p;} P;\n'+bodies[mode].replace('static P '+mode,'P obelisk_packet')+'\n')
    (dest/'plan.json').write_text(json.dumps(plans[mode],sort_keys=True)+'\n')
    t=time.perf_counter()
    lib=dest/'step.so'
    subprocess.run(['gcc','-O3','-march=native','-falign-functions=64','-std=gnu11','-x','c','-shared','-fPIC',h,'-o',lib],check=True)
    f=ctypes.CDLL(str(lib)).obelisk_packet
    f.argtypes=[ctypes.c_uint,ctypes.c_uint];f.restype=P
    ready=time.perf_counter()
    for i,y in enumerate(Y):
        q=f(i>>3,i&7);assert (q.y,q.p)==(y,inv[i]),i
    print(json.dumps(dict(mode=mode,bytes=lib.stat().st_size,inverse=stage-start,emit=t-stage,compile=ready-t,check=time.perf_counter()-ready)))
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    assert sys.argv[1] in ('one','raw64','symbol','split')
    run(*sys.argv[1:])
