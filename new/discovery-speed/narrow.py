"""Prune dead decoder coordinates after lifting the affine idle reply."""
from final import *
def support(g):
    blocks,L,R,p=lower(g)
    assert blocks[2]==7
    raw={}
    for j,m in enumerate(blocks[:2]):
        for t,b in enumerate(bitlist(m)):
            raw[b]=pack(x>>t&1 for x in range(32))<<(32*j)
    # Find a run of all raw pins appearing verbatim as the idle response.
    A=evalnet(g,1024,[0]*3+[pack(x>>j&1 for x in range(1024)) for j in range(10)])
    # Idle command is derived from the repeated slices.
    variants=[]
    for a in range(8):
        x=evalnet(g,1024,[((1<<1024)-1)*(a>>i&1) for i in range(3)]+[pack(z>>j&1 for z in range(1024)) for j in range(10)])
        variants.append([x[i] for i in g['roots']])
    idle,={tuple(v) for v in variants if variants.count(v)>1}
    shift,=[k for k in range(55) if all(idle[k+j]==A[j+5] for j in range(10))]
    for j in range(10):R[shift+j]^=raw[j+3]
    U=L[0]+L[1][6:]+L[2]
    mask=functools.reduce(int.__or__,[v for row in U for v in row]+R)>>32&0xffffffff
    def compress(v):
        return (v&~(0xffffffff<<32))|(pack(v>>(32+i)&1 for i in bitlist(mask))<<32)
    L[0]=[(compress(x),compress(y)) for x,y in L[0]]
    # First six factors consume raw state pins directly. Compress only
    # their common operand so the code generator can recognize the pins.
    L[1]=[(x if j<6 else compress(x),compress(y)) for j,(x,y) in enumerate(L[1])]
    L[2]=[(compress(x),compress(y)) for x,y in L[2]]
    return (blocks,L,list(map(compress,R)),p),mask,shift
def narrow(cls,name,g):
    data,mask,shift=support(g)
    s,info=cls().compile(name,g,lambda _:data)
    expr='1u<<(_pext_u32(x,'+str(data[0][1]>>3)+'))'
    assert s.count(expr)==1
    s=s.replace(expr,f'_pext_u32({expr},{mask}u)')
    s=s.replace('return (uint64_t)',f'return ((uint64_t)x<<{shift})^(uint64_t)')
    info.update(mask=mask,shift=shift)
    return s,info
def allplans(nets,refs):
    names,s,plans=generate(nets,refs)
    body=s.split('typedef uint64_t (*fn)')[0]
    for label,backend in [('lift',Fuse),('slim',Direct)]:
        for k,g in nets.items():
            name=label+'_'+k;names.append(name)
            t,plans[name]=narrow(backend,name,g);body+=t+'\n'
    body+='typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);\n#define COUNT '+str(len(names))+'\nstatic fn fs[COUNT]={'+','.join(names)+'};\n'
    return names,body,plans
if __name__=='__main__':measure(versions(sys.argv[1]),[],Path(os.environ['OUT']),allplans)
