"""Exact rational fold using ratio coordinates. Binary circuits over other/change."""
from height import squarefree
def program(Net):
    # Inputs p, q (17 and 15 bits), inv selector: 0 -> factors p,q, 1 -> p,1/q
    # Outputs ratio (a,b), depth (2*b,a+b) without reduction.
    n=Net(33)
    def x(a,b):return n.gate('other',a,b)
    def mul(a,b):return n.gate('change',a,b)
    def mux(k,a,b):return x(a,mul(k,x(a,b)))
    def plus(A,B):
        out=[];h=0
        for a,b in zip(A,B):
            out.append(x(h,x(a,b)))
            h=x(h,mul(x(h,a),x(h,b)))
        return out
    p=list(range(2,19));q=list(range(19,34));k=34
    top=[mux(k,t,int(i==0)) for i,t in enumerate(q)]
    bottom=[mux(k,int(i==0),t) for i,t in enumerate(q)]
    A=[0]*32
    for i,t in enumerate(top):
        A=plus(A,[0]*i+[mul(t,r) for r in p]+[0]*(15-i))
    return n,A+bottom+[0]+bottom+plus(A,bottom+[0]*17)
def test(cases,Net,a,run):
    n,out=program(Net)
    data=[];want=[]
    for c in cases:
        for m in c['used']:
            num,den=c['menu'][m]
            if den>1:p,q,k=num,den,1
            else:
                f=squarefree(num);assert len(f)<=2
                p,q,k=f[0],f[-1] if len(f)>1 else 1,0
            assert 1<=p<131072 and 1<=q<32768
            data.append(p+(q<<17)+(k<<32))
            want.append(num+(den<<32)+(2*den<<47)+((num+den)<<63))
    result=run('Ratio',n,data,out,a)
    assert result==want

