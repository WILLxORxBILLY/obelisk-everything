from bank import *
from discover import native,dump
import subprocess,os
routes=json.load(open('routes.json'))
allowed=[v for v in sorted(A) if len(routes[str(v)][1])<=3]
def diffs(v,I):return sum((A[v][i]!=A[v][I[0]])<<j for j,i in enumerate(I))
s='270 '+str(len(allowed))+'\n'
for v in allowed:s+=' '.join(str(diffs(v,I)) for I in G.values())+'\n'
p=subprocess.run([sys.argv[2]],input=s,text=True,check=True,capture_output=True)
print(p.stderr,end='')
P=[allowed[int(i)] for i in p.stdout.split()]
assert len(P)==len(set(P))==38
assert len({bytes(A[v][j] for v in P) for j in range(4320)})==4320
print('found',P)
print('pullbacks',sum(len(routes[str(v)][1]) for v in P))
txt='model Fresh { case 4320 }\nread goal = '+str(list(range(4320)))+'\n'
for v in P:txt+=f'read s{v} = {list(A[v])}\n'
for drop in [None]+P:
    txt+=('prove' if drop is None else 'refute')+' covers(['+','.join('s'+str(x) for x in P if x!=drop)+'],goal)\n'
native('Fresh',txt)
dump('deployment.json',[[v,*routes[str(v)]] for v in P])
