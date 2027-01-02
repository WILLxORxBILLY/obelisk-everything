from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
FI={frozenset(i for i,s in f):k for k,f in enumerate(F)}
def face(t,x,y):
 return FI[frozenset(I[edge(u,v)]for u,v in around(square(t,x,y)))]
NB={a:{b0 for b0 in U if edge(a,b0) in Pset}for a in U}
def cubes():
 for a,c in P:
    for h in NB[a]&NB[c]:
        if h<c:continue
        for t in sorted(Z0):
            if not(B[t][a] and B[t][c] and B[t][h]):continue
            if t>min(t^x for x in (a,c,h,a^c,a^h,c^h,a^c^h)):continue
            z=w=0
            for i,j,k in [(a,c,h),(c,h,a),(h,a,c)]:
                z^=D[I[edge(t,t^i)]]
                for v in (t,t^i):
                    u=min(square(v,j,k))
                    if (v^u)in (j,k):z^=D[I[edge(v,u)]]
                    elif v!=u:z^=D[I[edge(v,v^j)]]^D[I[edge(v^j,u)]]
                w^=1<<face(t,j,k)
                w^=1<<face(t^i,j,k)
            yield (t,a,c,h),(w<<1)^z
Z0=set(t for x in E for t in x)
if __name__=='__main__':
 table=dict(cubes());p={};records=list(table)
 best=None
 for i,r0 in enumerate(table.values()):
    s=1<<i
    while r0>1 and (j:=r0.bit_length()-1)in p:
        y,w=p[j];s^=w;r0^=y
    if r0>1:p[j]=r0,s
    if r0==1 and (best is None or s.bit_count()<best.bit_count()):best=s
 if best is None:print("consistent",len(p));sys.exit()
 witness=[records[i]for i in bits(best)]
 assert parity(table[q]for q in witness)==1
 print('cubes, rank, witness',len(table),len(p),len(witness),file=sys.stderr)
 print(json.dumps(witness))
