"""Check high-degree compression with inactive partners from IntrinsicFive.md."""
from collections import Counter, defaultdict
from itertools import combinations, product

def mask(S):
    return sum(1<<j for j in S)

def rank(ws):
    basis={}
    for x in ws:
        while x:
            j=x.bit_length()
            if j not in basis:
                basis[j]=x
                break
            x ^= basis[j]
    return len(basis)

# Add the tied inactive-column gadget symmetrically at all chamber sites.
V=range(1,8)
planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(V,2)})
flags=[(a,p) for p in planes for a in p]
sites=[(a,p,i) for i in (0,1) for a,p in flags]+[(a,(),2) for a in V]
B=[{sites.index((a,p,0)),sites.index((a,p,1))} for a,p in flags]
B+=[{sites.index((a,p,0)) for a in p} for p in planes]
B+=[{sites.index((a,p,1)),sites.index((a,(),2))} for a,p in flags]
labels=[x[0] for x in sites]

pairs=[]
for i in range(42):
    a=len(labels)
    q,p=a+4,a+5
    labels.extend([labels[i]]*5+[0])
    B.extend([{i,a},{a,a+1},{a+1,a+2},{a+2,a+3}])
    pairs.append((q,p,len(B)))
    B.append({q,a})
    B.extend([{q,p,b} for b in range(a+1,a+4)])
J={j for j,v in enumerate(labels) if v}
cols=[{j for j,b in enumerate(B) if q in b} for q in range(len(labels))]
high={q for q in J if len({frozenset(B[j]&J) for j in cols[q]})>=4}
assert high=={q for q,p,t in pairs}
assert all(cols[q]^cols[p]=={t} and len(cols[p])==3 for q,p,t in pairs)
# On an interval X checks for q+p replace those for q at each edge.
assert max(2+len(col) for j,col in enumerate(cols) if j not in high)==5
assert max(2+len(row) for row in B)==5
assert len(labels)-rank(map(mask,B))==3
assert all(not __import__('functools').reduce(int.__xor__,(labels[i] for i in b),0) for b in B)
ex={t for q,p,t in pairs}
C=[b&J for i,b in enumerate(B) if i not in ex]
assert len(J)-rank(map(mask,C))==3
assert max(Counter(i for b in C for i in b).values())==3
assert len(set(Counter(labels[i] for i in J).values()))==1
print("B sites",len(labels),"rows",len(B),"active",len(J),"high",len(high),"independent pivots",len(ex))
print("max displayed X",2+max(map(len,cols)),"new check bound",5,"compressed kernel dimension",len(J)-rank(map(mask,C)))
print("six-layer interval length",6*len(labels)+5*len(B),"dX",4*len(J)//7,"dZ",6)
