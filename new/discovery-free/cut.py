"""Discover the one-round product cut from truth. Compile its coordinates, not the answers."""
from rank import *
from simplify import flatten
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
def interface(g):
    v=evalnet(g,8192,[pack(x>>i&1 for x in range(8192)) for i in range(13)])
    o=[v[j] for j in g['roots']]
    col=lambda y:[pack(u>>(8*x+y)&1 for x in range(1024)) for u in o]
    trials=[tuple(col(a)) for a in range(8)]
    idle,={t for t in trials if trials.count(t)>1}
    pins=[pack(s>>i&1 for s in range(1024)) for i in range(10)]
    sh,=[i for i in range(55) if list(idle[i:i+10])==pins]
    active=functools.reduce(int.__or__,(u^(pins[i-sh] if sh<=i<sh+10 else 0) for z in trials for i,u in enumerate(z)))
    cuts=intervals(active)
    m,bank=cuts[0]
    ids=[[] for _ in bank]
    for s in bitlist(active):ids[packpins(s,1023^m)].append(s)
    keys=sum(ids,[]);sizes=list(map(len,ids));offsets=[sum(sizes[:i])%256 for i in range(len(ids))]
    assert len(keys)<=256 and all(keys[offsets[packpins(s,1023^m)]+packpins(s,m)]==s for s in keys)
    R,n=flatten(g)
    signals=v[1:15]+[v[i] for i,(op,a,b) in enumerate(g['nodes'],15) if op=='change']
    static={};cmd={};late={}
    for i,u in enumerate(signals):
        if u==(u&((1<<8192)-1)//255)*255:static[i]=pack(u>>(8*s)&1 for s in keys)
        elif u==(u&255)*(((1<<8192)-1)//255):cmd[i]=u&255
        else:late[i]=len(late)
    assert len(late)<=32
    X=[R[(i-14)*2] for i in late];Y=[R[(i-14)*2+1] for i in late]
    rows=X+[0]*(32-len(X))+Y+[0]*(32-len(Y))+[r^((1<<(4+i-sh)) if sh<=i<sh+10 else 0) for i,r in enumerate(R[-64:])]
    def form(r,d):return functools.reduce(int.__xor__,(d.get(i,0) for i in bitlist(r)),0)
    C=[form(r,cmd) for r in rows]
    S=[form(r,static) for r in rows]
    Z=[form(r,{i:1<<j for i,j in late.items()}) for r in rows]
    assert not any(Z[:64])
    base=reduced(S)
    # Check basis and exact reconstruction.
    piv=[b.bit_length()-1 for b in base]
    factors=[pack(x>>j&1 for j in piv) for x in S]
    for x,r in zip(S,factors):assert x==functools.reduce(int.__xor__,(base[j] for j in bitlist(r)),0)
    info=dict(rank=len(base),operands=len(reduced(S[:64])),direct=len(reduced(S[64:])),cuts=[i for i,b in cuts],
              stateProducts=len(static)-11,commandProducts=len(cmd)-3,late=len(late),shift=sh,
              pins=m,sizes=sizes,offsets=offsets,pivots=[keys[j] for j in piv],active=len(keys))
    return base,factors,C,S,Z,info

class Cut(Rank):
    mode='basis'
    def compile(self,name,g):
        self.memo={}
        base,F,C,S,Z,info=interface(g);m=info['pins'];shift=info['shift']
        def table(V):return self.vec([int.from_bytes(bytes(V[i:i+8]),'little') for i in range(0,32,8)]+[0]*4)
        a=self.op('a',f'_mm512_set1_epi8(_pext_u32(x,{m}))')
        b=self.op('b',f'_mm512_set1_epi8(_pext_u32(x,{1023^m}))')
        size=self.op('size',f'_mm512_permutexvar_epi8({b},{table(info["sizes"])})')
        ofs=self.op('offset',f'_mm512_permutexvar_epi8({b},{table(info["offsets"])})')
        self.ix=self.op('rank',f'_mm512_add_epi8({ofs},{a})')
        self.lines.append(f'__mmask16 high=_mm512_movepi32_mask({self.ix});')
        self.lines.append(f'__mmask16 active=_mm512_cmplt_epu32_mask({a},{size});')
        cmd=self.op('cmd','_mm512_set1_epi64(1u<<a)')
        self.memo[cmd,0]=cmd
        inputs=[(0,1,cmd)]
        for j in range(0,len(base),8):
            vals=[pack(r>>x&1 for r in base[j:j+8]) for x in range(info['active'])]
            sel=self.select(vals)
            self.memo[sel,0]=sel;inputs.append((8+j,1,sel))
        rows=[a|(b<<8) for a,b in zip(C,F)]
        both=self.linear(rows[:64],inputs)
        mix=self.op('and',f'_mm512_and_si512({both},_mm512_shuffle_i64x2({both},{both},0x4e))')
        tail=self.linear(Z[64:],[(0,(info['late']+7)//8,mix)])
        head=self.linear(rows[64:],inputs)
        res=self.op('mask',f'_mm512_maskz_xor_epi32(active,{head},{tail})')
        out=f'return ((uint64_t)x<<{shift})^(uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        info.update(ops=self.counts,vectors=len(self.consts))
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',info)
if __name__=='__main__':
    progs={'prior':(EarlyMask,readnet('../discovery-care/finals/ext3/net.json')),'basis':(Cut,readnet('third/g1/net.json')),'changed':(Cut,readnet('guard/g7/net.json')),'part':(Rank,readnet('third/g1/net.json'))}
    measure(progs,[],Path(os.environ['OUT']),make)
