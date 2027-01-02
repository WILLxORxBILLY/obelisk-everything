"""Native comparison and signed audit. Selection receives only the unlabelled
comparison graph after the opening incidence, never an expected signed value."""
from relay import *
def trial(t):
    p=Program(t);A=rot(p.A,K);G=A[1:]+[A[0],p.x,p.y];init=G.copy()
    last=setup(t)[1];T=json.load(open('selector.json'))
    ref=G.copy()
    for a in [7,0,3,1,2]:ref[6]=p.call(ref[a],ref[6])
    S=[];trace=[];L=[];phis=[];reads=[];stationary=[];old=[];j=0
    for k in range(109):
        H=gram([q[2]for q in G])
        a,b=select(T,H,last if k==0 else None)
        trace.append((a,b))
        if k:
            _,R=canonical(H);q,=R
            L.append(([G[u][0]for u in q],q.index(a),q.index(b)))
        else:
            # Both tie orders of the first unsigned graph
            for q in canonical(H)[1]:
                S.append(([G[u][0]for u in q],q.index(a),q.index(b),tuple(sorted(q.index(i)for i in last))))
        if k==9:
            launch=G.copy()
            for d,c in zip(G,ref):p.same(d,c)
        if k>=9 and b!=6:
            u=views[t]['work'][j]
            assert (a,b)==(u['src'],u['dst'])
            if j in twins[t]:
                w=cycle(u['h'])
                phis.append(p.bit(reduce(p.cat,[ref[i][1]for i in w])))
                reads.append(p.cmp(G[3][0],G[6][0]))
                stationary.append(p.cmp(ref[3][0],ref[6][0]))
                old.append([v[0]for v in ref])
            ref[b]=p.call(ref[a],ref[b]);j+=1
        G[b]=p.call(G[a],G[b])
        if k>=9 and b!=6:p.same(G[b],ref[b])
    assert j==88 and len(phis)==20
    for d,c in zip(G,launch):p.same(d,c)
    for a,b in trace[::-1]:G[b]=p.call(G[a],G[b],True)
    for d,c in zip(G,init):p.same(d,c)
    z=p.z
    def matrix(rows,label):
        out=[]
        for i,j in combinations(P,2):
            name=f'{label}{i}x{j}';out.append(name)
            z.append('read '+name+' = '+vec(p.cmp(v[i],v[j])for v in rows))
        return out
    cols=matrix([x[0]for x in L],'work')
    for i in range(8):
        z+=['read move'+str(i)+' = '+vec(hit(u[1+i//4],i%4)for u in L),
            'prove covers('+vec(cols)+f',move{i})']
    h=matrix([x[0]for x in S],'entry')
    r=next(i for i in range(9)if (i in S[0][3])!=(i in S[1][3]))
    z+=['read first = '+vec([0,1]),'read retained = '+vec(int(r in x[3])for x in S),
        'refute covers('+vec(h)+',first)','prove covers('+vec(h+['retained'])+',first)']
    all0=matrix(old,'original')
    z+=['read product = '+vec(phis),'read live = '+vec(reads),'read frozen = '+vec(stationary),
        'prove force(live,0,product,1)','prove force(live,1,product,0)',
        'refute covers('+vec(all0+['frozen'])+',product)',
        'prove covers(live,product)']
    out=p.finish('Relay')
    assert sum(out['live'])==10 and sum(out['frozen'])==0
    print(t,'controller 109, original calls 88, split states 20, undo 109, no signed controller input')
if __name__=='__main__':
    for k in D:trial(k)
