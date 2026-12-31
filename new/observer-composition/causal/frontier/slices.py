"""Direct finite audit of both parity slices in the chosen proof coordinates."""
from itertools import product
V=range(64)
def dot(x,y):return (x&y).bit_count()&1
def q(x):return (x&(x>>1)&5).bit_count()&1
def b(x,y):return q(x)^q(y)^q(x^y)
def sliceL():
    for a,d,e in product(range(8),repeat=3):
        # Columns of the cross block from L to the remaining three axes.
        values=[a,d,e,a^d,a^e,d^e,a^d^e]
        if 0 in values:continue
        for k in range(64):
            yield (a|(d<<3)|(e<<6)|(k<<9)),[dot(x, (a if x&8 else 0)^(d if x&16 else 0)^(e if x&32 else 0))^dot(k,(x>>3)|((x>>3)&(x>>4)&1)<<3|((x>>3)&(x>>5)&1)<<4|((x>>4)&(x>>5)&1)<<5) for x in V]
def sliceU():
    for X,Y,r,w in product(range(16),range(16),[0,2,8,10],range(2)):
        Z=1^b(X,Y)
        v=q(X)^dot(r,X)
        row=X|(Y<<4)|(Z<<8)|(r<<9)|(v<<13)|(w<<14)
        # Raw role charges on axes 1 and 4 are zero.
        yield row,[q(x)^dot(r,x)^((b(X,x)^v) if x&16 else 0)^((b(Y,x)^w) if x&32 else 0)^(Z if x&16 and x&32 else 0) for x in V]
for rows,volume,degree in [(sliceL(),10752,3),(sliceU(),2048,6)]:
    bits=bytearray(32768);seen=set()
    for index,word in rows:
        assert sum(word)==28 and not bits[index]
        bits[index]=1;seen.add(bytes(word))
    assert len(seen)==volume
    for i in range(15):
        for v in range(32768):
            if v>>i&1:bits[v]^=bits[v^(1<<i)]
    d=max(i.bit_count() for i,v in enumerate(bits) if v)
    assert d<=degree
    print('15-coordinate promise slice',volume,'distinct plus charts, indicator degree',d)
