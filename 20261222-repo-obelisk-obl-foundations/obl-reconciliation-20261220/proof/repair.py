import reader,subprocess,json,os,itertools,csv,math,functools,operator
from pathlib import Path
D=Path(__file__).resolve().parent
reader.M=D/'repairs';reader.M.mkdir(exist_ok=True)
binary=D.parents[1]/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
L=str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean')
assert reader.sha(binary.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
bank=['import Kernel','open OblStudy','set_option maxRecDepth 8000'];log=[];echo=[]
def prove(idx,n,cols,expr,answers):
 p=reader.M/f'Row{idx}.obl'
 lines=[f'model Repair{idx} {{ case ['+','.join('w'+str(i) for i in range(n))+'] }']
 for k,v in cols.items():lines.append(f'read {k} = ['+','.join(map(str,v))+']')
 lines+=expr.splitlines()
 for k,expected in answers.items():
  assert len(expected)==n
  lines+=['read err'+k+' = other('+k+',['+','.join(map(str,expected))+'])',f'prove force(unit,1,err{k},0)']
 p.write_text('\n'.join(lines)+'\n')
 raw=subprocess.check_output([str(binary),'run',str(p)])
 result=json.loads(raw)['payload']['result']
 assert result['all_satisfied']
 for k,expected in answers.items():assert result['values'][k]==list(expected)
 meta=dict(sha256=reader.sha(p.read_bytes()),receipt=reader.sha(raw),judgments=len(result['judgments']))
 obj,lean=reader.make(p.name,meta)
 log.append(dict(row=idx,cases=n,**meta,firstLine=1+len(bank),path=p.name))
 bank.extend(lean)
 echo.extend('#print axioms '+q['declaration'] for q in obj['judgments'])
def grid(names):
 a=list(itertools.product(range(2),repeat=len(names)))
 return {**dict(zip(names,zip(*a))),'unit':[1]*len(a)}
# independent D,B slots, then construct D from two profile bits for a separate domain
prove(63,4,grid(['differ','direct']),'read indirect = change(differ,other(unit,direct))',{'indirect':[0,0,1,0]})
prove('63b',16,grid(['xx','xy','yx','yy']),'''read leftDiff = other(xx,yx)
read rightDiff = other(xy,yy)
read differ = other(other(leftDiff,rightDiff),change(leftDiff,rightDiff))
read indirect = change(differ,other(unit,xy))''',{'indirect':[int((a,b)!=(c,d) and not b) for a,b,c,d in itertools.product(range(2),repeat=4)]})
prove(69,4,grid(['x','y']),'''read zeroBit = other(unit,unit)
read aLeft = change(unit,x)
read aRight = change(zeroBit,x)
read bLeft = change(zeroBit,y)
read bRight = change(unit,y)
read edge = other(change(aLeft,bRight),change(aRight,bLeft))
read joined = other(other(x,y),edge)''',{'edge':[0,0,0,1],'joined':[0,1,1,1]})
prove(70,4,grid(['x','z']),'read high = other(unit,change(x,z))',{'high':[1,1,1,0]})
v=[(a&b,c&d) for a,b,c,d in itertools.product(range(2),repeat=4)]
prove(72,16,grid(['ax','xb','ay','yb']),'''read zFirst = change(ax,xb)
read zSecond = change(ay,yb)
read existsBit = other(other(zFirst,zSecond),change(zFirst,zSecond))
read firstWins = zFirst
read secondWins = change(zSecond,other(unit,zFirst))
read absent = other(unit,existsBit)''',{'existsBit':[a|b for a,b in v],'firstWins':[a for a,b in v],'secondWins':[b&(1-a) for a,b in v],'absent':[1-(a|b) for a,b in v]})
from collections import Counter
def xor(*vs):return functools.reduce(lambda a,b:'other('+a+','+b+')',vs)
bits=lambda n:[a for a in itertools.product(range(2),repeat=n) if sum(a)%2==0]
def walks(b):
 # Pair the endpoints in order. All unmarked sites serve as intermediate vertices.
 pos=[i for i,e in enumerate(b) if e];neg=[i for i,e in enumerate(b) if not e]
 edges=[];trails=[]
 for x,y in zip(pos[::2],pos[1::2]):
  path=[x]
  for j,z in enumerate(neg):path.extend([z,(x,y)[1-j%2]])
  assert path[-1]==y
  edges.extend(tuple(sorted(e)) for e in zip(path,path[1:]))
  trails.append(path)
 assert sorted(edges)==[(x,y) for x,y in itertools.combinations(range(len(b)),2) if b[x]!=b[y]]
 return trails
counts={}
for n in range(1,16,2):
 for b in bits(n):walks(b)
 counts[n]=2**(n-1)
n=5
cols={'unit':[1]*16,**{f'b{i}':v for i,v in enumerate(zip(*bits(n)))}}
edge=lambda i,j:'d'+str(min(i,j))+str(max(i,j))
expr=[f'read {edge(i,j)} = other(b{i},b{j})' for i,j in itertools.combinations(range(n),2)]
ans={}
for i in range(n):
 expr.append('read degree'+str(i)+' = '+xor(*(edge(i,j) for j in range(n) if i!=j)))
 ans['degree'+str(i)]=cols[f'b{i}']
for i,j,k in itertools.combinations(range(n),3):
 u=f'loop{i}{j}{k}';expr.append('read '+u+' = '+xor(edge(i,j),edge(j,k),edge(i,k)));ans[u]=[0]*16
prove(117,16,cols,'\n'.join(expr),ans)
# Two different natural involutions cannot be identified by a bijection.
weights=[5,7,11,19,17,13]
words=list(itertools.product(range(6),repeat=3))
nums={math.prod(weights[i] for i in w) for w in words}
assert len(nums)==56 and all(math.prod(weights[i] for i in w)==math.prod(weights[i] for i in reversed(w)) for w in words)
rules=list(itertools.product(range(2),range(2),range(2),range(4),range(4)))
prod=[r for r in rules if 3 in r[3:]]
def flip(r):
 a,b,c,d,e=r;f=[0,2,1,3]
 return (b,a,c,f[d],f[e])
assert all(flip(flip(r))==r and flip(r) in prod for r in prod)
assert (len(prod),sum(r==flip(r) for r in prod))==(56,12)
results=dict(rules=len(rules),productive=len(prod),fixedOperations=12,firstMoved=next([r,flip(r)] for r in prod if flip(r)!=r),words=len(words),products=len(nums),fixedLikelihoods=56,oddCuts=counts,example=walks([1,1,1,1,0,0,0]))
(D/'RepairedTables.lean').write_text('\n'.join(bank)+'\n')
p=subprocess.run([L,'-j1','-DwarningAsError=true','--stdin'],input=('\n'.join(bank+echo)+'\n').encode(),capture_output=True,env=dict(os.environ,LEAN_PATH=str(D)),cwd=D)
if p.returncode:raise ValueError(p.stdout[:500],p.stderr[:300])
assert len(p.stdout.splitlines())==len(echo)
(D/'tables.log').write_bytes(p.stdout)
(D/'repair.json').write_text(json.dumps(dict(checks=log,derived=results),indent=1))
print(len(echo),sum(counts.values()),results)
