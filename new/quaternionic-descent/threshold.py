"""Translated dense coding and recurrent grade probes, using the native sign tables."""
from functools import cache
from finite_cut import ask, bit, book, base, query, questions
from finite_rigidity import E, es, loops, coeff, step
from ground_trial import plan
assert __debug__
N=256**2
# Read the sign of a single slot at the input in the actual packed byte.
@cache
def decoder(z):
    s,x=z
    return next((j,m,b) for j,row in enumerate(plan['alice'])
        for h,g,m,b in row['table'] if (s,x)==(h,g))
@cache
def late(z):
    w=query(z)['word']
    s,x=ask((0,6),base+w)
    assert (s,x%256)==z
    return w,x//256

def issue(P,stem,t,i):
    # P is the frame key, allowed to affect the decoder. stem and t stay
    # private. For each fixed P,i only the expected parity changes.
    z=questions[i]
    w,f=late(z)
    s,x=ask(z,P)
    j,m,b=decoder((s,x%256))
    return dict(prefix=P+stem,word=w,alice=j,mask=m,flip=f^(x//256)^b^bit(t,z))

def translated(P,loop,t,i):
    assert len(P)<=180 and loop in set(loops())
    return issue(P,loop+book()[t],t,i)
def recurrent(P,indices,i):
    assert P in ('','a','c') and len(indices)<=511**2
    t=0
    for j in indices:
        assert 0<=j<16
        t^=es[j]
    return issue(P,''.join(E[j] for j in indices)+base,t,i)

def verify(r):
    z=(0,6)
    for l in reversed(r['prefix']+r['word']):
        z=ask(z,l)
    s,x=z
    j,m,b=decoder((s,x%256))
    assert (j,m,b^(x//256))==(r['alice'],r['mask'],r['flip'])

def test():
    assert len(coeff)==N and max(map(len,E))==26 and len(base)==19
    assert max(map(len,loops()))==138 and max(len(late(z)[0]) for z in questions)==42
    # These equalities compose by signed permutation linearity in the sign bit.
    for z in questions:
        for sign in range(2):
            x=(z[0],z[1]+256*sign)
            for l in 'ac':assert step(ask(x,l),l)==x
            for e,w in zip(es,E):
                assert ask(x,w)==(z[0],z[1]+256*(sign^bit(e,z)))
            for w in loops():assert ask(x,w)==x
    trials=0
    L=list(loops())
    for i in range(270):
        for P in ['','a','c']:
            for j in range(16):
                verify(recurrent(P,[j],i))
                trials+=1
            verify(recurrent(P,list(range(16))+list(range(14,-1,-1)),i))
            verify(translated(P,L[i%len(L)],(331*i+137)%N,i))
            trials+=2
        verify(translated('ac'*90,max(L,key=len),65535-i,i))
        trials+=1
    for k in range(256,363):
        p=(N+k-1)//k
        assert 2*p>k and k-p<=180 and k*k<2*N
    assert 363**2>=2*N and 2*((N+362)//363)<=363
    costs=[]
    for l in range(17):
        costs.append(min(2**(l+16-l-b) for b in range((16-l)//2+1)))
        for b in range((16-l)//2+1):
            r=16-l-2*b
            assert 2**(l+r+b)>=512 or (l,b,r)==(0,8,0)
    print('translated trials',trials,'signed grades',2*len(questions),'blocks',len(E))
    print('orbit costs by codimension',costs)
    print('362 maximum calls',180+138+39+42,'511 bound',1+26*511**2+19+42)
if __name__=='__main__':test()
