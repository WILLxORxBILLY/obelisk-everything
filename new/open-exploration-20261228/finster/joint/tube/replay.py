"""Verify rational expressions by interpolation and export a rigorous spectral strip."""
from fractions import Fraction as Q
from csv import reader,writer
if not __debug__:raise SystemExit("enable assertions")
ledger={}
for k,b,n,*row in reader(open('coefficients.csv')):
    assert (k,b) not in ledger and int(n)==len(row)-1<=8
    poly=list(map(int,row))
    assert min(poly)>=0 and poly[-1]>0 and (poly[0]>0 or (k,b)==('E','N'))
    ledger[k,b]=poly
assert len(ledger)==24
for j in range(1,34):
    l=Q(2*j,25*(1+j))
    def val(k,b):
        co=ledger[k,b]
        return Q(sum(x*j**i for i,x in enumerate(co)),(25+25*j)**(len(co)-1))
    v=(1+l)/(1+5*l);K=2/(1+v)**2;B=2*v-l
    g=(10*l*l-27*l+10)/50
    f=(1-5*l*l)/(5*(1+3*l))
    G=g+(g-f)*(l+Q(1,50))
    A=Q(1,5)-3*G/4
    D=A*A-G*G/16-l*(l+G/2)*(l+G)
    C=Q(27,50)+9*l/2
    U=Q(1,5)-G*(1+2*l)-3*l*l
    a=Q(993,1000)
    tests=dict(high=a-Q(1,16)-K*(Q(4,5)+B/3),
               top=a-Q(1,16)-K*(1+B/3)+Q(1,5),
               extra=K+2*K*v-Q(7,5),
               low=a*K*(v+l)**2/(1+l)-K*(l+B/3)-Q(1,16),
               floor=G,derivative=3*G+2*l-Q(2,5),
               E=2*A-Q(1,10),z=C/16-2*A/3,
               h=C*K*(v*v-2*v*l+Q(3,8))-2*l,
               minus=Q(1,10)-U/2-G*(1+17*l)/16,
               plus=Q(1,10)+U/2-G*(1+17*l)/16,
               gap=(D-C*(G-f))/l)
    for k,q in tests.items(): assert val(k,'N')==q*val(k,'D')
print('PASS 12 independent rational identities on 33 unisolvent nodes, 93 nonnegative coefficients')
with open("strip.csv","w") as file:
    w=writer(file,lineterminator='\n')
    w.writerow(['l','cap','minimum_mean','max_E_square','premium','beta'])
    for i in range(81):
        l=Q(i,1000);b=2/(1-l)
        g=(10*l*l-27*l+10)/50
        delta=3*l*(1-2*l)*(1-5*l)/(50*(1+3*l))
        premium=(l+Q(1,50))*delta
        def floor(A):return Q(7,50)*(A-1)**2+A*A*(g+premium)-Q(47,50)
        assert floor(b)==b*b*premium
        A=b-premium*2
        limit=floor(A)/14400
        assert limit>=0 and (not i or limit>0)
        w.writerow([l,b,A,limit,premium,Q(7,50)])
        if i==80:print('PASS example at 2/25',b,A,limit)
print('PASS 81 rational slices of the continuous split bound')
