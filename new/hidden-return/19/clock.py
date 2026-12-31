"""Actual repeated visit counts. Keys are addresses, never observed sources."""
from live import *
from itertools import permutations
def layered(n,h):
    L=n+h
    return [sum(comb(n,k) for k in range(min(n,t)+1)) for t in range(L+1)]
def alarm(n):
    return 2<<(n)
def tick(q,j,H):
    s,t=q
    return s^(1<<j if j<6 else 0),(t+1)%H
def checkmon(h):
    L=6+h;H=h+1
    # Every reached parity and every length, including non-covering collisions
    row={(0,0):1};pref=[];calls=0
    for t in range(L+1):
        assert sum(row.values())==7**t
        pref.append(len(row))
        for (s,i),v in row.items():
            assert i==t%H
            if (s,i)==(63,6%H):
                assert t==6 and v==720
        row2=Counter()
        for k,v in row.items():
            for j in range(7):
                s,u=tick(k,j,H)
                assert (s^(1<<j if j<6 else 0),(u-1)%H)==k
                row2[s,u]+=v
        row=row2
    assert pref==layered(6,h) and sum(pref)==64*(h+4)
    return pref
def deck(h,K,c=3):
    R=720;T=(7**(7+h)-1)//6;w=c*R
    base=sum(w**j for j in range(K+1))
    active=c*sum(w**j for j in range(K))
    return dict(H=h,K=K,begin=str(base),stream=str(active*T),rejected=str(active*(T-R)),
                labels=str(base+active*(2*T-R)),monitor=64*(h+1),cutoff=sum(layered(6,h)),live=checkmon(h))
def branch():
    path={1:1}
    rows=[]
    for k in range(1,25):
        following=Counter()
        for z,v in path.items():
            for T in [G,A]:following[lin(T,z)]+=v
        path=following
        expect=Counter()
        for j in range(k):expect[orbit(1,A)[(k-2*j)%8]]+=2*comb(k-1,j)
        assert path==expect
        rows.append([path[w] for w in orbit(1,A)])
    return rows
def bill():
    n=6;U=range(64)
    cards=[];traces=[]
    for u,mode in product([0,1],'GAS'):
        for x in U:
            m=echo(x,u,mode);V=[l['d'] for l in m['lanes']]
            val=[lin(V,t) for t in U]
            assert len(set(val))==1<<sum(bool(y) for y in V)
            for s,j in product(U,range(7)):
                assert val[s^(1<<j if j<6 else 0)]==val[s]^(V[j] if j<6 else 0)
            assert val[-1]^63^x*m['c']==x
            cards.append([u,mode,x,len(set(val))])
    for x in U:
        for u,mode in product([0,1],'GS'):
            q=echo(x,u,mode)
            seq=[(l['flags'][1],l['flags'][2]) for l in q['lanes']]
            traces.append([x,u,mode,seq])
    for u,mode in product([0,1],'GS'):
        assert len(set(str(t) for x,F,k,t in traces if k==mode and F==u))==64
    for h in range(6):
        live=checkmon(h)
        # In the terminal-only optimal parity monitor, the worst prefix fiber over all lengths.
        T=(7**(7+h)-1)//6
        acc=Counter();r={(0,0):1}
        for t in range(7+h):
            acc.update(r)
            trow=Counter()
            for p,v in r.items():
                for j in range(7):trow[tick(p,j,h+1)]+=v
            r=trow
        assert sum(acc.values())==T and acc[63,6%(h+1)]==720
    print('Chronology and parity controls through slack five. Actual numerical running sums on 384 jobs.')
    print('At h=3, K=1 and K=2',deck(3,1)['labels'],deck(3,2)['labels'])
    save('time',dict(prices=[deck(h,k) for h in range(6) for k in range(1,9)],sums=cards,branch=branch()))
if __name__=='__main__':bill()
