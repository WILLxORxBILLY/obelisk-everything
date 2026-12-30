"""Exhaust the positive-language residuals independently of their affine description."""
from itertools import product,combinations
from collections import Counter,deque
from pathlib import Path
import json

def B(x,y):
    return ((((x&0x55)<<1)|((x&0xaa)>>1))&y).bit_count()%2

def turn(a,x):return x^a if B(x,a) else x

def after(S,a):
    return frozenset(x^a for x in S if B(x,a))

def check(n):
    V=range(1<<n)
    P=range(1,1<<n)
    top=frozenset(V)
    queue=deque([top])
    trace={top:()}
    transitions={}
    while queue:
        S=queue.popleft()
        row=[]
        for a in P:
            T=after(S,a)
            row.append(T)
            if T not in trace:
                queue.append(T)
                trace[T]=trace[S]+(a,)
        transitions[S]=row
    empty=frozenset()
    assert empty in trace
    # Distinguish F21 futures by raw right extension. No coordinates used.
    def signature(S):return tuple(bool(t) for t in transitions[S])
    sig={S:signature(S) for S in trace}
    sig2={S:(bool(S),sig[S],tuple(sig[t] for t in transitions[S])) for S in trace}
    assert len(set(sig2.values()))==len(trace)
    assert len(set(sig.values()))<len(trace)
    counts=Counter()
    stable=Counter()
    for S,word in trace.items():
        if S in (top,empty):continue
        assert 0 not in S
        U=frozenset(x^next(iter(S)) for x in S)
        assert all(x^y in U for x in U for y in U)
        k=len(word)
        assert len(S)==1<<(n-k)
        sure={a for a in P if len(after(S,a))==len(S)}
        assert len(sure)==1<<(k-1)
        assert sum(not b for b in sig[S])==len(sure)-1
        W={x for x in V if not any(B(x,u) for u in U)}
        R=U&W
        counts[k]+=1
        # Invariance tested under individual turns stabilizing the fibre.
        choices={a for a in P if after(S,a)}
        for v in P:
            if all(turn(v,x) in S for x in S):
                choices={a for a in choices if turn(v,a)==a}
        assert choices==R&sure
        assert all(after(S,a)==S for a in choices)
        # If there are two, a symmetry fixing S moves either to the other.
        for a,b in combinations(sorted(choices),2):
            x=next(iter(S))
            r=a^b
            def move(t):return t^(x if B(t,r) else 0)^(r if B(t,x) else 0)
            assert move(a)==b and {move(t) for t in S}==S
            assert all(B(move(c),move(d))==B(c,d) for c,d in product(V,repeat=2))
        stable[k,len(choices)==1]+=1
    for a,b in product(P,repeat=2):
        stage=after(after(top,a),b)
        assert stage
        assert bool(after(stage,a))==(not B(a,b))
    # Count all possible affine flats by Gaussian binomial coefficients.
    for k in range(1,n+1):
        num=den=1
        for j in range(k):
            num*=2**n-2**j
            den*=2**k-2**j
        assert counts[k]==num*(2**k-1)//den
    print('rank',n,'states',len(trace),'flats by codimension',sorted(counts.items()),'one-letter signatures',len(set(sig.values())))
    print('by codimension, existence of an equivariant enabled actor:',sorted(stable.items()))
    assert trace[empty]==(1,2,1)
    if n==4:
        data=[]
        for S,w in trace.items():
            if S in (top,empty):continue
            data.append(dict(word=w,points=sorted(S)))
        Path('evidence/residuals.json').write_text(json.dumps(data,separators=(',',':'))+'\n')

def native():
    lines=['# Three effective calls must all move one and the same evolving target.',
           'model Return {',' port [a,b,c,d]',
           ' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}']
    names=['z','a','b','ab','c','ac','bc','abc','d','ad','bd','abd','cd','acd','bcd','abcd']
    for i,v in enumerate(names):
        if not i:lines+=['z = other(a,a)']
        elif i&(i-1):lines+=[f'{v} = other({names[i&(i-1)]},{names[i&-i]})']
    def case(name,items):lines.append('case '+name+' = ['+','.join(items)+']')
    case('start',names)
    for i in [1,2,4,8]:
        a=names[i]
        case('once'+a,[f'turn({a},{v})' for v in names])
        lines+=[f'read p{a} = compare({a},start)']
    lines+=['read zero = other(pa,pa)']
    for i,j in product([1,2,4,8],repeat=2):
        a,b=names[i],names[j]
        case('twice'+a+b,[f'turn({b},turn({a},{v}))' for v in names])
        lines+=[f'read mid{a}{b} = compare({b},once{a})',
                f'read end{a}{b} = compare({a},twice{a}{b})',
                f'read both{a}{b} = change(p{a},mid{a}{b})',
                f'prove force(both{a}{b},1,end{a}{b},{1-B(i,j)})']
    Path('Return.obl').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    check(2);check(4);native()
