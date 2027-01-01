"""Pull linear contributions in front of the last multiplication layers."""
from trial import *
def parity(a):return functools.reduce(int.__xor__,a,0)
class Early(Code):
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
    def compile(self,name,g):
        self.memo={}
        blocks,layers,roots,pure=lower(g)
        inputs=[];N=0
        for w in blocks:
            code='a' if w==7 else f'_pext_u32(x,{w>>3})'
            v=self.op('decode',f'_mm512_cvtepu8_epi64(_mm_cvtsi32_si128(1u<<({code})))')
            width=(1<<w.bit_count())//8
            inputs.append((N,width,v));N+=8*width
        first,middle,last=layers
        prev=list(inputs)
        for i in range(0,len(first),64):
            a,b=zip(*first[i:i+64]);x=self.linear(a,prev);y=self.linear(b,prev)
            v=self.op('and',f'_mm512_and_si512({x},{y})')
            width=(len(a)+7)//8;inputs.append((N,width,v));N+=width*8
        # Compact the middle and last operands together before the middle is ready.
        h=len(middle);l=len(last);assert h+l<=32 and max(roots).bit_length()<=N+8*((h+7)//8)+l
        def fold(r):
            before=r&((1<<(N+h))-1)
            return before|((r>>(N+8*((h+7)//8)))<<(N+h))
        roots=list(map(fold,roots))
        x,y=zip(*(middle+last))
        pre=self.linear([*x,*([0]*(32-h-l)),*y],inputs)
        def shift(v):return self.op('offset',f'_mm512_shuffle_i64x2({v},{v},0x4e)')
        mid=self.op('and',f'_mm512_and_si512({pre},{shift(pre)})')
        # Folding the two halves duplicates the middle wires. Extra high bits
        # are ignored by every subsequent coefficient matrix.
        post=self.linear([*x,*([0]*(32-h-l)),*y],[(N,(h+7)//8,mid)])
        both=self.xor([pre,post])
        packed=self.op('and',f'_mm512_and_si512({both},{shift(both)})')
        res=self.linear(roots,inputs+[(N,4,packed)])
        out=f'return (uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({res}));'
        return ('__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(self.lines)+'\n'+out+'\n}',dict(pure=pure,packed=list(map(len,layers)),pins=blocks,ops=self.counts,vectors=len(self.consts)))
def make(nets,refs):
    import packed
    saved=packed.Code
    try:
        packed.Code=Early
        return header(nets,refs)
    finally:packed.Code=saved
if __name__=='__main__':measure(bank(),[],Path(os.environ['OUT']),make)
