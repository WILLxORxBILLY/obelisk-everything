# my own check of the checker's counterexample: each comparison has its own number, larger than its makers' numbers; number n is done at beat n.
# whether and when depend on the two only; one at a time; is anything left out? and does company change anything?
def num(t):  # x=0, y=1, z=2 start items; [u,v]: a code of the two
    if isinstance(t,int): return t
    a,b=num(t[0]),num(t[1]); return 3+(a+b)*(a+b+1)//2+b
def run(start,mean,N):
    m=dict(zip(start,mean)); at={num(t):t for t in start}; made=[]
    from math import isqrt
    for n in range(3,N):
        k=n-3; s=(isqrt(8*k+1)-1)//2; b=k-s*(s+1)//2; a=s-b
        u,v=at.get(a),at.get(b)
        if u is not None and v is not None and m[u]!=m[v] : t=(u,v); m[t]=m[u]^m[v]; at[n]=t; made.append((n,t))
    return made
A=run([0,1],[1,2],400000); B=run([0,1,2],[1,2,1],400000)
def dep(t): return 0 if isinstance(t,int) else 1+max(dep(t[0]),dep(t[1]))
def only(t): return t<2 if isinstance(t,int) else only(t[0]) and only(t[1])
print('one act per beat, beats differ:',len({n for n,_ in A})==len(A),'| made of depth<=2:',sum(dep(t)<=2 for _,t in A)+2,'of 12 | of depth<=3:',sum(dep(t)<=3 for _,t in A)+2,'of 92')
print('with a third start item beside, the things of x and y come at the same beats:',A==[(n,t) for n,t in B if only(t)])
