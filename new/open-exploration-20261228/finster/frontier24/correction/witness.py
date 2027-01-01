from fractions import Fraction as Q
from math import isqrt
import json, hashlib, sys
data=sys.stdin.buffer.read()
assert __debug__ and hashlib.sha256(data).hexdigest()=='565fea3833058f58bbc90279e318d0adc925530155e5d54589736254df5ddb24'
K=json.loads(data)['K']
w,m,d=map(Q,['.941','.0233265','.08'])
t=(1-w*w)/2-d*d-m
x=t-m+w*d
assert t>m>0 and x>0 and x*x>d*d*(1-2*d*d) and (w-2*d)**2+2*d*d<1
S=1+w*w; U=t*t;Y=m*m
cap=U*((w-d)**2+2*m)+Y*((w+d)**2+2*t)
E2=x*x+d*d*(1-d*d)
n=10**60
q=isqrt(2*n*n)
def vals(key):
 I,T=K[key]
 u=[(2*x)**i*d**j*w**k for i,j,k in I]
 aa,bb=[sum((1+(i!=j))*u[i]*u[j]*Q(v[r]) for i,j,*v in T) for r in (0,1)]
 return sorted(aa+bb*Q(a,n) for a in (q,q+1))
(A,a),(B,b),(C,c),(D,h),(J,j),(R,r),(O,o),(Z,z)=map(vals,'ABCDEFGR')
assert Z>0
lo=O+R+(D-Q(173,200))*S*S+A*S**3+Z*E2
hi=o+r+(h-Q(173,200))*S*S+a*S**3+z*E2
P=2-h+J-(2*a-B)*S;p=2-D+j-(2*A-b)*S
G=A-b+C;g=a-B+c
assert P>1 and G>0
lower=lo+P*S*S/4+(G+2*P/S)*cap
assert cap<S*m*t and lower>Q(34,10**6)
mu=8
upper=hi+p*S*S/4+mu*cap+(p+(g-mu)*S/2)*2*m*t+(mu-G)**2*(U-Y)**2/(4*P)
assert upper< -Q(60,10**6)
s1=(w+d)**2+2*t
s2=(w-d)**2+2*m
assert s1+s2==S and s1>s2
r1=(w+d)**2+4*t
r2=(w-d)**2+4*m
assert r1-r2-4*d*d>0 and (r1-r2-4*d*d)**2>16*d*d*r2
e2=U+Y+s1*s2
gap0=-(hi+p*e2+g*cap)
gap1=-(lo+P*e2+G*cap)
assert Q('0.03302658790336')<gap0<=gap1<Q('0.03302658790337')
assert S*S/4>4*t*m
assert p+(g-mu)*S/2<0<G+2*P/S
assert D-a*S>Q(1,10) and D+J-b*S-g*t>Q(2,10) and 8*U<S/5
# Opposite pole. e3 nonnegative, e2 bounded by S²/4+U+Y.
Pneg=2-D+j+(2*a-B)*S
other=o-R*(S+w*w)+(h-Q(173,200))*S*S-A*S**3+z*E2+Pneg*(S*S/4+U+Y)
assert A>0 and B>0 and R>0 and Pneg>0 and other< -Q(1,2) and U<S*t
print("small-multiplier lower obstruction > 34/10^6")
print("mu=8 positive-pole residual < -60/10^6; opposite pole < -1/2")
print("actual L-K in (0.03302658790336, 0.03302658790337)")
