import json, itertools, collections
J8=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1
L=[0]*256
for x in range(1,256): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J8[k]
B=[[par(L[x]&y) for y in range(256)] for x in range(256)]
H=(36,67,96,99,100); ROOT={'E':[1<<i for i in range(8)],'U':[14,13,11,7,16,32,64,128]}
def words(tag,chi):
    """signed words with x*x = chi on each root; (sign, grade)"""
    R=ROOT[tag]; co=[0]*256
    for m in range(256):
        g=0
        for i in range(8): g^=R[i]*(m>>i&1)
        co[g]=m
    row=[sum((B[R[i]][R[j]] if i>j else chi if i==j else 0)<<j for j in range(8)) for i in range(8)]
    hi=[0]*256
    for m in range(256):
        for i in range(8): hi[m]^=row[i]*(m>>i&1)
    return lambda a,b: par(hi[co[a]]&co[b])
def rels(v):
    base={}; rel=[]
    for i,x in enumerate(v):
        m=1<<i
        while x:
            t=x.bit_length()
            if t in base: y,c=base[t]; x^=y; m^=c
            else: base[t]=(x,m); break
        if not x: rel.append(m)
    return rel
class Bank:
    def __init__(s,c,v): s.c=c; s.v=[(0,g) for g in v]
    def mul(s,a,b): return (a[0]^b[0]^s.c(a[1],b[1]),a[1]^b[1])
    def hit(s,i,j):
        assert i!=j and B[s.v[i][1]][s.v[j][1]]; s.v[j]=s.mul(s.v[j],s.v[i])
    def fact(s):
        """the one relation and the sign of the product of its members, in order of place"""
        r=rels([g for _,g in s.v]); assert len(r)==1; p=(0,0); S=[i for i in range(9) if r[0]>>i&1]
        for i in S: p=s.mul(p,s.v[i])
        assert p[1]==0; return tuple(S),p[0]
d=json.load(open('all-seeds-shortest-replay.json'))
def setup(tag,v):
    T=[j for j in range(9) if v[j] not in H and sum(B[v[j]][h] for h in H)==2]
    if not T: return None
    j=7 if 7 in T else T[0]; x=v[j]; hit=[h for h in H if B[x][h]]; miss=[h for h in H if not B[x][h]]; A,C=hit; b,D,e=miss
    return j,[v.index(z) for z in (A,b,C,D,e)]
pos=collections.Counter(); wt=collections.Counter(); told=collections.Counter(); base=collections.Counter()
for chi in (0,1):
  for tag in 'EU':
    c=words(tag,chi)
    for p in d[tag]['paths']:
        v=p['final']; s=setup(tag,v)
        if not s: continue
        t,(A,b,C,D,e)=s; N=[A,b,C,D,None,D,A,b,C]; P=[A,b,C,D,None,D,C,b,A]
        def run(seq,extra=None):
            K=Bank(c,v); cut=0
            def ex():
                if extra and extra[0]==cut:
                    i,j=extra[1:]
                    if not B[K.v[i][1]][K.v[j][1]]: return False
                    K.hit(i,j)
                return True
            if not ex(): return None
            for a in seq:
                if a is None:
                    if [K.v[q][1] for q in (A,b,C,D,e)]!=[v[q] for q in (A,b,C,D,e)] or B[K.v[e][1]][K.v[t][1]]: return None
                    continue
                if K.v[a][1]!=v[a] or not B[v[a]][K.v[t][1]]: return None
                K.hit(a,t); cut+=1
                if not ex(): return None
            return K
        n,q=run(N),run(P); assert [g for _,g in n.v]==[g for _,g in q.v]==v; base[n.fact()==q.fact(), n.v[t][0]!=q.v[t][0]]+=1
        for cut in range(9):
            for i,j in itertools.permutations(range(9),2):
                if j==t: continue
                n=run(N,(cut,i,j)); q=run(P,(cut,i,j))
                if n is None or q is None: continue
                if [g for _,g in n.v]!=[g for _,g in q.v]: pos[cut,'grades differ']+=1; continue
                f,g=n.fact(),q.fact(); assert f[0]==g[0]
                if f[1]!=g[1]: pos[cut,'told',('target' if i==t else 'other'),{D:'D',e:'E'}.get(j,'x')]+=1; wt[len(f[0])]+=1
                else: pos[cut,'not told']+=1
print('without an extra act: (one fact the same, literal sign of the target differs):',dict(base)); print('one extra act:',{k:v for k,v in sorted(pos.items(),key=str)}); print('members of the relation then read:',dict(wt))
