"""Model-conditional exact tails for precommitted independent challenges."""
import argparse
import csv
import json
from fractions import Fraction
from decimal import Decimal, localcontext, ROUND_CEILING
from math import comb
from pathlib import Path
from bank import B, V, axes, actors

def upper(value):
    with localcontext() as context:
        context.prec=16
        context.rounding=ROUND_CEILING
        return Decimal(value.numerator)/Decimal(value.denominator)

def tail(n,k,p):
    """Exact binomial right tail. Also bounds adaptive nulls with conditional cap p."""
    a,b=p.numerator,p.denominator
    if k==0 or a==b:
        return Fraction(1)
    term=comb(n,k)*a**k*(b-a)**(n-k)
    s=term
    for j in range(k,n):
        term=term*((n-j)*a)//((j+1)*(b-a))
        s+=term
    return Fraction(s,b**n)

def evaluate(settings,raw,tv=Fraction(0)):
    if len(raw)!=len(settings) or not settings:
        raise ValueError('Supply exactly one row per scheduled pair of shots')
    if not 0<=tv<=1:
        raise ValueError('TV allowance must be in [0,1]')
    scores=[0,0]
    for i,(params,outcome) in enumerate(zip(settings,raw,strict=True)):
        x=params['pair']
        if not (x in (1,7) and params['expected']==B(x,39)
                and params['pair_flip'] in (0,1) and params['word_flip'] in (0,1)
                and params['word']==axes
                and len(params['checks'])==len(params['masks'])==8
                and all(c in actors for c in params['checks'])
                and all(v in V for v in params['masks'])):
            raise ValueError(f'Unexpected settings in row {i}')
        if (set(outcome)!={'trial','pair','word'} or outcome['trial']!=str(i)
            or any(outcome[k] not in ('0','1','lost') for k in ('pair','word'))):
            raise ValueError(f'Invalid record at scheduled row {i}')
        scores[0]+=int(outcome['pair']==str(B(x,39)^params['pair_flip']))
        scores[1]+=int(outcome['word']==str(params['word_flip']))
    n=len(settings)
    return [(k,tail(n,k,min(Fraction(1),p+tv))) for k,p in
            zip(scores,[Fraction(1,2),Fraction(23,30)],strict=True)]

def selftest():
    for p in map(Fraction,('1/2','23/30','1')):
        for n in range(1,12):
            for k in range(n+1):
                assert tail(n,k,p)==sum(comb(n,j)*p**j*(1-p)**(n-j) for j in range(k,n+1))
    setting=dict(pair=7,expected=1,pair_flip=1,word_flip=1,word=axes,checks=axes,masks=axes)
    data=[dict(trial='0',pair='0',word='1'),dict(trial='1',pair='lost',word='lost')]
    assert evaluate([setting]*2,data)==[(1,Fraction(3,4)),(1,1-Fraction(7,30)**2)]
    for bad in ([],data[:1],data[::-1],data+data):
        try:
            evaluate([setting]*2,bad)
            raise AssertionError('invalid input accepted')
        except ValueError:
            pass
    print('Exact binomial tail, missing shot and chronology tests passed.')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('settings',type=Path,nargs='?')
    p.add_argument('outcomes',type=Path,nargs='?')
    p.add_argument('--tv',type=Fraction,default=Fraction(0))
    args=p.parse_args()
    if args.settings is None and args.outcomes is None:
        selftest()
    elif args.settings is None or args.outcomes is None:
        p.error('Supply settings and outcomes together')
    else:
        with args.outcomes.open(newline='') as stream:
            rows=list(csv.DictReader(stream))
        result=evaluate(json.loads(args.settings.read_text()),rows,args.tv)
        print('Model-conditional one-sided tail bounds only. No hardware or provenance validation.')
        for name,(success,value) in zip(('absent challenge','at least one omitted pulse'),result,strict=True):
            print(name,success,'of',len(rows),'raw tail ≤',upper(value),'Bonferroni ≤',upper(min(2*value,1)))
