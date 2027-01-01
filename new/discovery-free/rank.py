"""Lower one state-only cut via exact prefix ranks and fixed byte shuffles."""
from fast import *
class Rank(Early):
    def select(self,values):
        assert len(values)<=256
        values=list(values)+[0]*(256-len(values))
        if not any(values):return '_mm512_setzero_si512()'
        data=bytes(values)
        v=[self.vec([int.from_bytes(data[k:k+8],'little') for k in range(i,i+64,8)]) for i in range(0,256,64)]
        a=self.op('lo',f'_mm512_permutex2var_epi8({v[0]},{self.ix},{v[1]})')
        b=self.op('hi',f'_mm512_permutex2var_epi8({v[2]},{self.ix},{v[3]})')
        return self.op('blend',f'_mm512_mask_blend_epi32(high,{a},{b})')
    def compile(self,name,g):
        self.memo={}
        (blocks,L,R,pure),mask,shift=support(g)
        bank=check_live(g,blocks,L,R,mask,shift)
        first,middle,last=L
        N=72+8*((len(first)+7)//8)
        assert all(r&0xff0000000000000000==0 for t in first for r in t)
        ids=[];sizes=[0]*32;offsets=[0]*32;terms=[]
        for j,y in enumerate(bitlist(mask)):
            v=bank[j]
            assert not v&(v+1)
            sizes[y]=v.bit_count();offsets[y]=len(ids)
            for x in bitlist(v):
                ids.append((x,y))
                reg=(1<<x)|(1<<(32+j))
                def bit(v):return (reg&v).bit_count()%2
                reg|=pack(bit(a)&bit(b) for a,b in first)<<72
                # Evaluate the six guarded pin products on the active slice.
                high=(1<<x)|(1<<(32+y))
                assert all(bit(b) for a,b in middle[:6])
                reg|=pack((a&high).bit_count()%2 for a,b in middle[:6])<<N
                terms.append(reg)
        assert len(ids)<=256
        def table(V):return self.vec([int.from_bytes(bytes(V[i:i+8]),'little') for i in range(0,32,8)]+[0]*4)
        a=self.op('a',f'_mm512_set1_epi8(_pext_u32(x,{blocks[0]>>3}))')
        b=self.op('b',f'_mm512_set1_epi8(_pext_u32(x,{blocks[1]>>3}))')
        size=self.op('size',f'_mm512_permutexvar_epi8({b},{table(sizes)})')
        ofs=self.op('offset',f'_mm512_permutexvar_epi8({b},{table(offsets)})')
        self.ix=self.op('rank',f'_mm512_add_epi8({ofs},{a})')
        self.lines.append(f'__mmask16 high=_mm512_movepi32_mask({self.ix});')
        self.lines.append(f'__mmask16 active=_mm512_cmplt_epu32_mask({a},{size});')
        h=len(middle);l=len(last)
        x,y=zip(*(middle[6:]+last))
        assert len(x)<=32 and all(v>>(N+6)==0 for v in x+y)
        pre=list(x)+[0]*(32-len(x))+list(y)
        def fold(r):
            tail=r>>(N+8*((h+7)//8))
            return (r&((1<<(N+6))-1))|(((r>>(N+6))&((1<<(h-6))-1))<<(N+8))|(tail<<(N+8+h-6))
        roots=list(map(fold,R))
        cmd=self.op('cmd','_mm512_set1_epi64(1u<<a)')
        self.memo[cmd,0]=cmd
        def state(rows):
            parts=[]
            for j in range(8):
                cols=[pack((r&u).bit_count()%2 for r in rows[8*j:8*j+8]) for u in terms]
                if not any(cols):continue
                parts.append((j,self.select(cols)))
            def merge(data):
                if not data:return '_mm512_setzero_si512()'
                if len(data)==1:return data[0][1]
                mid=len(data)//2;mask=sum(1<<j for j,_ in data[mid:])
                v=merge(data[:mid]);w=merge(data[mid:])
                return self.op('merge',f'_mm512_mask_blend_epi64({mask},{v},{w})')
            return self.xor([self.linear(rows,[(64,1,cmd)]),merge(parts)])
        both=state(pre)
        mix=self.op('and',f'_mm512_and_si512({both},_mm512_shuffle_i64x2({both},{both},0x4e))')
        tail=self.linear(roots,[(N+8,4,mix)])
        base=state(roots)
        res=self.op('mask',f'_mm512_maskz_xor_epi32(active,{base},{tail})')
        out=f'return ((uint64_t)x<<{shift})^(uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,L)),pins=blocks,ops=self.counts,vectors=len(self.consts),sizes=sizes,offsets=offsets))
def make(nets,refs):
    names=[];plans={};body=['#include <immintrin.h>','typedef __m512i V;']
    for name,(cls,g) in nets.items():
        s,plans[name]=narrow(cls,name,g) if cls in [EarlyMask,Low] else cls().compile(name,g)
        names.append(name);body.append(s)
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',plans
def test(classes):
    g=readnet('third/g1/net.json')
    progs={'prior':(EarlyMask,readnet('../discovery-care/finals/ext3/net.json')),'current':(EarlyMask,g)}
    progs.update({c.__name__:(c,g) for c in classes})
    measure(progs,[],Path(os.environ['OUT']),make)
if __name__=='__main__':test([Rank])
