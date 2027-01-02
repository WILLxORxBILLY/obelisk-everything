"""Finite row circuits and controls on the actual four matrix columns."""
from fractions import Fraction as F
from itertools import product
from emit import initial, linear, write, arms, arm, table, run, N, I, mul


zero = linear(initial,initial,0,0)


def tree(signal):
    """Return the consensus values and latency of one padded binary reduction.
    Packets are (number of real inputs, four columns of a symbol).
    All gates see at most two packets per layer. Zeros are padding.
    """
    height=(len(signal)-1).bit_length()
    stage=[(1,v) for v in signal]+[(0,zero)]*((1<<height)-len(signal))
    while len(stage)>1:
        stage=[(a+b,linear(x,y)) for (a,x),(b,y) in zip(stage[::2],stage[1::2])]
    [(count,total)]=stage
    answer=linear(total,zero,F(1,count),0)
    broadcast=[answer]
    for _ in range(height):
        broadcast=[value for value in broadcast for _ in range(2)]
    return broadcast[:len(signal)], 2*height


def homogeneous(n):
    z=[linear(initial,write(initial),i+1,2*i) for i in range(n)]
    out,depth=tree(z)
    assert len(set(out))==1 and len(out)==n
    assert out[0]==linear(initial,write(initial),F(n+1,2),n-1)
    return depth


def pipeline(n):
    G=table(n)
    events=[True,True,False,True,False]
    latency=homogeneous(n)
    for row in G:
        states=[initial]*n
        fifo=[[zero]*n for _ in range(latency)]
        for tick,pulse in enumerate(events+[False]*latency):
            changes=[]
            for label,H in zip(row,states):
                delta=linear(write(H),H,1,-1)
                assert delta==linear(write(initial),initial,1,-1)
                changes.append(delta if pulse and label=='lateral' else zero)
            v,d=tree(changes)
            assert d==latency
            fifo.append(v)
            states=[linear(H,dH) for H,dH in zip(states,fifo.pop(0))]
            expected=run([row],events[:max(tick-latency+1,0)])
            assert all(t==expected for t in states)
    return latency


def unmixed():
    for n in (2,3,5,8,13):
        Z=table(n)[-1]
        states=[initial]*n
        for tick in range(1,6):
            states=[write(x) if a=='lateral' else x for x,a in zip(states,Z)]
            assert len(set(states))==2
            assert tree(states)[0][0]==run([Z],[True]*tick)


def orientations():
    Jt=tuple(zip(*N))
    def local(H,J):
        return linear(H,tuple(arm(J,h) for h in H))
    # col 0 of initial is I. Each entry below records a genuine operator composition.
    up_down=local(local(initial,N),Jt)[0]
    down_up=local(local(initial,Jt),N)[0]
    assert up_down==(2,3,0,0) and down_up==(3,2,0,0)
    # T+ followed by T- before averaging gives identity for either order.
    assert mul(arms[0],arms[1])==I==mul(arms[1],arms[0])
    assert write(write(initial))!=initial
    print("Opposite ports on I:",tuple(map(int,up_down)),tuple(map(int,down_up)))
    print("Opposite correlated signs in the same port cancel before pooling")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Assertions required")
    print("Depth for all row lengths 1..16:",[pipeline(n) for n in range(1,17)])
    unmixed()
    orientations()
    print("PASS: pipeline, unshared local control, and ordering")

