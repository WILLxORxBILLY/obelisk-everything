"""Finite continuation model and sharp local substitution test."""
from study import small as M, four, save
from itertools import product

def future():
    bank=list(product(M.V,repeat=2))
    actions=[
        lambda x,y:(M.T(1,x),y),lambda x,y:(M.T(2,x),y),
        lambda x,y:(x,M.T(1,y)),lambda x,y:(x,M.T(2,y)),
        lambda x,y:(M.T(x,y),x),
        lambda x,y:(x,M.T(M.T(2,M.T(x,1)^1)^(M.T(x,1)^1),y))]
    perms=[[bank.index(A(*s)) for s in bank]for A in actions]
    assert all(sorted(p)==list(range(16))for p in perms)
    view=[M.B[1][y]for x,y in bank]
    assert bank[perms[5][13]]==(3,3) and perms[5][perms[5][13]]==13
    # Partition refinement. The next test set prepends every letter.
    c=view[:];counts=[len(set(c))]
    while len(set(c))<16:
        rows=[(c[i],*(c[p[i]] for p in perms))for i in range(16)]
        classes=sorted(set(rows))
        assert len(classes)>counts[-1]
        c=[classes.index(row)for row in rows];counts.append(len(classes))
    orbit={13}
    while True:
        new=orbit|{p[i] for p in perms for i in orbit}
        if orbit==new:break
        orbit=new
    assert len(orbit)==9
    print('One-bit continuation classes on 16 states',counts,'reachable from (h,a)',len(orbit))
    return dict(perms=perms,classes=counts,view=view,reachable=sorted(orbit))
def collapse():
    # On a plane the only silent pairs are the zero pair and the three patterns on each line.
    def coherent(code,x,y):
        if M.B[x][y] or not (x or y):return 0
        return (x or y)*((code>>((1 if x else 0)+(2 if y else 0)-1))&1)
    pairs=list(product(M.V,repeat=2))
    # A map from span(x,y) to span(u,v) exists iff relations and Gram data agree as needed.
    arrows=[(x,y,u,v)for x,y in pairs for u,v in pairs
            if M.B[x][y]==M.B[u][v] and
            all((i*x^j*y) or not (i*u^j*v)for i,j in product([0,1],repeat=2))]
    for code in range(8):
        for x,y,u,v in arrows:
            for i,j in product([0,1],repeat=2):
                if i*x^j*y==coherent(code,x,y):
                    assert i*u^j*v==coherent(code,u,v)
    # Two independent silent inputs exist in rank four. Enumerate all possible output grades
    # in their span and their three linear projections onto a single nonzero grade.
    assert not four.B[1][4]
    rows=[]
    for i,j in product([0,1],repeat=2):
        src=i^j*4
        tests=[i,j,i^j]
        rows.append([src,*tests])
    codes=sorted(sum(x<<k for k,x in enumerate(row[1:]))for row in rows)
    assert codes==[0,3,5,6] and 7 not in codes
    print('Silent patterns 8 coherent on the plane, extendible codes',codes,'maps checked per code',len(arrows))
    return rows
if __name__=='__main__':
    save('continuation',dict(history=future(),projection=collapse()))
