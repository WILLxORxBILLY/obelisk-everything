"""Lower certificate for the synchronous threshold / live chart / mask architecture."""
from guard import *
def equations(A,counts,L,c,F):
    # z identifies a base prefix. Vertical four-flats are already excluded.
    B={};data=[]
    for z in range(128):
        if len(c[z])<2 and z not in F:continue
        R=int(len(c[z])==2)<<40
        for x in c[z]:
            R^=x
            R^=1<<(10+(x&15))
            R^=sum(int(((x>>4)%(2**i))<(counts[x%16]%(2**i)))<<(25+i) for i in range(1,7))
        if z in F and c[z]:R^=(z|128)<<32
        if not R:continue
        p=1<<len(data);data.append((z,R))
        while R&((1<<40)-1):
            t=R&-R
            if t not in B:B[t]=(R,p);break
            r,h=B[t];R^=r;p^=h
        if R==1<<40:
            used=[z for j,(z,y) in enumerate(data) if p>>j&1]
            red=0
            for z,y in data:
                if z in used:red^=y
            assert red==1<<40
            return used
    raise AssertionError('consistent chart')
def bound():
    raw=struct.unpack('<8192Q',Path('../discovery-uniform/deploy/raw.bin').read_bytes())
    A=[x for x in range(1024) if any(y!=(x<<48) for y in raw[x*8:x*8+8])]
    counts=[sum(x%16==i for x in A) for i in range(16)]
    sizes=collections.Counter();cert=[]
    for G in spaces(A,10):
        L=basis(G,10); c=collections.defaultdict(list)
        for x in A:c[at(L,x)].append(x)
        Q={x for x in range(128) if len(c[x])<2}
        empty=sum(not c[x] for x in Q);assert empty<8
        flats=list(affine(Q,4));sizes[empty,len(flats)]+=1
        for F in flats:
            assert len(F)==16
            cert.append([G,L,sorted(F),equations(A,counts,L,c,F)])
    print(sizes,collections.Counter(len(z[-1]) for z in cert))
    assert len(cert)==512 and sum(sizes.values())==1024
    dump('refutations.json',cert)
if __name__=='__main__':bound()
