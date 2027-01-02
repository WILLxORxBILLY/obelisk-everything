# can one look at a crowd tell the order of the rows (step 262)? and two looks?
import numpy as np, itertools, collections
src=open('/home/user/obelisk-everything/framework-20261223/checks/StillScan.py',encoding='utf8').read(); exec("import numpy as np, itertools, collections\n"+src[src.index("W=[(1,0)"):src.index("def groups")]); exec(src[src.index("ORD=list("):src.index("\n",src.index("ORD=list("))])
s0={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
L=6; rng=np.random.default_rng(274)
def ring(st,o):
    for j in o:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st: g=(x,y) if (x,y)[c]%2==par else ((x-W[j][0])%L,(y-W[j][1])%L); at[g].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return {((x+W[i][0])%L,(y+W[i][1])%L,i) for x,y,i in st}
rot=lambda s:{(x-y,x,(i+1)%6) for x,y,i in s}; mir=lambda s:{(y,x,(2-i)%6) for x,y,i in s}
forms=[]
for m in (0,1):
    z=mir(s0) if m else s0
    for r in range(6): forms.append(z); z=rot(z)
placed=[[frozenset(((x+a)%L,(y+b)%L,i) for x,y,i in f) for a in range(L) for b in range(L)] for f in forms]
def seen(st): return [sum(p<=st for p in P) for P in placed]
N=3000; seats=[(x,y,i) for x in range(L) for y in range(L) for i in range(6)]
for o in (None,ORD[0],ORD[1]):
    one=np.zeros(12); two=np.zeros(12)
    for run in range(N):
        st={z for z in seats if rng.random()<.5}
        for t in range(12):
            if o: st=ring(st,o)
        a=[[p<=st for p in P] for P in placed]; one+=[sum(q) for q in a]
        nx=ring(st,o) if o else st
        two+=[sum(x and p<=nx for x,p in zip(q,P)) for q,P in zip(a,placed)]
    print('order',o,'| forms seen in one look, for each crowd:',np.round(one/N,2),'| still there at the next beat:',np.round(two/N,2))
print('by chance: each form',round(36/64,3))
