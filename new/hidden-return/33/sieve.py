"""Rank-one blind leakage under local adjoint relations, in the rational 50-space."""
from chart import *
from itertools import combinations,product
from sympy.polys.matrices import DomainMatrix
from sympy import ZZ
p=1009
def piv(X):
    z=X.copy()%p
    out=[]
    for j in range(len(z)):
        h=np.flatnonzero(z[j])
        if len(h):
            i=int(h[0]);out.append(i)
            z[j]=z[j]*pow(int(z[j,i]),-1,p)%p
            z[j+1:]=(z[j+1:]-z[j+1:,i,None]*z[j])%p
    return out
def run(loose):
    cols=piv(R)
    assert len(cols)==50
    D=R[:,cols]
    out=[]
    for l in (1,2,3):
        for active in combinations(L,l):
            neighbors=[j for j in L if all(B(i,j)for i in active)]
            for k in range(1,len(neighbors)+1):
                for moving in combinations(neighbors,k):
                    fixed=sorted(set(L)-set(moving))
                    for s in product([-1,1],repeat=len(fixed)):
                        sg=dict(zip(fixed,s))
                        if len({sg[i] for i in active})>1:continue
                        if any((not loose or (i not in active and j not in active)) and B(i,j) and sg[i]!=sg[j]for i,j in combinations(fixed,2)):continue
                        diff={i:sg[i]*D-D[per[i]] for i in fixed}
                        mats=[diff[i]for i in fixed if i not in active]
                        mats+=[diff[i][per[j]]+sg[i]*diff[i] for i in active for j in moving]
                        A=np.vstack(mats);r=len(piv(A))
                        if r<50:
                            # Every remaining direction already kills every active row.
                            # Augmented system includes all of A. Compute its upper rank over Q.
                            T=np.vstack(list(diff.values()))
                            assert DomainMatrix.from_list((T.T@T).tolist(),ZZ).rank()==r
                        out.append([active,moving,sg,50-r])
    print('Local signs',len(out),'patterns; residual nullities',sorted(Counter(z[3]for z in out).items()))
    assert len(out)==(400 if loose else 216)
    Path('data/local.json' if loose else 'data/sieve.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
if __name__=='__main__':run(False);run(True)
