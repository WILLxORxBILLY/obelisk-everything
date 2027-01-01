from fuse import *
class Direct(Fuse):
    def compile(self,name,g,view=lower):
        self.memo={}
        blocks,layers,roots,pure=view(g)
        first,middle,last=layers
        # Recover a common operand paired with raw pins in the middle products.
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
        # Duplicate the common factor in both spare nibbles.
        assert len(x)<=28
        requests=list(x)+[0]*(28-len(x))+[w]*4+list(y)+[0]*(28-len(y))+[w]*4
        pre=self.linear(requests,inputs)
        # Use both free nibbles for the repeated factor in parallel.
        high=sum(1<<(i-3) for i in raw)
        self.lines.append(f'unsigned pins=_pext_u32(x,{high});')
        stored=self.op('and',f'_mm512_and_si512({pre},_mm512_set_epi64((pins&48),0,0,0,(pins&15)<<4,0,0,0))')
        def spread(r):
            return (r&((1<<N)-1))|(((r>>N)&15)<<(N+4))|(((r>>N)&48)<<(N+8))
        liveparts=[(N,1,stored),(N+8,1,stored)]
        self.memo[stored,0]=self.op('perm',f'_mm512_permutexvar_epi8({self.vec([24]*8)},{stored})')
        # A distinct name retains a separate cache key for the second nibble.
        self.lines.append('V copy_live='+stored+';')
        liveparts[1]=(N+8,1,'copy_live')
        self.memo['copy_live',0]=self.op('perm',f'_mm512_permutexvar_epi8({self.vec([56]*8)},{stored})')
        add=self.linear(list(map(spread,requests)),liveparts)
        both=self.xor([pre,add])
        mix=self.op('and',f'_mm512_and_si512({both},_mm512_shuffle_i64x2({both},{both},0x4e))')
        def fold(r):
            tail=r>>(N+8*((h+7)//8))
            return spread(r)|(((r>>(N+6))&((1<<(h-6))-1))<<(N+16))|(tail<<(N+16+h-6))
        roots=list(map(fold,roots))
        res=self.linear(roots,inputs+liveparts+[(N+16,4,mix)])
        out=f'return (uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,layers)),pins=blocks,ops=self.counts,vectors=len(self.consts)))
def versions(path):
    return {'ref':readnet('../discovery-compact/shared/net.json'),'new':readnet(Path(path)/'net.json')}
def generate(nets,refs):
    body=['#include <immintrin.h>','typedef __m512i V;'];names=[];plans={}
    for n in refs:names.append('scalar_'+n);body.append(scalar(names[-1],nets[n]))
    for label,backend,keys in [('early',Early,['ref']),('shared',Fuse,list(nets)),('direct',Direct,list(nets))]:
        for k in keys:
            name=label+'_'+k;names.append(name)
            s,plans[name]=backend().compile(name,nets[k])
            body.append(s)
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',plans
if __name__=='__main__':measure(versions(sys.argv[1]),[],Path(os.environ['OUT']),generate)
