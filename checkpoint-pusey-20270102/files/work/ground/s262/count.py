import numpy as np, itertools, collections
src=open('/home/user/obelisk-everything/framework-20261223/checks/LinkTurnsScan.py',encoding='utf8').read(); exec("import numpy as np, itertools, collections\n"+src[src.index("W=[(1,0)"):src.index("rng=np.random.default_rng(7)")])
def dot(p,q): return p[0]*q[0]+p[1]*q[1]-(p[0]*q[1]+p[1]*q[0])/2       # unit lengths, 60 degrees
s={(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)}; V=lambda s:sum(dot((x,y),W[i]) for x,y,i in s)
print('V before',V(s)); u=dict((z,0) for z in s); acts=0
for j in (0,1,2):
    for par in (0,1):
        c=1 if j==2 else 0; at=collections.defaultdict(list)
        for z in u: k=(z[0],z[1]); b=k if (k[c]-par)%2==0 else (z[0]-W[j][0],z[1]-W[j][1]); at[b].append(z)
        N={}
        for b,g in at.items():
            t=sum(sg(z[2],j) for z in g)==0 and any(sg(z[2],j) for z in g)
            if t:
                far=sum(sg(z[2],j) for z in g if (z[0],z[1])!=b); acts+=1; print('row',j,'from',b,'things turned',sum(sg(z[2],j)!=0 for z in g),'part of the far end along it',far)
            for z in g: N[(z[0],z[1],T[j][z[2]]) if t else z]=u[z]+(t and sg(z[2],j)!=0)
        u=N
print('acts',acts,'; acts for each thing',sorted(u.values()),'; V after the acts',V(set(u)),'; after going',V(go(set(u))))
Js=[J(j) for j in range(3)]
def beat2(k,order,f):
    ix=lambda x,y,i:(x%2)*12+(y%2)*6+i; U=np.eye(24,dtype=complex)
    for j in order:
        w=np.exp(1j*(C[j]@k))
        for par in (f,1-f):
            M=np.eye(24,dtype=complex); c=1 if j==2 else 0
            for x in (0,1):
                for y in (0,1):
                    if ((x,y)[c]-par)%2: continue
                    p=[ix(x,y,i) for i in range(6)]; q=[ix(x+W[j][0],y+W[j][1],i) for i in range(6)]
                    M[np.ix_(p,p)]+=Js[j][:6,:6]; M[np.ix_(p,q)]+=Js[j][:6,6:]*w; M[np.ix_(q,p)]+=Js[j][6:,:6]/w; M[np.ix_(q,q)]+=Js[j][6:,6:]
            U=M@U
    G=np.zeros((24,24),complex)
    for x in (0,1):
        for y in (0,1):
            for i in range(6): G[ix(x,y,i),ix(x-W[i][0],y-W[i][1],i)]=np.exp(-1j*(C[i]@k))
    return G@U
for deg in (0,10,20,30,60,90):
    k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); U=sum(beat2(k,o,f) for o in itertools.permutations((0,1,2)) for f in (0,1))/12
    z=1j*np.log(np.linalg.eigvals(U)); z=z[np.argsort(abs(z))][:4]; print('  %3d:'%deg,' | '.join('speed %+.4f lowered %.4f'%(a.real/.02,-a.imag/.02**2) for a in sorted(z,key=lambda a:a.real)))
