"""Finite projected moment certificate. Independently of the parity search."""
import csv
from itertools import combinations_with_replacement, combinations
from collections import defaultdict
if not __debug__:raise RuntimeError("enable assertions")
with open("questions.csv",newline="") as f:
    rows=list(csv.DictReader(f))
H={0:(1,)*32}
for t in rows:
    i=int(t['mask'])
    assert i not in H and set(t["values"])<={'+','-'} and len(t["values"])==32
    H[i]=tuple(1 if x=='+' else -1 for x in t["values"])
assert len(H)==156
def bits(values):return sum(int(x)<<i for i,x in enumerate(values))
def rank3(vectors):
    # Each vector uses two bit sets, coordinates +1 and -1 over F3.
    B={}
    for row in vectors:
        a=bits(i%3==1 for i in row)
        b=bits(i%3==2 for i in row)
        while a|b:
            j=(a|b).bit_length()-1
            if b>>j&1:a,b=b,a
            if j not in B:
                B[j]=(a,b)
                break
            x,y=B[j]
            # Replace (a,b) by (a,b) - (x,y), coordinate by coordinate.
            a,b=((a&~(x|y))|(y&~(a|b))|(b&x),
                 (b&~(x|y))|(x&~(a|b))|(a&y))
            assert not (a&b) and (a|b).bit_length()<=j
    return len(B)
assert rank3(H.values())==32
O=[i for i,h in H.items() if h[16:]!=h[:16]]
E=[i for i in H if i not in O]
assert len(O)==80 and len(E)==76
assert all(H[i][16:]==tuple(-x for x in H[i][:16])for i in O)
B=[0]+[i for i in E if sum(H[i])==0]
assert len(B)==16 and rank3(H[i][:16] for i in B)==16
links=[]
for i in E:
    if i not in B:
        v={j:sum(a*b for a,b in zip(H[i],H[j]))//16 for j in B}
        assert sum(abs(t)for t in v.values())==4 and abs(v[0])==1
        links.append([2*int(k==i)-v.get(k,0)for k in H])
d=defaultdict(list)
for i,j in combinations(O,2):
    d[tuple(a+b for a,b in zip(H[i],H[j]))].append((i,j))
for group in d.values():
    (i,j),*rest=group
    for k,l in rest:
        links.append([int(h==i)+int(h==j)-int(h==k)-int(h==l)for h in H])
for r in links:
    assert sum(v!=0 for v in r)<=5
    assert sum(v!=0 for v in r[1:])<=4
    terms=[(v,w)for v,w in zip(r,H.values())if v]
    assert all(sum(v*w[j] for v,w in terms)==0 for j in range(32))
assert rank3(links)==124
print(len(links),'relations of arity ≤4, rank 124. All 32 frame columns independent.')
def sym(i,j):
    h,k=H[i][:16],H[j][:16]
    return [h[s]*k[t]+k[s]*h[t] for s,t in combinations_with_replacement(range(16),2)]
def cross(i,j):return [a*b for a in H[i][:16]for b in H[j][:16]]
def verify(label,pairs,outer,d):
    pairs=[(i,j)for i,j in pairs if i^j in H]
    assert all(all(a*b==c for a,b,c in zip(H[i],H[j],H[i^j])) for i,j in pairs)
    assert rank3(outer(i,j)for i,j in pairs)==d
    print(label,len(pairs),'compatible pairs, rank',d)
verify('EE',combinations_with_replacement(B,2),sym,136)
verify('EO',((i,j)for i in E for j in O),cross,256)
verify('OO',combinations_with_replacement(O,2),sym,136)
print('Total recovered symmetric dimension',32*33//2)
