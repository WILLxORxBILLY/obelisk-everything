"""Pure integer checker. No solver or floating point in acceptance."""
import json
from math import gcd
from itertools import product,combinations,combinations_with_replacement
from pathlib import Path
from fractions import Fraction as Q
assert __debug__
W=10**8
den=20*300*W
E=[s for s in product([1,-1],repeat=6) if sum(s)==0]
assert len(E)==20
edges=list(combinations(range(5),2))
def dot(u,v):return sum(a*b for a,b in zip(u,v,strict=True))
def h(i,j):return (i==j)+1
def g(p,q):
    i,j=p;k,l=q
    return h(i,k)*h(j,l)-h(i,l)*h(j,k)
def u(s,p,q):
    i,j=p;k,l=q
    x=[v-s[5] for v in s[:5]]
    return x[i]*(x[k]*h(j,l)-x[l]*h(j,k))-x[j]*(x[k]*h(i,l)-x[l]*h(i,k))
def d(s,p,q):
    c=p+q
    if len(set(c))!=4:return 0
    i=10-sum(c)
    return s[i]*(-1)**(i+sum(a>b for a,b in combinations(c,2)))
mat=[[(g(p,q),[6*g(p,q)-u(s,p,q) for s in E],[d(s,p,q) for s in E]) for q in edges] for p in edges]
assert 1732051**2>3*10**12
def pd(m):
    pivot=1
    while m:
        t=m[0][0]
        assert t>0
        m=[[(t*y-x*z)//pivot for y,z in zip(row[1:],m[0][1:])] for row in m[1:] for x in [row[0]]]
        pivot=t
def test(root,res,span):
    log=[]
    def visit(tree,R,path):
        if len(tree)==5:
            i,j,k,left,right=tree
            assert 0<=i<j<6 and type(k)==int and abs(k)<=50
            z=[a*2**max(0,k)+b*2**max(0,-k) for a,b in zip(R[i],R[j],strict=True)]
            y=[t//gcd(*z) for t in z]
            for bit,pos,T in [(0,i,left),(1,j,right)]:
                X=R.copy();X[pos]=y;visit(T,X,path+str(bit))
            return
        tn,Z=tree
        assert type(tn)==int and len(Z)==20
        assert all(len(w)==5 and sum(w)==W and all(type(a)==int and a>=0 for a in w) for w in Z)
        a,b,c,f=zip(*[[dot(w,v) for v in zip((0,0,84,0),(42,0,0,0),(300,-516,0,300),(192,-192,-108,192),(128,0,-172,0))] for w in Z])
        theta=min(tn*6000,sum(b),sum(b)+sum(c))
        vals=[]
        for l,r in combinations_with_replacement(R,2):
            x,y=l[0],r[0];p,q=l[1:],r[1:]
            assert sum(p)==sum(q)==0
            const=sum(a)*x*y-den*95*x*y//100
            lin=sum(t*(x*dot(s,q)+y*dot(s,p)) for t,s in zip(a,E))
            sq=sum(t*dot(s,p)*dot(s,q) for t,s in zip(a,E))
            A=2*dot(p,q)-x*y
            for m,n in ((-1,-1),(-1,1),(1,1)):
                h0=span+m;h1=span+n
                # Bernstein polar in the common radius multiplier
                v=4*span**2*const+2*span*(h0+h1)*lin+4*h0*h1*sq
                v+=theta*(6*h0*h1-2*span**2)*A
                v-=4*span**2*(den//res)*(x*y+2*dot(p,q))
                assert v>0,(path,l,r,v)
                vals.append(Q(v,4*span**2*den*(1+sum(map(abs,l)))*(1+sum(map(abs,r)))))
        for m,n in ((-1,-1),(-1,1),(1,1)):
            h0=span+m;h1=span+n
            for sign in (-1,1):
                pd([[10**6*((theta*(3*h0*h1-span**2)-2*(den//res)*span**2)*G+h0*h1*dot(f,U))
                     +sign*1732051*span*(h0+h1)*dot(f,D) for G,U,D in row]for row in mat])
        log.append((path,min(vals)))
    R=[[1]+[0]*6]+[[0]+[6-i]*i+[-i]*(6-i) for i in range(1,6)]
    assert den%res==0
    visit(root,R,'')
    assert sum(Q(1,2**len(p)) for p,v in log)==1
    return log
if __name__=='__main__':
    tree=json.loads(Path('cover.json').read_text())
    from copy import deepcopy
    log=test(tree,10**6,1000)
    print(len(log),'leaves, maximum depth',max(len(p) for p,v in log),'least normalized polar',min(log,key=lambda r:r[1]))
    assert len(log)==127
    print('8001 polars and 7620 positive leading minors PASS')
    bad=deepcopy(tree);corrupt=bad
    while len(corrupt)==5:corrupt=corrupt[3]
    for row in corrupt[1]:row[:]=[W,0,0,0,0]
    try:test(bad,10**6,1000)
    except AssertionError:pass
    else:raise AssertionError('lost negative control')
    print('Corrupted dual rejected')
    b=Q(19,600)
    assert (1-19*b)==Q(239,600) and (1-20*b)==Q(11,30)
    for n in range(1,20):
        assert 12*b+Q(14,25)==Q(47,50)
        assert (1-n*b)/(20-n)>b
    assert Q(14,100)*(3*Q(1001,1000)**2-1)**2<Q(57,100)
    assert Q(1,10000)+Q(72,500**2)/(4*Q(1,50)) < Q(1,200)
    print('Every proper sublist has a common zero response. Mixed probe union PASS')
