"""A8 mod m by complement pairing.  A8 = sum over the code's glue classes g of a8(g) (weight-8 words in the coset).  The code
contains g1 (all-ones class), so its classes pair up as {g, g + g1}.  Checks, over every pair of passing classes other than
{0, g1}: a8(g) + a8(g + g1) mod m; and a8(0) + a8(g1) mod m."""
import struct, sys, collections
def load(p):
    with open(p+'.bin','rb') as f:
        dim,g1=struct.unpack('<ii',f.read(8)); n=1<<dim; adm=f.read(n); a8=struct.unpack('<%di'%n,f.read(4*n))
    return dim,g1,adm,a8
for p in sys.argv[1:]:
    dim,g1,adm,a8=load(p); n=1<<dim
    for m in (2,3,6):
        c=collections.Counter()
        for g in range(1,n):
            h=g^g1
            if g<h and adm[g] and adm[h] and g!=g1: c[(a8[g]+a8[h])%m]+=1
        print('%-26s mod %d: pairs by sum: %s; base a8(0) + a8(g1) = %d'%(p,m,dict(sorted(c.items())),(a8[0]+a8[g1])%m))
