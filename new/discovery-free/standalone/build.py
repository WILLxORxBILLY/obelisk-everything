"""Compile one full controller relation. Run python3 -I -S build.py raw.bin output"""
from pathlib import Path
import functools,itertools,sys,json,struct,hashlib,time,subprocess,ctypes
from collections import Counter
if not __debug__:raise RuntimeError("Run with assertions enabled")
def pack(values):return sum(int(b)<<i for i,b in enumerate(values))

def bitlist(r):
    while r:
        v=r&-r;yield v.bit_length()-1;r^=v

class Span:
    """Basis with dual parity witnesses. Each reduction is an XOR of case columns."""
    def __init__(self,initial=()):
        self.basis={}; self.xors=0
        for x in initial:self.add(x)
    def residual(self,x):
        while x:
            k=x.bit_length()-1
            if k not in self.basis:break
            x^=self.basis[k];self.xors+=1
        return x
    def add(self,v):
        u=self.residual(v)
        if not u:return False
        self.basis[u.bit_length()-1]=u
        return True
    def witness(self,v):
        i=self.residual(v).bit_length()-1
        assert i>=0
        w=1<<i
        for k in sorted(self.basis):
            w|=((w&self.basis[k]).bit_count()&1)<<k
        assert (v&w).bit_count()%2 and not any((w&u).bit_count()%2 for u in self.basis.values())
        return w
    def __len__(self):return len(self.basis)

def space(V):
    B={}
    def reduce(x):
        w=0
        while x and x.bit_length() in B:
            r,t=B[x.bit_length()];x^=r;w^=t
        return x,w
    for j,z in enumerate(V):
        v,w=reduce(z)
        if v:B[v.bit_length()]=v,w^(1<<j)
    def express(x):
        r,w=reduce(x)
        return None if r else [i for i in range(w.bit_length()) if w>>i&1]
    return express

def reduced(cols):
    piv={}
    for c in cols:
        t=c
        while t:
            j=t.bit_length()-1
            if j in piv:t^=piv[j]
            else:piv[j]=t;break
    for j in sorted(piv):
        for i in piv:
            if i>j and piv[i]>>j&1:piv[i]^=piv[j]
    return [piv[i] for i in sorted(piv)]

def packpins(x,m):return pack(x>>i&1 for i in bitlist(m))

def intervals(active):
    valid=[]
    for pins in itertools.combinations(range(10),5):
        m=sum(1<<i for i in pins)
        banks=[0]*32
        for s in bitlist(active):banks[packpins(s,1023^m)]|=1<<packpins(s,m)
        if not any(u&(u+1) for u in banks):valid.append((m,banks))
    assert valid
    return valid

def factor53(Y):
    n=len(Y).bit_length()-1
    by={}
    for j,r in enumerate(Y):by.setdefault(r,[]).append(j)
    diffs={a^b for rows in by.values() for a in rows for b in rows}
    cmd=[i for i in range(n) if 1<<i in diffs]
    assert sorted(diffs)==list(range(1<<len(cmd))) and cmd==list(range(len(cmd)))
    k=n-len(cmd);N=1<<k;Q=1<<len(cmd)
    assert k==10 and Q==8
    replies=[Y[j::Q] for j in range(Q)]
    idle,={r for r in replies if replies.count(r)>1}
    shift,=[i for i in range(65-k) if all(((y>>i)&(N-1))==s for s,y in enumerate(idle))]
    delta=[[y^(i<<shift) for i,y in enumerate(rr)] for rr in replies]
    live=pack(any(r[i] for r in delta) for i in range(N))
    cuts=intervals(live);m,bank=cuts[0]
    order=sorted(bitlist(live),key=lambda s:(packpins(s,1023^m),packpins(s,m)))
    sizes=[u.bit_count() for u in bank]
    offsets=[sum(sizes[:i])%256 for i in range(32)]
    assert len(order)<=256
    assert all(order[packpins(s,m)+offsets[packpins(s,1023^m)]]==s for s in order)
    values=[[pack(r[s]>>j&1 for s in order) for j in range(64)] for r in delta]
    idlevals=values[replies.index(idle)]
    diff=[[x^y for x,y in zip(idlevals,row)] for row in values]
    basis=reduced(sum(values,[]))
    piv=[v.bit_length()-1 for v in basis]
    def coeff(v):
        r=pack(v>>i&1 for i in piv)
        assert functools.reduce(int.__xor__,(basis[j] for j in bitlist(r)),0)==v
        return r
    base=list(map(coeff,idlevals))
    change=[list(map(coeff,row)) for row in diff]
    code=[pack(x>>i&1 for x in basis) for i in range(len(order))]
    assert all(code);print("distinct",len(set(code)),len(order))
    info=dict(pins=m,command=cmd,sizes=sizes,offsets=offsets,shift=shift,cuts=[i for i,_ in cuts],
              idleRank=len(reduced(idlevals)),deltaRank=len(reduced(sum(diff,[]))),rank=len(basis),
              pivots=[order[j] for j in piv],code=code,order=order,base=base,change=change)
    return info

def freepins(info):
    A=info['code'];m=info['rank'];keys=info['order'];n=len(keys)
    B=[pack(z>>j&1 for z in A) for j in range(m)]
    pins=[pack(k>>j&1 for k in keys) for j in range(10)]
    allraw=pins+[(1<<n)-1]
    span=Span(B)
    take=[j for j,col in enumerate(pins) if not span.residual(col)]
    given=[pins[j] for j in take]
    e=Span(given)
    chosen=[j for j,b in enumerate(B) if e.add(b)]
    difference=len(Span(B+allraw))-len(Span(allraw))
    assert len(chosen)==difference and len(given)<=8
    solve=space([B[j] for j in chosen]+given)
    def original(r):return functools.reduce(int.__xor__,(B[j] for j in bitlist(r)),0)
    direct=[original(r) for r in info['base']]
    info.update(free=take,extra=difference,idleExtra=len(Span(direct+allraw))-len(Span(allraw)))
    bits=[1<<j for j in range(len(chosen))]+[1<<(8*((difference+7)//8)+i) for i in range(len(given))]
    def recode(r):
        ids=solve(original(r))
        assert ids!=None
        return sum(bits[i] for i in ids)
    info.update(code=[pack(z>>j&1 for j in chosen) for z in A],base=list(map(recode,info['base'])),
                change=[list(map(recode,row)) for row in info['change']])
    return info

class Rank:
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
            for i in range(width):
                m=[sum(((r>>(offset+8*i))&255)<<(56-8*t) for t,r in enumerate(rows[8*j:8*j+8])) for j in range(8)]
                if not any(m):continue
                key=(u,i)
                if key not in self.memo:
                    perm=self.vec([8*i]*8)
                    self.memo[key]=self.op('perm',f'_mm512_permutexvar_epi8({perm},{u})')
                v=self.memo[key]
                terms.append(self.op('gf',f'_mm512_gf2p8affine_epi64_epi8({v},{self.vec(m)},0)'))
        return self.xor(terms)
    def select(self,values):
        assert len(values)<=256
        values=list(values)+[0]*(256-len(values))
        if not any(values):return '_mm512_setzero_si512()'
        data=bytes(values)
        v=[self.vec([int.from_bytes(data[k:k+8],'little') for k in range(i,i+64,8)]) for i in range(0,256,64)]
        a=self.op('lo',f'_mm512_permutex2var_epi8({v[0]},{self.ix},{v[1]})')
        b=self.op('hi',f'_mm512_permutex2var_epi8({v[2]},{self.ix},{v[3]})')
        return self.op('blend',f'_mm512_mask_blend_epi32(high,{a},{b})')

class Direct53(Rank):
    raw=False
    def compile(self,name,Y):
        info=factor53(Y);self.memo={}
        if self.raw:freepins(info)
        m=info['pins'];shift=info['shift']
        def table(V):return self.vec([int.from_bytes(bytes(V[i:i+8]),'little') for i in range(0,32,8)]+[0]*4)
        a=self.op('a',f'_mm512_set1_epi8(_pext_u32(x,{m}))')
        b=self.op('b',f'_mm512_set1_epi8(_pext_u32(x,{1023^m}))')
        size=self.op('size',f'_mm512_permutexvar_epi8({b},{table(info["sizes"])})')
        ofs=self.op('offset',f'_mm512_permutexvar_epi8({b},{table(info["offsets"])})')
        self.ix=self.op('rank',f'_mm512_add_epi8({ofs},{a})')
        self.lines.append(f'__mmask16 high=_mm512_movepi32_mask({self.ix});')
        self.lines.append(f'__mmask16 active=_mm512_cmplt_epu32_mask({a},{size});')
        inputs=[]
        for j in range(0,info.get('extra',info['rank']),8):
            v=self.select([(z>>j)&255 for z in info['code']])
            self.memo[v,0]=v
            inputs.append((j,1,v))
        if self.raw:
            mask=sum(1<<i for i in info['free'])
            v=self.op('raw',f'_mm512_set1_epi64(_pext_u32(x,{mask}))')
            self.memo[v,0]=v;inputs.append((8*len(inputs),1,v))
        base=self.linear(info['base'],inputs)
        addr=self.op('cmd','_mm512_set1_epi64(a)')
        changed=[]
        for j in range(0,64,8):
            rows=[x for row in info['change'] for x in row[j:j+8]]
            if not any(rows):continue
            u=self.linear(rows,inputs)
            s=self.op('take',f'_mm512_permutexvar_epi64({addr},{u})')
            changed.append(self.op('place',f'_mm512_maskz_mov_epi64({1<<(j//8)},{s})'))
        tail=self.xor(changed)
        res=self.op('final',f'_mm512_maskz_xor_epi32(active,{base},{tail})')
        out=f'return ((uint64_t)x<<{shift})^(uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        info.update(ops=self.counts,vectors=len(self.consts))
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',info)

class Direct47(Direct53):raw=True

def main(path,out):
    start=time.perf_counter()
    data=Path(path).read_bytes()
    Y=struct.unpack('<8192Q',data)
    fn,proof=Direct47().compile('obelisk_step',Y)
    body='#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n'+fn.replace('static uint64_t','uint64_t')+'\n'
    d=Path(out).resolve()
    d.mkdir()
    header=d/'direct.h';header.write_text(body)
    (d/'coordinates.json').write_text(json.dumps(proof,sort_keys=True,separators=(',',':'))+'\n')
    lib=d/'step.so'
    subprocess.run(['gcc','-O3','-march=native','-std=gnu11','-x','c','-shared','-fPIC',header,'-o',lib],check=True)
    f=ctypes.CDLL(str(lib)).obelisk_step
    f.restype=ctypes.c_uint64;f.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p]
    for i,y in enumerate(Y):
        assert f(i>>3,i&7,None)==y,i
    print('Verified',len(Y),'calls in',time.perf_counter()-start,'seconds')
    print('Header SHA256',hashlib.sha256(header.read_bytes()).hexdigest())
if __name__=='__main__':main(*sys.argv[1:])
