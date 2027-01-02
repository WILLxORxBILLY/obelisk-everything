exec(open('cover.py').read().split("run(True)")[0].replace("return fam,m","return fam,m,states,image,orth"))
fam,m,states,image,orth=run(True)
from ortools.sat.python import cp_model
A=[F for F in fam]; ix={F:i for i,F in enumerate(A)}
cont={}
for i,F in enumerate(A):
    L=list(F)
    for r in range(1,len(L)+1):
        for G in itertools.combinations(L,r): cont.setdefault(frozenset(G),[]).append(i)
M=cp_model.CpModel();y=[M.NewBoolVar('') for _ in A]
for s in range(60): M.AddBoolOr([y[i] for i in cont[frozenset([s])]])
nc=0
for i,F in enumerate(A):
    if len(F)==1: continue
    for o in range(1,16):
        opts=[im for k in(0,1) if (im:=image(F,o,k)) is not None and im in fam]
        if any(im<=F for im in opts): continue
        c=set()
        for im in opts: c|=set(cont[im])
        if len(c)<3000: M.AddBoolOr([y[i].Not()]+[y[j] for j in c]);nc+=1
for F,i in ix.items(): M.AddHint(y[i],len(F)==1)
M.Minimize(sum(y));S=cp_model.CpSolver();S.parameters.max_time_in_seconds=35;S.parameters.num_workers=4
r=S.Solve(M);sol=[A[i] for i in range(len(A)) if S.Value(y[i])]
ok=set().union(*sol)==set(range(60)) and all(any((im:=image(F,o,k)) is not None and any(im<=G for G in sol) for k in(0,1)) for F in sol for o in range(1,16))
print(S.StatusName(r),'best',len(sol),'bound',S.BestObjectiveBound(),'closed',ok,'sizes',sorted(len(F) for F in sol),'clauses',nc)
