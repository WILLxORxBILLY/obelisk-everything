"""Independent rational/integer controls. No import from historical studies."""
import csv, hashlib, json, subprocess, sys
from pathlib import Path
from fractions import Fraction as F
from collections import Counter
from itertools import combinations, product
from math import comb

if not __debug__:
    raise SystemExit("Assertions required")
base = Path(__file__).resolve().parent
def read(name):
    return json.loads((base/name).read_bytes())

def sources():
    rows = list(csv.DictReader((base/'sources.tsv').open(), delimiter='\t'))
    pins = {r.split()[0] for r in (base/'heads.tsv').read_text().splitlines()}
    assert all(r['commit'] in pins for r in rows)
    data = {}
    for r in rows:
        b = subprocess.check_output(['git','show',r['commit']+':'+r['path']],cwd=base)
        assert hashlib.sha256(b).hexdigest()==r['sha256']
        assert hashlib.sha1(b'blob %d\0'%len(b)+b).hexdigest()==r['git_blob']
        data[r['id']] = b
    reg = json.loads(data['Reg'])
    for i in range(1,23):
        k = 'F'+str(i)
        assert hashlib.sha256(data[k]).hexdigest()==reg[k]['sha']==reg[k]['snapshot']
    entries = json.loads(data['Dict'])['payload']['result']['entries']
    assert len(entries)==32
    for i,e in enumerate(entries,1):
        token=e['token']
        assert f'#### {i:02} · `{token}`' in data['Guide'].decode()
        assert f'| {i} | `{token}` | {e["paid_change_cost"]} |' in (base/'Register.md').read_text()
    assert data['Six']==(base/'six.json').read_bytes()
    assert all(json.loads(data['Tape'])[k]==v for k,v in read('tape-extract.json').items())
    print(len(rows),'source digests, 22 register hashes, 32 dictionary entries and both fixtures verified')

def det(rows):
    a = [row[:] for row in rows]
    n = len(a)
    assert all(len(r)==n for r in a)
    last = sign = 1
    for i in range(n):
        k = next((k for k in range(i,n) if a[k][i]),None)
        if k is None: return 0
        if k!=i:
            sign *= -1
            a[i],a[k] = a[k],a[i]
        for l in range(i+1,n):
            for j in range(i+1,n):
                v = a[i][i]*a[l][j]-a[l][i]*a[i][j]
                assert v%last==0
                a[l][j] = v//last
        last = a[i][i]
    return sign*last

def plan(m):
    return [(t,i) for t in range(1,m) for i in range((m+1)//2)
            if not (m%2 and t%2==0 and i==m//2)]

def mat(m,taps):
    # count paths outward from each reader
    rows = {}
    for i in {i for t,i in taps}:
        c = Counter({(i,i):1})
        for t in range(1,max(t for t,j in taps if i==j)+1):
            d = Counter()
            for (a,b),x in c.items():
                for u,v in ((a+1,b),(a-1,b),(a,b+1),(a,b-1)):
                    if 0<=u<m and 0<=v<m: d[u,v]+=x
            c = d
            rows[t,i] = [c[ab] for ab in combinations(range(m),2)]
    return [rows[tuple(ti)] for ti in taps]

def trace(n,a,b,cross):
    w = Counter({(a,b+cross):F(1,2),(a+1,b+1-cross):F(1,2)})
    out = []
    for _ in range(n-1):
        out.append([sum(p for (i,j),p in w.items() if j<=k) for k in range(n-1)])
        d = Counter()
        for (i,j),p in w.items():
            for u,v in ((i+1,j),(i-1,j),(i,j+1),(i,j-1)):
                key = tuple(sorted((u,v))) if 0<=u<n and 0<=v<n else (i,j)
                d[key]+=p/4
        w = d
        assert sum(d.values())==1
    return out

def walk():
    for m in range(2,14):
        A=mat(m,plan(m))
        assert len(A)==comb(m,2) and det(A)
        for row,(t,i) in zip(A,plan(m)):
            for x,(a,b) in zip(row,combinations(range(m),2)):
                if a+b>t+2*i: assert x==0
                if a+b==t+2*i: assert x==(comb(t,a-i) if i<=a else 0)
    s=read('six.json')
    d=read('tape-extract.json')
    assert hashlib.sha256((base/'six.json').read_bytes()).hexdigest()=='d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c'
    A=mat(5,plan(5))
    assert A==s['integer_rows']==d['matrix']
    assert plan(5)==list(map(tuple,s['row_ti']))==[(t,i-1) for t,i in d['schedule']]
    inv=[[F(x) for x in row] for row in s['physical_inverse']]
    for j,r in enumerate(inv):
        for k in range(10):
            assert sum(x*F(row[k],4**t) for x,row,(t,i) in zip(r,A,plan(5)))==(j==k)
    test=s['signed_test']
    assert [sum(x*F(y) for x,y in zip(r,test['y'])) for r in inv]==test['X']
    for c in s['six_bin_controls']+[s['original_I_II'],s['last_four']]:
        for j,label in enumerate(['aligned','crossed']):
            assert trace(c['n'],c['a'],c['b'],j)==[list(map(F,r)) for r in c[label]]
    dets = [det(A),det(mat(5,[(t,i) for t in range(1,5) for i in ([0,2,3] if t<4 else [2])])),
            det(mat(5,[(t,i) for t in range(1,6) for i in (0,3)])),
            det(mat(5,[(t,0) for t in [*range(1,10),11]]))]
    assert dets==[-12,-270,-6520,603427968]
    print('3..14 bins full rank. 12 positive controls, signed test, inverse, tape. Determinants',dets)
    return A

def lattice(A):
    # Recursively distribute a row into remaining column capacities.
    def generate(i,j,left,cols,arr):
        if i==6:
            yield arr
            return
        lo=max(0,left-sum(cols[j+1:]))
        hi=min(left,cols[j])
        if j==i: lo=hi=cols[j]
        if lo>left: return
        for x in range(lo,hi+1):
            c=cols[:]
            c[j]-=x
            if j==5:
                if x==left: yield from generate(i+1,i+1,rows[i+1],c,arr+[x])
            else: yield from generate(i,j+1,left-x,c,arr+[x])
    rows=[6,5,4,3,2,4,0]
    cells=[(i,j) for i in range(6) for j in range(i,6)]
    prefixes=[[k for k,(i,j) in enumerate(cells) if i<=a and j<=b] for a,b in combinations(range(5),2)]
    counts=[Counter() for _ in range(5)]
    for arr in generate(0,0,6,[1,2,3,4,5,9],[]):
        assert sum(arr)==24
        x=[sum(arr[k]-1 for k in idx) for idx in prefixes]
        y=tuple(sum(a*b for a,b in zip(r,x)) for r in A)
        for c,end in zip(counts,[0,3,5,8,10]): c[y[:end]]+=1
    result=[(len(c),max(c.values())) for c in counts]
    assert result==[(1,25532),(48,1256),(375,164),(8923,9),(25532,1)]
    print('Base lattice, (distinct histories, largest tie)',result)

def spin():
    bell=[1,0,0,1]
    singlet=[0,1,-1,0]
    q=sum(F(singlet[i]*singlet[j],2)*(bell[i]*bell[j]+bell[2*(i//2)+j%2]*bell[2*(j//2)+i%2])
          for i,j in product(range(4),repeat=2))
    assert q==-1
    # Nonnegative coefficient losses for two parents with two children each.
    vals=[F(i,4) for i in range(5)]
    cases=[(u,x,y,(x+y)/2-u) for u,x,y in product(vals,repeat=3) if 2*u<=x+y]
    trials=0
    for p in [F(1,3),F(1,2)]:
        for c,d in product(cases,repeat=2):
            B=1-p*c[0]-(1-p)*d[0]
            V=p*c[3]+(1-p)*d[3]
            r=V/B if B else 0
            for l in range(1,7):
                gap=-B*r**l
                cert=0
                for mass,(u,x,y,w) in [(p,c),(1-p,d)]:
                    a=w/(1-u) if u<1 else 0
                    gap+=mass*((x**l+y**l)/2-u**l)
                    if l==2: cert+=mass*((x-y)**2/4+u*(1-u)*(2*a-a*a)+(1-u)*(a-r)**2)
                assert gap>=0 and (l!=2 or gap==cert)
            trials+=1
    print('Bell quadratic form',q,'| scalar moment tests',trials,'trees, degrees 1..6')
    k=F(7,172)
    assert F(1,80)+k*F(9,80)==F(5,512)+k*F(23,128)==F(47,2752)
    assert F(36,49)+F(4,147)==F(16,21)
    assert 64*F(4,147)==3*F(16,21)**2
    print('Finster tie and December crossing verified')

if __name__=='__main__':
    if '--sources' in sys.argv: sources()
    lattice(walk())
    spin()
