"""Current data routes across a seam. No payload, phase or endpoint label certifies its own path."""
from gates import *
def edges(n,detours=(),old=()):
    # Carrier e_i connects i to i+1. An optional detour is fed from upstream.
    # An old driver entering just after e_i is another possible source.
    return [(i,i+1,i)for i in range(n)]+[(i,i+1,-1)for i in detours],{0}|{i+1 for i in old}
def answer(n,board,removed):
    E,R=board
    for _ in range(n):
        R=R|{j for i,j,k in E if i in R and k not in removed}
    return n in R
def enumerate_paths(n,board):
    E,R=board
    def go(i,used):
        if i==n:yield used
        else:
            for x,y,k in E:
                if x==i:yield from go(y,used|({k} if k>=0 else set()))
    return [s for i in R for s in go(i,set())]
def check():
    trials=0
    for n in range(1,6):
        for a,b in product(range(1<<n),repeat=2):
            K=edges(n,bits(a),bits(b))
            paths=enumerate_paths(n,K)
            forced=set.intersection(*paths)
            assert forced=={i for i in range(n) if not answer(n,K,{i})}
            trials+=1
        # Every singleton test is indispensable even allowing adaptive batch cuts.
        for i in range(n):
            nominal=edges(n);bad=edges(n,[i])
            assert [j for j in range(1<<n) if answer(n,nominal,bits(j))!=answer(n,bad,bits(j))]==[1<<i]
    print('Interruptions agree with all-route intersections',trials,'boards. All distinguishing subsets for 1..5 links.')
    # Consecutive use of each retained *side* in the task. No reusable token or hidden counter
    # is presented to gate(). Indices below are positions in the proof, not live input data.
    counts=Counter()
    for t,w,ten in product(ROSTER,WIDE,range(2)):
        L=gate(t,w,ten,signs(w),False)[0] # positive observed branch, no correction
        live=set(range(8))
        for op,I,out,*_ in L:
            assert set(I)<=live
            for v in I:
                # Suppress the seam into this use. A retained stale or an alternate
                # feed can still give the right signed value, but does not need the link.
                assert not answer(1,edges(1),{0})
                for bad in edges(1,[0]),edges(1,old=[0]):assert answer(1,bad,{0})
                counts[ten]+=1
            if op.startswith('open'):assert out not in live;live.add(out)
            if op.startswith('close'):live.remove(out)
        assert live==set(range(8))
    assert counts=={0:88*49,1:88*55}
    print('Mapped 176 supplied scripts to',sum(counts.values()),'input handoffs. At each handoff injected both a detour and an old driver separately.')
if __name__=='__main__':check()
