"""Compile a *closed* command interface. Separate the success meter from R."""
from deploy import *
from rail import predicate
import struct
def slice_net(indices):
    full=read('Controller')
    n=Net(13)
    from functools import lru_cache
    @lru_cache(None)
    def fill(x):
        if x<15:return x
        op,u,v=full['gates'][x-15]
        return n.gate(op,fill(u),fill(v))
    root=[fill(full['outputs'][i]) for i in indices]
    return n,root
def main():
    Y,K,I,R=data((here/'raw.bin').read_bytes())
    rnet,r=slice_net(range(64,77));snet,s=slice_net([47])
    # Compete with a direct pair-splice synthesis: masks over the key and command.
    net=Net(13)
    lo=basis_keys(net,range(32),range(5,10));hi=basis_keys(net,range(32),range(10,15))
    cells={k:net.gate('change',lo[k%32],hi[k//32]) for k in K}
    cmd=basis_keys(net,range(8),range(2,5))
    answers=[[[] for a in range(8)] for b in range(14)]
    for x in I:
        if x!=R[x]:
            for h in selected((x^R[x])|(1<<13)):answers[h][x%8].append(cells[x>>3])
    allout=[lin(net,[net.gate('change',cmd[j],lin(net,row)) for j,row in enumerate(rows)]) for rows in answers]
    assert evalnet(13,net,range(8192),allout)==cols([y^x for x,y in enumerate(R)],13)+[col(Y,47)]
    print('R slice, success slice, address delta and success',netstats(rnet),netstats(snet),netstats(net))
    # The XOR update map is a delta, not a live overwrite. Compute each partner first.
    p=[lin(net,[i+2,v]) for i,v in enumerate(allout[:13])]
    def small(net,ps):
        w=live.reciprocal(13,net.nodes,ps)
        def swap(r):return r+13 if 2<=r<15 else r-13 if 15<=r<28 else r
        return w+[(swap(x),swap(t)) for x,t in w]+[z for i in range(2,15) for u,v in [(i,i+13),(i+13,i),(i,i+13)] for z in live.reciprocal_gate(v,u)]
    options=[small(rnet,r),small(net,p)]
    cmds=[predicate(2,3,4)+live.gate('CNOT',3,2)+live.gate('NOT',2),live.gate('CNOT',2,3),live.reciprocal(13,snet.nodes,s)]
    for tag in 'EU':
        words=[list(live.unfold(tag,w)) for w in options+cmds]
        print(tag,'motion alternatives',list(map(len,words[:2])))
        words=[min(words[:2],key=len)]+words[2:]
        print(tag,'R C H sensor (turns, fixed, slots incl p0,p1)',[(len(w),sum(u<2 for u,_ in w),live.size(13,w)) for w in words])
        # Dedicated XOR meter is placed past the largest workspace.
        n=max(live.size(13,w) for w in words)
        words[-1]=[(n if a==15 else a,n if t==15 else t) for a,t in words[-1]]
        assert all(2<=t<=n and a!=t for w in words for a,t in w)
        a.out.joinpath('generated/control'+tag+'.bin').write_bytes(struct.pack('<5I',n+1,*map(len,words))+b''.join(struct.pack('<hH',u,t) for w in words for u,t in w))
if __name__=='__main__':main()
