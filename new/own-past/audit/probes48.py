# Probes for AUDIT48 (own code)
import sys
from numbers48 import World,needs,run
from collections import Counter
def header(s): print('\n'+s)
header('D. past counted in, old one staying ([y,x] left out): what does an act make?')
# a version: (making, frozenset of makings it has met as first)
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
K={'x':1,'y':2}
def kind(a): return K[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
oth=lambda a,b: kind(a)!=kind(b) and kind(a)*kind(b)!=0
L=[['x','y']]
for _ in range(3): L.append(['x','y']+[(a,b) for a in L[-1] for b in L[-1] if oth(a,b)])
def ask(a,d): return {z for z in (L[d-1] if d>0 else []) if oth(a,z)}
def versions(out):
    V=[('x',frozenset()),('y',frozenset())]; done=set(); new=Counter(); go=True
    while go:
        go=False
        for a in list(V):
            for b in list(V):
                if (a,b) in done or (a[0],b[0])==out or not oth(a[0],b[0]): continue
                s,o=(a,b) if depth(a[0])<=depth(b[0]) else (b,a)
                if ask(s[0],depth(o[0]))<=s[1]:
                    done.add((a,b)); go=True; c={((a[0],b[0]),frozenset()),(a[0],a[1]|{b[0]})}-set(V); new[len(c)]+=1; V+=list(c)
    return len(done),len(V),dict(new)
print('acts, versions, {new things made by an act: how many acts}:',versions(('y','x')))
header('C. Less on other nets, one act between start items left out')
for name,E,n,out in (('two pairs, silent to each other',[(0,1),(2,3)],4,(2,3)),('x-y-z (path of 3)',[(0,1),(1,2)],3,(1,2))):
    w=World(E,n); r=run(w,'less',out,4000 if n==4 else 3000)
    print(name,'| leave out',out,'->','still going at the cap' if r is None else 'stops after %d acts, depth %d'%r)
