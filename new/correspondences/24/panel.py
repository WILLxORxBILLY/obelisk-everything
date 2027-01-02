"""Recompute the joint Core XXI panel directly from frozen E/U tables."""
from collections import Counter
from itertools import product
E=(22,41,73,134,97,146,148,104)
U=(230,217,185,118,110,157,155,103)
F=(363,235,366,249,129,144,33,399)
G=(252,380,249,366,318,303,33,399)
peer=[(5,48),(10,48),(53,48),(64,48),(140,48),(5,53),(48,53),(5,58),(5,64),(5,185),(5,51),(5,40),(24,48),(3,37),(26,37)]
def mask(a,r):
    v=0
    for i,x in enumerate(r):
        if a>>i&1:v^=x
    return v
def rank(V):
    piv={}
    for v in V:
        while v:
            j=v.bit_length()
            if j not in piv:piv[j]=v;break
            v^=piv[j]
    return len(piv)
def word(a,b):return a+256*b
def grades(a,b,f):return mask(a,f),mask(a^b,f),mask(b,f)
def tau(a,b):
    A=grades(a,b,F);B=grades(a,b,G)
    return tuple(sum(x.bit_count()for x in bits)//2-1 for bits in [A,B])
def panel():
    X,Y,P,Q=[[mask(a,r)for a in range(256)]for r in [E,U]+[tuple(row&((1<<j)-1)for j,row in enumerate(g))for g in [E,U]]]
    C={}
    for a,b in product(range(256),repeat=2):
        if all((z&b).bit_count()%2 for z in [X[a],Y[a],X[6],Y[6]])and ((P[a]^Q[a])&b).bit_count()%2==0:
            C[a,b]=tau(a,b)
    return C
def profile(C,fn):
    for t in sorted(set(map(fn,C.values()))):
        v=[word(*k)for k,c in C.items()if fn(c)<=t]
        yield t,len(v),rank([6]+v)
def verify(B,C):
    assert len(B)==15 and rank([6]+[word(*k)for k in B])==16
    cost=[C[k]for k in B]
    return [sum(x) for x in zip(*cost)]+[sum(map(max,cost)),sum(grades(*k,F)!=grades(*k,G)for k in B)]
def main():
    C=panel()
    print('candidates',len(C),'(E,U) costs',sorted(Counter(C.values()).items()))
    for f in (max,sum,lambda x:x[0],lambda x:x[1]):print('rank thresholds',list(profile(C,f)))
    print('unmoved rank',rank([6]+[word(*k)for k in C if grades(*k,F)==grades(*k,G)]))
    print('Core XXI',verify(peer,C))
balanced=peer[:10]+[(5,209),(24,48),(5,51),(3,37),(26,37)]
uniform=balanced[:13]+[(3,32),(92,95)]
def price(q):
    n=max(0,2*q-15)
    return 2*((2*q+max(0,n-10)+max(0,n-12)+1)//2)
def bills(B,C):
    return [max(sum(sorted(C[k][i]for k in B)[:q])for i in [0,1])for q in range(16)]
def audit():
    C=panel()
    assert len(C)==9216
    assert list(profile(C,sum))[:3]==[(4,64,11),(6,92,13),(8,1560,16)]
    assert list(profile(C,max))[:2]==[(2,64,11),(4,1264,16)]
    assert sum(grades(*k,F)==grades(*k,G)for k in C)==1024
    assert rank([6]+[word(*k)for k in C if grades(*k,F)==grades(*k,G)])==12
    assert verify(peer,C)==[40,36,40,4] and verify(balanced,C)==[38,38,40,4]
    assert verify(uniform,C)==[38,38,44,4]
    assert bills(uniform,C)==list(map(price,range(16)))
    for name,B in [('balanced',balanced),('uniform',uniform)]:
        print(name,verify(B,C),bills(B,C))
        for g in [E,U]:
            query=[6]+[word(*k)^6 for k in B]
            rows=[mask(x&255,g)*256+mask(x>>8,g) for x in query]
            p=[sum(((row>>i)&1)<<j for j,row in enumerate(rows))for i in range(16)]
            # Construct the 65536 full profiles by additive extension
            Y=[0]
            for x in p:Y+=[i^x for i in Y]
            assert len(set(Y))==65536
            lookup={x:i for i,x in enumerate(Y)}
            print('chart',g[0],'delete collisions',[lookup[1<<i]for i in range(16)])
if __name__=='__main__':main();audit()
