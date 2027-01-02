# brute force: the least number of things that must be held at once to make a given thing (drop and make again allowed). Independent of the Lean proof.
import itertools, sys
mean=lambda x:x if isinstance(x,int) else mean(x[0])^mean(x[1]); size=lambda x:1 if isinstance(x,int) else size(x[0])+size(x[1])
def subs(x,s=None):
    s=set() if s is None else s
    if x not in s:
        s.add(x)
        if not isinstance(x,int): subs(x[0],s); subs(x[1],s)
    return s
def can(x,k):                              # search over all hands of at most k sub-things of x
    S=list(subs(x)); seen={frozenset()}; todo=[frozenset()]
    while todo:
        H=todo.pop(); new=[]
        if x in H: return True
        for w in S:
            if w in H: continue
            if isinstance(w,int) or (w[0] in H and w[1] in H):
                full=H|{w}
                if len(H)<k: new.append(full)
                else: new+= [full-{d} for d in H]   # one held thing gives way to the new one
        for d in H: new.append(H-{d})
        for n in new:
            if len(n)<=k and n not in seen: seen.add(n); todo.append(n)
    return False
def need(x):
    k=1
    while not can(x,k): k+=1
    return k
N=6; by={1:[1,2]}
for n in range(2,N+1): by[n]=[(a,b) for i in range(1,n) for a in by[i] for b in by[n-i] if mean(a)!=mean(b)]
for n in by:
    c={}
    for x in by[n]:
        k=need(x); c.setdefault(k,[]).append(x)
    print('size',n,{k:len(v) for k,v in sorted(c.items())},'first that needs 3:',c.get(3,['-'])[0]); sys.stdout.flush()
# the trees of the proof
def comb(b,s,n):
    for _ in range(n): b=(b,s)
    return b
lf=lambda m,i: comb(1,2,6*i+2) if m==0 else comb(2,1,6*i+2) if m==1 else comb(1,2,6*i+5)
nx=lambda m:(m+1)%3
T=lambda h,m,i: lf(m,i) if h==0 else (T(h-1,nx(m),2*i),T(h-1,nx(nx(m)),2*i+1))
print('trees of the proof: height -> hands',[(h,need(T(h,0,0))) for h in (0,1)])
