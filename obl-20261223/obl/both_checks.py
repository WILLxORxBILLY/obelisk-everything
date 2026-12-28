# Agent-written, 2026-12-25. Checks in plain code, not in .obl, for 17 and 18. About ten seconds.
import random,itertools
random.seed(18)
# several lines, each a set of two ends. When two that are other meet, either can act. Keep all that fits. How many are kept?
def step(sup,i,j):
    out=set()
    for st in sup:
        if len(st[i]&st[j])==1:
            z=st[i]^st[j]; u=list(st); u[j]=z; out.add(tuple(u)); u=list(st); u[i]=z; out.add(tuple(u))
        else: out.add(st)
    return frozenset(out)
print('two lines, meeting again and again, how many are kept:',end=' ')
s=frozenset([(frozenset('AB'),frozenset('BC'))]); r=[]
for _ in range(8): s=step(s,0,1); r.append(len(s))
print(r)
for name,L in (('three in a row',('AB','BC','CD')),('three at one port',('AC','BC','DC')),('four in a row',('AB','BC','CD','DE')),('four at one port',('AE','BE','CE','DE'))):
    st=tuple(map(frozenset,L)); seen={st}; todo=[st]
    while todo:
        x=todo.pop()
        for i,j in itertools.combinations(range(len(L)),2):
            for y in step({x},i,j):
                if y not in seen: seen.add(y); todo.append(y)
    peak=0
    for _ in range(30):
        s=frozenset([st])
        for _ in range(25): s=step(s,*random.sample(range(len(L)),2)); peak=max(peak,len(s))
    print(name+':','states that can ever be',len(seen),'| most kept at once in 30 random runs of 25 meetings',peak)
# keep both, then a third line looks: what is left is what fits. The next set of kept states follows from the last one alone
ok=0
for _ in range(500):
    s=frozenset([tuple(map(frozenset,('AB','BC','CD','DE')))]); plan=[random.sample(range(4),2) for _ in range(6)]
    a=s
    for i,j in plan: a=step(a,i,j)
    # the same by following every single history and joining at the end
    h=[next(iter(s))]
    for i,j in plan: h=[y for x in h for y in step({x},i,j)]
    ok+=a==frozenset(h)
# the kept states are all the ways to join the ports with the lines and no loop: n**(n-2) trees, times the names of the lines
import math
print('trees on 3, 4, 5 ports with named lines:',[n**(n-2)*math.factorial(n-1) for n in (3,4,5)])
print('keeping all that fits, step by step, is the same as following every history:',ok,'of 500')
