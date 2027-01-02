import json, itertools, collections
J8=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1
L=[0]*256
for x in range(1,256): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J8[k]
B=[[par(L[x]&y) for y in range(256)] for x in range(256)]
H=(36,67,96,99,100)
d=json.load(open('all-seeds-shortest-replay.json')); print(d.keys(), d['E'].keys(), d['E']['paths'][0])
def relations(v):
    """all nonempty sets of places whose grades add up to nothing"""
    base={}; rel=[]
    for i,x in enumerate(v):
        m=1<<i
        while x:
            t=x.bit_length()
            if t in base: y,c=base[t]; x^=y; m^=c
            else: base[t]=(x,m); break
        if not x: rel.append(m)
    return rel
c=collections.Counter(); ok=0
for tag in 'EU':
    for p in d[tag]['paths']:
        v=p['final']; r=relations(v); assert len(r)==1
        S0=[v[i] for i in range(9) if r[0]>>i&1]; c[tuple(sorted(S0))]+=1
        T=[j for j in range(9) if v[j] not in H and sum(B[v[j]][h] for h in H)==2]
        if not T: continue
        j=7 if 7 in T else T[0]; x=v[j]; hit=[h for h in H if B[x][h]]; miss=[h for h in H if not B[x][h]]; A,C_=hit; B_,D,E=miss
        y=x
        for a in (A,B_,C_,D): assert B[a][y]; y^=a
        assert not B[E][y]; assert B[D][y]; y^=D
        x5=y; assert B[x5][E]            # the target hits the refused one
        w=v[:]; w[v.index(E)]^=x5; w[j]=x; r2=relations(w); assert len(r2)==1
        S2={i for i in range(9) if r2[0]>>i&1}; assert S2=={v.index(D),v.index(E),j}; ok+=1
print('the one relation in each of the 270 banks',c,'; target with two hits, one extra act at the fifth cut leaves the relation D, E new, target:',ok)
