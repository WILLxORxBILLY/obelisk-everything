# One round: every way in which each thing acts at most once. Two ways are one if they differ only by silent acts changing places. Each way counts once, with its sign.
# Is the sum a turn, U U* = a number? words with signs, exact: an element is a dict meaning -> whole number.
import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426'); sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep466')
import AskingSides as S, OneMotionScan as O
def mul(A,a,b):
    return O.mul(A,a,b)
def prod(A,p,q):
    r={}
    for x,k in p.items():
        for y,l in q.items(): z,s=mul(A,(x,1),(y,1)); r[z]=r.get(z,0)+k*l*s
    return {x:k for x,k in r.items() if k}
def star(A,p): return {x:k*mul(A,(x,1),(x,1))[1]*1 for x,k in p.items()}   # inverse of a word is the word times its square
def ways(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; U={}; count=0
    for m in range(1<<n):
        T=[i for i in range(n) if m>>i&1]; seen=set()
        for o in itertools.permutations(T):
            # normal form under silent swaps: the order of each two others
            key=frozenset((o[i],o[j]) for i in range(len(o)) for j in range(i+1,len(o)) if o[j] in adj[o[i]])
            if key in seen: continue
            seen.add(key); count+=1; w=(0,1)
            for v in o: w=mul(A,(1<<v,1),w)
            U[w[0]]=U.get(w[0],0)+w[1]
    return A,{x:k for x,k in U.items() if k},count
def silent_sets(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; U={}
    for m in range(1<<n):
        if all(not(A[i]&m) for i in range(n) if m>>i&1):
            w=(0,1)
            for i in range(n):
                if m>>i&1: w=mul(A,(1<<i,1),w)
            U[w[0]]=w[1]
    return U
def even_hole(adj):
    n=len(adj)
    for k in range(4,n+1,2):
        for c in itertools.combinations(range(n),k):
            if all(len(set(adj[v])&set(c))==2 for v in c):
                s={c[0]}; t=[c[0]]
                while t:
                    for u in adj[t.pop()]:
                        if u in c and u not in s: s.add(u); t.append(u)
                if len(s)==k: return True
    return False
if __name__=='__main__':
    L=[a for n in range(2,7) for a in S.linked(n)]; T=dict.fromkeys(['starts','even ring inside','all ways = silent sets','all ways is a turn','silent sets is a turn','turn when no even ring','turn with even ring (all ways)','turn with even ring (silent sets)'],0); bad=[]
    for a in L:
        A,U,c=ways(a); V=silent_sets(a); h=even_hole(a); tu=set(prod(A,U,star(A,U)))<={0}; tv=set(prod(A,V,star(A,V)))<={0}
        T['starts']+=1; T['even ring inside']+=h; T['all ways = silent sets']+=U==V; T['all ways is a turn']+=tu; T['silent sets is a turn']+=tv; T['turn when no even ring']+=(not h and tu and tv); T['turn with even ring (all ways)']+=h and tu; T['turn with even ring (silent sets)']+=h and tv
    print(T)
    for nm,a in (('row of 2',O.arm(1)),('row of 3',O.arm(2)),('star of 4',O.arm(1,1,1)),('ring of 3',O.ring(3)),('ring of 4',O.ring(4)),('ring of 5',O.ring(5)),('ring of 6',O.ring(6)),('E6',O.arm(1,2,2))):
        A,U,c=ways(a); P=prod(A,U,star(A,U)); print(nm,'ways',c,'; left after opposite ones are out',len(U),'; U U* =',P if len(P)<6 else '%d words'%len(P))
