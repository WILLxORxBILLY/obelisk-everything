"""Original interpreter. Omitted silent calls change both fixed words on probes."""
from fixtures import *
from restore import extra,V
def check(t):
    p=Program(t);A=p.A;F=A[1:];old=[[],[]];clean=[[],[]];fixed=[[],[]]
    actual=[p.x,p.y];used=set();R=prepare(t)[2]
    for c in D[t]['cuts']:
        i=R.index(c['k']);e=c['owner'];v=actual[e]
        old[e].append(A[i][0]);u=p.call(A[i],v)
        for j,b in enumerate([i-1]if i else V[e]):
            if not i and e not in used:
                for l,a in extra[e]:
                    if l!=j:continue
                    g=F[a][0];fixed[e].append(g);p.err.append(p.cmp(g,v[0]))
                    p.same((p.op('turn',g,v[0]),v[1],v[2]),v)
            fixed[e].append(F[b][0]);clean[e].append(F[b][0]);v=p.call(F[b],v)
        if not i:used.add(e)
        p.same(u,v);actual[e]=v
    for e in (0,1):
        def runword(q,w):return reduce(lambda v,a:p.op('turn',a,v),w,q)
        defects=[]
        for q in names(8):
            x,y,z=[runword(q,w[e])for w in (old,fixed,clean)]
            for r in names(8):
                p.err.append(p.xor(p.cmp(r,x),p.cmp(r,y)))
                p.err.append(p.xor(p.cmp(r,z),p.cmp(r,q)))
                defects.append(p.xor(p.cmp(r,x),p.cmp(r,z)))
        p.z.append(f'read diff{e} = '+vec(defects))
        p.z.append(f'refute force(other(diff{e},diff{e}),0,diff{e},0)')
    out=p.finish('Silent')
    print('  differences on basis pairing grid',sum(out['diff0']),sum(out['diff1']))
if __name__=='__main__':
    for t in D:check(t)
