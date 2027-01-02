"""Direct inversion of ten cases plus the oriented matching. No group library."""
from itertools import permutations, combinations
from collections import Counter
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory
from hashlib import sha256
import json,sys
from concordance import run
from flat import J,D,canonical,bitmap
from bank import V,actors,here,q,eta,B,axes

assert __debug__
R,L=run(sys.argv[1])
P=L+R
cross=[a^b for a in L for b in R]
hidden=[x for x in V if x and not q(x) and x not in P+cross]
sym=P+cross+hidden
assert len(hidden)==100
def get(m,i):return m>>i&1
def op(a,u,s=1):
    v=[0]*16
    for i,(j,t) in enumerate(J[a]):v[j]=u[i]*s*t
    return v
def add(a,b):return [x+y for x,y in zip(a,b)]
def product(st):
    g,b=0,0
    for v in st:b^=eta(g,v);g^=v
    assert not g
    return b
def par(p):return sum(x>y for x,y in combinations(p,2))%2
assert (product(L),product(R))==(1,0)
def reconstruct(m,p):
    assert par(p)==1^m.bit_count()%2
    for j in D:
        w=[int(i==j) for i in D]
        for i,k in enumerate(p[:4]):
            s=(-1)**(get(m,i)^get(m,k+5))
            w=add(w,op(L[i],op(R[k],w),s))
        if any(w):break
    assert any(w)
    for i,k in enumerate(p):
        assert w==op(L[i],op(R[k],w),(-1)**(get(m,i)^get(m,k+5)))
    v=w
    for i,a in enumerate(L):
        v=add(v,op(a,w,(-1)**get(m,i)))
    assert sum(t*t for t in v)==6*sum(t*t for t in w)
    return canonical(v)

def read(b,query):return sum(get(b,x)<<j for j,x in enumerate(query))

def solve(bits,queries,alive,depth=0):
    if len(alive)==1:return alive[0]
    assert depth<7
    x=min(queries,key=lambda x:abs(2*sum(get(bits[i],x) for i in alive)-len(alive)))
    return [x]+[solve(bits,queries,[i for i in alive if get(bits[i],x)==t],depth+1) for t in [0,1]]

def verify(tree,b):
    steps=0
    while isinstance(tree,list):
        tree=tree[1+get(b,tree[0])]
        steps+=1
    return tree,steps

def native(bits):
    code=['model Readout { case 60 }','read labels = '+str(list(range(60)))]
    for x in sym:code.append(f'read v{x} = '+str([get(b,x) for b in bits]))
    def claim(Q,success):
        code.append(('prove' if success else 'refute')+' covers(['+','.join(f'v{x}' for x in Q)+'],labels)')
    claim(P,False)
    for Q in [fixed,rectangle]:
        claim(Q,True)
        for x in Q:claim([y for y in Q if y!=x],False)
    with TemporaryDirectory() as wd:
        file=Path(wd)/'match.obl'
        file.write_text('\n'.join(code)+'\n')
        packet=json.loads(check_output([sys.argv[1],'run',file]))
        data=packet['payload']
        assert data['input']['source_sha256']==sha256(file.read_bytes()).hexdigest()
        assert data['result']['all_satisfied'] and len(data['result']['judgments'])==23
        assert packet['sha256']==sha256(json.dumps(data,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()
        return sha256(file.read_bytes()).hexdigest()

fixed=[24,25,26,65,66,70,186,210]
rectangle=[a^b for a in L[2:] for b in R[1:]]
perms=list(permutations(range(5)))
chars=[sum(B(t,x)<<x for x in sym) for t in V]
allrays=set()
labels=Counter()
for m in [0,1,32,33]:
    pi=[p for p in perms if par(p)==1^m.bit_count()%2]
    bits=[bitmap(reconstruct(m,p)) for p in pi]
    for p,h in zip(pi,bits):
        assert read(h,P)==m
        for i,x in enumerate(L):
            for j,y in enumerate(R):
                assert get(h,x^y)^eta(x,y)^get(m,i)^get(m,j+5)==(p[i]==j)
        for c in chars:
            allrays.add(h^c)
            labels[read(h^c,P)]+=1
    assert len({read(h,rectangle) for h in bits})==60
    assert len({read(h,fixed) for h in bits})==60
    assert len({read(h,fixed[:-1]+[67]) for h in bits})==(54 if m&32 else 60)
    if m:continue
    print('native covers on ten, eight, twelve and all omissions',native(bits))
    cols={x:sum(get(b,x)<<i for i,b in enumerate(bits)) for x in hidden+cross}
    hist=Counter((cols[x]^cols[y]).bit_count() for x,y in combinations(hidden,2))
    assert min(abs(x-30) for x in hist)==4
    print('hidden Hamming distances',sorted(hist.items()))
    paths=solve(bits,hidden,list(range(60)))
    checks=[verify(paths,b) for b in bits]
    assert [i for i,_ in checks]==list(range(60))
    print('one adaptive hidden tree depths',sorted(Counter(d for i,d in checks).items()))
    payload=''.join(f'{x} {t}\n' for x,t in cols.items())
    print(check_output([sys.argv[2]],input=payload,text=True).strip())
assert len(allrays)==61440 and len(labels)==1024 and set(labels.values())=={60}

# Reach the entire atlas from one chart under just the input turns.
charts=[tuple(sorted(P))]
visited=set(charts)
for chart in charts:
    for a in axes:
        image=tuple(sorted(x^a if B(a,x) else x for x in chart))
        if image not in visited:
            charts.append(image)
            visited.add(image)
assert len(charts)==12096
print('all ten-sign fibers',len(labels),'size 60. Joint atlas',len(charts)*len(allrays))

# Price of ordinary row-by-row membership testing, last candidate inferred.
depths=[]
for p in perms:
    if not par(p):continue
    remain=list(range(5))
    d=0
    for x in p[:3]:
        d+=min(1+remain.index(x),len(remain)-1)
        remain.remove(x)
    depths.append(d)
assert max(depths)==9 and sum(depths)==403
print('adaptive cross tree depths',sorted(Counter(depths).items()))
