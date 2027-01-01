"""Optional issue socket: actual actor versus stationary probes under a live guard."""
from stream import *
def tariff(n,layout):
    # None for the common named H menu. Otherwise layout includes the stable numbered outsiders.
    A='ABCDE'
    probe=[(a,g)for a,g in zip(A,H)]
    if layout is not None:probe += [(str(j),x)for j,x in enumerate(O[layout])if j!=7 and x not in H]
    rows={a:tuple(B(g,x)for _,x in probe) for a,g in zip(A,H)}
    prefixes={}
    for h in population(n):
        w,g=record(h)
        for i in range(9):prefixes.setdefault(w[:i],(g[:i+1],set()))[1].add(w[i])
    def bucket(p):
        x=prefixes[p][0][-1]
        return ''.join(a for a in A if B(x,actual(a))==int(len(p)!=4))
    def cost(p,a):
        g=prefixes[p][0];return int(T(actual(a),g[-1])in g)
    schedules=[]
    for withCheck in (False,True):
        D={};trees={}
        for p,(g,Z)in sorted(prefixes.items(),key=lambda z:-len(z[0])):
            value={a:D.get(p+a,0)+int(withCheck)*cost(p,a) for a in Z}
            @lru_cache(None)
            def go(u):
                if not set(u)&Z:return 0,'reject'
                if len(u)==1:return value[u],u
                choices=[]
                for j,(name,_) in enumerate(probe):
                    l=''.join(a for a in u if not rows[a][j])
                    r=''.join(a for a in u if rows[a][j])
                    if not l or not r:continue
                    x,y=go(l),go(r)
                    choices.append((1+max(x[0],y[0]),[name,x[1],y[1]]))
                return min(choices,key=lambda z:z[0])
            D[p],trees[p]=go(bucket(p))
        hist=Counter()
        visits=0
        for p,(_,Z)in prefixes.items():
            for a in A:
                if a not in bucket(p):continue
                u=trees[p]
                while isinstance(u,list):u=u[1+rows[a][[x for x,_ in probe].index(u[0])]]
                assert u==(a if a in Z else 'reject')
                visits+=1
        for h in population(n):
            p='';b=0
            for a in record(h)[0]:
                u=trees[p]
                while isinstance(u,list):
                    b+=1;u=u[1+rows[a][[x for x,_ in probe].index(u[0])]]
                b+=cost(p,a)*withCheck;p+=a
            hist[b]+=1
        assert max(hist)==D['']
        schedules.append(dict(price=D[''],visits=visits,hist=hist,trees=trees))
    fixed=[]
    for j in range(9):
        def ok(I):
            return all(any(rows[a][i]!=rows[b][i]for i in I)
                for p,(_,Z)in prefixes.items()if len(p)==j for a in Z for b in bucket(p)if a!=b)
        fixed.append([probe[i][0]for i in next(I for k in range(6) for I in it.combinations(range(len(probe)),k)if ok(I))])
    return dict(separate=schedules[0]['price'],joint=schedules[1]['price'],fixed=fixed,price=sum(map(len,fixed)),plans=schedules)
if __name__=='__main__':
    out={}
    for n,i in it.product((2,16,44),(None,0,1)):
        v=tariff(n,i)
        out[f'{n},{i}']=v
        print(n,i,v['separate'],v['joint'],v['price'],v['fixed'])
    save('actor',out)
