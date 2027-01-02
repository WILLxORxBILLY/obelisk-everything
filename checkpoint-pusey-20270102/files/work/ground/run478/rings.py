import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
import AllWaysScan as Q, AskingSides as S, OneMotionScan as O
def silent_all(A,x): return all(bin(A[i]&x).count('1')%2==0 for i in range(len(A)))
def rings(adj):
    n=len(adj); R=[]
    for k in range(4,n+1,2):
        for c in itertools.combinations(range(n),k):
            if all(len(set(adj[v])&set(c))==2 for v in c):
                s={c[0]}; t=[c[0]]
                while t:
                    for u in adj[t.pop()]:
                        if u in c and u not in s: s.add(u); t.append(u)
                if len(s)==k: R.append(sum(1<<v for v in c))
    return R
if __name__=="__main__":
  pass
L=[] if __name__!="__main__" else [a for n in range(2,7) for a in S.linked(n)]; rep={}
for a in L:
    R=rings(a)
    if not R: continue
    A=Q.bits(a); I=Q.quiet(a); P=Q.prod(A,I,Q.undo(A,I)); _,U,c=Q.ways(a); PU=Q.prod(A,U,Q.undo(A,U))
    allR=all(silent_all(A,x) for x in R); cen=all(silent_all(A,x) for x in P); cenU=all(silent_all(A,x) for x in PU)
    key=('every ring word silent to all' if allR else 'some ring word not','silent sets: what is left is silent to all',cen,'all ways',cenU); rep[key]=rep.get(key,0)+1
    if len(a)<=5 or (allR and len(a)==6): print(a if len(a)<6 else len(a),'rings',R,'silent to all',[silent_all(A,x) for x in R],'I I* =',P if len(P)<7 else len(P),'| all ways:',PU if len(PU)<6 else len(PU))
for k,v in rep.items(): print(v,k)
