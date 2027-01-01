"""Move live-dependent linear maps back through the common product."""
from narrow import *
class Pull(Direct):
    def compile(self,name,g,view=lower):
        self.memo={}
        blocks,layers,roots,pure=view(g)
        first,middle,last=layers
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
        broadcast=self.op('perm',f'_mm512_permutexvar_epi8({self.vec([24]*8)},{pre})')
        live=self.op('gf',f'_mm512_gf2p8affine_epi64_epi8({broadcast},{self.vec([0x1010101010101010]*8)},0)')
        both=self.op('mac',f'_mm512_ternarylogic_epi32({pre},{correction},{live},0x78)')
        mix=self.op('and',f'_mm512_and_si512({both},_mm512_shuffle_i64x2({both},{both},0x4e))')
        def fold(r):
            tail=r>>(N+8*((h+7)//8))
            return (r&((1<<N)-1))|(((r>>(N+6))&((1<<(h-6))-1))<<N)|(tail<<(N+h-6))
        base=self.linear(list(map(fold,roots)),inputs+[(N,4,mix)])
        res=self.op('mac',f'_mm512_ternarylogic_epi32({base},{restore},{live},0x78)')
        out=f'return (uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,layers)),pins=blocks,ops=self.counts,vectors=len(self.consts)))
class Split(Pull):
    # Use a balanced tree with early and late parities split.
    def linear(self,rows,inputs):
        if len(inputs)>=6 and inputs[-1][0]>150:
            return self.xor([super().linear(rows,inputs[:-1]),super().linear(rows,inputs[-1:])])
        return super().linear(rows,inputs)
def programs(nets,refs):
    body=['#include <immintrin.h>','typedef __m512i V;'];names=[];plans={}
    for label,backend in [('base',Direct),('pull',Pull),('split',Split)]:
        for k,g in nets.items():
            name=label+'_'+k;names.append(name)
            t,plans[name]=narrow(backend,name,g);body.append(t)
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',plans
def frontier():
    return {name:readnet('finals/'+file+'/net.json') for name,file in [('ref','comp3'),('new','ext3')]}
if __name__=='__main__':measure(frontier(),[],Path(os.environ['OUT']),programs)
