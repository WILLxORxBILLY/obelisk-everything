"""Extract repeated restoration directly from operands, before scheduling the two halves."""
from early import *
class Fuse(Early):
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
        # Low bit of the high nibble in lane 3 carries w. Expand to entire
        # byte with an 8x8 linear map, then mask by the six raw pins.
        broadcast=self.op('perm',f'_mm512_permutexvar_epi8({self.vec([24]*8)},{pre})')
        live=self.op('gf',f'_mm512_gf2p8affine_epi64_epi8({broadcast},{self.vec([0x1010101010101010]*8)},0)')
        high=sum(1<<(i-3) for i in raw)
        stored=self.op('and',f'_mm512_and_si512({live},_mm512_set1_epi64(_pext_u32(x,{high})))')
        add=self.linear(requests,[(N,1,stored)])
        both=self.xor([pre,add])
        mix=self.op('and',f'_mm512_and_si512({both},_mm512_shuffle_i64x2({both},{both},0x4e))')
        def fold(r):
            tail=r>>(N+8*((h+7)//8))
            return (r&((1<<(N+6))-1))|(((r>>(N+6))&((1<<(h-6))-1))<<(N+8))|(tail<<(N+8+h-6))
        roots=list(map(fold,roots))
        res=self.linear(roots,inputs+[(N,1,stored),(N+8,4,mix)])
        out=f'return (uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,layers)),pins=blocks,ops=self.counts,vectors=len(self.consts)))
def portfolio(nets,refs):
    import packed
    saved=packed.Code
    try:
        packed.Code=Fuse
        return header(nets,refs)
    finally:packed.Code=saved
def latest(path):
    return dict(ref=bank()['ref'],equal=readnet(Path(path)/'equal.json'),min=readnet(Path(path)/'min.json'))
if __name__=='__main__':measure(latest(sys.argv[1]),[],Path(os.environ['OUT']),portfolio)
