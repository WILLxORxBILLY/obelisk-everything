"""Exact inference and negative controls for the collision experiment."""
from pathlib import Path
from itertools import combinations
import json
import sympy as s

HERE = Path(__file__).resolve().parent
Q=s.Rational
g=s.diag(-1,1,1,1)
def col(*args):
    return s.Matrix(args)

pairs={
    'A':(col(40,40,0,0),col(10,-10,0,0)),
    'B':(col(25,15,20,0),col(25,15,-20,0)),
    'C':(col(25,15,0,12),col(25,15,0,-12)),
    'D':(col(34,30,0,16),col(16,0,0,-16))
}
P=col(50,30,0,0)
training=[p for i in 'ABC' for p in pairs[i]]
def dot(p,q):
    return (p.T*g*q)[0]

def jet_test(p):
    # Mix a symmetric covariant tensor with the flat inverse metric.
    # Eliminate Y00 to enforce trace zero.
    a=s.symbols('a:9')
    Y=s.zeros(4)
    for val,(i,j) in zip(a,[(i,j) for i in range(4) for j in range(i,4) if (i,j)!=(0,0)]):
        Y[i,j]=Y[j,i]=val
    Y[0,0]=Y[1,1]+Y[2,2]+Y[3,3]
    assert (g*Y).trace()==0
    b=(p.T*g).nullspace()
    assert len(b)==3
    equations=[]
    for w in b+[b[0]+b[1],b[1]+b[2]]:
        assert dot(p,w)==0
        # Every tested line is invariant under g^{-1}Y.
        equations.extend((g*Y*w)*w.T-w*(g*Y*w).T)
    R=s.Matrix(equations).jacobian(a)
    assert R.rank()==8
    L=Y.subs(dict(zip(a,R.nullspace()[0])))
    target=g*p*p.T*g-dot(p,p)*g/4
    assert L*target[0,0]==target*L[0,0] and L[0,0]!=0
    return target.reshape(16,1)

def network(u,v):
    # columns map six gain/energy slopes to Q for arbitrary pair products
    w=s.Matrix([[u,-u,0],[-u,u+v,-v],[0,-v,v]])
    def product(j):
        return s.Matrix.hstack(*(p*w[i//2,j] for i,p in enumerate(training)))
    M=s.Matrix.vstack(*(product(j) for j in range(3)))
    assert M*s.ones(6,1)==s.zeros(12,1)
    return M

def gain_readings():
    data=json.loads((HERE/'measurements.json').read_text())
    result={}
    for name,d in data.items():
        readings={}
        for e,rows in d.items():
            assert sorted((r['size'],r['relabel']) for r in rows)==[(n,b) for n in (8,11,17) for b in (False,True)]
            values=set()
            for row in rows:
                a,b,x,y=map(Q,row['lower'])
                assert b==1 and x==y==0
                beta=(a*b-x*x-y*y)*row['size']
                assert beta==row['gain']
                values.add(beta)
            assert len(values)==1
            readings[int(e)]=values.pop()
        result[name]=readings
    return result

def weighted_pair(pair,gains):
    return sum((gains[int(p[0])]*p/p[0] for p in pair),s.zeros(4,1))

def soft(pair,gains):
    n=col(1,0,0,1)
    return sum(((gains[int(p[0])]/p[0])*p*p.T/(-dot(n,p)) for p in pair),s.zeros(4))

def direct(pair):
    # Independent standard fixed-velocity formula on the transverse plane.
    P2=s.zeros(2)
    for p in pair:
        v=p[1:,:]/p[0]
        P2+=p[0]*v[:2,:]*v[:2,:].T/(1-v[2])
    return P2-s.eye(2)*P2.trace()/2

def checks():
    for label,(u,v) in pairs.items():
        assert u+v==P
        assert dot(u,u)==dot(v,v)==(-256 if label=='C' else 0)
    print("All 4 pairs have total",list(P),". Masses 0,0,16,0 respectively.")
    targets=[jet_test(p) for p in training]
    assert all(u.row_join(v).rank()==2 for u,v in combinations(targets,2))
    print("First response derivative: 6 ranks of 8/9. All 15 pairs of projected squares independent.")
    for a,b,rank in [(1,1,5),(2,5,5),(1,0,3),(0,0,0)]:
        M=network(a,b)
        assert M.rank()==rank
        print("Network weights",(a,b),"constraint rank",rank,"free slopes",6-rank)
    assert network(1,0)*col(1,1,1,1,3,7)==s.zeros(12,1)
    assert network(1,1).nullspace()==[s.ones(6,1)]
    readings=gain_readings()
    unit=readings['units'][1]
    assert unit==1
    results={}
    for name,d in readings.items():
        W={k:weighted_pair(pair,d) for k,pair in pairs.items()}
        R={k:W[k]-W['A'] for k in 'BCD'}
        passes=all(r==s.zeros(4,1) for r in R.values())
        positive=d[1]>0
        match=all(d[e]==unit*e for e in d)
        for k,r in R.items():
            h=soft(pairs[k],d)-soft(pairs['A'],d)
            # q_mu M^{mu nu} = - residual
            assert h*g*col(1,0,0,1)==-r
        results[name]=dict(gains={e:str(d[e]) for e in sorted(d)},
           residuals={k:list(map(str,r)) for k,r in R.items()},
           conserves=passes,nonzero=bool(positive),matches_unit_reader=match)
        print(name, "B-A",list(R['B']),"C-A",list(R['C']),"D-A",list(R['D']),
              "| conserves",passes,"positive",bool(positive),"calibrated",match)
    assert [k for k,v in results.items() if v['conserves'] and v['nonzero'] and v['matches_unit_reader']]==['units']
    assert results['packet']['residuals']['B']==['0','6/5','0','0']
    # A boost from the center-of-momentum chart to the lab. All energies
    # are 20 in the former frame. The packet rule fails after the boost.
    boost=s.eye(4)
    boost[:2,:2]=s.Matrix([[5,3],[3,5]])/4
    assert boost.T*g*boost==g
    assert all((boost.inv()*p)[0]==20 for ps in pairs.values() for p in ps)
    print("Equal packet response passes in the common rest frame only for these fixed-energy tests.")
    # Coplanar exception to the general nondegeneracy condition
    U=lambda k:s.Matrix.hstack(col(1,k,0,0),col(1,-k,0,0))
    assert U(Q(1,2))*col(Q(5,4),Q(3,4))==U(Q(1,3))*col(Q(11,8),Q(5,8))==col(2,Q(1,4),0,0)
    print("Coplanar exception passes conservation with unequal positive slopes.")
    waves={}
    for k in 'BCD':
        h=soft(pairs[k],readings['units'])-soft(pairs['A'],readings['units'])
        B=h[1:3,1:3]
        tt=B-B.trace()*s.eye(2)/2
        assert tt==direct(pairs[k])-direct(pairs['A'])
        # The sign convention is outgoing minus incoming.
        assert tt[0,1]==0
        waves[k]=str(tt[0,0])
        print("A ->",k,"normalized radiative (+,x)",tt[0,0],tt[0,1])
    assert waves['B']=='-32' and waves['C']=='-6400/481'
    # No change in direction cannot test equivalence.
    assert soft(pairs['A'],readings['packet'])-soft(pairs['A'],readings['packet'])==s.zeros(4)
    # independent neutral readers are block-diagonal in this countermodel
    assert readings['doubled'][1]==2*unit
    u=Q(unit,8)
    print("n=8 one-unit reader speeds",(1-u)/(1+u),(1-2*u)/(1+2*u))
    print("All exact assertions passed.")
    return {'policies':results,'memory':waves}

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    checks()

