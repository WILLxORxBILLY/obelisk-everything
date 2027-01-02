import itertools,sys
exec(open('cover.py').read().split("run(True)")[0].replace("return fam,m","return fam,m,states,image,orth"))
fam,m,states,image,orth=run(True)
# 1. one cell: which one-cell sets F have F x F able to share a hidden state on two independent cells?
one=[(p,x) for p in('X','Y','Z') for x in(0,1)]
code={'X':1,'Z':4,'Y':5}
def prod(a,b):
    (p,x),(q,y)=a,b; v=code[p]; w=code[q]<<1
    return next(i for i,d in enumerate(states) if d.get(v)==x and d.get(w)==y)
good=[]
for r in range(1,7):
    for F in itertools.combinations(one,r):
        if frozenset(prod(a,b) for a in F for b in F) in fam: good.append(F)
print('one-cell sets that survive two independent copies:',[''.join(('+-'[x]+p) for p,x in F) for F in good])
# 2. smallest closed cover (Obelisk cover law), upper bound by CP-SAT over the sets of size m and their needed images
from ortools.sat.python import cp_model
top=[F for F in fam if not any((F|{j}) in fam for j in range(60) if j not in F)]
print('maximal shared sets:',len(top),'sizes',sorted({len(F) for F in top}))
sup={}
def supers(G):
    if G not in sup: sup[G]=[i for i,F in enumerate(top) if G<=F]
    return sup[G]
M=cp_model.CpModel();y=[M.NewBoolVar('') for _ in top]
for s in range(60): M.AddBoolOr([y[i] for i,F in enumerate(top) if s in F])
for i,F in enumerate(top):
    for o in range(1,16):
        c=set()
        for k in(0,1):
            im=image(F,o,k)
            if im is not None and im in fam: c|=set(supers(im))
        M.AddBoolOr([y[i].Not()]+[y[j] for j in c])
M.Minimize(sum(y));S=cp_model.CpSolver();S.parameters.max_time_in_seconds=75;S.parameters.num_workers=8
r=S.Solve(M);print('closed cover:',S.StatusName(r),'best',S.ObjectiveValue(),'solver bound (maximal sets only)',S.BestObjectiveBound())
sol=[top[i] for i in range(len(top)) if S.Value(y[i])];print('sizes used',sorted(len(F) for F in sol))
# verify the cover independently
ok=set().union(*sol)==set(range(60)) and all(any((im:=image(F,o,k)) is not None and any(im<=G for G in sol) for k in(0,1)) for F in sol for o in range(1,16));print('verified',ok)
