"""Exact rational, normalized pools on the 8 x 8 joint table. No spectral routines."""
from pathlib import Path
from math import isqrt
from fractions import Fraction as Q
import runpy,json
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name('audit.py'))).items()if not k.startswith('_')})
def down(x,D):return Q(isqrt((x*D*D).__floor__()),D)
def complete(n):
    # x*= (1-sqrt(5/21))/112
    L=10**n
    x=(1-down(Q(5,21),L))/112
    assert 0<1-112*x and (1-112*x)**2<Q(5,21)
    diag=[(p-x)/13,x/3,x/39,q-x]
    a,b,c,d=diag
    ac=down(a*c,L**3*100000)
    ac=min(ac,Q(1,273)-Q(1,10**10));bd=Q(1,21)-13*ac
    ad=down(a*d,L**3*100000)
    assert ac*ac<a*c and 0<bd and bd*bd<b*d and ad*ad<a*d
    M=[[Q(0)]*4 for i in range(4)]
    for i,r in enumerate(diag):M[i][i]=r
    for i,j,h in [(0,2,ac),(1,3,bd),(0,3,ad),(0,1,ad*bd/d),(2,3,ac*ad/a),(1,2,bd*ad*ac/(d*a))]:
        M[i][j]=M[j][i]=h
    # LDL validates that clearing denominators and splitting pivots into squares gives genuine integer pools.
    T=M
    for i in range(4):
        assert T[i][i]>0
        T=add(T,scale(-1/T[i][i],outer(T[i],T[i])))
    assert T==scale(0,eye(4))
    return x,M
def three(a,b,c):return kron(kron(a,b),c)
axes=[three(X,I,I),three(Z,I,I),three(J,I,J),three(J,J,X),three(J,J,Z)]
U=add(add(axes[0],axes[2]),axes[3])
P=eye(4);V=add(scale(3,P),scale(2,kron(J,I)))
D=[r[4:] for r in U[:4]]
assert mul(D,tp(D))==scale(3,P) and mul(V,tp(V))==scale(13,P)
def block(i,A):
    L=[[0]*8 for k in range(8)]
    for m,n in product(range(4),repeat=2):L[m+4*(i//2)][n+4*(i%2)]=Q(A[m][n],2)
    return L
blocks=[block(i,A)for i,A in enumerate((V,D,mul(tp(D),V),P))]
F=add(blocks[0],blocks[3])
p=Q(13,14);q=1-p
assert pair(F,F)==14
old=scale(Q(1,14),mul(F,tp(F)));ref=scale(Q(1,14),mul(tp(F),F))
assert [pair(old,Y)for Y in axes]==[0,Q(6,7),0,0,0]
def test(n):
    x,M=complete(n);g=[];ff=[]
    for sig in [1,-1]:
        L,H=scale(0,eye(8)),scale(0,eye(8))
        vec=[scale(s,T)for T,s in zip(blocks,[1,sig,sig,1])]
        for i,j in product(range(4),repeat=2):
            L=add(L,scale(M[i][j],mul(vec[i],tp(vec[j]))))
            H=add(H,scale(M[i][j],mul(tp(vec[i]),vec[j])))
        assert L==add(old,scale(Q(sig,84),U))
        assert [pair(L,Y)for Y in axes]==[Q(2*sig,21),Q(6,7),Q(2*sig,21),Q(2*sig,21),0]
        g.append(H)
        ff.append(quad(M,[pair(T,F)for T in vec])/14)
    assert scale(Q(1,2),add(*g))==ref
    assert ff[0]==ff[1]==p*p+q*q-x+Q(13,7)*M[0][3]
    return dict(n=n,x=x,f=ff[0],matrix=M)
def main():
    records=[test(n)for n in range(1,26)]
    assert all(r['f']<=s['f'] for r,s in zip(records,records[1:]))
    print('25 exact rational pools, fixed 5-axis means, both marginals, positive pivots and overlap passed')
    for i in (0,3,7,13,24):
        row=records[i]
        print(row['n'],row['x'],row['f'])
    save('counts.json',json.dumps(records,default=str,separators=(',',':'))+'\n')
if __name__=='__main__':main()
