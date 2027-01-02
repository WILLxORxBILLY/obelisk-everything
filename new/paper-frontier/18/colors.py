from arena import *
from pysat.solvers import Solver
def color(U,d=4):
 m=len(U);s=Solver(name='cadical195')
 for i,a in enumerate(U):
    s.add_clause([d*i+j+1 for j in range(min(i+1,d))])
    for k,b in enumerate(U[:i]):
        if b in g[a]:
            for j in range(d):s.add_clause([-1-d*i-j,-1-d*k-j])
 assert s.solve()
 ax=set(s.get_model())
 return ''.join(str(next(j for j in range(d)if 1+d*i+j in ax))for i in range(m))
if __name__=='__main__':
 R={"global":color(triangles,5)}
 for i,(t,u) in enumerate(E):
    W=carried(t,u)
    R[i]=color(W,3 if i in J else 4)
 print(json.dumps(R))
