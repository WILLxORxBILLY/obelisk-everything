import itertools, random, numpy as np
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit/attack1.py').read().split("print('--- C4")[0])
def first_violation(items,w):      # smallest wholes breaking the right angle, |P|+|Q| <= 3 is enough (the condition is trilinear)
    for a,b in ((1,1),(2,1),(1,2)):
        for P in itertools.combinations_with_replacement(items,a):
            for Q in itertools.combinations_with_replacement(items,b):
                T=sum((w(i,j)*(i.M@j.M) for i in P for j in Q),np.zeros((2,2),int))
                if tr(sum(i.M for i in P),T)!=0 or tr(sum(j.M for j in Q),T)!=0: return [x.name for x in P],[x.name for x in Q]
    return None
nm={(1,0):'is',(0,1):"isn't",(1,1):'both',(0,0):'nothing'}
def mk(m,s,h,par=None): x=Item(m,s,h,1); x.name=('+' if s>0 else '-')+nm[m]+f'@{h}'; x.par=par; return x
def sgn(u,v): return int(np.sign(tr((u.M@v.M),word(*add(u.m,v.m),1).T)))
def run(start,law,rounds):          # project's process: each ordered pair performed at most once, each performance leaves a new item
    items=list(start); done={}; hist=[]
    for r in range(1,rounds+1):
        todo=[(i,j) for i in items for j in items if i is not j and (id(i),id(j)) not in done and law(i,j,items)]
        new=[mk(add(i.m,j.m),sgn(i,j),r,(i,j)) for i,j in todo]
        for i,j in todo: done[(id(i),id(j))]=r
        hist.append((len(items),len(todo))); old=list(items); items+=new
        if not todo: break
    return items,done,hist
pos=lambda i,j,S:B(i.m,j.m)
x,y=mk((1,0),1,0),mk((0,1),1,0)
print("=== the project's process from its minimal start {is, isn't}, law: every positive comparison, each pair once")
items,done,h=run([x,y],pos,3); print('  (items, new comparisons) per round:',h)
for r in (1,2,3):
    pres=[i for i in items if i.h<r]; wr=lambda i,j: int(done.get((id(i),id(j)))==r); wc=lambda i,j:int(done.get((id(i),id(j)),99)<=r)
    print(f'  round {r}: items present {len(pres)}; what this round performs obeys the lift: {first_violation(pres,wr) is None}, first break {first_violation(pres,wr)}; everything performed so far, on items present at its start, obeys: {first_violation(pres,wc) is None}')
print("=== the project's own two stop laws (NEW-RESULTS 14p), seen by the lift")
full=[mk(m,1,0) for m in ((1,0),(0,1),(1,1))]
pr=lambda i,j,S:B(i.m,j.m) and B(i.m,(1,0)) and B(j.m,(1,0)); hs=lambda i,j,S:B(i.m,j.m) and i.h==0 and j.h==0
for name,law in (('priority_stops (anchor is)',pr),('history_stops (start items only)',hs)):
    it,d,h=run(full,law,5); print(f'  {name}: rounds {h}; lift broken at',first_violation(it,lambda i,j:int(bool(law(i,j,it)))))
it,d,h=run([x,y],hs,5); print("  history_stops from the minimal start: rounds",h,'; lift broken at',first_violation(it,lambda i,j:int(bool(hs(i,j,it)))))
one=lambda i,j,S:i is x and j is y
print("  'is acts on isn't, never the reverse', on the two start items alone: lift broken at",first_violation([x,y],lambda i,j:int(one(i,j,0))),'; once its trace is an item:',first_violation(run([x,y],one,3)[0],lambda i,j:int(one(i,j,0))))
print('=== a law that reads how many items are present (present state only, treats all names and orders alike)')
few=lambda i,j,S:B(i.m,j.m) and len(S)<4
it,d,h=run([x,y],few,6); print('  "every positive comparison while fewer than 4 items are present": rounds',h)
ok=True
for S in ([x,y],it):
    ok&=first_violation(S,lambda i,j:int(bool(few(i,j,S)))) is None
    T=sum((int(bool(few(i,j,S)))*(i.M@j.M) for i in S for j in S),np.zeros((2,2),int)); ok&=not T.any()
print('  obeys the lift and keeps the total at every stage:',ok,'| a step happened:',h[0][1]>0,'| it stops:',h[-1][1]==0,'| positive pairs never performed:',sum(B(i.m,j.m) for i in it for j in it if i is not j)-len(d))
print('=== a law that reads which wholes meet: w depends on (P,Q)')
print('  "act only when the acting whole is a single item": lift for every P,Q holds:',all(first_violation(full,w) is None for w in (lambda i,j:B(i.m,j.m),lambda i,j:0)),'(within any one meeting the weight is constant)')
print('=== which wholes does the lift need?  one pair, 3 meanings x 2 signs x 2 histories, unknown w; positive pairs tied to one weight?')
IT=[mk(m,s,h) for m in ((1,0),(0,1),(1,1)) for s in (1,-1) for h in (0,1)]; N=12
def rows(meets):
    R=[]
    for P,Q in meets:
        for side in (P,Q):
            r=np.zeros(N*N,int); K=sum(IT[k].M for k in side)
            for i in P:
                for j in Q: r[i*N+j]+=tr(K,IT[i].M@IT[j].M)
            if r.any(): R.append(r)
    return np.array(R)
posi=[i*N+j for i in range(N) for j in range(N) if B(IT[i].m,IT[j].m)]
def free_pos(R): A=R[:,posi]; return len(posi)-np.linalg.matrix_rank(A.astype(float))
rnd=random.Random(3)
print('  free weights on the 96 positive pairs if the lift is asked of:')
print('   two items meeting one item:',free_pos(rows([((i,k),(j,)) for i in range(N) for k in range(i,N) for j in range(N)]+[((j,),(i,k)) for i in range(N) for k in range(i,N) for j in range(N)])))
print('   one item meeting one item only:',(lambda R:96 if len(R)==0 else free_pos(R))(rows([((i,),(j,)) for i in range(N) for j in range(N)])))
print('   everything present meeting itself only:',(lambda R:96 if len(R)==0 else free_pos(R))(rows([(tuple(range(N)),tuple(range(N)))])))
print('   every split of what is present into two parts (all 4094):',free_pos(rows([(tuple(i for i in range(N) if b>>i&1),tuple(i for i in range(N) if not b>>i&1)) for b in range(1,2**N-1)])))
print('=== C7 soft form: IF the XOR-trace of two other wholes is something, it is other to both makers')
M3=[(1,0),(0,1),(1,1)]; prs=list(itertools.product(M3,M3)); wh=[c for k in range(1,5) for c in itertools.combinations_with_replacement(M3,k)]
def xs(L):
    t=(0,0)
    for m in L: t=add(t,m)
    return t
def soft(w):
    for P in wh:
        for Q in wh:
            p,q=xs(P),xs(Q); t=(0,0)
            for u in P:
                for v in Q:
                    if w[(u,v)]: t=add(t,add(u,v))
            if t!=(0,0) and not (B(p,t) and B(q,t)): return False
    return True
ok=[t for t in itertools.product((0,1),repeat=9) if soft(dict(zip(prs,t)))]; print('  laws that pass:',len(ok),'; any of them performs a positive comparison:',any(any(v and a!=b for v,(a,b) in zip(t,prs)) for t in ok))
