"""Concrete paired graph + size accounting for a much larger symbolic witness."""
from gap_check import build_table, signed
from width_check import group, wire, run, loss, divider
import json
from pathlib import Path


def pow2(n):
    return 1 << (n-1).bit_length()


def paired():
    modulus=16
    primes=(17,19,23)
    eq=[(0,1),(1,1),(2,-1)]
    def free(g,u,ports):
        return g.tree(u,ports,[loss(5),divider(16),wire('r'),wire('r')])
    def filler(g,u,ports):
        return g.tree(u,ports,[wire('r')]*4)
    plans=[group([(primes[i],a*primes[i]%modulus) for i,a in eq],modulus,0),
           group([(primes[i],-a*primes[i]%modulus) for i,a in eq],modulus,0),
           ({'r'},free),({'r'},filler)]
    for y in [33760,32*17*19*23]:
        add=sum(signed(y,primes,modulus,[(i,k*a) for i,a in eq])[0] for k in [-1,1])
        want=16*y+add-y//32
        assert y%32==0
        run("Opposite tests Y="+str(y),plans,16,y,16,want,(3,3,11))


def check_size(data):
    # One four-wire subtree per signed group, one per single and one for the loss.
    p=data['p']
    k,h,m,b=data['K'],data['H'],data['M'],data['loss_depth']
    c,z,eqs=build_table(4,5,[1,0,1,0])
    for clause in [((0,0),(1,1),(2,0)),((1,0),(2,0),(3,1))]:
        eqs.append([(c[clause],1)])
    v,r=len(z),sum(map(len,eqs))
    assert len(p)==v and r==data['terms'] and len(eqs)==data['equations']
    assert h==pow2((64+k+v+r)**4) and m==16*k*h
    assert b+2*r+v+2<=h//8 and max(p)<(m+v+1)**2
    l=3*h//4
    groups=2*len(eqs)+1
    f=4*pow2(groups+m+v+l+1)
    total_moduli=2*sum(p[i] for eq in eqs for i,a in eq)+p[0]+groups*m+m*m+sum(p)+l*p[0]
    n0=3*(f-1)+3*groups+2*b+4*total_moduli
    n=2*n0
    q=pow2(32*(n+1))
    y=int(data['hub_leaf_hex'],16)
    threshold=q*f*(1<<b)*h
    assert (q+2*n)*f*y<=threshold and threshold==1<<(threshold.bit_length()-1)
    assert (k//2)*h<k*l and k*h//2<m
    print("Symbolic witness counts and bounds")
    print("F",f,"groups",groups,"precolor upper",n0,"N upper",n,"Q",q)
    print("u",threshold.bit_length()-1,"yes upper bits",((q+2*n)*f*y-1).bit_length(),
          "conditional no-case cutoff (bits)",threshold.bit_length()+1)


if __name__=='__main__':
    paired()
    check_size(json.loads((Path(__file__).parent/'evidence/gap.json').read_text())['witness'])
