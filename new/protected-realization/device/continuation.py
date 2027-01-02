"""29-site continuation compiler. One clean site for the chart load."""
from circuits import *
X=[10,9,11,12,13,14,15,16]
Y=[17,7,18,19,20,21,22,23]
def linear(f):return sum(f(u)<<i for i,u in enumerate(E))
def cov(v):return linear(lambda y:B(v,y))
def prod(U,L,R,target):
    # two independent linear binary controls, exposed via reversible row addition
    a=next(bits(L))
    RR=R^L if R>>a&1 else R
    b=next(bits(RR))
    w=[('CX',U[i],U[a]) for i in bits(L^(1<<a))]
    w+=[('CX',U[i],U[b]) for i in bits(RR^(1<<b))]
    if R>>a&1:w+=[('CX',U[a],U[b])]
    return w+[('CCX',U[a],U[b],target)]+w[::-1]
def load():
    # j, a, w, c, d. At this point p is still a linear read of x.
    q=prod(X,cov(1),cov(7),0)
    for site,C,target in [(8,[X[i] for i in bits(cov(32))],1),
                          (Y[5],[Y[6]],3),(Y[1],[Y[i] for i in bits(cov(7)^2)],6)]:
        tmp=[('CX',u,site) for u in C]
        q+=tmp+[('CCX',0,site,target)]+tmp[::-1]
    f=prod(Y,cov(1),linear(lambda y:eta(1,y)),28)
    f+=prod(Y,cov(7),linear(lambda y:eta(7,T(1,y))),28)
    q+=f+[('CCX',0,28,4)]+f[::-1]
    q+=[('CX',9,11),('CX',13,9),('CX',16,9),('CX',1,9),('CX',4,17),('CX',7,18)]
    q+=[('X',i) for i in bits(base)]+[('CX',0,i) for i in bits(mask)]
    return q
def ordinary(a):
    q=prod(Y,cov(a),linear(lambda y:eta(a,y)),5)
    if a==1:
        # d=1+h+k+hk, e increment f+h*r
        q+=[('X',8)]+[('CX',X[i],8) for i in bits(cov(6))]+prod(X,cov(1),cov(7),8)
        q+=[('CX',X[i],2) for i in bits(cov(2))]+prod(X,cov(1),cov(34),2)
    for U in [X,Y]:
        q+=[('CX',U[i],U[a.bit_length()-1]) for i in bits(cov(a))]
    return q
def ccx(c,a,b,t):
    c.h(t)
    for v,j in [(b,-1),(a,1),(b,-1),(a,1)]:
        c.cx(v,t);c.z(t,j/4)
    c.z(b,.25);c.h(t);c.cx(a,b);c.z(a,.25);c.z(b,-.25);c.cx(a,b)
def translate(q,n=29):
    c=Seq(n)
    for o,*w in q:
        if o=='CX':c.cx(*w)
        elif o=='CCX':ccx(c,*w)
        else:c.x(*w,1)
    return c
def simulate(q,v):
    v=v.copy()
    for o,*w in q:
        t=1
        for i in w[:-1]:t=t&(v>>i)
        v^=t<<w[-1]
    return v
def raw(g,r):
    return sum((g>>i&1)<<p for i,p in enumerate(X+[8,2]))|sum((r>>i&1)<<p for i,p in enumerate(Y+[5]))
def run(out):
    lab=load()
    rows=np.array([raw(g,r) for g,r in product(CTRL,range(512))],dtype=np.int64)
    labels=np.array([encode(g,r) for g,r in product(CTRL,range(512))],dtype=np.int64)
    assert np.array_equal(simulate(lab,rows),labels)
    assert np.array_equal(simulate(lab[::-1],labels),rows)
    c=Seq(3);ccx(c,0,1,2)
    U=c.circuit(False).get_unitary()
    assert np.allclose(U,U[0,0]*np.eye(8)[[0,1,2,3,4,5,7,6]])
    stats={}
    qdir=out/'extra';qdir.mkdir(exist_ok=True)
    for a in ['load','unload',*E]:
        if a=='load':q=lab
        elif a=='unload':q=lab[::-1]
        else:
            q=lab[::-1]+ordinary(a)+lab
            result=simulate(q,labels).reshape((480,512))
            ci={g:i for i,g in enumerate(CTRL)}
            expected=labels.reshape((480,512))[[ci[ctrl(a,g)] for g in CTRL],:][:,[P(a,r) for r in range(512)]]
            assert np.array_equal(result,expected)
        c=translate(q)
        if isinstance(a,int):
            c.turn(a,.5,24)
            u=translate(ordinary(a));u.turn(a,.5,24)
            stats['raw_'+str(a)]=[sum(o[0]=='CCX' for o in ordinary(a)),sum(o[0]=='ZZ' for o in u.ops)]
            (qdir/f'raw_{a}.qasm').write_text(circuit_to_qasm_str(u.circuit(False),header='hqslib1'))
        stats[a]=[sum(o[0]=='CCX' for o in q),sum(o[0]=='ZZ' for o in c.ops)]
        name='port_'+str(a)
        circ=c.circuit(False)
        (qdir/(name+'.qasm')).write_text(circuit_to_qasm_str(circ,header='hqslib1'))
        # PyTKET's QIR profile is intended for complete programs with terminal reads.
    print('245760 loads, inverses; 1966080 ordinary updates; CCX and native ZZ counts',stats)
    (out/'extra_costs.json').write_text(json.dumps(stats)+'\n')
if __name__=='__main__':run(Path(sys.argv[1]))
