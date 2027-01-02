"""Exact controls for order rigidity and two-copy equality detection. Python 3.12 stdlib.
No arguments: verify the rational and high-precision controls. Optional CORE LOCAL OUT:
feed both panels to the supplied exact engines and pin each result on a second replay.
"""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from pathlib import Path
import hashlib
import json
import subprocess
import sys


# Gaussian rational matrices; no binary floats in the certificate.
def g(x=0,y=0): return (F(x),F(y))
def plus(x,y): return (x[0]+y[0],x[1]+y[1])
def mul(x,y): return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def times(t,x): return (t*x[0],t*x[1])
def scale(t,A): return [[times(t,x) for x in row] for row in A]
def add(A,B): return [[plus(x,y) for x,y in zip(a,b,strict=True)] for a,b in zip(A,B,strict=True)]
def real(A): return [[g(x) for x in row] for row in A]
def eye(n): return real([[int(i==j) for j in range(n)] for i in range(n)])
def diag(v): return real([[x if i==j else 0 for j in range(len(v))] for i,x in enumerate(v)])
def outer(v): return real([[x*y for y in v] for x in v])
def kron(A,B): return [[mul(x,y) for x in a for y in b] for a in A for b in B]
def pair_sum(vals):
    t=g()
    for z in vals: t=plus(t,z)
    return t

def mm(A,B): return [[pair_sum(mul(x,y) for x,y in zip(a,b,strict=True)) for b in zip(*B,strict=True)] for a in A]
def trprod(A,B):
    z=pair_sum(mul(A[i][j],B[j][i]) for i in range(len(A)) for j in range(len(B)))
    assert z[1]==0
    return z[0]
def native_matrix(A): return [[[str(x),str(y)] for x,y in row] for row in A]
def dec(t): return D(t.numerator)/D(t.denominator)

def qubit_panel():
    X=real([[0,1],[1,0]]);Y=[[g(),g(0,-1)],[g(0,1),g()]];Z=diag([1,-1]);I=eye(4)
    B=[kron(Z,b) for b in (X,Y,Z)]; obs=scale(F(3),eye(16))
    for b in B: obs=add(obs,kron(b,b))
    obs=scale(F(1,6),obs)
    # Ordinary expectation values (probabilities of fixed binary effects).
    eff=[kron(scale(F(1,2),add(I,b)),I) for b in B[:2]]+[obs]
    rows=[]; targets=[]; records=[]; probe=[]; expected=[]; nc=0
    for v in [(0,0,0),(0,0,1),(0,0,-1),(1,0,0),(0,1,0),(F(3,5),F(4,5),0),(0,0,F(1,2))]:
        v=list(map(F,v)); norm2=sum(x*x for x in v); assert norm2<=1
        rho=I
        for x,b in zip(v,B): rho=add(rho,scale(x,b))
        rho=scale(F(1,4),rho); rr=kron(rho,rho)
        q=[trprod(rr,b) for b in eff]; assert q==[(1+v[0])/2,(1+v[1])/2,(3+norm2)/6]
        # Direct marginal and optimizer evaluation, using the conditional spectrum;
        # the optimum over ALL B states follows by normalized affinity <=1.
        with localcontext() as ctx:
            ctx.prec=76
            rad=dec(norm2).sqrt(); lam=[(1+rad)/2,(1-rad)/2]
            for a in [D(1)/4,D(1)/3,D(1)/2,D(2)/3,D(9)/10]:
                qm=sum(x**a for x in lam)/2; qs=D('.5')**a
                gap=qm**a-qs; test=abs(gap)<D('1e-70')
                assert test==(rad==1) and (test or gap>D('1e-4')); nc+=1
        targets.append(int(test)); records.append([str(x) for x in q[:2]]); probe.append(int(q[2]==F(2,3)))
        expected.append(list(map(str,q))); rows.append({'op':'quantum','input':{'state':native_matrix(rr),'effects':[native_matrix(e) for e in eff]}})
    assert records[0]==records[1] and targets[0]!=targets[1]
    print('Two-copy event probabilities:',[x[-1] for x in expected],'; direct affinity checks:',nc)
    return rows,expected,{'records':records,'targets':targets,'probes':[probe]}


def split_panel():
    # A is padded from three to four levels. The last level is empty.
    u=F(1,2); t=real([[F(5,7),F(3,7)],[F(3,7),F(2,7)]])
    tt=mm(t,t); A=[[g() for j in range(4)] for i in range(4)]
    for i in range(2):
        for j in range(2): A[i][j]=tt[i][j]
    R1=diag([F(9,25),F(16,25)]); R0=real([[u,u],[u,u]]); R=add(scale(u,R1),scale(1-u,R0)); E=scale(u,R1)
    d=add(mm(R,R),scale(-1,mm(E,E)))
    assert d[0][0][0]*d[1][1][0]-d[0][1][0]**2 == -F(49,40000)
    hidden=kron(diag([0,0,1,0]),R0); plusket=[F(3,5),0,0,F(4,5),0,0,0,0]
    eff=[kron(diag([1,0,0,0]),eye(2)),kron(eye(4),diag([1,0])),kron(A,mm(R,R)),kron(A,mm(E,E)),outer(plusket)]
    rows=[]; expected=[]; records=[]; targets=[]; probe=[]
    for sign in (1,-1):
        ket=plusket[:]; ket[3]*=sign; rho=add(scale(u,outer(ket)),scale(1-u,hidden)); q=[trprod(rho,e) for e in eff]
        # Independent pure-state Gram contraction on B, all entries rational.
        coeff=diag([ket[0],ket[3]]); K=mm(mm(coeff,tt),coeff); m=trprod(K,mm(R,R)); s=trprod(K,mm(E,E)); gap=m-s
        assert (q[2]/u,q[3]/u)==(m,s) and gap==F(25107 if sign==1 else -93,122500)
        # At a=1/3, Q_rho(opt)^3 = u lambda_max(K). The rational upper
        # bound lambda_max(K) <= Tr K already certifies strict marginal inequality.
        slack=u*m-(u*trprod(K,eye(2)))**3; assert slack>0
        print('phase',sign,'split cubic difference',gap,'certified strict original slack at least',slack)
        expected.append(list(map(str,q))); records.append(list(map(str,q[:2]))); targets.append(int(gap<0)); probe.append(int(q[4]<F(1,4)))
        rows.append({'op':'quantum','input':{'state':native_matrix(rho),'effects':[native_matrix(e) for e in eff]}})
    assert records[0]==records[1] and targets==probe==[0,1]
    return rows,expected,{'records':records,'targets':targets,'probes':[probe]}


def qutrit_panel():
    # Seven preassigned real means: six off-diagonal generators and one diagonal.
    # B is embedded in four levels with zero weight on the last one.
    h=F(1,2); dirs=[]; Z=diag([1,-1]); Ia=eye(8)
    for i,j in [(0,1),(0,2),(1,2)]:
        for v in [g(1),g(0,-1)]:
            b=diag([0]*4); b[i][j]=v; b[j][i]=(v[0],-v[1]); dirs.append(b)
    dirs.append(diag([1,-1,0,0])); last=diag([h,h,-1,0]); ta=diag([h,h,0,0]); tb=diag([0,0,1,0]); R=scale(h,add(ta,tb))
    eff=[scale(h,add(Ia,kron(Z,b))) for b in dirs]
    eff += [kron(eye(2),diag([int(j==k) for j in range(4)])) for k in range(3)]; eff += [scale(h,add(Ia,kron(Z,last)))]
    rows=[];expected=[];records=[];targets=[];probe=[]
    for th,et in [(ta,tb),(R,R)]:
        rho=scale(h,add(kron(diag([1,0]),th),kron(diag([0,1]),et))); vals=[trprod(rho,f) for f in eff]
        assert vals[:7]==[h]*7 and vals[7:10]==[F(1,4),F(1,4),h]
        # On diagonal B inputs these direct two-copy SWAP traces are sums of squared-index matches.
        overlap=trprod(th,et); copyprob=h+overlap/4; assert copyprob in (h,F(19,32))
        with localcontext() as ctx:
            ctx.prec=76; a=D(1)/3; opt=dec(h)**a
            qm=opt*sum(dec(th[i][i][0])**a*dec(R[i][i][0])**(1-a) for i in range(3))
            sat=abs(qm**a-opt)<D('1e-70'); assert sat==(copyprob==h)
        targets.append(int(sat));probe.append(int(vals[-1]>h));records.append(list(map(str,vals[:-1])));expected.append(list(map(str,vals)))
        rows.append({'op':'quantum','input':{'state':native_matrix(rho),'effects':[native_matrix(e) for e in eff]}})
        print('Qutrit: eighth mean',vals[-1],'two-copy event',copyprob,'saturation',sat)
    assert records[0]==records[1] and targets==probe==[1,0]
    return rows,expected,{'records':records,'targets':targets,'probes':[probe]}


def pack(x): return json.dumps(x,ensure_ascii=False,sort_keys=True,separators=(',',':'))

def replay(name,case,core,local,out):
    steps,expected,p=case; root=Path(out); root.mkdir(parents=True,exist_ok=True)
    def call(label,exe,req):
        b=pack(req).encode(); raw=subprocess.check_output([exe,'run'],input=b); obj=json.loads(raw); assert 'error' not in obj
        (root/(name+'-'+label+'.request.json')).write_bytes(b+b'\n');(root/(name+'-'+label+'.result.json')).write_bytes(raw)
        return obj
    req={'steps':steps+[{'op':'finite','input':p}],'outputs':list(range(len(steps)+1))}
    res=call('base',core,req); assert [r['value']['records'] for r in res['results'][:-1]]==expected
    h=hashlib.sha256(pack([res['release'],req['steps'],req['outputs'],res['results']]).encode()).hexdigest()
    assert h==res['sha256'] and call('checked',core,dict(req,expected=h))==res
    localres=call('recovery',local,{'tool':'recovery','input':p}); fin=res['results'][-1]['value']
    assert fin['repair']['minimum']==localres['probe_search']['minimum']==1 and localres['collision']==fin['current']['collision']
    print(name,'finite minimum one additional binary test; checked digest',h)


if __name__=='__main__':
    for name,case in [('boundary',qubit_panel()),('split',split_panel()),('qutrit',qutrit_panel())]:
        if len(sys.argv)>1: replay(name,case,*sys.argv[1:])
