"""Attack: use only meanings that can be MADE (charge 1: q(way)=1, q(a+b)=q(a)+q(b)+B(a,b)).  Can things told together still block all m ways?"""
import itertools
pc=lambda a:bin(a).count('1'); B=lambda a,b:(pc(a)*pc(b)+pc(a&b))&1; q=lambda a:(pc(a)+pc(a)*(pc(a)-1)//2)&1
def blocked(a,m): return sum(1<<i for i in range(m) if B(1<<i,a))
def best(m,only):
    M={}
    for a in range(1,1<<m):
        if only and not q(a): continue
        b=blocked(a,m)
        if b: M.setdefault((b,q(a)),a)
    M=sorted(M.values(),key=lambda a:-pc(blocked(a,m))); full=(1<<m)-1; top=0
    memo=set()
    def rec(R,cov,cand):
        nonlocal top
        top=max(top,pc(cov))
        if top==m: return
        for k,a in enumerate(cand):
            c2=[b for b in cand[k+1:] if B(a,b)==0]; u=cov|blocked(a,m)
            r=u
            for b in c2: r|=blocked(b,m)
            if pc(r)>top: rec(R+[a],u,c2)
            if top==m: return
    rec([],0,M); return top
for m in (3,5,7,9,11):
    print('m %d (ways %d): most ways blocked at once by all meanings %d, by made meanings only %d'%(m,m-1,best(m,False),best(m,True)),flush=True)
