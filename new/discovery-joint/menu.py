"""Find the first possible hit on the adverse path directly from exposure."""
from world import *
from itertools import product
charged=[v for v in V if q[v]]
@cache
def reached(f,a):
    return tuple(sorted(T(a,x) for x in f))
@cache
def invisible(f):
    s=allS
    for x in f:s&=~hits[x]
    return s
def blind(word):
    f=start;s=invisible(f)
    for a in word:
        f=reached(f,a);s&=invisible(f)
    return s
def inspect(menu):
    for d in range(6):
        for w in product(menu,repeat=d):
            if not blind(w):return w
if __name__=='__main__':
    print('original',inspect(E))
    options={}
    for a in charged:
        if a in E:continue
        ws=[w for w in product(E+[a],repeat=3) if not blind(w)]
        if ws:options[a]=ws
    print('single additions',len(options),Counter(map(len,options.values())))
    for a,v in options.items():print(a,len(v),v[0])
    save('single.json',options)
