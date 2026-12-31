"""Strict rational dual exclusions for two other twelve-edge shapes, and the pooled center."""
import json
from pathlib import Path
from sympy import Matrix,diag,zeros,Rational as F
from five import incidence

def reject(name,par):
    edges,(X,h),(Y,g)=incidence(parents=par,extra=(0,))
    x=Matrix(X);y=Matrix(Y)
    raw=json.loads(Path('certificates/'+name+'-dual.json').read_text())
    w=diag(*raw['w'])
    assert all(t>0 for t in raw['w'])
    cross=5000*x.T*w*y
    def fixed(A,L,t):
        saved=5000*Matrix(raw[t]);local=4049*A.T*w*A
        return Matrix(len(L),len(L),lambda i,j:local[i,j] if L[i]==L[j] else saved[i,j])
    P=fixed(x,h,'P');Q=fixed(y,g,'Q')
    H=P.row_join(-cross).col_join((-cross.T).row_join(Q))
    assert H==H.T
    for i in range(1,H.rows+1):
        assert H[:i,:i].det(method='domain-ge')>0
    print(name, H.rows,'positive leading minors at beta = 4049/5000')
if __name__=='__main__':
    reject('fork',[0,0,0,1])
    reject('star',[0,0,0,0])
    # For v>=9/10. Two long-arm bounds are incompatible.
    v=F(9,10)
    # q/p<=10/19. g^2 <= (q/p)^2*4v(1-v) for the two central directions.
    assert 2*v-1-F(10,19)*4*v*(1-v)>F(3,5)
    # x <= v sqrt(1-v) + sqrt(v)*sqrt(1-v^2) at v=9/10.
    assert v**2*(1-v)<F(29,100)**2 and v*(1-v**2)<F(42,100)**2
    assert F(71,100)**2<F(3,5)
    assert F(9,10)<1/(1-F(4049,5000)**2)-2
    print('Pooled center. Projection above 3/5 and below (71/100)^2 impossible')
