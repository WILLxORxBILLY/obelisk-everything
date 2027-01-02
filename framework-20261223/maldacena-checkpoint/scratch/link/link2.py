from base import *
P=lambda o:[(a,p) for a in o for p in (0,1)]
plans={"order turns round: ABC, BCA, CAB":[P((0,1,2)),P((1,2,0)),P((2,0,1))],"all six orders in turn":[P(o) for o in ((0,1,2),(2,1,0),(1,2,0),(0,2,1),(2,0,1),(1,0,2))]}
def run(pl,k,deg):
    q=k*np.array([cos(deg*pi/180),sin(deg*pi/180)]); M=np.eye(24,dtype=complex)
    for p in pl: M=U(q,p)@M
    s=slow(M,q,len(pl)); return [x for x in s if x[0]>.3][0],sorted([x for x in s if x[0]<=.3],key=lambda x:x[1])[0]
for nm,pl in plans.items():
    print(nm)
    for k in (.02,.2,.4,.8):
        r=[run(pl,k,d) for d in (0,15,30,45,60,75,90,120,150)]
        so=[a[1] for a,_ in r]; st=[b[1] for _,b in r]; v=[a[0] for a,_ in r]
        print(f"  k={k} (wave {2*pi/k:.0f} links): speed {min(v):.4f}..{max(v):.4f}; sound {min(so):.4f}..{max(so):.4f}; stream {min(st):.4f}..{max(st):.4f}  at 0,30,60,90: {[round(st[j],4) for j in (0,2,4,6)]}")
# what never dies: modes of size 1 over all waves of an L x L ring net
for L in (6,8):
    n=0; w=[]
    for a in range(L//2):
        for b in range(L//2):
            # reciprocal: q.e1=2 pi a/L, q.e2=2 pi b/L ; the 2x2 cell folds the rest
            e1=C[0]; e2=C[1]; q=np.linalg.solve(np.array([e1,e2]),2*pi*np.array([a,b])/L); M=np.eye(24,dtype=complex)
            for p in plans["order turns round: ABC, BCA, CAB"]: M=U(q,p)@M
            ev=np.linalg.eigvals(M); c=int((abs(ev)>1-1e-9).sum()); n+=c
            if c: w.append(((a,b),c))
    print(f"ring net {L} x {L}: sums that never die {n}, at waves",w)
