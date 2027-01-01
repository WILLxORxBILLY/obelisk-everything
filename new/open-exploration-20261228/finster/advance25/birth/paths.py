"""Actual admissible iid populations. All vectors stored in units sqrt(2)."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import csv,json
assert __debug__
E=list(product([1,-1],repeat=5))
W=[tuple(int(j==i)*s for j in range(5)) for i in range(5) for s in [1,-1]]
N=range(5)
def dot(x,y):return 2*sum(a*b for a,b in zip(x,y))
def plus(x,y,s):return [a+s*b for a,b in zip(x,y)]
def mean(v,w):return [sum(a[j]*b for a,b in zip(v,w)) for j in N]
def pair(x,y):
    d=(dot(x,x)-1)*(dot(y,y)-1)
    l=(1+dot(x,y))**2
    return max(0,l-d),max(d,l)/16
a0=Q(1,80);b0=9*a0
out=[];fixtures={}
for name,a,expected in [('C1',Q(0),Q(128725,781488)),('C2',Q(18,13),Q(1697675,10275984)),('fixed',Q(2),Q(160025,968112))]:
    k=Q(17,50)+a/4;l=Q(3,5)+a/2;r=l*l/k-a
    z=90/r-72;beta=3*l/(5*k*r)
    t=Q(100,3)/(16+864/z);h=36*t/z
    H=[h]*3+[Q(0)]*2
    gamma=(Q(36,5)+6*t/5)*125/5832
    assert gamma==expected
    d=[-beta*u for u in H]
    pi=[Q(3,100)*max(0,t+dot(H,e)/2) for e in E]
    assert sum(pi)==1 and pi.count(0)==16
    U=mean(E,pi)
    assert U==[3*x/(5*r) for x in H]
    q=[-x/2-a/2*(x/2+y) for x,y in zip(d,U)]
    w=[dot(v,q)/4 for v in W]
    assert sum(w)==0 and mean(W,w)==q
    print(name,'z',z,'h',h,'beta',beta,'shares',sorted(set(map(str,pi))),'gamma',gamma)
    # Reconstruct the exact weights from the actual invertible core difference matrix.
    for power in [7,8,9,10,12,14,16,18,20,24,28,32]:
        p=Q(1,2**power)
        V=[plus(v,d,p+p*p*dot(v,d)/2) for v in W]+[plus(e,d,3*p) for e,b in zip(E,pi) if b]
        A=[(1-p)*(Q(1,10)+p*u) for u in w]+[p*b for b in pi if b]
        B=A[:]
        if a:
            m=mean(V,B)
            # Difference columns are 2(I + p^2 d d^T) in these coordinates.
            v=plus(m,d,-p*p*dot(m,d)/(2+p*p*dot(d,d)))
            for i in N:
                B[2*i]-=v[i]/2;B[2*i+1]+=v[i]/2
            assert not any(mean(V,B))
            if a==2:A=B[:]
        M=sum(b*b/u for u,b in zip(A,B))
        probs=[b*b/(M*u) for b,u in zip(B,A)]
        traces=[M*u/b for b,u in zip(B,A)]
        assert min(probs)>0 and min(traces)>0 and sum(probs)==1 and sum(b*t for b,t in zip(probs,traces))==1
        if a!=Q(18,13):assert set(traces)=={1}
        assert all(dot(v,v)>1 for v in V)
        S=T=Q(0)
        for i,(x,px,tx) in enumerate(zip(V,probs,traces)):
            for j,(y,py,ty) in enumerate(zip(V,probs,traces)):
                if j<i:continue
                m=px*py*(tx*ty)**2*(1+(j!=i))
                s,u=pair(x,y);S+=m*s/64;T+=m*u
        delta=T-b0;gain=a0-S;curv=(delta/36-gain)/delta**2
        assert delta>0 and gain>0 and abs(curv-gamma)<50*p
        out.append([name,power,p,S,T,delta,curv,gamma])
        if power==12:
            fixtures[name]=dict(vectors=V,traces=traces,masses=probs,S=S,T=T)
    print('last exact residual <',Q(50,2**32),'for p=2^-32')
with open('paths.csv','w') as f:
    c=csv.writer(f,lineterminator='\n');c.writerow('law power p S T delta curvature gamma'.split());c.writerows(out)
Path('fixtures.json').write_text(json.dumps(fixtures,default=str,indent=1)+'\n')
assert Q(13,34)<Q(65,134)<Q(13,34)+Q(4,25)*Q(30,17)**2
print('3 x 12 actual 26-site populations with 351 unordered pairs each. Dropping the opposite hinge fails.')
