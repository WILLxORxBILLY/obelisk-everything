from parallel import *
class Lanes(Pull):
    policy=3
    def compile(self,name,g,view=lower):
        self.blocks,self.mask=support(g)[0][0],support(g)[1]
        self.cache={}
        return super().compile(name,g,view)
    def indices(self,j):
        if j in self.cache:return self.cache[j]
        code=f'_pext_u32(x,{self.blocks[j]>>3})'
        idx=self.op("splat",f'_mm512_set1_epi8({code})')
        # compressed B, with 13 values and zero
        if j==1:
            remap=[(self.mask&((1<<i)-1)).bit_count() if (self.mask>>i)&1 else 13 for i in range(32)]
            lut=self.vec([int.from_bytes(bytes(remap[i:i+8]),'little') for i in range(0,32,8)]+[0]*4)
            idx=self.op("map",f'_mm512_permutexvar_epi8({idx},{lut})')
        step=32 if j==0 else 16
        offset=self.vec([(step*i)%128 for i in range(8)])
        idx=self.op("index",f'_mm512_or_si512({idx},{offset})')
        self.cache[j]=idx
        return idx
    def term(self,rows,j):
        ix=self.indices(j)
        step=32 if j==0 else 16
        columns=[pack(r>>(j*32+i)&1 for r in rows) for i in range(step)]
        assert j==0 or max(columns[13:])==0
        col=[bytes((v>>(8*i))&255 for v in columns) for i in range(8)]
        m=b''.join(col);u=[self.vec([int.from_bytes(m[k:k+8],'little') for k in range(i,i+64,8)]) for i in range(0,len(m),64)]
        lo=self.op("select",f'_mm512_permutex2var_epi8({u[0]},{ix},{u[1]})')
        if j:return lo
        return self.op("select",f'_mm512_mask_blend_epi64(240,{lo},_mm512_permutex2var_epi8({u[2]},{ix},{u[3]}))')
    def linear(self,rows,inputs):
        terms=[];tail=[]
        for offset,width,u in inputs:
            if offset in (0,32) and self.policy&(1<<(offset//32)):
                if any((r>>offset)&0xffffffff for r in rows):terms.append(self.term(rows,offset//32))
            else:tail.append((offset,width,u))
        if tail:
            if len(inputs)>=6 and inputs[-1][0]>150:
                terms.extend([super().linear(rows,tail[:-1]),super().linear(rows,tail[-1:])])
            else:terms.append(super().linear(rows,tail))
        return self.xor(terms)
class A(Lanes):policy=1
class B(Lanes):policy=2
def builds(nets,refs):
    body=['#include <immintrin.h>','typedef __m512i V;'];names=[];plans={}
    for label,backend in [('base',Split),('aa',A),('bb',B),('both',Lanes)]:
        for k,g in nets.items():
            name=label+'_'+k;names.append(name)
            t,plans[name]=narrow(backend,name,g) if backend==Split else emit(backend,name,g)
            body.append(t)
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',plans
def emit(cls,name,g):
    data,mask,shift=support(g)
    s,info=cls().compile(name,g,lambda _:data)
    expr='1u<<(_pext_u32(x,'+str(data[0][1]>>3)+'))'
    s=s.replace(expr,f'_pext_u32({expr},{mask}u)')
    s=s.replace('return (uint64_t)',f'return ((uint64_t)x<<{shift})^(uint64_t)')
    info.update(mask=mask,shift=shift)
    return s,info
if __name__=='__main__':measure(frontier(),[],Path(os.environ['OUT']),builds)
