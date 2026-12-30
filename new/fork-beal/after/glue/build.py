"""Direct finite controls. No source discovery or network calls."""
import itertools as it
import json, sys
from math import comb
from pathlib import Path
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'witness'))
from scale.scale import gamma

def put(name,s):
    p=ROOT/name
    if '--write' in sys.argv:
        p.write_bytes(s.encode())
    assert p.read_bytes()==s.encode(),name

def binary(x,n):
    return format(x,'0%db'%n)

def decode(data,formula):
    bits=iter(data)
    def get(n):
        return int(''.join(next(bits) for _ in range(n)),2)
    def pos():
        k=0
        while not get(1):
            k+=1
        return 2**k+(get(k) if k else 0)
    if formula:
        n=pos()
        assert pos()==1
        cs=[[(get((n-1).bit_length()),get(1)) for _ in range(pos()-1)] for _ in range(pos()-1)]
        assert not list(bits)
        return n,cs
    m,a,b,k=[pos()-1 for _ in range(4)]
    u=(m+1+a+b).bit_length()
    gs=[[get(u) for _ in range(get(1)+1)] for _ in range(a+b)]
    out=[get(u) for _ in range(k+1)]
    assert not list(bits)
    return m,gs,out

def circuit(big):
    ell=9 if big else 2
    gates=[]
    def gate(*w):
        assert all(0<=x<ell+2+len(gates) for x in w)
        gates.append(list(w))
        return ell+1+len(gates)
    if big:
        pairs=[gate(i,j) for i,j in it.combinations(range(8),2)]
        neg=[gate(w) for w in pairs]
        A=neg[0]
        for w in neg[1:]:
            A=gate(A,w)
        enable=gate(gate(8,gate(A)))
        payload=ell+1
    else:
        # XOR = !(x&y) AND !(!x&!y)
        enable=gate(gate(gate(0,1)),gate(gate(gate(0),gate(1))))
        payload=enable
    a=sum(len(row)==2 for row in gates)
    b=len(gates)-a
    V=ell+3+a+b
    u=(V-2).bit_length()
    raw=''.join(gamma(i+1) for i in (ell,a,b,1))+''.join(
        str(len(row)-1)+''.join(binary(x,u) for x in row) for row in gates)
    raw+=binary(enable,u)+binary(payload,u)
    assert decode(raw,False)==(ell,gates,[enable,payload])
    cs=[[(ell+1,0)],[(ell+2,1)],[(enable+1,1)]]
    for j,row in enumerate(gates):
        t=j+ell+3
        x=row[0]+1
        if len(row)==1:
            cs.extend([[(x,0),(t,0)],[(x,1),(t,1)]])
        else:
            y=row[1]+1
            cs.extend([[(t,0),(x,1)],[(t,0),(y,1)],[(x,0),(y,0),(t,1)]])
    cs.extend([[(0,0),(payload+1,1)],[(0,1),(payload+1,0)]])
    q=(V-1).bit_length()
    cnf=gamma(V)+gamma(1)+gamma(len(cs)+1)+''.join(
        gamma(len(c)+1)+''.join(binary(x,q)+str(v) for x,v in c) for c in cs)
    assert decode(cnf,True)==(V,cs)
    assert len({tuple(sorted(c)) for c in cs})==len(cs)
    assert all(len(set(i for i,b in c))==len(c) for c in cs)
    def check(w):
        return all(any(w[i]==v for i,v in c) for c in cs)
    models=[]
    table=[]
    rejects=0
    for seed in it.product((0,1),repeat=ell):
        w=[*seed,0,1]
        for row in gates:
            w.append(1-w[row[0]] if len(row)==1 else w[row[0]]&w[row[1]])
        expected=(seed[-1]==0 or sum(seed[:-1])<=1) if big else seed[0]!=seed[1]
        assert bool(w[enable])==expected
        for y in (0,1):
            z=[y,*w]
            assert check(z)==(expected and y==1)
            if check(z):
                models.append(''.join(map(str,z)))
                for i in [0,*range(ell+1,V)]:
                    z[i]^=1
                    assert not check(z)
                    rejects+=1
                    z[i]^=1
        table.append(w[payload] if expected else None)
    assert (len(raw),V,len(cs),len(cnf),len(models))==(
        (1124,98,233,4992,265) if big else (71,12,22,309,2))
    return dict(ell=ell,a=a,b=b,raw=raw,V=V,cnf=cnf,clauses=cs,gates=gates,
                out=[enable,payload],answers=table,models=models,flips=rejects)

def sizing(sample,C):
    k=2**(C+1)
    n=sample['V']
    d=min(n,3+C+1)
    v=sum(comb(n,i)*2**i for i in range(d+1))
    e=sum(comb(n,i)*2**i*(n-i) for i in range(d))
    r=3*e+len(sample['clauses'])
    S=64+k+v+r
    Hbits=(S**4-1).bit_length()
    H=1<<Hbits
    M=16*k*H
    return dict(C=C,d=d,K=k,maximum=4*2**C//3,v=str(v),splits=str(e),r=str(r),
                S=str(S),H=Hbits,M=M.bit_length()-1,tableBits=str(v*k.bit_length()))

def population(sample):
    tests=[]
    T={}
    for mask in range(255):
        ids=[i for i in range(8) if (mask>>i)&1]
        T[mask]={x:7-len(ids) if not x else int(x.bit_count()==1)
                 for x in range(256) if not x&~mask}
        assert sum(T[mask].values())==7 and min(T[mask].values())>=0
    checks=0
    for mask,t in T.items():
        for i in range(8):
            larger=mask|(1<<i)
            if mask!=larger and larger in T:
                for x,count in t.items():
                    assert count==T[larger][x]+T[larger][x|(1<<i)]
                    checks+=1
    fixed=next(s for s in sample['models'] if s[1:10]=='000000001')
    for c in sample['clauses']:
        keep=[(i,1-b) for i,b in c if not 1<=i<=8]
        mask=sum(1<<(i-1) for i,b in c if 1<=i<=8)
        x=sum((1-b)<<(i-1) for i,b in c if 1<=i<=8)
        bad=T[mask][x] if all(int(fixed[i])==b for i,b in keep) else 0
        assert bad==0
        tests.append(bad)
    assert all(T[1<<i][1<<i]==1 for i in range(8))
    assert all(T[(1<<i)+(1<<j)][(1<<i)+(1<<j)]==0 for i,j in it.combinations(range(8),2))
    return dict(fixed=fixed,forbidden=tests,checks=checks,
                tables=[dict(mask=m,counts=[[a,b] for a,b in t.items()]) for m,t in T.items()])

def contexts():
    out=[]
    for menu in range(256):
        allowed=[t for t in range(8) if menu>>t&1]
        obs=[''.join(str(int(bool(t&s))) for t in allowed) for s in range(8)]
        data=[]
        for u in range(8):
            union=0
            for t in allowed:
                if not t&~u:
                    union|=t
            examples=[[s,r] for s,r in it.combinations(range(8),2)
                      if obs[s]==obs[r] and bool(s&u)!=bool(r&u)]
            assert bool(examples)==(union!=u)
            if examples:
                point=(u&~union)&-(u&~union)
                assert [7-u,7-u+point] in examples
            data.append(dict(union=union,split=examples[:1]))
        out.append(dict(allowed=allowed,tests=data,obs=obs))
    return out

def anchors():
    words=list(it.product((0,1),repeat=4))
    rank1=[w for w in words if w[0]*w[3]==w[1]*w[2]]
    assert len(rank1)==10
    for q in words:
        if q in rank1:
            continue
        matrix=[[0,0,0],[0,q[0],q[1]],[0,q[2],q[3]]]
        def odd(x,y):
            return sum(matrix[a][b] for a in x for b in y)%2
        perm=next(z for z in it.permutations(range(3)) if all(
            odd([i,j],[z[j],z[k]]) for i,j,k in it.permutations(range(3))))
        for m,n in it.product(range(8),repeat=2):
            A=[i for i in range(3) if m>>i&1]
            B=[perm[i] for i in range(3) if n>>i&1]
            if not any(odd(x,y) for x in it.combinations(A,2) for y in it.combinations(B,2)):
                assert sum(perm[i]!=j for i in A for j in B)<=2
    allsets=[]
    for info in it.product('01?',repeat=4):
        valid=[w for w in rank1 if all(s=='?' or int(s)==v for s,v in zip(info,w))]
        rows={i//2 for i,s in enumerate(info) if s=='1'}
        cols={i%2 for i,s in enumerate(info) if s=='1'}
        def passes(x,y):
            return all(s!='0' or i//2 not in x or i%2 not in y for i,s in enumerate(info))
        assert passes(rows,cols)==bool(valid)
        for i,s in enumerate(info):
            if s=='?' and valid:
                assert (all(w[i] for w in valid))==(i//2 in rows and i%2 in cols)
                assert any(w[i] for w in valid)==passes(rows|{i//2},cols|{i%2})
        allsets.append(dict(obs=''.join(info),valid=[''.join(map(str,w)) for w in valid]))
    return allsets

def ports(name):
    n=3 if name=='Third' else 2
    K=[[int(i==j and i!=0) if name!='Full' else (i^j) for j in range(n)] for i in range(n)]
    p=[]
    for mode in (['full'] if name=='Full' else ['col','row'] if name=='Balanced' else ['col']):
        for j in range(n if mode!='full' else 1):
            for t in range(2):
                if mode=='full':
                    L=R=[i^t for i in range(n)]
                elif mode=='col':
                    L=[K[i][j]^t for i in range(n)]
                    R=[t if i==j else None for i in range(n)]
                else:
                    L=[t if i==j else None for i in range(n)]
                    R=[K[j][i]^t for i in range(n)]
                p.append(dict(kind=mode,j=j,t=t,L=L,R=R))
    cells=[]
    for i,j in it.product(range(n),repeat=2):
        rows=[[z,h['L'][i],h['R'][j]] for z,h in enumerate(p)
              if h['L'][i]!=None and h['R'][j]!=None]
        assert {x^y for _,x,y in rows}=={K[i][j]}
        assert {x for _,x,y in rows}=={0,1} and {y for _,x,y in rows}=={0,1}
        assert len(rows)*(3 if n==3 else 1 if name=='Full' else 2)==len(p)
        cells.append(rows)
    return dict(name=name,n=n,K=K,ports=p,cells=cells)

def penalty():
    out=[]
    for M in (4,8,16,32):
        for z in range(-M-1,M+2):
            pair=(-z)%M+z%M
            assert pair==(M if z%M else 0)
            assert not(abs(z)<M and pair<M and z!=0)
            out.append([M,z,(-z)%M,z%M,pair])
    return out

def exact_half():
    rows=[]
    for en in it.combinations(range(4),2):
        for value,dead in it.product(range(2),range(4)):
            miss=[z for z in range(4) if z not in en]
            payload=[value if z in en else (dead>>miss.index(z))&1 for z in range(4)]
            words=[]
            for a,b in it.product(range(2),repeat=2):
                pairs=[[t^(a & int(h in en) & payload[h]),t] for h in range(4)
                       for t in [0,1] if b==int(h in en)]
                assert len(pairs)==4 and {x^y for x,y in pairs}=={a*b*value}
                words.append(pairs)
            rows.append(dict(enable=list(en),payload=payload,target=value,cells=words))
    return rows

small,big=map(circuit,[False,True])
sizes=[[sizing(r,c) for c in range(5)] for r in [small,big]]
demo=sizes[1][3]
assert (demo['H'],demo['M'])==(178,186)
native=json.loads((ROOT/'native/fixtures.json').read_text())
data=dict(controls=native,small=small,big=big,sizes=sizes,pop=population(big),
          contexts=contexts(),anchors=anchors(),penalty=penalty(),embed=exact_half(),
          shapes=[ports(n) for n in ['Full','Half','Balanced','Third']])
sys.path.insert(0,str(ROOT))
from filters import controls
data["keep"]=controls(small,data["pop"],decode,binary)
payload=json.dumps(data,separators=(',',':'))
put('atlas.json',payload+'\n')
put('atlas.html',(ROOT/'template.html').read_text().replace('@@DATA@@',payload))
for f in [small,big]:
    print('PASS',len(f['raw']),'circuit bits',len(f['cnf']),'CNF bits',len(f['models']),'models',f['flips'],'reversed nonseed bits rejected')
print('PASS',data['pop']['checks'],'split equations on eight live variables,',len(big['clauses']),'forbidden tuple counts zero')
print('PASS 2048 menu tests, 81 anchor patterns, 384 rank-two rectangle checks, 48 exact-half embeddings')
print('PASS four port constructions,',len(data['penalty']),'paired penalties, 10 symbolic layouts')
print('C=3',demo)
