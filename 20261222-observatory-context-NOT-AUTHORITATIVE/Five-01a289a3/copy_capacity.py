from pathlib import Path
import json,hashlib,math,collections
from native import run
from lift import ids
inp=Path('../universal-record/two.json')
if not Path('copy-cost.json').exists():
 raw=json.loads(inp.read_text())
 Path('copy-cost.json').write_text(json.dumps(dict(path=str(inp),sha256=hashlib.sha256(inp.read_bytes()).hexdigest(),lines=raw['lines'],cost=raw['cost'])))
cost=json.load(open('copy-cost.json'))['cost']
bits=[1<<j for j in range(15)];M=range(len(cost));assert len(M)==32768
Q=[ids(cost)]
while 1:
 y=Q[-1];z=ids((y[x],*(y[x|b] for b in bits)) for x in M)
 if z==y:break
 Q.append(z)
print('levels',[max(q)+1 for q in Q],flush=True)
reps=[]
for q in Q:
 r=[0]*(max(q)+1)
 for i,c in enumerate(q):r[c]=(r[c]|i) if q is Q[-1] else i
 assert all(q[x]==i for i,x in enumerate(r))
 reps.append(r)
def maps(d):
 s=Q[max(0,d-1)]
 return [[s[x|b] for x in reps[d]] for b in [0]+bits]
T=[maps(d) for d in range(len(Q))]
U=[[Q[-1][x|b] for x in reps[-1]] for b in [0]+bits]
def step(m,F,k):
 out=[0]*k
 for row in F:
  w=[0]*k
  for i,v in enumerate(row):w[v]+=m[i]
  out=[max(x,y) for x,y in zip(out,w)]
 return out
K=len(reps[-1]);order=sorted(range(K),key=lambda i:bin(reps[-1][i]).count('1'))
h=[0]*K;weight=[1]*K;parent=[None]*K
for i in order:
 for b,f in enumerate(U[1:]):
  v=f[i]
  if i==v:continue
  assert (reps[-1][v]&reps[-1][i])==reps[-1][i]
  if h[v]<h[i]+1:h[v]=h[i]+1;parent[v]=(i,b+1)
for lev in range(1,max(h)+1):
 for f in U[1:]:
  w=collections.Counter()
  for i,j in enumerate(f):
   if h[j]==lev and h[i]==lev-1:w[j]+=weight[i]
  for j,v in w.items():weight[j]=max(weight[j],v)
top=Q[-1][-1];path=[top];added=[]
while parent[path[-1]]:
 i,b=parent[path[-1]];path.append(i);added.append(b)
path=path[::-1];added=added[::-1];chain=[reps[-1][i] for i in path]
H=h[top];assert H==max(h) and h.count(H)==1
print('height',H,collections.Counter(h),'weight',weight[top],'chain',chain,'letters',added,flush=True)
out=dict(height=H,levels=[len(x) for x in reps],degrees=dict(collections.Counter(h)),weight=weight[top],chain=chain,letters=added,dimensions=[])
m=[1]*K
for t in range(21):
 d=len(Q)-1
 v=m.copy() if t>=d else [1]*len(reps[t])
 for j in range(min(d,t),0,-1):v=step(v,T[j],len(reps[j-1]))
 if t>=d:m=step(m,U,K)
 out['dimensions'].append(dict(t=t,forecast=len(reps[min(d,t)]),minimum=sum(v),by_answer=v))
 print(t,out['dimensions'][-1],flush=True)
Path('copy-result.json').write_text(json.dumps(out,indent=1))
# Local certificate on the context cube of the first five-step separator
W=[1,2,4,5,10,12];cube=[sum(1<<(a-1) for j,a in enumerate(W) if mask>>j&1) for mask in range(64)]
ans=[cost[x] for x in cube];F=[[i|1<<j for i in range(64)] for j in range(6)]
assert all(ans[i]==ans[i+1] for i in range(0,62,2)) and ans[62]!=ans[63]
r=run('copy-cube',[('finite',dict(records=ans,targets=[ans[i|62] for i in range(64)],actions=F))])[0]
assert r['memory']['ids'][0]!=r['memory']['ids'][1]
print('native cube',r['memory']['states'])
