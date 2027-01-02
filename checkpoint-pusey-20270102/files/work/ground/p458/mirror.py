import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep466')
import OneMotionScan as O
for n in range(3,8):
    o=list(range(n)); T={}
    import itertools
    for l in (itertools.permutations(range(n)) if n<7 else [tuple(range(k,n))+tuple(reversed(range(k))) for k in range(n)]):
        at={v:i for i,v in enumerate(l)}; c=sum(1 if at[i]<at[(i+1)%n] else -1 for i in range(n)); T.setdefault(c,O.told(O.ring(n),l))
    print('ring of',n,{c:(t[1],t[0][:6]) for c,t in sorted(T.items())})
