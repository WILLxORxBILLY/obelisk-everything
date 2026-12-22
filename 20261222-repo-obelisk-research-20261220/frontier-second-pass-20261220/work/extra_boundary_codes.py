from itertools import combinations
from sympy import primerange

def basis(rows):
    ret={}
    for m in rows:
        while m:
            key=m.bit_length()
            if key not in ret:
                ret[key]=m
                break
            m^=ret[key]
    return ret

def inside(mask,pivots):
    while mask:
        key=mask.bit_length()
        if key not in pivots:
            return False
        mask^=pivots[key]
    return True

def binary_parity(a,b):
    return bin(a&b).count('1')%2

def line_code(k,d):
    points=range(1,1<<k)
    lines=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(points,2)})
    sites={}
    xrows,zrows=[],[]
    ports={}
    accum={t:[] for t in points}
    def add_site(id):
        mask=1<<len(sites)
        sites[id]=mask
        return mask
    for line in lines:
        local={p:0 for p in line}
        private={p:add_site((line,(p,),0)) if d%2 else 0 for p in line}
        first=[]
        for pair in combinations(line,2):
            slot=[add_site((line,pair,j)) for j in range(d//2)]
            first.append(slot[0])
            xrows.extend(x^y for x,y in zip(slot,slot[1:]))
            for p in pair:
                local[p]^=sum(slot)
            if d%2:
                xrows.append(slot[0]^private[pair[0]]^private[pair[1]])
        if d%2:
            zrows.append(sum(private.values()))
        else:
            xrows.append(sum(first))
        for p in line:
            ports[(line,p)] = local[p]^private[p]
            accum[p].append(ports[(line,p)])
    for masks in accum.values():
        zrows.extend(x^y for x,y in zip(masks,masks[1:]))
    n=len(sites)
    assert n==3*((d+1)//2)*len(lines)
    xp,zp=basis(xrows),basis(zrows)
    assert n-len(xp)-len(zp)==k
    assert not any(binary_parity(x,z) for x in xrows for z in zrows)
    assert max(bin(x).count('1') for x in xrows+zrows)==2*d
    assert max(sum((m & x)!=0 for x in xrows+zrows) for m in sites.values())<=6
    for control,target in ((a,b) for a in range(k) for b in range(k) if a!=b):
        def g(p):
            return p ^ ((1<<target) if (p>>control)&1 else 0)
        def gtuple(value):
            return tuple(sorted(g(p) for p in value))
        images=[sites[(gtuple(line),gtuple(group),i)] for line,group,i in sites]
        def move(mask):
            return sum(images[i] for i in range(n) if (mask>>i)&1)
        assert all(inside(move(x),xp) for x in xrows)
        assert all(inside(move(z),zp) for z in zrows)
        assert all(move(m)==ports[(gtuple(line),g(p))] for (line,p),m in ports.items())
    DX=(1<<(k-2))*((1<<(k-1))-1)
    for line in lines:
        values=[ports[(line,p)] for p in line]
        if d%2:
            relation=values[0]^values[1]^values[2]
            assert all(min(bin(w).count('1'),bin(w^relation).count('1'))==d for w in values)
        else:
            assert values[0]^values[1]^values[2]==0
            assert all(bin(w).count('1')==d for w in values)
    print('verified line construction',n,k,(DX,d),'check weight',2*d)

for k,d in [(3,2),(3,3),(3,4),(3,5),(3,6),(4,2),(4,3),(4,4),(4,5)]:
    line_code(k,d)

def large_prime_factors(b,k):
    small=list(primerange(2,b+1))
    for j in range(1,k+1):
        part=(1<<j)-1
        for p in small:
            while part % p == 0:
                part//=p
        yield part

for d,k0 in ((2,8),(3,9),(4,13),(5,14),(6,15)):
    b=(2*d-1)**2
    R=1
    for k,part in enumerate(large_prime_factors(b,b),1):
        R*=part
        if k<k0:
            continue
        minimum=((d+1)//2)*((1<<k)-1)*((1<<(k-1))-1)
        assert R>=minimum and (1<<(k-2))*((1<<(k-1))-1)>=d
        if k==k0:
            print('verified sufficient threshold',d,k,minimum,'R/minimum=',R/minimum)
