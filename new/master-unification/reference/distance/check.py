"""Exact comparison, pooled collision, stabilizer and threshold controls. Run from this folder."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter
from fractions import Fraction
from functools import reduce
from pathlib import Path
from tempfile import TemporaryDirectory
from math import comb,prod
import json,subprocess,hashlib,sys,re
assert __debug__
exe=Path(sys.argv[1]).resolve()
def bank(x):return '['+','.join(map(str,x))+']'
def sha(x):return hashlib.sha256(x).hexdigest()
def run(name,s):
    p=Path(name+'.obl')
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
    with TemporaryDirectory() as d:
        f=Path(d)/'check.obl'
        for inv in (False,True):
            f.write_text(re.sub('^(prove|refute) ',lambda g:'prove ' if g[1]=='refute' else 'refute ',s,flags=re.M) if inv else s)
            def call():
                r=subprocess.run([exe,'run',f],capture_output=True)
                assert r.returncode==2*inv,(r.returncode,r.stderr[:300],r.stdout[:100])
                return r.stdout
            raw=call()
            assert raw==call()
            obj=json.loads(raw)['payload']
            assert obj['input']['source_sha256']==sha(f.read_bytes())
            z=obj['result'];rows=z['judgments']
            assert rows and all(v['satisfied']!=inv for v in rows)
            if not inv:ans=z['values']
            print(name,len(rows),'twice',2*inv,sha(raw))
    return ans
def dot(a,b):return (a&b).bit_count()%2
I=range(256)
E=json.loads(Path('../../descent/data/bank.json').read_text())['B']
U=[230,217,185,118,110,157,155,103]
for name,R in [('SectorE',E),('SectorU',U)]:
    data='model '+name+' { port '+bank('a%d'%i for i in range(8))+' compare = '+bank(bank(r>>i&1 for i in range(8)) for r in R)+' }\n'
    data+='h = produce(a0,a1)\n'
    for i in I:
        expr=reduce(lambda x,y:'other('+x+','+y+')',['a%d'%j for j in range(8) if i>>j&1] or ['other(a0,a0)'])
        data+=f'g{i} = {expr}\n'
    data+='case cube = '+bank('g%d'%i for i in I)+'\nread hot = compare(h,cube)\n'
    data+=''.join('read r%d = compare(a%d,cube)\n'%(i,i) for i in range(8))
    data+='read rerun = other(r0,r1)\nprove covers(hot,rerun)\nprove derive([r0,r1],hot)\nrefute covers(r0,hot)\nrefute covers(r1,hot)\n'
    z=run(name,data)
    assert z['h']['coord']==3
    gram=[sum((1<<j)*z['r%d'%i][1<<j] for j in range(8)) for i in range(8)]
    assert gram==R
    def b(x,y):return sum(z['r%d'%i][y] for i in range(8) if x>>i&1)%2
    def eta(x,y):return sum(dot(((r&((1<<i)-1))|(1<<i)),y) for i,r in enumerate(gram) if x>>i&1)%2
    assert all(b(a,c)==(eta(a,c)^eta(c,a)) for a in I for c in I)
    assert all(z['hot'][i]==dot(i,63)==b(3,i) for i in I)
    assert eta(3,3)
    S=[i for i in I if not i or not eta(i,i)]
    C=[i for i in S if not b(3,i)]
    assert len(S)==136 and len(C)==64
    phases={0:1}
    for x in (6,9,96,144):phases.update({a^x:v*(-1)**eta(a,x) for a,v in phases.items()})
    assert len(phases)==16 and set(phases)<=set(S)
    assert all(phases[x^y]==u*v*(-1)**eta(x,y) for x,u in phases.items() for y,v in phases.items())
    K=sorted(set(C)&set(phases))
    assert len(K)==8 and set(phases)-set(K)=={a^96 for a in K}
    assert {a^96^3 for a in K}<=set(S)-set(phases)
    # All underlying totally singular subspaces and all K quotients.
    spaces={(0,)}
    for k in range(4):
        spaces={tuple(sorted(H+tuple(a^x for a in H))) for H in spaces for x in S if x not in H and all(not b(x,a) for a in H)}
    assert len(spaces)==270
    q=Counter(tuple(x for x in L if x in C) for L in spaces)
    assert len(q)==135 and set(q.values())=={2}
    print(name,'K',K,'two projected extensions each',len(q),'oriented complex stabilizer records',len(q)*8)
    import flat
    flat.verify(S,C,b,spaces)
# In a canonical column at n=3 the third row is XOR of the first two.
def reading(k,vals):return 'read '+k+' = '+bank(vals)+'\n'
def change(x,y):return 'change('+x+','+y+')'
def other(x,y):return 'other('+x+','+y+')'
def neg(x):return other('unit',x)
D='model Block { case 256 }\n'+reading('unit',[1]*256)
D+=''.join(reading(f'r{i}',[(x>>i)&1 for x in I]) for i in range(8))
D+=''.join(f'read r{i+8} = other(r{i},r{i+4})\n' for i in range(4))
for j in range(3):
    W=[f'r{i+4*j}' for i in range(4)]
    e=reduce(other,(change(x,y) for x,y in combinations(W,2)))
    D+='read a%d = %s\n'%(j,change(e,neg(reduce(other,W))))
D+='read accept = change(a0,change(a1,a2))\n'
D+='prove derive([a0,a1,a2],accept)\nprove force(a0,1,accept,"free")\n'
for i in range(3):D+='refute covers('+bank(f'a{j}' for j in range(3) if j!=i)+',accept)\n'
for i in range(8):D+='refute covers('+bank(f'r{j}' for j in range(8) if j!=i)+',accept)\n'
z=run('Block',D)
assert z['accept']==[int(all(j.bit_count()==2 for j in (x&15,x>>4,(x&15)^(x>>4)))) for x in I]
assert sum(z['accept'])==24
print('accepted 24 of 256')
def balanced(parts):
    return (prod(comb(4*d,2*d) for d in parts)-3*prod(comb(2*d,d) for d in parts))//8
def labels(parts):
    n=sum(parts)
    for v in product((1,-1),repeat=n-1):
        s=v+(prod(v),)
        yield tuple(sum(s[sum(parts[:i]):sum(parts[:i+1])]) for i in range(len(parts)))
def counts(parts,m):
    # Exchangeable copies, kept explicitly ordered for independent direct checks.
    k=0;examples=None;angle=Counter()
    for cols in product(list(labels(parts)),repeat=m):
        paths={}
        for orient in product((1,-1),repeat=m):
            y=tuple(sum(x*v for x,v in zip(row,orient)) for row in zip(*cols))
            paths.setdefault(y,[]).append(orient.count(-1))
        ambiguous=[sorted(w) for w in paths.values() if min(w)!=max(w)]
        for w in paths.values():assert len(set(v%4 for v in w))==1
        if ambiguous:
            k+=1
            angle.update(tuple(v) for v in ambiguous)
            examples=examples or cols
            if m==4:assert ambiguous==[[0,4]]
    return k,angle,examples
for parts in ((3,),(2,1),(1,1,1)):
    for m in range(1,5):
        k,a,w=counts(parts,m)
        assert k==(balanced(parts) if m==4 else 0)
    print('3 terminals',parts,'witness',w,'distance at sharp pair',Fraction(k,8*256))
    if parts==(1,1,1):witness=w
# Native force on fixed observed charges. Paths are all admitted local sign labels.
for m in range(1,5):
    W=list(product((1,-1),repeat=m))
    groups=[tuple(sum(x*v for x,v in zip(row,bits)) for row in zip(*witness[:m])) for bits in W]
    g='model Path%d { case %d }\n'%(m,len(W))
    g+=reading('fibre',[sorted(set(groups)).index(x) for x in groups])
    g+=reading('weight',[x.count(-1) for x in W])
    g+=reading('modfour',[x.count(-1)%4 for x in W])
    g+='prove covers(fibre,modfour)\n'+('prove' if m<4 else 'refute')+' covers(fibre,weight)\n'
    run('Path%d'%m,g)
def exact_count(parts):
    # Multiply four oriented columns by convolution on row sums.
    h=Counter(labels(parts));q=Counter()
    for x,u in h.items():
        for y,v in h.items():q[tuple(a+b for a,b in zip(x,y))]+=u*v
    return sum(v*q[tuple(-a for a in x)] for x,v in q.items())
for n in [3,5,7]:
    for parts in ((n,),(n-1,1),(1,)*n):
        assert exact_count(parts)==balanced(parts)
        print(n,parts,'sharp gap',Fraction(balanced(parts),8*2**(4*(n-1))))


# Exact pooled visibility at Delta=pi/4. Store radical sums rather than decimals.
from math import factorial,isqrt
def pool(parts,m):
    result=Counter()
    columns=list(labels(parts))
    for ids in combinations_with_replacement(range(len(columns)),m):
        cols=[columns[j] for j in ids]
        ways=factorial(m)//prod(factorial(n) for n in Counter(ids).values())
        h={(0,)*len(parts):Counter({0:1})}
        for col in cols:
            v={}
            for y,c in h.items():
                for sign in (1,-1):
                    row=tuple(a+sign*k for a,k in zip(y,col))
                    f=v.setdefault(row,Counter())
                    for w,count in c.items():f[(w+(sign<0))%8]+=count
            h=v
        for c in h.values():
            assert len({k%4 for k in c})==1
            if len(c)==2:
                k,l=c.values()
                num=k*l
                scale=next(i for i in range(isqrt(num),0,-1) if num%(i*i)==0)
                result[num//scale**2]+=2*ways*scale
    return dict(sorted(result.items()))
rows=[]
for parts in ((3,),(2,1),(1,1,1)):
    for m in range(4,9):
        R=pool(parts,m)
        if m==4: assert R=={1:2*balanced(parts)}
        rows.append(dict(groups=parts,m=m,denominator=2**(3*m),radicals=R))
out=json.dumps(rows,indent=1)+'\n'
if '--write' in sys.argv:Path('visibility.json').write_text(out)
assert out==Path('visibility.json').read_text()
print('pooled m=4..8',sha(out.encode()))
