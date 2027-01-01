"""Construct the active optimum first. Compare the family with exhaustion separately."""
from itertools import permutations
from reuse import H,native,dump,sys,Path,json
from discover import column,pack
from returns import domain
from transport import swap
I=range(4)
D=domain(4)
def bit(x,i):return (x>>i)&1
def dot(x,m):return (x&m).bit_count()&1
def build(order,h=0):
    a,b,c,d=order
    p=(1<<a)|(1<<b)
    q=(1<<a)|(1<<c)
    def flip(x,j):
        return bit(x,a)^bit(h,j)^(dot(x,p)&bit(q,j))
    g={1<<i:int(i in (a,d))^bit(h,i) for i in I}
    F={}
    for i in I:
        for j in I:
            if i==j:continue
            x=1<<i
            z=x^(1<<j)
            f=F[i,j]=flip(x,j)
            assert flip(z,j)==f
            assert g.setdefault(z,int(i<j)^g[x]^f)==int(i<j)^g[x]^f
    return pack(g[x]^g[D[0]] for x in D[1:]),tuple(F.values()),g
def main():
    tag,F,g=build(I)
    assert g[5]==0
    rows=[]
    for x in D:
        pair=([4] if x.bit_count()==1 else [])+[i for i in I if bit(x,i)]
        for j in I:
            if (4 in pair)==(j in pair):continue
            u,v=swap(j,4,pair)
            y=x^(1<<j)
            for s in (0,1):
                target=s^g[x]^g[y]^int((u+1)%5>(v+1)%5)
                rows.append((bit(x,0),bit(x,1),int(j==0),int(j==2),s,target))
    assert len(rows)==48
    source=H+''.join(f'read {a} = {column(pack(z),len(rows))}\n'
                     for a,z in zip(['a','b','u','v','s','goal'],zip(*rows)))
    native('Direct',source+'''read zero = other(a,a)
read nextbit = other(other(s,a),change(other(a,b),other(u,v)))
prove force(zero,0,other(nextbit,goal),0)
''')
    # Validation only. Neither synthesis nor execution needs these loops.
    family={};sizes=set()
    for h in range(16):
        for order in permutations(I):
            k,f,_=build(order,h)
            assert family.setdefault(k,f)==f
    assert len(family)==len(set(family.values()))==192
    assert sorted(family)==json.loads(Path(sys.argv[1]).read_text())['one']
    for f in family.values():
        t=dict(zip(permutations(I,2),f))
        sizes.add(len({tuple(t[i,j] for i,j in permutations(o,2)) for o in permutations(I)}))
    assert sizes=={12,24}
    dump('direct.json',dict(tag=tag,reference=g,truth=F,optimal=len(family),orbits=sorted(sizes)))
if __name__=='__main__':main()
