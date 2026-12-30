"""Exhaustive residual word checks through actor-span dimension four."""
from collections import Counter
import json
from pathlib import Path
import sys

def extend(F,a):
    return F | frozenset(x^a for x in F)

def spaces(n):
    S={frozenset([0])}
    for x in range(1,1<<n): S.update([extend(U,x) for U in S])
    return sorted(S,key=lambda K:(len(K),sorted(K)))

def alt(v,t):
    return (((v&int('01'*t,2))<<1)|((v&int('10'*t,2))>>1)) if t else 0

def bit(x):
    return x.bit_count()%2

def reason(n,B,f,d,F,L):
    r=n+2-len(F).bit_length()
    b=bit(f&d)
    if not L:return 'yes' if d==0 and r==1 else 'empty'
    if L<r:return 'span'
    if not any(B):return 'yes' if b==L%2 else 'parity'
    if L==1:return 'yes' if b else 'one'
    if L==2:
        if b and not B[d]:return 'two adjacent'
        if r==2 and not b and B[d] and not any(bit(B[d]&a) for a in F):return 'two silent'
    if L==3 and r==3 and b and not B[d] and not any(B[a] for a in F):return 'three'
    return 'yes'

def run():
    total=Counter()
    examples={}
    results=[]
    for n in range(1,5):
        W=range(1<<n)
        U=spaces(n)
        for j in range(n//2+1):
            B=[alt(x,j) for x in W]
            out=Counter()
            for f in range(1,1<<n):
                paths={(0,frozenset([0]))}
                edges={x:[a for a in W if bit((f^B[x])&a)] for x in W}
                for L in range(n+4):
                    finals={d:[] for d in W}
                    for d,Q in paths: finals[d].append(Q)
                    for d in W:
                        if B[d]==f:continue
                        for P in U:
                            F=extend(P,d)
                            possible=any(len(F)*len(Q)==(1<<n)*len(F&Q) for Q in finals[d])
                            why=reason(n,B,f,d,F,L)
                            assert possible==(why=='yes'),(n,j,f,d,P,L,why,finals[d])
                            out[why]+=1
                            examples.setdefault(why,(n,j,f,d,sorted(P),L))
                    paths={(x^a,extend(Q,a)) for x,Q in paths for a in edges[x]}
            print('dimension',n,'pairing rank',2*j,'subspaces',len(U),'tests',sum(out.values()),'accepted',out['yes'])
            total.update(out)
            results.append(dict(dimension=n,pairingRank=2*j,subspaces=len(U),counts=dict(out)))
    print('PASS',sum(total.values()),dict(total))
    print('First controls (dimension, number of pairs, lambda, displacement, prefix subspace, length)')
    for k in sorted(examples):print(k,examples[k])
    return dict(results=results,examples=examples,totals=dict(total))

if __name__=='__main__':
    path=Path(__file__).with_suffix('.json')
    data=json.dumps(run(),sort_keys=True,indent=2)+'\n'
    if '--write' in sys.argv:path.write_text(data)
    assert path.read_text()==data
