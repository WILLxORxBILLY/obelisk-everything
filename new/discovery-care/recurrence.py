"""Obtain and check the minimum rational linear recurrence for the maximum ambiguity."""
import sympy as sp
import json,sys
from pathlib import Path
def main(path,dest):
    model=json.loads(path.read_text());Q=model['quotient']
    start=model['colors'][str(model['half'][0])]
    n=len(Q)
    # Powers of adjacency without the idle loops. Use the equitable partition
    # for application. Check minimality independently from the output moments.
    F=[int(i==start) for i in range(n)];cols=[];moments=[]
    for _ in range(2*n+1):
        cols.append(F)
        moments.append(F[start])
        F=[sum(F[j] for j in row)-F[i] for i,row in enumerate(Q)]
    K=sp.Matrix(cols[:n+1]).T
    rel=K.nullspace()[0]
    d=max(i for i,v in enumerate(rel) if v)
    assert rel[d]==1 and all(v.is_Integer for v in rel)
    assert K*rel==sp.zeros(n,1)
    x=sp.Symbol('x')
    poly=sp.Poly(sum(v*x**i for i,v in enumerate(rel) if v),x)
    shift=sp.Poly(poly.as_expr().subs(x,x-1),x)
    c=list(map(int,reversed(shift.all_coeffs())))
    F=cols[0];initial=[]
    for _ in range(d):
        initial.append(F[start])
        F=[sum(F[j] for j in row) for row in Q]
    v=initial[:];checks={}
    for t in range(d,4097):
        v.append(-sum(a*b for a,b in zip(c[:-1],v[-d:])))
    for t,b in model['bits'].items():
        assert (v[int(t)]-1).bit_length()==b
    assert v[:len(model['before'])]==model['before']
    H=sp.Matrix(d,d,lambda i,j:v[i+j])
    # Exact integer determinant by fraction-free domain arithmetic.
    det=int(H.det(method='domain-ge'));assert det>0
    print('degree',d,'det digits',len(str(det)),poly.factor_list())
    dest.write_text(json.dumps(dict(order=d,coefficients=c,initial=initial,unshifted=list(map(int,rel[:d+1])),determinant=str(det)),indent=1)+'\n')
if __name__=='__main__':main(*map(Path,sys.argv[1:]))
