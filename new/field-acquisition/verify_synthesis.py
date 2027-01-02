"""Independent controls. No imports from the synthesis library, no large factorizations."""
from math import gcd,prod,comb
from itertools import combinations, product
from fractions import Fraction
from pathlib import Path
from hashlib import sha256
import json

p=[3,5,11,13,19,29]
synth=json.load(open('synthesis.json'))
def qr(d,q):
    return pow(d,(q-1)//2,q)==1
def prime(x):
    return x>=2 and all(x%t for t in range(2,x))
def val(s,values):
    return prod(x for i,x in enumerate(values) if (s>>i)&1)
def bit(a,s):
    return bin(a&s).count('1')%2
def joint_Q(f,primes,s):
    d=val(s,primes)
    return all(qr(d,q) for q in f) and all(qr(prod(f),x) for x in primes if not d%x)
def precision(vals):
    h=sorted(Fraction(2,x+1) for x in vals)
    gap=min(y-x for x,y in zip(h,h[1:]))
    b=0
    while Fraction(2,1<<b)>=gap:b+=1
    return dict(gap=str(gap),least_bits=b)

def check_panel(spec):
    data,D,Q,A,E,F=[spec[x] for x in ('primes','carrier','settings','rows','basis','F')]
    assert len(D)==len(data) and len(Q)==len(A) and len(set(Q))==len(Q)
    assert all(q%8==1 and prime(q) and q not in data and F%q==1 for q in Q)
    assert all(gcd(x,y)==1 for x,y in combinations(E,2))
    assert F%prod(E)==0 and gcd(F//prod(E),prod(E))==1
    # This is checked with no access to the construction or its gcd trace.
    for i,d in enumerate(D):
        assert d%data[i]==0 and gcd(d//data[i],prod(data))==1
        assert F%data[i]==0 and (F//data[i])%data[i]
        for a,q in zip(A,Q):
            assert d%q and (not qr(d,q))==bool((a>>i)&1)
        rem=d
        for e in E:
            assert e>1
            while rem%e==0:rem//=e
        assert rem==1
    for s in range(1<<len(data)):
        d=val(s,D)
        for a,q in zip(A,Q):
            assert (not qr(d,q))==bit(a,s)

def main():
    Q=[q for q in range(17,314,8) if prime(q)]
    best=0
    changes=[]
    tests=0
    # Use direct modular tests, count accepted cases rather than taking ranks.
    yes={q:sum(1<<s for s in range(64) if qr(val(s,p),q)) for q in Q}
    for subset in range(1,1<<len(Q)):
        f=[q for j,q in enumerate(Q) if subset>>j&1]
        d=prod(f)
        forbidden=sum(1<<i for i,x in enumerate(p) if not qr(d,x))
        ok=sum(1<<s for s in range(64) if not s&forbidden)
        for q in f:ok &= yes[q]
        m=ok.bit_count()
        assert m and m&(m-1)==0
        if best<m<64:
            best=m
            r=6-(m.bit_length()-1)
            if changes and changes[-1][0]==f[-1]:changes.pop()
            changes.append([f[-1],r])
        tests+=1
    assert changes==[[e['leaf'],e['rank']] for e in synth['frontier']]
    for c in synth['frontier']:
        assert sum(joint_Q(c['selected'],p,s) for s in range(64))==2**(6-c['rank'])
    F=synth['two']
    assert F%8==1 and all(F%x and not qr(F,x) for x in p)
    assert all((val(s,p)%8 in (3,5))==bool(bit(63,s)) for s in range(64))
    assert all((not joint_Q([313],p,s))==bit(2,s) for s in range(64))
    # Every nonzero source and target. Check the two turns with the 12x12 pairing.
    routes=0
    def trans(c,x):
        flip=bit(c,(x>>6)|((x&63)<<6))
        return x^c if flip else x
    for a,b in product(range(1,64),repeat=2):
        if a==b:continue
        v=next(x for x in range(1,64) if bit(a,x) and bit(b,x))
        c=(a^b)<<6
        for s in range(64):
            u=trans(c|v,trans(c,s))
            assert u<64 and bit(b,u)==bit(a,s) and trans(c,trans(c|v,u))==s
            routes+=1
    # Direct decision capacity, for all 1..12 free bits.
    for n in range(1,13):
        for h,k in product(range(1,n+1),repeat=2):
            m=2**h-2**max(0,h-k)+max(0,k-h)
            capacity=lambda w:2**(n-k)+sum(min(2**(n-h),2**(n-k+i)) for i in range(w))
            assert capacity(m-1)<2**n==capacity(m)
    C=synth['panel']['compiled']
    check_panel(C)
    data=C['carrier']
    # Anti-shortcut witness. A q-place predicts acceptance yet a data divisor fails.
    counter=next((i,j,q,z) for i,d in enumerate(data) for j,q in enumerate(C['settings'])
                 if qr(d,q) for z in range(3,500,2) if prime(z) and d%z==0
                 and d%(z*z)!=0 and not qr(q,z))
    # independent small counter on two linked controls: d=3 and d=5 are individually
    # rejected by 17; their product is accepted at 17 but fails at the two data places.
    assert qr(15,17) and not joint_Q([17],p,3)
    assert all(Fraction(2,q+1).denominator==(q+1)//2 for q in C['settings'])
    r=json.load(open('synthesis-native/receipts.json'))
    for name,e in r.items():
        assert sha256(Path('synthesis-native/'+name+'.obl').read_bytes()).hexdigest()==e['sha256']
    print(json.dumps(dict(frontier=changes,subsets=tests,two_turn_states=routes,crt_only_counter=counter,
                          original_depth=precision([val(s,p) for s in range(64)]),
                          decorated_depth=precision([val(s,data) for s in range(64)]),
                          panel_depth=precision(C['settings'])),indent=2))
if __name__=='__main__':main()
