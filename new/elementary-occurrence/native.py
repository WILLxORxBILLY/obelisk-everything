"""Execute the native checks, flip every judgment separately, and cross-check the returned data."""
from pathlib import Path
from study import *
import tempfile, subprocess, os
sha=lambda a:hashlib.sha256(a).hexdigest()
def save(name,L):
    file=Path('native/'+name+'.obl')
    file.write_text('\n'.join(L)+'\n')
    return file
def execute(raw,bad=False):
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode==(2 if bad else 0),(p.returncode,p.stderr[:540],p.stdout[:440])
    a=json.loads(p.stdout)['payload']
    assert a['input']['source_sha256']==sha(raw) and a['result']['all_satisfied']==(not bad)
    return a['result']
def verify(file):
    raw=file.read_bytes();lines=raw.splitlines(keepends=True)
    idx=[i for i,x in enumerate(lines) if x.startswith((b'prove ',b'refute '))]
    v=execute(raw)
    assert len(v['judgments'])==len(idx)>0
    for j,k in enumerate(idx):
        x=lines.copy()
        x[k]=(b'refute ' if x[k].startswith(b'prove ')else b'prove ')+x[k].split(b' ',1)[1]
        t=execute(b''.join(x),True)
        assert t['values']==v['values'] and [a['index']for a in t['judgments'] if not a['satisfied']]==[j]
    cert[file.stem]=dict(source=sha(raw),values=sha(json.dumps(v['values'],sort_keys=True).encode()),reversed=len(idx),judgments=v['judgments'])
    return v
def vec(t):return '['+','.join(map(str,t))+']'
def fold(xs):
 a,*r=xs
 for b in r:a='other('+a+','+b+')'
 return a
def generate():
 lines=['model Plane { port [a,b] compare = [[0,1],[1,0]] }','c = other(a,b)','z = other(a,a)']
 for i,v in enumerate('zabc'):
  lines+=['t'+str(i)+'s0 = '+v]
  for n in range(9):lines.append(f't{i}s{n+1} = turn(a,t{i}s{n})')
 for b in 'ab':
  for n in [0,1,2,3,9]:
   lines+=['read '+b+str(n)+' = '+vec(f'compare({b},t{i}s{n})'for i in range(4))]
  for i,j in [(0,2),(1,3),(1,9)]:
   lines.append(f'prove force([0,0,0,0],0,other({b}{i},{b}{j}),0)')
 lines+=['refute force([0,0,0,0],0,other(b0,b1),0)',
  'read hit = '+vec(f'compare(a,t2s{i})'for i in range(9)),
  'prove force([0,0,0,0,0,0,0,0,0],0,hit,1)',
  'case domain = [z,a,b,c]','read exact = [0,1,2,3]',
  'prove compile(domain,exact,[turn(a),turn(b),turn(c)],4)',
  'prove reuse(domain,exact,[turn(a),turn(b),turn(c)])']
 verify(save('Plane',lines))
 # All subsets of 3 cells, all 8 assignments. Native XOR derives each cell's net effect.
 lines=['model Cells { port [a,b] compare = [[0,1],[1,0]] }']
 for i in range(3):lines+=['read e'+str(i)+' = '+vec(j>>i&1 for j in range(8))]
 lines+=['read net = other(e0,other(e1,e2))','read split = change(e1,e2)',
         'read allthree = change(e0,split)','prove force(net,1,allthree,"free")',
         'prove force(net,0,allthree,0)','refute covers([net],allthree)',
         'prove covers([net,e0,e1],allthree)']
 for i in range(3):
  lines+=['read r'+str(i)+f' = other(e{i},other(e{i},e{i}))']
 for mask in range(1,8):
  l=[str(k)for k in range(3)if mask>>k&1]
  lines.append('prove force([0,0,0,0,0,0,0,0],0,other('+fold(['e'+k for k in l])+','+fold(['r'+k for k in l])+'),0)')
 verify(save('Cells',lines))
 # Check every grade of the historical bank through the Rust evaluator.
 lines=['model Chart { port '+vec('x'+str(i) for i in E)+' compare = '+str([[pair(i,j)for j in E]for i in E])+' }']
 for v in V:
  lines+=['g'+str(v)+' = '+(fold(['x'+str(i)for i in E if v&i]) if v else 'other(x1,x1)')]
 H=sorted(set(U+C+E+[7]))
 for i in H:lines+=['read p'+str(i)+' = '+vec(f'compare(g{i},g{j})' for j in V)]
 for name,h in [('unrestricted',U),('charged',C),('elementary',E)]:
  # One pair of indistinguishable states when omitting the last probe.
  a,b=next((x,y) for x,y in it.combinations(V,2)if edge(x,y)and probe(x,h[:-1])==probe(y,h[:-1]))
  for j in h:lines+=[f'read {name}{j} = [compare(g{j},g{a}),compare(g{j},g{b})]']
  readings=[name+str(j) for j in h]
  lines+=['refute covers('+vec(readings[:-1])+',[0,1])','prove covers('+vec(readings)+',[0,1])',
          f'prove force([0,0],0,[compare(g{a^b},g{a}),compare(g{a^b},g{b})],1)']
 r=verify(save('Chart',lines))['values']
 for i in H:
  v=r['p'+str(i)]
  assert v==[pair(i,j) for j in V] or v.get('values')==[pair(i,j) for j in V],str(v)[:180]
 def reading(i,x):
  v=r['p'+str(i)]
  return (v if isinstance(v,list) else v['values'])[x]
 for x,y in it.combinations(V,2):
  if edge(x,y):
   for h in (U,C,E):assert any(reading(i,x)!=reading(i,y)for i in h)
 print('Native F18 chart',len(H)*256,'readings, each probe menu separates all 7680 hot edges')
def returns():
 # No event labels in the response. Compute every change from prefix grades of the witnesses.
 cases=json.loads(pathlib.Path('evidence/memory.json').read_text())['cases']
 lines=['model Returns { port [a,b] compare = [[0,1],[1,0]] }','c = other(a,b)','z = other(a,a)']
 prefixes={}
 def expr(x,w):
  if not w:return 'zabc'[x]
  if (x,tuple(w)) not in prefixes:
   p=expr(x,w[:-1]);key='u'+str(len(prefixes))
   lines.append(f"{key} = turn({'zabc'[w[-1]]},{p})")
   prefixes[x,tuple(w)]=key
  return prefixes[x,tuple(w)]
 for x in range(1,4):
  for j in range(1,5):
   row=[expr(x,w[:j]) for _,_,w in cases]
   for p in 'ab':
    lines+=['read v'+str(x)+p+str(j)+' = '+vec('compare('+p+','+e+')'for e in row)]
 for x in range(1,4):
  for j in range(1,5):
   row=[]
   for p in 'ab':
    nm=f'd{x}{p}{j}'
    lines.append(f'read {nm} = other(v{x}{p}{j},'+vec([int(x!=1+'ab'.index(p))]*13)+')')
    row.append(nm)
   def either(u,v):return f'other(other({u},{v}),change({u},{v}))'
   lines+=['read hit'+str(x)+'s'+str(j)+' = '+either(*row)]
   if j>1:lines+=['read accum'+str(x)+'s'+str(j)+' = '+either(('hit' if j==2 else 'accum')+str(x)+'s'+str(j-1),'hit'+str(x)+'s'+str(j))]
 ends=[f'v{x}{p}4'for x in range(1,4)for p in 'ab']
 motion=[f'accum{x}s4'for x in range(1,4)]
 labels=vec(range(13))
 lines+=['refute covers('+vec(ends)+','+labels+')','prove covers('+vec(ends+motion)+','+labels+')']
 r=verify(save('Returns',lines))['values']
 def val(n,i):
  v=r[n];return (v if isinstance(v,list)else v['values'])[i]
 for i,(g,f,w) in enumerate(cases):
  for x in range(1,4):
   assert val(motion[x-1],i)==int(x not in f)
   assert val(f'v{x}a4',i)*2+val(f'v{x}b4',i)==g[x]
 print('Native 13 reusable records, 39 ever-moved answers, 39 endpoint grades')
cert={}
with tempfile.TemporaryDirectory()as f:
 tmp=pathlib.Path(f)/'run.obl'
 verify(pathlib.Path('native/Frozen.obl'))
 verify(pathlib.Path('native/Enact.obl'))
 generate()
 returns()
 print('Native models',len(cert),'reversed judgments',sum(t['reversed']for t in cert.values()))
 pathlib.Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
