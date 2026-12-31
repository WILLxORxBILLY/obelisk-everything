"""Sharp extension witnesses. Verify by traversing every affine completion."""
from audit import *

def row(d,u,v):return sum(1<<i for i,(x,y) in enumerate(combinations(axes(d),2)) if bool(x&u and y&v)!=bool(x&v and y&u))
def dep(d,qs):
    mat={}
    for u,v in qs:
        a=row(d,u,v)
        while a:
            i=a.bit_length()-1
            if i not in mat:mat[i]=a;break
            a^=mat[i]
    N=d*(d-1)//2
    if len(mat)<N-d//2:return None
    g=sorted(mat.items())
    out=[sum(1<<k for k,(a,b) in enumerate(combinations(axes(d),2)) if standard(a,b))]
    for j in range(N):
        if j in mat:continue
        z=1<<j
        for i,m in g:z+=parity(m&z)<<i
        out.extend([a^z for a in out])
    for c in out[1:]:
        tri={}
        for w in matrix(d,c):
            while w:
                i=w.bit_length()-1
                if i not in tri:tri[i]=w;break
                w^=tri[i]
            else:break
        if len(tri)==d:return None
    return len(g),len(out)

def extra(d):
    if d==10:
        return [943,1011,891,990,1005,766], [
            (1,943),(128,1005),(512,990),(512,1005),(64,990),(2,1011),(128,766),
            (64,1011),(64,943),(512,891),(256,512),(512,1011),(4,990),(256,990),
            (32,990),(4,891),(2,1005),(4,766),(256,766),(256,891),(8,1005),(1,2),
            (16,766),(16,1005),(4,8),(128,1011),(512,943),(128,891),(8,766),
            (16,943),(1011,891),(32,891),(8,943),(256,1011),(1,891),(1,1011),
            (2,943),(128,990),(16,32),(256,943)]
    if d==6:
        return [5,19,63],[(1,2),(1,19),(1,63),(2,5),(2,19),(2,63),(4,8),(8,5),
                          (8,63),(32,19),(32,63),(5,19)]
    ns,qs=extra(d-2)
    s=1<<(d-2);u=[s-1+s,s-1+2*s]
    return ns+u, qs+[(x,y) for x in axes(d-2) for y in u]

if __name__=='__main__':
    for d in [6,8,10,12,14]:
        ns,qs=extra(d)
        assert len(set(axes(d)+ns))==d+len(ns)
        assert len(ns)=={6:3,8:5,10:6,12:8,14:10}[d]
        assert all(0<y<1<<d for y in ns)
        assert all(x in axes(d)+ns and y in axes(d)+ns and standard(x,y) for x,y in qs)
        assert len(qs)==d*(d-2)//2
        assert dep(d,qs)==(len(qs),1<<(d//2))
        print('Dimension',d,'new names',len(ns),'positive probes',len(qs),'unique among',1<<(d//2))
