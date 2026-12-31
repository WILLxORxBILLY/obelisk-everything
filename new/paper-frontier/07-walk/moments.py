"""Independent moment inversion. P_m=0 on the path, P_i(A)e_0=e_i."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import F,plan,cells,comb,solve
from functools import cache

def moment_decode(m,y):
    # Store moments of 2H, symmetric. Polynomial coefficients in ascending order.
    p=[[1],[0,1]]
    for j in range(2,m+1):
        p.append([v-w for v,w in zip([0]+p[-1],p[-2]+[0,0])])
    @cache
    def reduce(a):
        if a<m:return {a:1}
        s={}
        for j,h in enumerate(p[m][:-1]):
            if h:
                for u,v in reduce(a-m+j).items():s[u]=s.get(u,0)-h*v
        return s
    mu={}
    def form(i,t):
        out={}
        for x,h in enumerate(p[i]):
            for z,k in enumerate(p[i]):
                if h*k==0:continue
                for l in range(t+1):
                    w=h*k*comb(t,l)
                    for a,u in reduce(x+l).items():
                        for b,v in reduce(z+t-l).items():
                            j=min(a,b),max(a,b)
                            out[j]=out.get(j,0)+u*v*w
        return {j:h for j,h in out.items() if h}
    taps=dict(zip(plan(m),y,strict=True))
    for D in range(2*m-1):
        if D%2==0:
            a=D//2
            w=form(a,0)
            assert w.pop((a,a))==1
            mu[a,a]=-sum(h*mu[j] for j,h in w.items())
        J=[j for j in cells(m)if sum(j)==D]
        M=[];Y=[]
        for (t,i),v in taps.items():
            if t+2*i!=D:continue
            w=form(i,t)
            row=[w.pop((a,b),0) for a,b in J]
            assert row==[2*comb(t,a-i) if a>=i else 0 for a,b in J]
            M.append(row)
            Y.append(2*4**t*F(v)-sum(h*mu[j]for j,h in w.items()))
        assert len(M)==len(J)
        mu.update(zip(J,solve(M,Y),strict=True))
    return [sum(h*k*mu[min(a,b),max(a,b)]for a,h in enumerate(p[i])
                for b,k in enumerate(p[j]))for i,j in cells(m)]
