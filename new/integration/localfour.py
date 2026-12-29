"""Connected four-site neighborhoods of the doubled edge 13."""

def column(w,f,rows):
    z=0
    for a in w:
        k='ABEF'.index(a)
        if f>>k&1:
            z ^= 1<<k
            f ^= rows[k]
    return z

for b,u,v in [('34','ABEF','EFAB'),('14','AEBFE','EFAEB'),('24','ABEFA','BEFABEF')]:
    sites = list(map(set,['12',b,'13','13']))
    rows = [sum((len(x&y)%2)<<j for j,y in enumerate(sites)) for x in sites]
    r, = (j for j in range(8) if all(sum((j>>k&1) for k,t in enumerate(sites) if s in t)%2 for s in '1234'))
    def trace(w,t):
        l = ''
        for a in w:
            e = sites['ABEF'.index(a)]
            if len(e&t)==1:
                l += a
                t = t^e
        return l,t
    for t in sites[::2]:
        assert trace(u,t)==trace(v,t)
    difference = [column(u+v[::-1],j,rows) for j in (1,2,4,8)]
    print(b,u,v,'logs',*(trace(u,t)[0] for t in sites[::2]),'r',r,'relative columns',difference)
    for f in range(16):
        assert column(u+v[::-1],f,rows)==(r*((12&f).bit_count()%2) ^ 12*((r&f).bit_count()%2))
