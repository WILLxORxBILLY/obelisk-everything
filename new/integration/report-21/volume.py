"""Independent count using polar Gauss sums, boolean enumeration and the archived cycle."""
from experiment import *
def volume(n,X):
    b=B[n];w=51 if n==6 else 204
    h=lambda x,y:gram(b,x,y)
    def Q(x):return sum(dot(v,x&((1<<i)-1))for i,v in enumerate(b)if x>>i&1)%2
    V=range(1<<n)
    assert all(h(w,x)==dot(51,x) for x in V) and Q(w)==0
    G=sum((-1)**Q(x)for x in V)
    assert G==2**(n//2)
    A=[x for x in V if h(w,x) and not Q(x)]
    charts=[]
    for p,q,r in it.combinations(A,3):
        s=p^q^r^w
        if s>r and h(p,q)*h(p,r)*h(q,r):
            assert s in A and h(p,s)*h(q,s)*h(r,s) and rank([p,q,r,s])==4
            charts.append(frozenset([p,q,r,s]))
    K=Counter(e for C in charts for e in it.combinations(sorted(C),2))
    for p,q in it.combinations(A,2):
        assert 2*K[p,q]==h(p,q)*((1<<(n-4))-G//4)
    assert len(charts)==(8 if n==6 else 896)
    E,U=map(set,rosters(n))
    R=E&U
    seq=[v%(1<<n)for v in X];support=set(seq)
    def stats(R):
        H=[tuple(sorted(C-R)) for C in charts if C-R<=support]
        return dict(unfiltered=dict(Counter(len(C-R)for C in charts)),onCycle=dict(Counter(map(len,H))),example=list(min(H,key=lambda t:(len(t),t))))
    D=stats(R)
    assert min(D['onCycle'])==(3 if n==6 else 2)
    # Even with a branch-specific choice, one common bank of extra grades must cover both.
    def small(T):return [C-T for C in charts if len(C-T)==2]
    assert min(len(e|u)for e in small(E)for u in small(U))==(3 if n==6 else 2)
    # Pure archival distance. One fixed chart chosen before phase. No dynamic tap granted.
    def intervals(extra):
        I=[(i,v)for i,v in enumerate(seq)if v in extra]
        spans=[max(min((j-i)%512 for j,v in I if v==a)for a in extra)for i in range(512)]
        for i,t in enumerate(spans):costs[i]=min(costs[i],t)
        return min(spans),max(spans),spans.index(min(spans)),spans.index(max(spans))
    windows=[]
    costs=[512]*512
    for C in charts:
        F=C-R
        if len(F)==min(D['onCycle']) and F<=support:
            z=sorted(F);times=intervals(z)
            windows.append(dict(extra=z,held=sorted(C&R),best=times[0],worst=times[1],bestStart=times[2],worstStart=times[3],indices=[[i for i,v in enumerate(seq)if v==a]for a in z]))
    anchors=[]
    if n==8:
        for p,q in zip([7,39,103,71],[39,103,71,7]):
            sols=[r for r in V if h(p,q)*h(p,r)*h(q,r)*h(p,w)*h(q,w)*h(r,w) and p^q!=w]
            anchors.append(dict(edge=[p,q],anyGrade=len(sols),Q=[Q(p),Q(q)],allSingular=2*K[tuple(sorted([p,q]))]))
        assert [v['anyGrade']for v in anchors]==[0,32,0,0] and all(not v['allSingular']for v in anchors)
    print(n,G,len(charts),D,[(i['extra'],i['best'],i['worst'])for i in windows])
    print("choice",min(costs),max(costs))
    return dict(choice=costs,w=w,Gauss=G,anchored=(1<<(n-4))-G//4,charts=len(charts),E=stats(E),U=stats(U),common=D,windows=windows,edges=anchors)
if __name__=='__main__':
    X=json.loads(Path('data/packet.json').read_text())['phases']
    save('volume',{str(n):volume(n,X)for n in (6,8)})
