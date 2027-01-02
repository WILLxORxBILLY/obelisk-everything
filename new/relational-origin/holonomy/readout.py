"""Compare the true five-factor product with the actual earlier contact.
Every comparison, reduction, signed equality and counterexample is native."""
from pentagon import *
def test(t):
    p=Program(t);A=rot(p.A,K)
    G=A[1:]+[A[0],p.x,p.y]
    for a in [7]+[j-1 for j in OPEN]:G[6]=p.call(G[a],G[6])
    sig=[];blind=[];expected=[];last=[];calls=[]
    panel=[[]for _ in P];H=[[]for _ in range(36)];steps=[]
    for i,u in enumerate(views[t]['work']):
        a,b=u['src'],u['dst']
        if i in twins[t]:
            w=cycle(u['h']);g=[G[j] for j in w];steps.append(i)
            sig.append(p.bit(reduce(p.cat,[q[1]for q in g])))
            expected.append(int(u['part'] in (1,5)))
            for j in P:panel[j].append(p.cmp(G[j][0],prev[0]))
            for j,(r,s) in enumerate(combinations(P,2)):H[j].append(p.cmp(G[r][0],G[s][0]))
            v=g[0]
            for q in g[1:4]:v=p.call(q,v)
            p.same(v,g[4],not expected[-1])
            for q in g[3:0:-1]:v=p.call(q,v,True)
            p.same(v,g[0])
            # An alternative hidden lift changes the requested sign even
            # with identical last contact. Multiply X by a charged square.
            neg=p.cat(g[0][1],p.cat(g[1][1],g[1][1]))
            blind.append(p.bit(reduce(p.cat,[neg]+[q[1]for q in g[1:]])))
        prev=G[a];G[b]=p.call(prev,G[b])
    z=p.z
    z+=['read phase = '+vec(sig),'read required = '+vec(expected),
        'read inverted = '+vec(blind),'read defect = other(phase,inverted)',
        'prove force(phase,0,required,0)','prove force(phase,1,required,1)',
        'prove force(other(defect,defect),0,defect,1)']
    for j,h in enumerate(H):z.append('read g'+str(j)+' = '+vec(h))
    bank=['g'+str(j)for j in range(36)]
    z.append('refute covers('+vec(bank)+',phase)')
    for j,row in enumerate(panel):
        z.append(f'read arm{j} = '+vec(row))
        z.append(('prove' if j in (3,6)else'refute')+' covers('+vec(bank+[f'arm{j}'])+',phase)')
    for j in (3,6):
        for u in (0,1):z.append(f'prove force(arm{j},{u},phase,{u})')
    # Same target time and source, right vs inverse.
    a,b=G[0],G[1]
    f=p.call(a,b)
    p.same(b,p.call(a,f),True);p.same(b,p.call(a,f,True))
    out=p.finish('Pentagon')
    assert out['phase']==out['arm3']==out['arm6']==expected
    print(t,'pentagon signs',''.join(map(str,expected)),'universal contact readers 3 and 6 only')
if __name__=='__main__':
    for k in D:test(k)
