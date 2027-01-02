import sys,itertools; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426'); sys.dont_write_bytecode=True
import AskingSides as S
def setup(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; im=[0]*(1<<n)
    for x in range(1,1<<n): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    om=lambda a,b: bin(im[a]&b).count('1')&1
    made={1<<i for i in range(n)}; new=set(made)
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    return made,om
def orbits(made,om,keep):
    act=[y for y in made if all(not om(y,k) for k in keep)]; left=set(made); c=0
    while left:
        t=[left.pop()]; c+=1
        while t:
            x=t.pop()
            for y in act:
                if om(x,y) and x^y in left: left.discard(x^y); t.append(x^y)
    return c
T=lambda E,n:[[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
pair=T([(0,1)],2); e6=T([(0,1),(1,2),(2,3),(3,4),(2,5)],6); e8=T([(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(2,7)],8)
for name,a in (('one pair',pair),('E6',e6),('E8',e8)):
    made,om=setup(a); free=[orbits(made,om,[])-1,orbits(made,om,[1])-1]; best=None; M=sorted(made)
    def grow(l,c):
        global best
        if best is None or len(l)>len(best): best=l
        for i,x in enumerate(c): grow(l+[x],[y for y in c[i+1:] if not om(x,y)]) if len(l)+len(c)-i>len(best or []) else None
    if name!='E8': grow([],M)
    print(name,'readers',len(made),'; free weights with nothing kept',free[0],', one thing kept',free[1],', a greatest silent set kept (%s)'%(len(best) if best else '-'),orbits(made,om,best)-1 if best else '-')
tot=none=k=0
for n in range(2,7):
    for a in S.linked(n):
        made,om=setup(a); k+=1; none+=orbits(made,om,[])-1; tot+=min(orbits(made,om,[1<<i]) for i in range(n))-1
print('linked starts',k,'; free weights in all: nothing kept',none,'; one start thing kept, the least choice',tot)
# and for answers: acts done twice by things silent to what is held still carry every table into every other
made,om=setup(e6); ok=all(any(not any(om(y,h) for h in H) and om(y,x) for y in range(1,64)) for H in ([1],[1,4],[1,4,16]) for x in range(1,64) if x not in {0}|{__import__('functools').reduce(lambda p,q:p^q,c,0) for r in range(len(H)+1) for c in itertools.combinations(H,r)})
print('answers in E6 with 1, 2 and 3 things kept: every one that is no fact is still turned over:',ok)
def kinds(adj,keep):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; made,om=setup(adj)
    def im(x):
        r=0
        for i in range(n):
            if x>>i&1: r^=A[i]
        return r
    cl={}; [cl.setdefault(im(x),x) for x in made]; act=[y for y in made if all(not om(y,k) for k in keep)]; left=set(cl); c=0
    while left:
        t=[left.pop()]; c+=1
        while t:
            v=t.pop(); x=cl[v]
            for y in act:
                if om(x,y) and v^im(y) in left: left.discard(v^im(y)); t.append(v^im(y))
    return c
W={'least':min,'most':max,'first':lambda l:l[0],'sum':sum}; L=[a for n in range(2,7) for a in S.linked(n)]
def orbs(f,a): return [f(a,i)-1 for i in range(len(a))]
m=[orbs(lambda a,i:orbits(*setup(a),[1<<i]),a) for a in L]; k=[orbs(lambda a,i:kinds(a,[1<<i]),a) for a in L]
for nm,f in W.items(): print('kept one start thing,',nm,': meanings',sum(map(f,m)),'; kinds told by comparing',sum(map(f,k)))
