"""Witnesses in the one-pair majority dynamics using literal population lists."""
from itertools import combinations_with_replacement
from pathlib import Path

def display(h):
    pop=(0,1,2,3)+h
    return sum(1<<(y-1) for y in (1,2,3)
               if 2*sum(x!=0 and x!=y for x in pop)>len(pop))

def column(h):
    return [display(h+t) for t in [(),(2,),(2,1,3),(2,2,2),(2,2,2,1,3)]]

before,after=column((1,)),column((1,1))
cols={'before':before,'after':after,
      'beforetwo':[(x>>1)&1 for x in before],'aftertwo':[(x>>1)&1 for x in after]}
assert ['read '+k+' = ['+','.join(map(str,v))+']' for k,v in cols.items()]==[
    l for l in Path('Change.obl').read_text().splitlines() if l.startswith('read ')]
print(cols)

def margin(h,y):
    return len(h)-2*h.count(y)

def witness(h,k):
    y=next(y for y in (1,2,3) if margin(h,y)!=margin(k,y))
    batch=tuple(x for x in (1,2,3) if x!=y)
    j=-margin(h,y)-(margin(h,y)>margin(k,y))
    t=((batch[0],)*j if j>=0 else (y,)*(-j))
    assert display(h+t)^display(h+t+batch)==1<<(y-1)
    assert display(k+t)==display(k+t+batch)
    return len(t)+len(batch)

hist=[h for i in range(9) for h in combinations_with_replacement((1,2,3),i)]
sizes=[witness(h,k) for h in hist for k in hist if h!=k]
print(len(hist),'histograms',len(sizes),'directed witnesses, max length used',max(sizes))
