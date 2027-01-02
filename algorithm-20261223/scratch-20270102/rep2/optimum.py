from decimal import Decimal as Dm, getcontext
from math import comb
getcontext().prec=40
def law(t):
    t=Dm(t); T=[Dm(comb(8,j))*t**j*(1-t)**(8-j) for j in range(9)]; r=t/(1-t)
    D=lambda s:7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
    s=Dm(1)/18
    if D(s)<0:
        lo,hi=Dm(1)/18,Dm(1)/8
        for _ in range(140):
            mid=(lo+hi)/2
            if D(mid)<0: lo=mid
            else: hi=mid
        s=(lo+hi)/2
    c=2*r/(1+14*r); b=min(s,c)
    z=[1-7*b,Dm(1)/8,b,Dm(1)/8,(1-3*s)/5,Dm(1)/8,s,Dm(1)/8,1-7*s]
    P=sum(T[j]/z[j] for j in range(9))-1
    return P,s,b,c
P,s,b,c=law("0.2")
print("t=1/5: P =",str(P)[:18],"| P/28 =",str(P/28)[:18],"| s =",str(s)[:14],"b =",str(b)[:14])
lo,hi=Dm("0.0001"),Dm("0.2")
for _ in range(140):
    mid=(lo+hi)/2; _,s_,b_,c_=law(mid)
    if c_<s_: lo=mid
    else: hi=mid
print("switch where 2r/(1+14r) reaches s:",str((lo+hi)/2)[:16])
def D18(t):
    t=Dm(t); T=[Dm(comb(8,j))*t**j*(1-t)**(8-j) for j in range(9)]; s=Dm(1)/18
    return 7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
lo,hi=Dm("0.0001"),Dm("0.2")
sgn=D18(lo)>=0
for _ in range(140):
    mid=(lo+hi)/2
    if (D18(mid)>=0)==sgn: lo=mid
    else: hi=mid
print("where D(1/18) changes sign:",str((lo+hi)/2)[:16], "| sign below:", "nonnegative" if sgn else "negative")
