# two things on a ring of L places, ways +1 or -1. Bond: within rho links. Act: if going would take the pair across the edge of the bond (in or out), swap their ways. Then all go.
import itertools
def dist(a,b,L): d=(a-b)%L; return min(d,L-d)
for L in (12,15,20):
    for rho in (0,1,2,3):
        S=[(p,u,q,v) for p in range(L) for q in range(L) if p!=q for u in (1,-1) for v in (1,-1)]
        def beat(s):
            p,u,q,v=s; inb=dist(p,q,L)<=rho
            if (dist((p+u)%L,(q+v)%L,L)<=rho)!=inb: u,v=v,u
            return ((p+u)%L,u,(q+v)%L,v)
        img=[beat(s) for s in S]; inj=len(set(img))==len(S)
        kept=all((dist(s[0],s[2],L)<=rho)==(dist(t[0],t[2],L)<=rho) and s[1]+s[3]==t[1]+t[3] for s,t in zip(S,img))
        meet=sum(t[0]==t[2] for t in img)
        print(f"ring {L}, bond within {rho}: one-to-one {inj}, bond and sum of ways kept {kept}, two on one place {meet}")
