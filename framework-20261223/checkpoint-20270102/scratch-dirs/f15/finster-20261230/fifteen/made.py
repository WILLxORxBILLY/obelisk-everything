"""Attack: use fewer meanings.  Can things told together still block all m things?
all      every sum
charge 1 all that a start with a branch can make (q(thing)=1, q(a+b)=q(a)+q(b)+B(a,b))
links    all that these m things make by themselves: a thing, or an act on two  (Ellis's point, Jan 2)
outside  every sum, and things from outside may be held with it: 1+o1 and 2+o2, o1 and o2 other to each other  (Ellis's point, Jan 2)"""
import itertools
pc=lambda a:bin(a).count('1'); B=lambda a,b:(pc(a)*pc(b)+pc(a&b))&1; q=lambda a:(pc(a)+pc(a)*(pc(a)-1)//2)&1
def blocked(a,m): return sum(1<<i for i in range(m) if B(1<<i,a))
def best(m,only):
    M={}
    for a in range(1,1<<m):
        if only==1 and not q(a) or only==2 and pc(a)>2: continue
        b=blocked(a,m)
        if b: M.setdefault((b,q(a),pc(a)%2),a)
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
def outside(m):   # by the table of comparisons alone: things 0..m-1 each two other, o1 = m and o2 = m+1 other to each other and silent to the rest
    C=[[int(i!=j and ((i<m and j<m) or (i>=m and j>=m))) for j in range(m+2)] for i in range(m+2)]; b=lambda a,c:sum(C[i][j] for i in a for j in c)&1; R=[(0,m),(1,m+1)]; assert b(*R)==0
    return sum(any(b((i,),x) for x in R) for i in range(m))
for m in (3,5,7,9,11): print('m %d (ways %d): most blocked at once: all sums %d, charge 1 %d, links %d, with outside %d'%(m,m-1,best(m,0),best(m,1),best(m,2),outside(m)),flush=True)
