import math
# explicit tail bound from ready_many: k >= N^1.5/C, C=2M sqrt(2M), N>=max(2Ms, 8M^3)
for M,s in ((3,2),(4,2),(15,4)):
    C=2*M*math.sqrt(2*M)
    N0=max(2*M*s,8*M**3)
    print(M,'C',round(C,1),'from N',N0,' t(n)<=2C/sqrt(N-1): at N=1e4',2*C/99.99,'1e6',2*C/1e3)
print([ (a,round(math.exp(-math.pi/(4*a)),4)) for a in (1,2,5,10,20,50)])
