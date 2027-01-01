"""Complete small-state audit. Requires CORE and OBL from the pinned build."""
import sys, os, time, json, itertools
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'force-discovery'))
from discover import Core,native,OUT,dump,column
if not __debug__: raise RuntimeError('assertions required')
t=time.perf_counter()
H='model Limits {\n port [x,y]\n compare = [2,1]\n}\n'
a,b,c=170,204,240
target=(a&b)^(b&c)^(a&c)
src=H+''.join(f'read {k} = {column(v,8)}\n' for k,v in zip(['a','b','c','goal'],[a,b,c,target]))
src+='''read zero = other(a,a)
read left = other(a,change(other(a,b),other(a,c)))
read right = other(change(a,b),change(c,other(a,b)))
prove force(zero,0,other(left,goal),0)
prove force(zero,0,other(right,goal),0)
prove covers([a,b,c],goal)
refute covers([a,b],goal)
law = derive([a,b,c],goal)
'''
v=native('Carry',src)['values']
assert v['left']==v['right']==v['goal']
assert native('Global',H+'''read p = [0,0]
read q = [0,1]
read z = other(q,q)
prove covers(z,p)
refute covers(z,q)
local = force(z,0,q)
''')['values']['local']['status']=='free'
# Quotient shared named programs by the set of already available columns.
# If the output is already available the program is strictly dominated.
def frontier(inputs,target):
    init=frozenset([0,255,*inputs])
    states={(0,0):{init}};hits=[];ledger=[]
    while states:
        nextstates={}
        for (x,y),ss in sorted(states.items()):
            if y>2 or x>3:continue # bounding box proved from the two witnesses
            if any(a<=x and b<=y for a,b in hits):continue
            win=any(target in s for s in ss)
            if win:hits.append((x,y))
            ops=0
            if not win:
                for s in ss:
                    for a,b in itertools.combinations(s,2):
                        for z,k in [(a^b,(x+1,y)),(a&b,(x,y+1))]:
                            ops+=1
                            if z not in s and not any(u<=k[0] and v<=k[1] for u,v in hits):
                                nextstates.setdefault(k,set()).add(s|{z})
            ledger.append([x,y,len(ss),ops,win])
        states=nextstates
    return hits,ledger
# Instead of exhausting the AND-only subalgebra up to 2 XORs, use the
# monomial lower bound for <=1 XOR, then test only the remaining box.
hits,ledger=frontier([a,b,c],target)
assert set(hits)=={(3,1),(2,2)},hits
choices=[[int(j==i) for i in range(2)] for j in range(2)]
core=Core()
repair=core('objective',records=[0,0],targets=[0,1],probes=choices)['repair']
core.close()
assert repair['minimum']==1
dump('boundary.json',dict(hits=hits,ledger=ledger,repair=repair,goal=target))
print(hits,ledger,repair,round(time.perf_counter()-t,5))
