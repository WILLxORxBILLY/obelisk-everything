"""Independent checks. No import from the compiler, no reciprocity for the witness check."""
import json, itertools, hashlib
from pathlib import Path
from math import prod, isqrt
from fractions import Fraction as F

D=json.load(open("results.json"))
N=json.load(open("native/receipts.json"))
P=[3,5,11,13,19,29]
assert P==D['primes']
S=range(64)
def xor(a,s):
    return bin(a&s).count('1')%2
def data(s):
    return prod(p for i,p in enumerate(P) if s>>i&1)
def primes(limit):
    sieve=bytearray([1])*(limit+1)
    for x in range(2,limit+1):
        if sieve[x]:
            yield x
            for j in range(x*x,limit+1,x):sieve[j]=0
pr=list(primes(17449))
sq={p:{i*i%p for i in range(1,p)} for p in P}
def test(a,u,v,f):
    assert u*v==prod(f) and len(f)==len(set(f))
    h=F(2*v,u+v)
    x=F(0)
    for q in f:
        assert q in pr and q not in P and q!=2
        y=F(q-1,q+1)*(1 if u%q==0 else -1)
        x=(x+y)/(1+x*y)
    assert 1-x==h
    for s in S:
        d=data(s)
        local=[u*v%p in sq[p] for p in P if d%p==0]
        local.extend(pow(d,(q-1)//2,q)==1 for q in f)
        local.append((u*v)%4==1 or d%4==1)
        assert local.count(False)%2==0
        assert all(local)==(xor(a,s)==0)
    return h

# Independent lower bounds by minimal local character buckets.
# For this bank ε has weight 3. Except ε itself, total 3 mod 4 count must be even.
def prices(odd,frac):
    chars={}
    for q in pr:
        if q in P or q==2 or (not odd and q%8!=1):continue
        c=sum(1<<i for i,p in enumerate(P) if pow(p,q//2,q)==q-1)
        chars.setdefault((c,q%4),[]).append(q)
    best={0:1}
    for a in range(1,64):
        x=chars[a,1]
        opts=[x[:2]]
        if a.bit_count()==1:opts.append(x[:1])
        if odd:
            y=chars[a,3]
            z=chars[0,3]
            assert len(y)>=2 and z
            opts.extend([y[:2],[x[0],y[0],z[0]]])
            if a==21:opts.append([y[0]])
            if a.bit_count()==1:opts.append([y[0],z[0]])
        assert len(x)>=2
        best[a]=min((max(max(f),prod(f)//max(f)) if frac else prod(f)) for f in opts)
    return best

def verify_code(rows):
    code=[tuple(xor(a,s) for a in rows) for s in S]
    dec={}
    for s,w in enumerate(code):
        for j in range(-1,10):
            t=tuple(x^(i==j) for i,x in enumerate(w))
            assert t not in dec
            dec[t]=s
    assert len(dec)==704
    assert min(sum(i!=j for i,j in zip(x,y)) for x,y in itertools.combinations(code,2))==3

def robust_minimum(cost,h):
    # Enumerate ALL multisets strictly below h. Unlike the generator, no dual bound.
    # Include even ten repetitions. Zero rows are dominated by any available row.
    cheap=[a for a in cost if a and cost[a]<h]
    supports={a:sum(1<<(s-1) for s in range(1,64) if xor(a,s)) for a in cheap}
    full=(1<<63)-1
    def visit(j,k,b1,b2,b3):
        if not k:
            assert b3!=full
            return 1
        n=0
        for i in range(j,len(cheap)):
            z=supports[cheap[i]]
            n+=visit(i,k-1,b1|z,b2|(b1&z),b3|(b2&z))
        return n
    return visit(0,10,0,0,0)

for name,entry in N.items():
    src=Path("native/"+name+".obl").read_bytes()
    assert hashlib.sha256(src).hexdigest()==entry["sha256"]
    assert src.count(b'change(')==entry['changes']
for a,(q,r) in enumerate(N['Fold']['input_pairs']):
    assert q%8==r%8==1 and q*r==N['Fold']['ratios'][a]
    assert [q,r]==[x for x in pr if x%8==1 and
                     sum(1<<i for i,p in enumerate(P) if x%p not in sq[p])==a][:2]
    test(a,q*r,1,[q,r])
for name,b in D.items():
    if 'best' not in b:continue
    c=prices(name.startswith('odd'),name.endswith('Fraction'))
    depths={}
    for key,(u,v,f) in b['bank'].items():
        a=int(key)
        assert max(u,v)==c[a]
        depths[a]=test(a,u,v,f)
    w=b['best']
    verify_code(w['rows'])
    h=max(c[a] for a in w['rows'])
    assert h==w['height']
    delta=min(abs(depths[a]-depths[b]) for a,b in itertools.combinations(w['rows'],2))
    assert delta==F(w['gap']) and F(2,1<<w['absolute_error_bits'])<delta<=F(4,1<<w['absolute_error_bits'])
    print(name,h,"cheaper multisets rejected",robust_minimum(c,h))
assert D['original']['rows']==[1,2,4,8,16,32,27,45,14,48]
verify_code(D['original']['rows'])
assert N['Correct']['nine']['collision']==[5,183]
assert N['Repair']['trace']==[dict(pair=[0,1<<i],K=64>>i,row=1<<i) for i in range(6)]
assert xor(3,3)==0 and any(2297%p not in sq[p] for p in [3,5])
assert 2**9<64*10
print("PASS 20480 local families/states, five SEC panels, price and fold checks")

# Direct independent enumeration below and including two exceptional prices.
# Factor lists are built forward from small primes.
def triple(data_primes,cap,fraction):
    prime_menu=[p for p in pr if p<=cap and p>2 and p not in data_primes]
    sides={1:()}
    for q in prime_menu:
        sides.update({x*q:f+(q,) for x,f in list(sides.items()) if x*q<=cap})
    matches=[]
    for u,f in sides.items():
        for v,g in (sides.items() if fraction else [(1,())]):
            if u<v or set(f)&set(g):continue
            def neg(s):
                d=prod(p for i,p in enumerate(data_primes) if s>>i&1)
                if d%4==3 and u*v%4==3:return True
                return (any(pow(u*v,p//2,p)==p-1 for p in data_primes if d%p==0) or
                        any(pow(d,q//2,q)==q-1 for q in f+g))
            if all(neg(s)==bool(xor(3,s)) for s in range(8)):
                matches.append((u,v,len(f+g)))
    print(data_primes,'optimal',matches)
    return matches
assert triple([5,47,53],1001,False)==[(1001,1,3)]
assert triple([3,13,29],35,True)==[(35,23,3)]
