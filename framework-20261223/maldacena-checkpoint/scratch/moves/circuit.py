"""Full model in cells, exact signed-word arithmetic. 36 cells.
vertex i: z-copies zl_i (of r_{i-1}), zr_i (of r_i), zs_i (of s_i); ring ends L_i(2 cells, edge i-1), R_i (2 cells, edge i); spoke end K_i (2 cells)."""
import itertools,sys
names=[];idx={}
for i in range(4):
    for t in("zl","zr","zs","L0","L1","R0","R1","K0","K1"): idx[(t,i)]=len(names); names.append((t,i))
n=len(names); vert=[v for _,v in names]
pc=lambda x:bin(x).count("1")
# operator i^k X^x Z^z
def mul(a,b): return ((a[0]+b[0]+2*pc(a[2]&b[1]))%4,a[1]^b[1],a[2]^b[2])
def oth(a,b): return (pc(a[1]&b[2])+pc(a[2]&b[1]))&1
def herm(x,z): return (pc(x&z)%4,x,z)          # Hermitian word i^{x.z} X^x Z^z
def turn(P,v): return mul((1,0,0),mul(P,v)) if oth(P,v) else v    # U v U^dag, U=(1+iP)/sqrt2
def flip(P,v): return ((v[0]+2)%4,v[1],v[2]) if oth(P,v) else v   # conjugation by the word P
bit=lambda t,i:1<<idx[(t,i%4)]
N=(1,4,2,8); S02=[("K0",0),("K1",0),("K0",2),("K1",2)]; S13=[("K0",1),("K1",1),("K0",3),("K1",3)]
def hubwords(which):
    out=[]
    if which=="a":
        for j,(t,v) in enumerate(S02):
            z=bit(t,v+2)
            for k in range(4):
                if N[j]>>k&1: z|=bit(*S13[k])
            out.append((bit(t,v),z|bit("zs",0)))              # sign read from the copy of p at vertex 0
    else:
        for k,(t,v) in enumerate(S13):
            z=bit(t,v+2)
            for j in range(4):
                if N[j]>>k&1: z|=bit(*S02[j])
            out.append((bit(t,v),z|bit("zs",1)))              # sign read from the copy of q at vertex 1
    return [herm(x,z) for x,z in out]
def ringwords(e):                                            # edge e joins vertex e (R end) and e+1 (L end); one turn per bit of area
    return [herm(bit("R%d"%s,e)|bit("L%d"%s,e+1),bit("R%d"%s,e)|bit("zr",e)) for s in(0,1)]
def ringflip(e): return bit("zr",e)|bit("zl",e+1)
def move(l):
    """circuit adding the loop with ring part l (even). list of ('T',word) turns then ('F',word) flips"""
    ops=[];fx=0
    for e in range(4):
        if l[e]: ops+=[("T",w) for w in ringwords(e)]; fx^=ringflip(e)
    dp=l[3]^l[0]; dq=l[0]^l[1]
    if dp: ops+=[("T",w) for w in hubwords("a")]; fx^=bit("zs",0)|bit("zs",2)
    if dq: ops+=[("T",w) for w in hubwords("b")]; fx^=bit("zs",1)|bit("zs",3)
    return ops+[("F",herm(fx,0))]
def app(op,g): return turn(op[1],g) if op[0]=="T" else flip(op[1],g)
def state(r):
    """signed generators of loop state r. empties sharp 0; lines and joints made from |0> by the same words, sign +"""
    p=r[3]^r[0]; q=r[0]^r[1]; assert p==(r[1]^r[2]) and q==(r[2]^r[3])
    g=[]
    for i in range(4):
        for t,b in(("zl",r[i-1]),("zr",r[i]),("zs",(p,q)[i%2])): g.append((2*b,0,bit(t,i)))
        for t in("L0","L1","R0","R1","K0","K1"): g.append((0,0,bit(t,i)))
    drop=lambda w:(pc(w[1]&w[2]&~zmask)%4,w[1],w[2]&~zmask)
    for e in range(4):
        if r[e]: g=[turn(drop(w),v) for v in g for w in [ringwords(e)[0]]]; g=[turn(drop(ringwords(e)[1]),v) for v in g]
    for on,wh in((p,"a"),(q,"b")):
        if on:
            for w in hubwords(wh): g=[turn(drop(w),v) for v in g]
    return g
zmask=sum(bit(t,i) for t in("zl","zr","zs") for i in range(4))
def canon(g):
    """signed group in reduced form: comparable across generator choices"""
    g=[(k,x,z) for k,x,z in g]; piv=[];rows=g[:]; key=lambda v:v[1]|(v[2]<<n); out=[]
    for b in range(2*n):
        c=[i for i,v in enumerate(rows) if key(v)>>b&1]
        if not c: continue
        pv=rows.pop(c[0]); rows=[mul(pv,v) if key(v)>>b&1 else v for v in rows]; out=[mul(pv,v) if key(v)>>b&1 else v for v in out]; out.append(pv)
    assert all(key(v)==0 and v[0]==0 for v in rows); return sorted(out,key=key)
def rk(rows):
    b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v:b.append(v)
    return len(b)
def S(g,A):
    comp=sum(1<<c for c in range(n) if vert[c] not in A); nA=sum(1 for c in range(n) if vert[c] in A)
    return nA-(n-rk([(v[1]&comp)|((v[2]&comp)<<n) for v in g]))
cuts=[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]
even=[r for r in itertools.product((0,1),repeat=4) if sum(r)%2==0]
def least(r,A):
    s=[r[i-1]^r[i] for i in range(4)]; a=sum(s[i] for i in A); ring=sum(r[i] for i in range(4) if (i in A)!=((i+1)%4 in A)); return ring+min(a,sum(s)-a)
if __name__=="__main__":
    ST={r:state(r) for r in even}; C={r:canon(ST[r]) for r in even}
    print("cells",n,"; area rule S = 2*least lines for the 8 states with the new joints, all 7 cuts:",all(S(ST[r],A)==2*least(r,A) for r in even for A in cuts))
    allw=[w for wh in"ab" for w in hubwords(wh)]+[w for e in range(4) for w in ringwords(e)]
    print("all",len(allw),"turn words mutually silent:",all(not oth(a,b) for a in allw for b in allw))
    ok=0;worst=0;viol=0;tot=0
    for l in even:
        if not any(l): continue
        ops=move(l); nt=sum(o[0]=="T" for o in ops); need=0
        for r in even:
            g=ST[r]; prev=[S(g,A) for A in cuts]; 
            for o in ops:
                g=[app(o,v) for v in g]; now=[S(g,A) for A in cuts]
                su={vert[c] for c in range(n) if (o[1][1]|o[1][2])>>c&1}
                for A,a,b in zip(cuts,prev,now):
                    st=bool(su&set(A)) and bool(su-set(A)); tot+=1
                    if abs(a-b)>(1 if st and o[0]=="T" else 0): viol+=1
                prev=now
            t=tuple(x^y for x,y in zip(r,l)); good=canon(g)==C[t]; ok+=good
            need=max(need,max(abs(2*least(r,A)-2*least(t,A)) for A in cuts))
        print("  loop",l,"turns used",nt,"; least possible (speed limit)",need)
    print("moves x states landing exactly on the right signed state:",ok,"of",7*8,"; speed-limit violations",viol,"of",tot)
