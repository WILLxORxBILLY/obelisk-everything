"""Direct one-pair counts. 'afterother' appends 2 to the initial row."""
from pathlib import Path
from occurrence.verify import yes

def mask(h):
    return sum(1<<(y-1) for y in yes(4,h))

cases=[(1,),(1,1),(1,1,1,2),(1,1,1,3),(1,1,2,3)]
rows=[(mask(h),mask(h+(1,)),mask(h+(1,1)),
       *(int(x in h) for x in (1,2,3)),len(h),mask(h+(2,))) for h in cases]
cols=['read '+k+' = ['+','.join(map(str,v))+']' for k,v in
      zip('display afterone aftertwo safe1 safe2 safe3 elapsed afterother'.split(),
          zip(*rows),strict=True)]
assert cols==[s for s in Path('Repeat.obl').read_text().splitlines()
              if s.startswith('read ')],cols
print('repeat rows checked',len(rows))
