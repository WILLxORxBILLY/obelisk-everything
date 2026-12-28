"""Exploratory searches and certified point evaluation for the critical zero-spare branch.

Use --search for the four floating optimization charts, --boundary for the
high-precision tangential approach, or --replay JSON to check stored candidates.
The quantifier in the exploratory search is never promoted to a proof.
"""

import argparse
import numpy as np
from scipy.optimize import differential_evolution
from pathlib import Path
import json
J=1j*np.sqrt(2.)
nodes=np.array([-1,0,1,-1/6,1/6,-.5,.5,-5/6,5/6])
kap=11/2700
def calc(y,b,lam,phase):
    v=np.sqrt(b); e=v*(y-b@y); V=e@e
    if V<=1e-12:return None
    u=-lam*e/np.sqrt(V)+np.sqrt(max(0,(1-lam)*(1+lam)))*np.exp(1j*phase)*np.cross(v,e)/np.sqrt(V)
    y2=y*y;c=(2+J*y)/(3-2*y2+2*J*y)
    w=v*c;s=(w.conj()@w).real
    K=1/(1+J*(y[:,None]-y))
    x=J*(y[:,None]-nodes); tau=(x/(1+x)).prod(axis=1)
    Kf=K*(1-tau[:,None]*tau.conj())
    T=u[:,None]*u.conj()-v[:,None]*v
    X=K*T;X9=Kf*T
    w9=X9@w;wf=X@w
    f9=(w9.conj()@((X9+np.eye(3)/3)@w9)).real
    f=(wf.conj()@((X+np.eye(3)/3)@wf)).real
    L=(v+u)/np.sqrt(2);R=(v-u)/np.sqrt(2)
    left=2*(1+y)*(3-y)/(9*(1+2*(y-1)**2));right=2*(1-y)*(3+y)/(9*(1+2*(y+1)**2))
    # 1/(1+2(y-1)^2)-1/9 = 2(1+y)(3-y)/(9(1+2(y-1)^2)).
    esc=2-2*y2
    cross=esc/(3*(1-esc+2*J))
    det=8*esc*(2*y2)/(81*((1-esc)**2+8))
    use=left>=right
    piv=np.where(use,left,right); a=np.where(use,L,R);z=np.where(use,R,L); cross=np.where(use,cross,cross.conj())
    D=(piv*abs(a+cross*z/piv)**2+det/piv*abs(z)**2).sum()
    bc=b*c;mu=(bc.conj()@Kf@bc).real
    g=lam*np.sqrt(V)
    ad=b@((1-y2)*(2+2*y2)/((1+2*y2)*(9-4*y2+4*y2*y2)))
    signed=2*max(0,2*mu-5*s/3+2/9)**2-4*(2/3-s)/27-kap*(4*s/3-8*g/9+.9*np.sqrt(max(ad,0)))
    return -f9-kap*D,f9,f,D,s,g,V,mu,signed,u
# General search chart and blow-up charts, both cover all physical phase angles.
def build(p,mode):
    if mode in ('general','general-scaled'):
        a,c=sorted(p[:2]);y=np.array([a,a+(c-a)*p[2],c])
        b=np.array([np.cos(p[3])**2,np.sin(p[3])**2*np.cos(p[4])**2,np.sin(p[3])**2*np.sin(p[4])**2])
        return y,b,p[5],p[6]
    if mode=='edge':
        y0=-1+10**p[0];y2=1-10**p[1];y=np.array([y0,y0+(y2-y0)*p[2],y2])
        m=10**p[3]; E=p[4]*(1-m)
        return y,np.array([(1-m+E)/2,m,(1-m-E)/2]),1-10**p[5],p[6]
    m=10**p[0]
    a=p[1]*np.sqrt(m)
    y=np.array([-1+m*m*10**p[2],p[3]*np.sqrt(m),1-m*m*10**p[4]])
    E=a*(1-m)
    return y,np.array([(1-m+E)/2,m,(1-m-E)/2]),1-m*10**p[5],p[6]
boxes={
 'general': [(-1,1)]*2+[(0,1)]+[(0,np.pi/2)]*2+[(0,1),(-np.pi,np.pi)],
 'edge':[(-12,-.1),(-12,-.1),(0,1),(-9,-.2),(-.95,.95),(-9,-.1),(-np.pi,np.pi)],
 'blowup':[(-6,-.5),(-1,1),(-5,1),(-1,1),(-5,1),(-1.3,-.2),(-np.pi,np.pi)]
}
def search(p,mode):
    y,b,lam,phase=build(p,mode)
    v=calc(y,b,lam,phase)
    if v is None:return 10.
    M,_,_,D,s,g,V,mu,S,_=v
    penalty=100*(max(0,.5-s)+max(0,s-2/3)+max(0,.107-V)+max(0,mu-.46875)+max(0,min(mu-.46,g-.75))+max(0,S))
    if mode=='general':return M+penalty
    if mode=='general-scaled':return M/max(D,1e-15)+penalty
    return M/max(D+(max(0,2/3-s))**2,1e-16)+penalty

def arb_symbol(y, b, lam, phase, *, include_ports=False):
    """Enclose the actual symbol specified by exact input parameters."""
    from flint import acb, acb_mat, arb
    from critical_quartic_completion import nodes as exact_nodes

    jj = acb(0, arb(2).sqrt())
    v = [x.sqrt() for x in b]
    mean = sum(x*z for x,z in zip(y,b))
    a = [x*(z-mean) for x,z in zip(v,y)]
    variance = sum(x*x for x in a)
    W = [v[(k+1)%3]*a[(k+2)%3]-v[(k+2)%3]*a[(k+1)%3] for k in range(3)]
    u = [(-lam*x+phase*(1-lam**2).nonnegative_part().sqrt()*z)/variance.sqrt()
         for x,z in zip(a,W)]
    overlap = [(2+jj*x)/(3-2*x*x+2*jj*x) for x in y]
    w = acb_mat([[x*c] for x,c in zip(v,overlap)])
    K = [[1/(1+jj*(x-z)) for z in y] for x in y]
    tail = []
    for x in y:
        value = acb(1)
        for node in exact_nodes:
            p = jj*(x-arb(str(node)))
            value *= p/(1+p)
        tail.append(value)
    K9 = [[(1-tail[i]*tail[j].conjugate())*K[i][j] for j in range(3)] for i in range(3)]

    def form(kernel):
        X = acb_mat([[kernel[i][j]*(u[i]*u[j].conjugate()-v[i]*v[j])
                      for j in range(3)] for i in range(3)])
        phi = X*w
        return (phi.conjugate().transpose()*(X*phi+phi/3))[0,0].real

    F, F9 = form(K), form(K9)
    D = arb(0)
    for x,p,q in zip(y,v,u):
        L,R = (p+q)/arb(2).sqrt(),(p-q)/arb(2).sqrt()
        left = 1/(1+2*(x-1)**2)-arb(1)/9
        right = 1/(1+2*(x+1)**2)-arb(1)/9
        e = 2*(1-x*x)
        cross = e/(3*(1-e+2*jj))
        D += left*abs(L)**2+right*abs(R)**2+2*(L.conjugate()*cross*R).real
    s = (w.conjugate().transpose()*w)[0,0].real
    mu = sum((b[i]*overlap[i]).conjugate()*K9[i][j]*b[j]*overlap[j]
             for i in range(3) for j in range(3)).real
    gauge = lam*variance.sqrt()
    ad = sum(m*(1-x*x)*(2+2*x*x)/((1+2*x*x)*(9-4*x*x+4*x**4)) for x,m in zip(y,b))
    S = (2*(2*mu-5*s/3+arb(2)/9).nonnegative_part()**2-4*(arb(2)/3-s)/27
         -arb(11)/2700*(4*s/3-8*gauge/9+arb(9)/10*ad.sqrt()))
    values = dict(P=F9+arb(11)/2700*D,F9=F9,F=F,D=D,s=s,g=gauge,V=variance,mu=mu,scalar=S)
    if include_ports:
        values["ports"] = (u,v)
    return values


def replay(record, *, include_ports=False):
    from fractions import Fraction
    from flint import acb, arb

    # JSON numbers are interpreted as exact decimals, with b3 set by normalization.
    yq = [Fraction(str(x)) for x in record["y"]]
    b1,b2 = (Fraction(str(x)) for x in record["b"][:2])
    bq = [b1,b2,1-b1-b2]
    lq = Fraction(str(record["lam"]))
    assert -1 <= yq[0] < yq[1] < yq[2] <= 1 and min(bq) > 0 and 0 <= lq <= 1
    y,b = ([arb(str(x)) for x in q] for q in (yq,bq))
    values = arb_symbol(y,b,arb(str(lq)),acb(0,arb(str(record["phase"]))).exp(),
                        include_ports=include_ports)
    assert arb(1)/2 <= values["s"] <= arb(2)/3
    return values


def path_taylor(levels, base, change):
    """Exact-form, outward evaluation of all the signed physical path coefficients."""
    from itertools import product
    from flint import acb, acb_mat, arb

    J = acb(0,arb(2).sqrt())
    kernel = [[1/(1+J*(y-x)) for x in levels] for y in levels]
    cv = [(2+J*y)/(3-2*y*y+2*J*y) for y in levels]
    result = [arb(0) for _ in range(5)]
    cross = acb_mat([[0,-1],[-1,0]])
    ones = acb_mat([[1],[1]])
    base = [x.transpose() for x in base]
    change = [x.transpose() for x in change]
    for degree,prefactor in ((2,arb(1)/6),(3,arb(1)/2)):
        for path in product(range(len(levels)),repeat=degree+1):
            start,end = path[0],path[-1]
            weights = [ones.transpose()*base[start],ones.transpose()*change[start]]
            coefficient = prefactor*cv[start].conjugate()*cv[end]
            for i,j in zip(path,path[1:]):
                coefficient *= kernel[i][j]
                weights = [weights[0]*cross*base[j],
                           *(a*cross*base[j]+b*cross*change[j] for a,b in zip(weights[1:],weights)),
                           weights[-1]*cross*change[j]]
            for j,weight in enumerate(weights):
                result[j] += (coefficient*(weight*ones)[0,0]).real
    return result


def replay_norm_obstruction(record):
    from flint import acb, acb_mat, arb

    values = replay(record,include_ports=True)
    u,v = values.pop("ports")
    p = [acb_mat([[(b+a)/arb(2).sqrt()],[(b-a)/arb(2).sqrt()]]) for a,b in zip(u,v)]
    actual = [a*a.conjugate().transpose() for a in p]
    levels = [arb(-1),arb(0),arb(1)/5,arb(1)]
    reference = [acb_mat([[1,0],[0,0]]),acb_mat(2,2),acb_mat(2,2),acb_mat([[0,0],[0,1]])]
    omega = acb(arb(1)/3,2*arb(2).sqrt()/3)
    e = acb_mat([[omega],[1]])/arb(2).sqrt()
    t = (e.conjugate().transpose()*actual[1]*e)[0,0].real/2
    z = (actual[0][0,1]-actual[2][0,1]).real/2

    def H(a,b,c):
        return acb_mat([[a,c],[c.conjugate(),b]])

    change = [actual[0]-reference[0],acb_mat(2,2),actual[1],actual[2]-reference[3]]
    tangent = [H(-t,0,z-t*omega/2),H(t,t,t*omega),acb_mat(2,2),H(0,-t,-z-t*omega/2)]
    physical = path_taylor(levels,reference,change)
    snapped = path_taylor(levels,reference,tangent)
    assert sum(physical).overlaps(values["F"])
    assert physical[1].overlaps(-values["D"]/9)
    assert (arb(2)/3-values["s"])**2/64 < 2*arb(11)/2700*values["D"]
    assert max(values["P"],values["F9"],values["F"]) < 0 and values["scalar"] < 0
    mixed = [physical[k]-snapped[k] for k in (2,3,4)]
    assert mixed[0] > 0 and mixed[1] < 0 and mixed[2] > 0
    alpha = arb(1)/9-arb(11)/2700
    assert sum(mixed)+values["F9"]-values["F"] > alpha*values["D"]
    print("Signed mixed orders 2, 3, 4:",mixed,flush=True)
    return values



def boundary_chart(exponent, p):
    from flint import acb, arb

    mass = arb(10)**(-exponent)
    r = mass.sqrt()
    bias,left,mid,right,budget,angle = [arb(str(float(x))) for x in p]
    b = [(1-mass+mass*bias)/2,mass,(1-mass-mass*bias)/2]
    y = [-1+mass*mass*left,r*mid,1-mass*mass*right]
    lam = 1-mass/4+mass*r*budget
    assert left >= 0 and right >= 0 and y[0] < y[1] < y[2]
    assert all(x > 0 for x in b) and 0 < lam < 1
    phase = acb(0,-1)*(1+acb(0,r*angle))/(1-acb(0,r*angle))
    return mass, arb_symbol(y,b,lam,phase)


def boundary_search():
    for exponent in (4,8,12,16):
        def objective(p):
            mass, values = boundary_chart(exponent,p)
            return float((-values["P"]/(mass*mass)).mid())

        bounds = [(-2,2),(0,2),(-2,2),(0,2),(-2,2),(-2,2)]
        res = differential_evolution(objective,bounds,seed=314+exponent,
                                     popsize=10,maxiter=130,tol=1e-8)
        mass, values = boundary_chart(exponent,res.x)
        print(exponent,res.x.tolist(), "scaled margin", -values["P"]/(mass*mass),
              "P,F9,F",values["P"],values["F9"],values["F"],flush=True)


def broad_search():
    records=[]
    for mode in ('blowup','edge','general','general-scaled'):
        for seed in (11,179,419):
            q=differential_evolution(lambda p:search(p,mode),boxes.get(mode,boxes['general']),
                                     seed=seed,popsize=13,maxiter=170,tol=1e-6)
            y,b,lam,theta=build(q.x,mode)
            rec=dict(mode=mode,seed=seed,objective=float(q.fun),y=y.tolist(),b=b.tolist(),
                     lam=float(lam),phase=float(theta))
            records.append(rec)
            print(json.dumps(rec),flush=True)
    return records


if __name__=='__main__':
    from flint import arb,ctx
    ctx.prec = 192
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--search",type=Path,help="Write numerical input records to this JSON file.")
    parser.add_argument("--replay",type=Path,help="Check exact-decimal input records with Arb.")
    parser.add_argument("--boundary",action="store_true")
    parser.add_argument("--check-receipt",action="store_true",
                        help="Assert the saved candidate signs and principal survivor cuts.")
    args = parser.parse_args()
    if args.search:
        args.search.write_text(json.dumps(broad_search(),indent=2)+"\n")
    if args.replay:
        for record in json.loads(args.replay.read_text()):
            if record.get("mode") == "tangent-search":
                mass,values = boundary_chart(record["exponent"],record["p"])
                print("scaled margin", -values["P"]/(mass*mass),flush=True)
            elif record.get("mode") == "norm-obstruction":
                values = replay_norm_obstruction(record)
            else:
                values = replay(record)
            if args.check_receipt:
                assert all(values[k] < 0 for k in ("P","F9","F"))
                assert arb(1)/2 <= values["s"] <= arb(2)/3
                assert values["V"] > arb(107)/1000 and values["mu"] < arb(15)/32
                assert values["g"] < arb(3)/4 or values["mu"] < arb(23)/50
                assert values["scalar"] < 0
                if record.get("mode") == "tangent-search":
                    assert -values["P"]/(mass*mass) > arb(73)/1000
            print(record.get("mode"),record.get("seed"),values,flush=True)
    if args.boundary:
        boundary_search()
