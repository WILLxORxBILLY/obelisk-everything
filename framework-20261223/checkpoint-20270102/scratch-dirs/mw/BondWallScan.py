# BondWallScan.py. Agent-written, Dec 31, 2026 (Maldacena session), for the framework session's BondWays note (after step 266).
# The bound rho + 2 <= R of BondWays.reach_needed is reached by a wall, and can be run back.
# Two things on a ring of L places, ways +1 or -1. Bond: within rho links. A beat: if going would take the pair across the edge of the bond (in or out), both keep their places and reverse their ways; else both go.
# As act-then-go: the act puts the pair where it was one going back, with ways reversed (it moves each thing one link, within rho + 2), then all go.
def dist(a,b,L): d=(a-b)%L; return min(d,L-d)
ok=True
for L in (12,15,20,31):
    for rho in (0,1,2,3,4):
        if 2*rho+4>L: continue
        S=[(p,u,q,v) for p in range(L) for q in range(L) if p!=q for u in (1,-1) for v in (1,-1)]
        def beat(s):
            p,u,q,v=s
            if (dist((p+u)%L,(q+v)%L,L)<=rho)!=(dist(p,q,L)<=rho): return (p,-u,q,-v)
            return ((p+u)%L,u,(q+v)%L,v)
        img=[beat(s) for s in S]; inj=len(set(img))==len(S)
        kept=all((dist(s[0],s[2],L)<=rho)==(dist(t[0],t[2],L)<=rho) and s[1]+s[3]==t[1]+t[3] for s,t in zip(S,img))
        rev=all(beat((t[0],-t[1],t[2],-t[3]))==(s[0],-s[1],s[2],-s[3]) for s,t in zip(S,img))
        far=max((dist(s[0],s[2],L) for s,t in zip(S,img) if t!=((s[0]+s[1])%L,s[1],(s[2]+s[3])%L,s[3])),default=0)
        ok&=inj and kept and rev
        print(f"ring {L}, bond within {rho}: one-to-one {inj}, run back by reversing the ways {rev}, bond and sum of ways kept {kept}, acts at most {far} links apart")
print("all hold" if ok else "NOT all hold")
