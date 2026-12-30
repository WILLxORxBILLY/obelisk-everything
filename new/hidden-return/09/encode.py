"""Encode an actual two-register program. Never runs the given program.
Input JSON is a nonempty list of lists [opcode, *zero_based_targets].
By default emit n and the fixed-guard symbolic description only. Optional full
expansion writes one comparison per row, with fractions of up to O(n) bits.
"""
import json,sys
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from menu import System,general,merge,simple

def encode(program):
    if not isinstance(program,list) or not program:raise ValueError('Empty program')
    offsets=[];j=0
    for row in program:
        if not isinstance(row,list) or not row or not all(type(a)==int for a in row):
            raise ValueError('Expected integer instruction')
        if not 1<=row[0]<=5 or len(row)!=(0,2,2,3,3,1)[row[0]]:
            raise ValueError('Invalid opcode or arity')
        offsets.append(j);j+=max(1,len(row)-1)
    digits=[]
    for i,(op,*targets) in enumerate(program):
        digits.append(op)
        if op==5 and i+1<len(program):digits.append(0)
        for t in targets:
            if not 0<=t<len(program):raise ValueError('Bad jump')
            digits.extend([1]*offsets[t]+[0])
    digits.append(5)
    n=0
    for d in reversed(digits):n=6*n+d
    return n,offsets

def decode(n,j):
    while j:
        if not n:raise ValueError('Missing delimiter')
        n,d=divmod(n,6);j-=int(d==0)
    n,d=divmod(n,6)
    row=[d]
    for _ in range((0,1,1,2,2,0)[d]):
        address=0
        while n%6:
            n,digit=divmod(n,6)
            assert digit==1
            address+=1
        if not n:raise ValueError('Missing address')
        n//=6;row.append(address)
    return row

def emit(n,single):
    book,_=general(System().compile(),n)
    (merge if single else simple)(book)
    book.export(None)
    return dict(names=list(book.order),rows=[[book.order[x],lag,book.order[y],str(v)]
        for (x,lag,y),v in book.pairs.items()])

def check():
    from machine import simulate
    cases=0
    for m in (1,2,3):
        choices=[[op,*t] for op in range(1,6) for t in product(range(m),repeat=(0,1,1,2,2,0)[op])]
        for p in product(choices,repeat=m):
            n,offsets=encode(list(p))
            for (op,*j),at in zip(p,offsets):
                assert [op]+[offsets[a] for a in j]==decode(n,at)
            cases+=1
    n,_=encode([[5]])
    run,_=simulate(n,800);System().compile().solve(run)
    assert n==35 and len(run)==706
    print(cases,'program encodings through three instructions, canonical halt',n,'closes in',len(run),'steps')
    for single in (False,True):
        b=emit(5,single)
        assert b==json.loads(Path('data',('single' if single else 'menu')+'.json').read_text())
        def shape(x):return x['names'],[v[:3] for v in x['rows']]
        books=[emit(i,single) for i in range(5)]
        target=emit(n,single)
        assert all(shape(x)==shape(b) for x in books+[target])
        def coef(i):
            r=F(1)
            for j in range(5):
                if i!=j:r*=(F(1,2**n)-F(1,2**j))/(F(1,2**i)-F(1,2**j))
            return r
        weights=list(map(coef,range(5)));cache=set()
        for i,(_,_,_,v) in enumerate(target['rows']):
            key=tuple(x['rows'][i][-1] for x in books)+(v,)
            if key not in cache:
                assert sum(w*F(u) for w,u in zip(weights,key))==F(v)
                cache.add(key)
        print(len(b['names']),'names, all',len(b['rows']),'rows interpolate correctly at canonical halt')
if __name__=='__main__':
    if sys.argv[1:]==['--test']:check()
    else:
        import argparse
        p=argparse.ArgumentParser(description=__doc__)
        p.add_argument('program',type=Path)
        p.add_argument('--direct',action='store_true')
        p.add_argument('--expand',type=Path)
        args=p.parse_args()
        n,addresses=encode(json.loads(args.program.read_text()))
        print(json.dumps(dict(n_hex=hex(n),addresses=addresses,names=496 if args.direct else 540)))
        if args.expand:
            # The strings represent internally generated exact rationals only.
            sys.set_int_max_str_digits(0)
            with args.expand.open('x') as out:
                json.dump(emit(n,not args.direct),out,separators=(',',':'))
                out.write('\n')
