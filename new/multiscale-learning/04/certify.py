"""Outward rounded inequalities for the continuous device. Binary64 data treated as exact."""
import json, math
from pathlib import Path
from flint import arb as R, acb, arb_mat, acb_mat, ctx
ctx.prec=160
raw=json.loads(Path('matrices.json').read_text())
U,H=(arb_mat(raw[key]) for key in ('U','H'))
I=arb_mat([[int(i==j) for j in range(18)] for i in range(18)])
assert H==H.transpose()
W=U.transpose()*U
assert max(sum(abs(W[i,j]) for j in range(6)) for i in range(6))<R('1.8')
f=W[1,1].sqrt()
assert R('.99999')<f<R('1.00001')
rt=R(2).sqrt()
C=arb_mat([[(U[i,j//2*2]+(-1)**j*U[i,j//2*2+1])/rt for j in range(6)] for i in range(18)])
G=acb_mat(C.transpose())*(acb_mat(I)+acb_mat(H)*acb(0,R(1)/720000)).inv()*acb_mat(C)
J=C.transpose()*C
for i in range(6):
    assert J[i,i]<R('0.209' if i%2 else '1.792')
    assert sum(abs(J[i,j]) for j in range(6) if j!=i)<R('.0003')
    assert sum(abs(G[i,j]) for j in range(6) if j!=i)<R('.00028')
    assert sum(abs(G[i,j]) for j in [1,3,5] if j!=i)<R('.000021')
    for n in range(-100,100):
        t=(R(n)/100).union(R(n+1)/100)
        inv=1/(1-(-1)**i*G[i,i]*t/6)
        assert abs(inv)<R('1.43')
        assert R('.20' if i%2 else '1.37')<abs(G[i,i]*inv)<R('.217' if i%2 else '2.56')
for sign,center,eps in [(1,'1.3','.05'),(-1,'.83','.02'),(0,'.83','.58')]:
    lo,hi=(R('.95').tanh(),R('1.55').tanh()) if sign else (R(-1),R(1))
    for n in range(512):
        t=(lo+(hi-lo)*n/512).union(lo+(hi-lo)*(n+1)/512)*(sign or 1)
        r=sum(G[i,i]/(1-(-1)**i*G[i,i]*t/6) for i in range(2))/(2*f*f)
        assert abs(r-R(center))<R(eps)
# Conservative margins on the drive box and static fixed point.
a=R('.45')/rt/f
assert (R('1.792')+R('.209')+R('.0006'))*a*a+2*R('.2093')*24**2<256
assert R('1.7923')*R('3.6')**2<R('.2093')*24**2
off=R('1.43')*R('.00028')
assert (R('21.504')+24*off)/(1-off/6)<R('21.54')
assert off*(R('8.4')+R('21.54')/6)+R('1.43')*R('.000021')*24<R('.006')
assert R('1.7923')*(R('8.4')**2+R('3.6')**2)+R('.2093')*R('18.2')**2+1<256
assert R('21.54')**2+R('3.96')**2+R('9.24')**2+R('.006')**2+2*(a*R('2.56')+R('.006'))**2<576
assert R('.217')*R('18.2')+R('.006')<R('3.96')
assert R('2.56')*R('3.6')+R('.006')<R('9.24')
assert R('.9')*R('24.001')**2+R('26.02')<546
assert 24*R(3).cosh()**2>546
def transient(velocity):
    return 48*R('-20.16').exp()+R('.00371')/R('.7')+R('.001')+(10+R('.225')*24*velocity)/R('.7')/504000
assert transient(546)<R('.016') and transient(264)<R('.0109')
assert (R('21.54')+R('1.35')*R('.02'))**2/2+R('26.02')<264
assert R('.006')+R('1.35')*R('.0109')<R('.025')
assert (R('.0109')+rt*R('.006')/f)/R('.4')<R('.05')
assert ((R('4.11')-R('.025'))**2-R('.025')**2)/2>7
assert (R('2.56')*a+R('.025'))**2/2<R('.38')
assert ((R('1.37')*R('4.1')-R('.025'))**2-(R('.217')*R('18.2')+R('.025'))**2)/2>7
assert ((R('.2')*R('17.8')-R('.025'))**2-R('.025')**2)/2>6
def rhs(u,d):
    return u-u**3+d/u.cosh()**2
def travel(d,last):
    val=R(0)
    for i in range(-3000,last):
        v=rhs((R(i)/1000).union(R(i+1)/1000),d)
        assert v>0
        val+=1/v/1000
    return val.upper()
t1=travel(R('3.98'),1100)
d=2*R('1.1').tanh()**2-R('.4')
t2=travel(d,1050)
assert t1<R('1.6') and t2<R('5.3') and rhs(R('1.5'),R('2.4'))<R('-1.4')
assert R('.45371')/R('.7')+R('.001')+24*R('-40.32').exp()<R('.6495')
assert R('.9')*R('.6495')**2<R('.38')
kick=R('.00008')*R('26.92')+R('.9')*(48+288)/504000
assert kick<R('.031')
assert kick+546*R('.00001')<R('.009')
assert rhs(R(1),2*R(1).tanh()**2-R('.4'))>0
assert rhs(R('.95'),2*R('.95').tanh()**2-R('.4'))>0
# Direct reflection and incoherent intensity tap. Guard compensator, marked race, OU.
p=R('.9')*R('.36')**2
m=R('.9')*R('.0315')
P=R('1.1')*R('.08')**2+R('.001')
M=R('1.1')*R('.0315')+R('.001')
assert p>3*M and m>3*P
assert (m-P)*6/R('.83')*R('.4')**2>R('.023')
assert (p-M)*6/R('.83')*R('.4')**2>R('.023')
assert m*6/R('.83')*R('.4')**2>R('.032')
guard=6/R('.83')*(R('.00008')*(R('1.1')*R('24.4')**2+R('.45')**2*(R('.001')+M))
    +8*R('.45')**2*(R('1.1')*R('.64')**2+R('.001')+M))
assert guard<7
tail=1-R(-7).exp()*sum(R(7)**i/math.factorial(i) for i in range(32))
risk=tail+R(1)/(1+3**16)
assert risk<R('2.33e-8')
ou=216*720000*10**6*(-R(720000)/144/R('3.5')**2/(R(2).exp()-1)).exp()
assert ou<R('1e-13')
print(json.dumps(dict(precision=ctx.prec,travelUpper=[float(t1),float(t2)],kick=float(kick),
    transient=[float(transient(i)) for i in (546,264)],guard=float(guard),early=float(tail),
    risk=float(risk),OU=float(ou),diag=[[float(G[i,i].real),float(G[i,i].imag)] for i in [0,1]]),indent=2))
