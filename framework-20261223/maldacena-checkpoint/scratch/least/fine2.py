from pysat.solvers import Cadical153
import itertools, sys, time
# step 204's demands; the rule for what c is to others (L) and for what others are to c (R) may be asked for all w ("all"), for u, v, c only ("own"), or not ("no")
def world(n,L="all",R="all",q=5,mk=()):
    nv=[0]
    def new(): nv[0]+=1; return nv[0]
    S=Cadical153(); add=S.add_clause; D=[[[new() for _ in range(q)] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n): add(D[i][j]); [add([-a,-b]) for a,b in itertools.combinations(D[i][j],2)]
    orb=lambda s,t:'00' if s==t==0 else '0a' if s==0 else 'a0' if t==0 else 'aa' if s==t else 'ab'
    outs=lambda s,t:{'o':0} if s==t==0 else {'o':0,'a':s or t} if (s==0 or t==0 or s==t) else {'o':0,'s':s,'t':t}
    for u in range(n):
        for v in range(n):
            Ms=[]
            for c in range(n):
                M=new(); Ms.append(M)
                for side,how in ((0,L),(1,R)):
                    if how=="no": continue
                    ws=range(n) if how=="all" else {u,v,c}
                    E=(lambda a,w:D[a][w]) if side==0 else (lambda a,w:D[w][a]); Q={}
                    for s,t in itertools.product(range(q),repeat=2):
                        o=orb(s,t); out=outs(s,t)
                        if o not in Q: Q[o]={k:new() for k in out}; add(list(Q[o].values()))
                        for k,z in out.items():
                            for w in ws: add([-M,-Q[o][k],-E(u,w)[s],-E(v,w)[t],E(c,w)[z]])
                add([-M,-D[c][u][0],-D[c][v][0]])
                if "u" in mk:   # what u is to c is silent, or what u is to v
                    for z in range(1,q): add([-M,-D[u][c][z],D[u][v][z]])
                if "v" in mk:
                    for z in range(1,q): add([-M,-D[v][c][z],D[v][u][z]])
                for x in (u,v):
                    for a,b in itertools.product(range(q),repeat=2): add([-M,-D[c][u][a],-D[x][u][a],-D[c][v][b],-D[x][v][b]])
            add([D[u][v][0]]+Ms)
    bad=[]
    for i in range(n): b=new(); add([-b,-D[i][i][0]]); bad.append(b)
    for i in range(n):
        for j in range(n):
            for a in range(q): b=new(); add([-b,D[i][j][a]]); add([-b,-D[j][i][a]]); bad.append(b)
    for u,v,w in itertools.product(range(n),repeat=3):
        for a,c in itertools.permutations(range(1,q),2): b=new(); add([-b,D[u][w][a]]); add([-b,D[v][w][c]]); bad.append(b)
    if n>1:  # things 0 and 1 are other and nothing there is their sum
        z=new(); bad.append(z); add([-z,-D[0][1][0]])
        for c in range(n):
            es=[]
            for w in range(n):
                e=new(); es.append(e)
                for s,t in itertools.product(range(q),repeat=2): add([-e,-D[0][w][s],-D[1][w][t],-D[c][w][(s or t) if (s==0 or t==0) else 0]])
            add([-z]+es)
    add(bad); r=S.solve(); m=set(S.get_model()) if r else None; S.delete()
    return [[next(z for z in range(q) if D[i][j][z] in m) for j in range(n)] for i in range(n)] if r else None

import sys
for q in (5,4):
    for mk in (("u","v"),("u",),("v",)):
        t0=time.time(); res=""
        for n in range(1,8):
            m=world(n,"all","no",q,mk)
            if m: res=f"FAILS with {n}: {m}"; break
            res=f"nothing found up to {n} things"
            if time.time()-t0>12: break
        print(q-1,"ways; left rule for all, and only the maker(s)",mk,"held to it:",res,round(time.time()-t0,1),flush=True)
