"""Integer single-path calibration. No bit of route identity is an input."""
from itertools import combinations_with_replacement
import json
from pathlib import Path
C=[0,1,5,8,7,2,12,0,7,2,6,2,2,3,0,2,0,1,2,3,1]
E=list(combinations_with_replacement(range(6),2))
J=[5,6,7,10,11,15,16,17,20,21]
def panel(v,steps=5):
    z=[]
    for t in range(steps+1):
        z.extend(4**(steps-t)*sum(c for (i,j),c in zip(E,v) if j<=r) for r in range(5))
        u=dict.fromkeys(E,0)
        for (i,j),c in zip(E,v):
            for a,b in [(i-1,j),(i+1,j),(i,j-1),(i,j+1)]:
                u[tuple(sorted((max(0,min(a,5)),max(0,min(b,5)))))] += c
        v=list(u.values())
    return z
def label(v,p):
    return all(v[i]%p and all(i==k or (v[i]-b)%p for k,b in enumerate(v)) for i in J)
def basis():
    return [panel([int(i==j) for j in range(21)]) for i in range(21)]
def split():
    d=[0,1,-1,-2,2,0,-1,0,3,2,-4,1,0,-5,4,-1,-2,3,3,-3,0]
    a=[max(0,-x) for x in d];a[0]+=5
    b=[x+y for x,y in zip(a,d)]
    assert sum(a)==sum(b)==24
    return a,b
def mk(v,m=13,c=C):return [m*a+x for a,x in zip(v,c)]
def ap(v):return [v[i] for i in J]
def eleven(M):
    A=[[row[i]%11 for row in M] for i in range(30) if i not in J]
    k=0;T=[]
    for j in range(21):
        for i in range(k,20):
            if A[i][j]:break
        else:continue
        A[k],A[i]=A[i],A[k];r=A[k]
        A[k]=[x*pow(r[j],-1,11)%11 for x in r]
        for i in range(20):
            if i!=k:A[i]=[(x-A[i][j]*y)%11 for x,y in zip(A[i],A[k])]
        T.append(j);k+=1
    assert k==20
    h=next(j for j in range(21) if j not in T)
    u=[1]*21
    for j,r in zip(T,A):u[j]=-r[h]%11
    w=[x%11 for x in panel(u)]
    assert all(w[i]==0 for i in range(30) if i not in J)
    assert not label(w,11)
    return [u,ap(w)]
def main():
    M=basis();g=eleven(M)
    assert sum(C)==66 and label(panel(C),13)
    assert all(M[j][i]%4==0 for j in range(21) for i in J)
    assert all(not label(v,10**7) for v in M)
    P=[(i,j,[a+b for a,b in zip(M[i],M[j])]) for i,j in combinations_with_replacement(range(21),2)]
    s=next((p,i,j) for p in range(11,100) for i,j,v in P if label(v,p))
    assert s==(65,0,2)
    A,B=split()
    for k in (0,1):
        assert all(sum(v-w for e,v,w in zip(E,A,B) if e[k]==i)==0 for i in range(6))
    assert ap(panel(A))[1:]==ap(panel(B))[1:]
    z=panel(C);sig=[v%13 for v in z]
    for X in [A,B]+[[24*int(i==j) for i in range(21)] for j in range(21)]:
        actual=panel(mk(X))
        assert [v%13 for v in actual]==sig
        assert [(a-c)//13 for a,c in zip(actual,z)]==panel(X)
        for i in J:
            assert [k for k,v in enumerate(actual) if v%13==sig[i]]==[i]
    h,k=ap(panel(mk(A))),ap(panel(mk(B)))
    assert k[0]-h[0]==13*256
    raw=panel(mk(A))
    bits=next((i,j,b) for b in (6,12,18,*range(1,19)) for i in J for j in range(30)
              if i!=j and ((raw[i]>>b)-(raw[j]>>b))%13==0
              and raw[i]>>b!=raw[j]>>b)
    i,j,b=bits
    forged=(raw[i]%(1<<b))+(raw[j]>>b<<b)
    assert raw[i]!=forged and raw[i]%13==forged%13
    print("Rank 20 off-panel mod 11, annihilator and projection",g)
    print("Minimum modulus 13. Two-unit minimum modulus",s,"residues",sig)
    print("Marked launches, before and after swap",h,k,"broken scalar",bits,forged)
    Path('mass.json').write_text(json.dumps(dict(c=C,A=A,B=B,J=J,m=13,sig=sig,
        observed=raw,rival=panel(mk(B)),foreign=panel([13*x for x in B]),baseline=z,
        lower=g,sparse=s,broken=[i,j,b,forged],atoms=M),separators=(',',':'))+'\n')
if __name__=='__main__':main()
