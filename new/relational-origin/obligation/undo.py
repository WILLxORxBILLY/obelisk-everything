"""Independent, history-free restoration using only declared initial margins and current data."""
from fold import (Q,buttons,margins,unfold,plus,walk,action,commit,targets,cuts,
                  reps,prefix,matrices,reduce_rows,apply)
def anchor(m):
    a,b=m[:6],m[6:]
    W={(i,j):Q(b[0] if not i and not j else a[i] if i==j else
               Q(b[j]-a[j],2) if i==0 else 0) for i,j in buttons}
    assert margins(W)==m
    return W
def advance(x,t):
    for _ in range(t):x=walk(x,False)
    return x
def restore(m,h):
    W=anchor(m)
    for c,z in zip(cuts,h,strict=True):W=plus(W,unfold(c),z)
    return W
M,blocks=matrices()
decoder=reduce_rows(M)[2]
back=[reduce_rows(b)[2] for b in blocks]
def archive(m,A):
    Y=[(A[t,c]-prefix(advance(anchor(m),t),c,c))*Q(4**t,2) for t,c in targets]
    return restore(m,apply(decoder,Y))
def liftback(m,W,t):
    assert 1<=t<=4
    Z=plus(W,advance(anchor(m),t),-1)
    H=apply(back[t-1],[4**t*prefix(Z,i,j) for i in range(1,6) for j in range(i,6)])
    return advance(restore(m,H),t-1)

def undo(m,state):
    W,o,A=state
    filled=tuple(t for t in targets if t in A)
    assert filled==tuple(targets[:len(filled)])
    if o and (not filled or targets[len(filled)][0]!=filled[-1][0]):
        t=targets[len(filled)][0]
        return liftback(m,W,t),False,A
    assert filled
    t=filled[-1]
    assert A[t]==prefix(W,t[1],t[1])
    return W,True,{k:v for k,v in A.items() if k!=t}
def auto(m,state,reversing):
    W,o,A=state
    if reversing:
        z=undo(m,state)
        return z,bool(z[1] or z[2])
    z=commit(W,o,A,action(o,A)[0])
    return z,len(z[2])==len(targets)

def check():
    count=0
    for name,W in reps():
        m=margins(W)
        cur=(W,False,{});rev=False;seen=set()
        for i in range(28):
            w,o,A=cur
            if i==14:assert rev and archive(m,A)==W
            state=(tuple(w.values()),o,tuple(A.items()),rev)
            assert state not in seen
            seen.add(state)
            u,r=auto(m,cur,rev)
            if not rev:
                assert undo(m,u)==cur
                count+=1
            cur,rev=u,r
        assert cur==(W,False,{}) and not rev
    print(count,'single-step inversions | 23 autonomous 28-step returns with original margins')
    # All taps can be zero while actual progress is required.
    Z={b:int(b==(5,5))*256 for b in buttons}
    z=(Z,False,{})
    for _ in range(14):z=commit(*z,action(z[1],z[2])[0])
    assert len(z[2])==10 and not any(z[2].values())
    print('Far mass at (5,5) | ten genuine zero answers')
    # Distinct symmetric tables with the same first image at different margins.
    seq=(1,0,-1,-1,0,1)  # reflecting mode k=2
    high=(1,-2,1,1,-2,1) # reflecting mode k=4
    v={(i,j):seq[i]*high[j]+seq[j]*high[i] for i,j in buttons}
    a={b:5 for b in buttons};b=plus(a,v)
    assert min(b.values())>=0 and a!=b and sum(margins(a))==sum(margins(b))
    assert margins(a)!=margins(b) and walk(a,False)==walk(b,False)
    print('Unknown margins | distinct equal-mass positive inputs, identical first plant and all future readings')
if __name__=='__main__':check()
