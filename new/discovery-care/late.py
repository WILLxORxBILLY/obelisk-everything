"""Factor the idle case out of the entire network and pay for the gate at the end."""
from parallel import *
def check_live(g,blocks,L,R,mask,shift):
    first,mid,last=L
    w=mid[0][1]
    N=72+8*((len(first)+7)//8)
    assert w>>N==0 and mask.bit_count()<=13 and blocks[2]==7
    pins=[[pack(s>>i&1 for i in bitlist(m)) for m in blocks] for s in range(8192)]
    vals=evalnet(g,8192,[pack(x>>i&1 for x in range(8192)) for i in range(13)])
    delta=functools.reduce(int.__or__,(vals[j]^(vals[5+t-shift] if shift<=t<shift+10 else 0) for t,j in enumerate(g['roots'])))
    bank=[0]*16
    for s,(x,y,a) in enumerate(pins):
        j=(mask&((1<<y)-1)).bit_count() if mask>>y&1 else 13
        reg=(1<<x)|((1<<(32+j)) if j!=13 else 0)|(1<<(64+a))
        def bit(v):return (reg&v).bit_count()%2
        reg|=pack(bit(a)&bit(b) for a,b in first)<<72
        assert bit(w)==(delta>>s&1)
        if bit(w):bank[j]|=1<<x
    for s,(x,y,a) in enumerate(pins):
        j=(mask&((1<<y)-1)).bit_count() if mask>>y&1 else 13
        assert (bank[j]>>x&1)==(delta>>s&1)
    return bank
class Late(Direct):
    early=False
    def compile(self,name,g,view=lower):
        self.memo={}
        blocks,layers,roots,pure=view(g)
        first,middle,last=layers
        _,self.mask,shift=support(g)
        self.bank=check_live(g,blocks,layers,roots,self.mask,shift)
        w,=set(y for x,y in middle if sum(a==y or b==y for a,b in middle)>=6)
        repeat=[i for i,(x,y) in enumerate(middle) if y==w];assert repeat==list(range(6))
        raw=[]
        for j in repeat:
            r=middle[j][0];p=0
            for block in blocks:
                for i,k in enumerate(bitlist(block)):
                    if r==pack(x>>i&1 for x in range(1<<block.bit_count()))<<p:raw.append(k)
                p+=1<<block.bit_count()
        assert len(raw)==6 and raw==sorted(raw) and min(raw)>=3
        inputs=[];N=0
        for block in blocks:
            code='a' if block==7 else f'_pext_u32(x,{block>>3})'
            v=self.op('decode',f'_mm512_cvtepu8_epi64(_mm_cvtsi32_si128(1u<<({code})))')
            width=(1<<block.bit_count())//8
            inputs.append((N,width,v));N+=8*width
        prev=list(inputs)
        for i in range(0,len(first),64):
            a,b=zip(*first[i:i+64]);x=self.linear(a,prev);y=self.linear(b,prev)
            v=self.op('and',f'_mm512_and_si512({x},{y})')
            width=(len(a)+7)//8;inputs.append((N,width,v));N+=width*8
        h=len(middle);l=len(last);assert h+l<=34
        x,y=zip(*(middle[6:]+last))
        assert all(v>>(N+6)==0 for v in x+y)
        requests=list(x)+[0]*(28-len(x))+[w]*4+list(y)+[0]*(28-len(y))+[w]*4
        pre=self.linear(requests,inputs)
        # Live bit in high nibble of lane 3. Each raw response map is
        # available before that signal is computed.
        high=sum(1<<(i-3) for i in raw)
        v=self.op('pins',f'_mm512_set1_epi64(_pext_u32(x,{high}))')
        self.memo[v,0]=v
        pin=[(N,1,v)]
        correction=self.linear(requests,pin)
        restore=self.linear([r&((1<<(N+6))-1) for r in roots],pin)
        if self.early:
            b=blocks[1]>>3;a=blocks[0]>>3
            remap=[(self.mask&((1<<i)-1)).bit_count() if (self.mask>>i)&1 else 13 for i in range(32)]
            lut=self.vec([int.from_bytes(bytes(remap[i:i+8]),'little') for i in range(0,32,8)]+[0]*4)
            selector=self.op("select",f'_mm512_permutexvar_epi8(_mm512_set1_epi8(_pext_u32(x,{b})),{lut})')
            table=self.vec([self.bank[i]|(self.bank[i+1]<<32) for i in range(0,16,2)])
            row=self.op("perm",f'_mm512_permutexvar_epi32({selector},{table})')
            self.lines.append(f'__mmask16 active=_mm512_test_epi32_mask({row},_mm512_set1_epi32(1u<<_pext_u32(x,{a})));')
        else:
            broadcast=self.op('perm',f'_mm512_permutexvar_epi8({self.vec([24]*8)},{pre})')
            live=self.op('gf',f'_mm512_gf2p8affine_epi64_epi8({broadcast},{self.vec([0x1010101010101010]*8)},0)')
        both=self.xor([pre,correction])
        mix=self.op('and',f'_mm512_and_si512({both},_mm512_shuffle_i64x2({both},{both},0x4e))')
        def fold(r):
            tail=r>>(N+8*((h+7)//8))
            return (r&((1<<N)-1))|(((r>>(N+6))&((1<<(h-6))-1))<<N)|(tail<<(N+h-6))
        base=self.linear(list(map(fold,roots)),inputs+[(N,4,mix)])
        res=self.op('mask',f'_mm512_maskz_xor_epi32(active,{base},{restore})') if self.early else self.op('mask',f'_mm512_ternarylogic_epi32({base},{restore},{live},0x28)')
        out=f'return (uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,layers)),pins=blocks,ops=self.counts,vectors=len(self.consts)))
class Tail(Late):
    # Use a balanced tree with early and late parities split.
    def linear(self,rows,inputs):
        if len(inputs)>=6 and inputs[-1][0]>150:
            return self.xor([super().linear(rows,inputs[:-1]),super().linear(rows,inputs[-1:])])
        return super().linear(rows,inputs)

class EarlyMask(Tail):early=True
def builds(nets,refs):
    body=['#include <immintrin.h>','typedef __m512i V;'];names=[];plans={}
    for label,backend in [('base',Split),('late',Tail),('early',EarlyMask)]:
        for k,g in nets.items():
            name=label+'_'+k;names.append(name)
            t,plans[name]=narrow(backend,name,g)
            body.append(t)
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',plans
if __name__=='__main__':measure(frontier(),[],Path(os.environ['OUT']),builds)
