"""Construct a distinct order-21 edition. Run only the new TwoTap.obl finite circuit."""
from custody import run,moves,edges
from pathlib import Path
from itertools import product,combinations
import subprocess,json,hashlib,os
os.chdir(Path(__file__).resolve().parent)
def sha(b):return hashlib.sha256(b).hexdigest()
def seq(s):return list(map(int,s))
entries=[x for x in json.load(open('successors.json')) if x['order']=='21']
opts=[]
for b in [0,1]:
 options={}
 B=[e['checkpoint'] for e in entries if e['answer']==b]
 for word in product(range(4),repeat=7):
  rows=[run(w,word)[0] for w in B]
  if len(set(rows))<4:continue
  for i,j in combinations(range(7),2):
   if len({(r[i],r[j]) for r in rows})==4:options.setdefault((i,j),word)
 print('answer',b,'possible tap pairs zero-based',options)
 opts.append(options)
assert set(opts[0])&set(opts[1])=={(4,6)}
for e in entries:
 a=e['answer'];sched=opts[a][4,6];r,end=run(e['checkpoint'],sched)
 e.update(diagnostic=sched,replies=r,record=[a,r[4],r[6]],spent=end)
 assert all(tuple(z)==moves[e['checkpoint']][j] for j,z in enumerate(e['successors']))
assert len({tuple(r['record']) for r in entries})==8
Path('taps.json').write_text(json.dumps(entries,indent=1)+'\n')
rows=[(r,j) for r in entries for j in range(4)]
lines=['model TwoTap { case ['+','.join('r'+str(i) for i in range(32))+'] }']
def term(k,expr):
 lines.append('read '+k+' = '+expr);return k
def col(k,fun):return term(k,'['+','.join(str(int(fun(r,j))) for r,j in rows)+']')
col('unit',lambda r,j:1)
inputs=['answer','fifth','seventh','low','high']
for i,k in enumerate(inputs):
 col(k,lambda e,j:(e['record']+[j&1,j>>1])[i])
 term('inv'+k,'other('+k+',unit)')
def combine(k,a,b,op='change'):return term(k,op+'('+a+','+b+')')
def ind(k,bits,keys):
 acc='unit'
 for i,(b,name) in enumerate(zip(bits,keys)):
  x=name if b else 'inv'+name
  acc=x if not i else combine(k+'x'+str(i),acc,x)
 return acc
codes=[ind('key'+str(i),r['record'],inputs[:3]) for i,r in enumerate(entries)]
acts=[ind('action'+str(i),[i&1,i>>1],inputs[3:]) for i in range(4)]
def parity(k,xs):
 a=xs[0] if xs else 'zero'
 for i,x in enumerate(xs[1:]):a=combine(k+'t'+str(i),a,x,'other')
 return term(k,a)
term('zero','other(unit,unit)')
outs=[]
for i in range(10):outs.append(parity('pre'+str(i),[k for k,r in zip(codes,entries) if r['checkpoint']>>i&1]))
# Compute each prospective contact by a guarded linear change of the decoded table.
def edge(x,y):return 'pre'+str(edges.index(tuple(sorted((x,y)))))
selected=[[]for i in range(11)]
for j,act in enumerate(acts):
 guard=edge(j,j+1)
 for i,(x,y) in enumerate(edges):
  val=edge(x,y);key=f'j{j}e{i}'
  if (x in (j,j+1))!=(y in (j,j+1)):
   a,b=(x,y) if x in (j,j+1) else (y,x)
   delta=edge(j+1,b) if a==j else combine(key+'d',edge(j,b),edge(j+1,b),'other')
   val=combine(key+'v',val,combine(key+'g',guard,delta),'other')
  selected[i].append(combine(key+'m',act,val))
 selected[-1].append(combine('reply'+str(j),act,guard))
for i,l in enumerate(selected):outs.append(parity('next'+str(i) if i<10 else 'observed',l))
# Expected outputs occur only in the test suffix.
for i,k in enumerate(outs):
 test=col('expected'+str(i),lambda e,j:(e['checkpoint']>>i&1) if i<10 else (e['successors'][j][1]>>(i-10)&1) if i<20 else e['successors'][j][0])
 lines.append(f'prove force(unit,1,other({k},{test}),0)')
record='['+','.join(outs[:10])+']'
for mode,keys in [('prove','answer,fifth,seventh'),('refute','answer,fifth'),('refute','answer,seventh'),('refute','fifth,seventh')]:lines.append(mode+' covers(['+keys+'],'+record+')')
p=Path('TwoTap.obl');p.write_text('\n'.join(lines)+'\n')
exe=Path('../fundamental-9d56c052/.local/target/debug/obelisk-lang')
assert sha(exe.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
raw=subprocess.check_output([str(exe),'run',str(p)]);res=json.loads(raw)['payload']['result']
assert res['all_satisfied'] and len(res['judgments'])==25
for i,k in enumerate(outs):assert res['values'][k]==res['values']['expected'+str(i)]
Path('TwoTap.receipt.json').write_bytes(raw)
print('source',sha(p.read_bytes()),'response',sha(raw),'checks',len(res['judgments']),'output cells',21*32,'named products',sum(' = change(' in l for l in lines))

