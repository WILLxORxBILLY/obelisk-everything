"""Derive and evaluate the minimum simultaneous linear encoding from the raw relation."""
from cut import *
import struct
from discover import dump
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
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes())
    t=time.perf_counter()
    body,info=(Direct47 if '--free' in sys.argv else Direct53)().compile('obelisk_step',Y)
    header='#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n'+body.replace('static uint64_t','uint64_t')+'\n'
    (Path(os.environ['OUT'])/'direct.h').write_text(header);dump('coordinates.json',info)
    print(time.perf_counter()-t)
