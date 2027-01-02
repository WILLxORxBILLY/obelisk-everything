from itertools import permutations

def weight(word):
    return bin(word).count("1")

def group_masks(c):
    return [((1<<c)-1) << (c*i) for i in range(3)]

def verify(c):
    n=3*c
    groups=group_masks(c)
    targets=[tuple(j for j in range(3) if i!=j) for i in range(3)]
    slot=lambda i,j:i*c+targets[i].index(j)
    partners={}
    for i in range(3):
        for j in targets[i]:
            partners[slot(i,j)]=slot(j,i)
    def dress(z):
        return sum(((z>>a)&1)<<b for a,b in partners.items())
    def even_plane(z):
        vals=[weight(z & group)%2 for group in groups]
        return len(set(vals))==1
    shortening=[(dress(z),z) for z in range(1<<n) if even_plane(z)]
    ports=[sum(groups)^m for m in groups]
    dmin=[min(weight((x^p)|z) for x,z in shortening) for p in ports]
    assert dmin==[2*c-1]*3
    images=[{((x>>i)&1)|(((z>>i)&1)<<1) for x,z in shortening} for i in range(n)]
    assert sum(len(a)==4 for a in images)==6
    for p in permutations(range(3)):
        perm=[0]*n
        for i in range(3):
            for j in targets[i]:
                perm[slot(i,j)]=slot(p[i],p[j])
            for t in range(2,c):
                perm[i*c+t]=p[i]*c+t
        def move(word):
            return sum(((word>>i)&1)<<perm[i] for i in range(n))
        assert all(move(port)==ports[p[i]] for i,port in enumerate(ports))
        # Check the graph shear itself against every standard basis vector.
        assert all(move(dress(1<<i))==dress(1<<perm[i]) for i in range(n))
    print('mixed matching flag',c,n,'local distance',dmin[0],
          'rank-two-shortening sites',sum(len(a)==4 for a in images))

for c in range(3,7):
    verify(c)
