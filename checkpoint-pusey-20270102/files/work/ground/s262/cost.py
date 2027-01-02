import numpy as np, itertools, collections
src=open('/home/user/obelisk-everything/framework-20261223/checks/LinkTurnsScan.py',encoding='utf8').read(); exec("import numpy as np, itertools, collections\n"+src[src.index("W=[(1,0)"):src.index("rng=np.random.default_rng(7)")])
def counted(st):
    """one beat of links; how many things are turned, and the parts of the ways along the links at their far ends"""
    m=far=0
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list); N=set()
            for z in st: b=(z[0],z[1]) if (z[c]-par)%2==0 else (z[0]-W[j][0],z[1]-W[j][1]); at[b].append(z)
            for b,g in at.items():
                t=sum(sg(z[2],j) for z in g)==0
                if t: m+=sum(sg(z[2],j)!=0 for z in g); far+=sum(sg(z[2],j) for z in g if (z[0],z[1])!=b)
                N|={(z[0],z[1],T[j][z[2]]) if t else z for z in g}
            st=N
    return st,m,far
for nm,s in (('two',{(0,0,0),(0,0,1)}),('three',{(0,0,0),(0,0,1),(0,1,1)}),('five',{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)}),('six at rest',{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)})):
    n=len(s); v2=sq(sum(W[z[2]][0] for z in s),sum(W[z[2]][1] for z in s))/n**2; m=f=0; t=s
    for b in range(120): t,a,e=counted(t); t=go(t); m+=a; f+=e
    print(nm,': speed %.3f, turned %.4f times for each thing and beat, 2(1-v^2) = %.4f; far parts %.4f, 1-v^2 = %.4f'%(v2**.5,m/120/n,2*(1-v2),f/120/n,1-v2))
