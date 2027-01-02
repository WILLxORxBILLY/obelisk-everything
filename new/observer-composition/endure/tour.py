"""Synthesize a single continuous live word covering all positive ordered pairs.
The chosen pairs and completion are algebraic witnesses, not actuation claims."""
from bank import *
from itertools import permutations
from pathlib import Path
import sys
def record(f,data):
    p=Path(f)
    if '--record' in sys.argv:p.write_text(data)
    assert p.read_text()==data
Y=(71,22,238,250,91,62,73,228)
OFF=list(permutations(range(8),2))
def walk():
    left={(x,y)for x in R for y in R if B(x,y)}
    silent=set(zip(E,Y))
    seed=1731;g=E;seq=[];pending=[];old=None
    def rand():
        nonlocal seed
        seed=(seed*1664525+1013904223)%2**32
        return seed
    while left or silent:
        opts=[]
        for i,j in OFF:
            e=g[i],g[j]
            if e in silent:
                assert not B(*e)
                pending.append((len(seq),i,j));silent.remove(e)
            if B(*e) and (i,j)!=old:opts.append((int(e in left),rand(),i,j))
        if not left and not silent:break
        _,_,i,j=max(opts)
        left.discard((g[i],g[j]));g=step(g,i,j);seq.append((i,j));old=i,j
        assert len(seq)<120000
    return seq,pending
if __name__=='__main__':
    w,s=walk()
    print(len(w),'positive turns',len(s),'silent calls',s)
    record('positive.txt',' '.join(str(i)+str(j)for i,j in w)+'\n')
    record('silence.txt',''.join(f'{n} {i} {j}\n' for n,i,j in s))
