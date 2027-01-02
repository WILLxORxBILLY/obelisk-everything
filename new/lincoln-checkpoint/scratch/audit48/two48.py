# Own code for AUDIT-two: the order of step 302 on one x and one y, by classes of one shape; and records by acts.
from fractions import Fraction as F
from itertools import product
# classes in the order of step 302: start; then, depth by depth, (younger class, older class) in lexicographic order. counts of the three kinds
C=[[1,1,0]]; first=[0]; N=[1,1,0]
def made(i,j):
    a,b=C[i],C[j]; m=[0,0,0]
    for p in range(3):
        for q in range(3):
            if p!=q: m[3-p-q]+=a[p]*b[q]*(1 if i==j else 2)
    return m
lo_=0
for r in range(1,7):
    hi=len(C); lev=[]; lo,up=F(1),F(0); big=F(0); gap=0.0; lb,ub=F(1),F(0)
    for i in range(lo_,hi):
        for j in range(i+1):
            m=made(i,j)
            if sum(m)==0: continue
            n=sum(N); rest=m[0]+m[1]
            V=(N[2]/n,(N[2]+m[2])/(n+m[2]),N[2]/(n+rest)); gap=max(gap,max(V)-min(V)); lb=min(lb,F(N[2],n)); ub=max(ub,F(N[2],n))
            for v in (F(N[2],n),F(N[2]+m[2],n+m[2]),F(N[2],n+rest),F(N[2]+m[2],n+sum(m))): lo=min(lo,v); up=max(up,v)
            big=max(big,F(sum(m),n)); lev.append(m); N=[a+b for a,b in zip(N,m)]
    lo_=hi; C+=lev
    print('round',r,'| levels',len(lev),'| things',sum(N) if sum(N)<10**9 else '%.3g'%sum(N),'| share of x + y between %.3f and %.3f'%(lo,up),'| at the end %.4f'%F(N[2],sum(N)),'| largest level beside all before it %.3g'%float(big),'| left free inside one level at most %.3f'%gap,'| at the bounds between levels %.3f to %.3f'%(lb,ub))
# things one by one, to check step 302's order against the two rules of round 46
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
def dep(a): return 0 if isinstance(a,str) else 1+max(dep(a[0]),dep(a[1]))
def cmp(a,b):                    # earlier, by the words of the rule: start things first; else younger makers, then older ones
    if isinstance(a,str) or isinstance(b,str): return (not isinstance(a,str))-(not isinstance(b,str))
    ya,oa=(a if cmp(*a)>=0 else a[::-1]); yb,ob=(b if cmp(*b)>=0 else b[::-1])
    return cmp(ya,yb) or cmp(oa,ob)
oth=lambda a,b:kind(a)!=kind(b) and kind(a)*kind(b)!=0
L=[['x','y']]
for _ in range(3): L.append(['x','y']+[(a,b) for a in L[-1] for b in L[-1] if oth(a,b)])
def ready(h): T=['x','y']+h; s=set(h); return [(a,b) for a in T for b in T if oth(a,b) and (a,b) not in s]
def step(h,e): d=dep(e); s=set(h); return all(a in s for a in L[max(d-1,0)] if not isinstance(a,str))
def own(h,e):
    s=set(h); u,v=e
    return all((u,w) in s for w in L[3] if dep(w)<dep(v) and oth(u,w)) and all((v,w) in s for w in L[3] if dep(w)<dep(u) and oth(v,w))
def queue(h,e,R): return not any(cmp(a,e)<0 for a in R)
h=[]; diff=None
while diff is None:
    R=ready(h); Q=[e for e in R if queue(h,e,R)]; B=[e for e in R if step(h,e) and own(h,e)]
    assert all(e in B for e in Q)
    if len(B)>len(Q): diff=(len(h),[e for e in B if e not in Q][0])
    else: h.append(Q[0])
print('on a run of the rule: after',diff[0],'acts in step and own step together allow an act that the rule does not:',diff[1],'| makers as deep as each other:',dep(diff[1][0])==dep(diff[1][1]))
# the order written from the words of step 302, against the shapes of Queue.lean / replay.py (names off, later maker first, compared left to right)
def sh(a):
    if isinstance(a,str): return ()
    p,q=sh(a[0]),sh(a[1]); return (p,q) if p>=q else (q,p)
T=L[3]; S={a:sh(a) for a in T}; n=0
for a in T:
    for b in T: assert (cmp(a,b)>0)-(cmp(a,b)<0)==(S[a]>S[b])-(S[a]<S[b]); n+=1
print('both orders agree on all',n,'pairs of things at most three deep')
