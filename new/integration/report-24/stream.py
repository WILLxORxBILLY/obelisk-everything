"""A derivative machine and an inverse with no prior input letter."""
from gate import *
def record(h):
    return h['w'][:4]+'E'+h['w'][4:], h['g'][:5]+h['g'][4:]
def marked(h):
    w,g=record(h)
    return [w]+[w[:i-1]+w[i-1].lower()+w[i:]for i in range(1,10) if g[i] in g[:i]]
def actual(a):
    return H[ord(a.upper())-65]
def advance(q,j,a,states):
    e=states[q]['next'][a]
    return e[0],j+e[1]
def back(q,j,states):
    [(p,a,l,r)]=[e for e in states[q]['in'] if e[2]<=j<e[3]]
    return p,j-l,a
def restore(q,j,states):
    w=''
    while q:
        q,j,c=back(q,j,states);w=c+w
    assert j==0
    return w
def make(n,audit):
    P=defaultdict(list)
    for h in population(n):
        for w in marked(h) if audit else [record(h)[0]]:
            for i in range(10):P[w[:i]].append((w[i:],h['p'],int(not w.isupper())))
    ids={};Q=[];addr={};path=[]
    for p in sorted(P,key=lambda p:(len(p),p)):
        x=128
        for a in p:
            assert B(x,actual(a))==(a.upper()!='E')
            x=T(actual(a),x)
        sig=(x,tuple(sorted(P[p])),int(p!=p.upper()))
        if sig not in ids:
            ids[sig]=len(Q)
            Q.append(dict(g=x,depth=len(p),seen=int(p!=p.upper()),next={},count=int(not p),**{'in':[]}))
        i=addr[p]=ids[sig]
        if not p:continue
        prev=addr[p[:-1]];a=p[-1]
        assert Q[prev]['next'].setdefault(a,[i])==[i]
    for j,q in enumerate(Q):
        assert q['count']==list(addr.values()).count(j)
        for a,(v,) in sorted(q['next'].items()):
            r=Q[v];m=r['count']
            q['next'][a].append(m);r['count']+=q['count']
            r['in'].append([j,a,m,r['count']])
    visit=set()
    for p,i in addr.items():
        q,j=0,0;trace=[[0,0]]
        for a in p:
            q,j=advance(q,j,a,Q);trace.append([q,j])
        assert q==i and j<Q[i]['count'] and (q,j)not in visit
        assert restore(q,j,Q)==p
        visit.add((q,j))
        if len(p)==9:path.append([p,trace])
    assert len(P)==sum(q['count']for q in Q)
    widths=lambda f:[sum(f(q)for q in Q if q['depth']==j)for j in range(10)]
    local=lambda f:max(sum(f(q)for q in Q if q['g']==g)for g in range(256))
    F=[q for q in Q if q['depth']==9]
    return dict(prefix=len(P),Q=len(Q),edges=sum(len(q['next'])for q in Q),live=widths(lambda q:q['count']),
        monitor=widths(lambda q:1),local=local(lambda q:q['count']),qLocal=local(lambda q:1),
        index=max(q['count']for q in Q),q=Q,routes=path)
def masktest(n):
    # Fixed-position tag. Test all conflicts and exact versions once, with no access to a past tag on inversion.
    Y=population(n);g=[record(h)[1]for h in Y]
    edges=[(a,b)for a,b in it.combinations(range(10),2) if any(x[a]==x[b]for x in g)]
    clique=max((c for d in range(2,11)for c in it.combinations(range(10),d)if all(e in edges for e in it.combinations(c,2))),key=len)
    col=[0]*5+[1]*5 if n<44 else [0,0,1,1,2,3,2,4,3,5]
    assert len(set(col))==len(clique) and all(col[a]!=col[b]for a,b in edges)
    return dict(tags=col,clique=clique,edges=edges,repeats=Counter(10-len(set(x))for x in g),fixed=len({b for a,b in edges}))
def bill(n,Broad,plan):
    # n is the number of words. Broad denotes the numerical stress extension.
    k,h=plan['k'],plan['h']
    Y=population(n)
    seq=[p for u in Y for p in marked(u)]
    live=[len({w[:i] for w in seq})for i in range(10)]
    terminal=len(seq)
    if Broad:
        r=[sum(len(marked(u))for u in Y if u['effects'][e]['permutation'][0]!='*')for e in range(2)]
        w=plan['map'];m=0 if w==0 else r[w-1]
        T=2*(2*terminal+6*m)
        early=1 if k or n==2 else 2
        c=plan.get('cost',1)
        a=8*early
        b=c*(T//2)
    else:
        r=[];early=a=0
        T=2*(9+k)*terminal
        b=(25+3*k)*terminal
    return dict(start=7+k,live=h*sum(live[:-1]),abort=a,tail=(8+k)*T,repair=b,
          receipt=T+early,D=7+k+h*sum(live[:-1])+a+(8+k)*T+b,movers=r)
def run():
    solutions=load('data/front.json')['plans'][0]
    out={}
    for n in (2,16,44):
        old=make(n,False);new=make(n,True);tag=masktest(n)
        assert old['Q']=={2:13,16:33,44:85}[n]
        assert new['prefix']=={2:35,16:207,44:787}[n]
        print(n,tag['repeats'])
        for u in (old,new):print({k:v for k,v in u.items()if k not in ('q','routes')})
        prices=[dict(name=p['name'],k=p['k'],reads=p['reads'],h=p['h'],writes=24+2*p['k'],**bill(n,False,p)) for p in solutions]
        stress=[dict(k=k,map=m,cost=c,**bill(n,True,dict(k=k,h=2-k,map=m,cost=c))) for m,k,c in it.product(range(3),range(2),[1,8])]
        print('full',[(p['name'],p['D'])for p in prices],'stress',[(p['k'],p['map'],p['D'])for p in stress if p['cost']==1])
        out[str(n)]=dict(old=old,new=new,stamp=tag,prices=prices,stress=stress)
    save('stream',out)
if __name__=='__main__':run()
