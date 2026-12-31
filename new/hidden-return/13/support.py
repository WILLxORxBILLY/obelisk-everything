"""Support forced by saturated sign rows. SCC classifier and no fixed lag controls."""
from predict import *
from collections import Counter

def anchored(x):
    # Mandatory rows with a deterministic product. This outer graph can also be tightened by LP.
    x=unpack(x)
    V=list(product((-1,1),repeat=3));L={v:v for v in V}
    E={v:[w for w in V if all(abs(t or 0)!=1 or t==z for t,z in zip(x,edge(*v,*w)))] for v in V}
    return solve_graph(x,L,E)
def tests():
    target=[0,0,0,0,0,0,1,0,-1,0]
    a=anchored(target)
    assert a['status']=='yes' and a['periods']==[4] and a['order']%4==0
    target[0]=F(1,4)
    b=anchored(target)
    assert b['status']=='no'
    assert anchored([0]*10)['status']=='unbounded lag span'
    demo=[]
    for n in (2,3,4,7,12,20):
        m=4*n+6
        def word(s):return ''.join('-' if i in [0,s] else '+' for i in range(m))
        u,v=word(n+1),word(n+2)
        block=lambda w:Counter((w+w)[i:i+n] for i in range(m))
        lag=lambda w:[F(sum(1 if w[i]==w[(i+j)%m] else -1 for i in range(m)),m) for j in range(m)]
        assert block(u)==block(v)
        x,y=lag(u),lag(v)
        assert x[:n+1]==y[:n+1] and x[n+1]-y[n+1]==F(4,m)
        demo.append(dict(n=n,u=u,v=v,x=x,y=y))
    save('support',dict(yes=a,no=b,examples=demo))
    print('Graph test: forced rotation, impossible constant lag, unbounded branch. Six equal-window controls')
if __name__=='__main__':tests()
