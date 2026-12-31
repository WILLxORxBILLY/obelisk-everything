"""Compute exact repeated work. This script never fills a missing terminal with zero."""
from costs import *
from collections import defaultdict
from math import comb

def summarize(a,b,r6,r8,again=False):
    row=Counter()
    for n,v,sets,calls in [(6,a,*r6),(8,b,*r8)]:
        for k,t in [('setup',sets),('data',calls),('reuse',sets if again else 0)]:
            m=lookup[n,v,k]
            row['jobs']+=t
            row['placed']+=m['ports']*t
            row['compareTableBits']+=m['ports']**2*t
            for key in ('turns','assigned','bytes','statements','output','lifts','produce'):
                row[key]+=t*m[key]
            for key,cnt in m['ops'].items():row['op.'+key]+=t*cnt
            row['actorXOR']+=t*(m['prepared'] or 0)
            row['evaluatedProducts']+=t*dict(setup=0,data=1,reuse=3)[k]
            width=n+(4 if n==6 and v!='old' else 0)
            row['coverPairs']+=m['ops']['covers']*comb(width+1,2)*t
    return dict(**row)

rows=json.loads((HERE/'evidence/costs.json').read_bytes())
lookup={(a['n'],a['variant'],a['kind']):a for a in rows if a['schedule']=='baseline' or a['direct'] and a['schedule']=='stagger'}
if __name__=='__main__':
    trials=[json.loads(s) for s in (HERE/'evidence/pipeline.jsonl').read_text().splitlines()]
    ranks=[]
    for n,v in [(6,'paper'),(8,'eight')]:
        jobs=[a for a in trials if a['variant']==v]
        ranks.append((len(jobs),sum(len(a['records']) for a in jobs)))
    assert ranks==[(8,1575),(6,186)]
    results={}
    for a,b in [('old','old'),('paper','eight'),('best7','eight'),('five','eight'),('old','eight')]:
        for again in (False,True):
            r=summarize(a,b,*ranks,again)
            results[a+'+'+b+(' reuse' if again else '')]=r
            print(a,b,'+reuse' if again else 'base',*(r[k] for k in ('statements','turns','op.compare','assigned','bytes','output')),r.get('op.read',0))
    emit('totals.json',dump(results))
    for s in map(json.loads,(HERE/'evidence/controls.jsonl').read_text().splitlines()):
        if s['name'].startswith('Packed') and 'okdata' in s['name']:
            print(s['name'],s['cost']['width'],'keys',comb(s['cost']['width'],2),'pairs')
