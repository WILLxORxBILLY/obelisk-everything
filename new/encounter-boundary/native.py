"""Emit pointwise circuits and feed each declaration to the actual Obelisk interpreter."""
from bank import *
import sys,os,subprocess,tempfile,hashlib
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
def profile(numbers):
 v=[f'a{j}' for j in range(8)if numbers>>j&1]
 return fold(v)
def fold(v):
 s=v[0]
 for t in v[1:]:s=f'other({s},{t})'
 return s
def vec(l):return '['+','.join(l)+']'
def row(names,h=p):return vec([f'compare(a{k.bit_length()-1},{x})'for k,x in zip(h,names)])
def header(name):
 return ['model '+name+' { port '+vec(['a'+str(j)for j in range(8)])+' compare = '+str([[par(x&a)for a in E]for x in R])+' }']
def prove(u,v,n):return f'prove force({[0]*n},0,other({u},{v}),0)'
def bitrow(names):return row(names,E)
def fixtures():
 L=['model Plane { port [a,b] compare = [[0,1],[1,0]] }','c = other(a,b)','s0 = b']
 for j in range(1,10):L.append(f's{j} = turn(a,s{j-1})')
 L+=['read hits = '+vec([f'compare(a,s{j})'for j in range(9)]),'prove force('+str([0]*9)+',0,hits,1)',
     'read receipt = [compare(a,s1),compare(a,s3),compare(a,s9)]',
     'read endstate = [compare(b,s1),compare(b,s3),compare(b,s9)]',
     'read one = [1,0,0]','refute covers([receipt,endstate],one)','prove force(endstate,1,one,"free")',
     'case live = [a,b,c]','read exact = [0,1,2]','prove reuse(live,exact,[turn(a),turn(b)])',
     'prove compile(live,exact,[turn(a),turn(b)],3)']
 verify(save('Plane',L))
 for name,w in [('Original',[64,32,64]),('Refinement',[46,218,41,14,250,212,221])]:
  L=header(name)+[f'g{a} = '+profile(a)for a in sorted(set(w+[32,6]))]
  L+=['single = turn(g32,g6)','t0 = g6']
  hits=[]
  for j,a in enumerate(w):
   L.append(f't{j+1} = turn(g{a},t{j})');hits.append(f'compare(g{a},t{j})')
  L+=['read hits = '+vec(hits),f'prove force({[0]*len(w)},0,hits,1)',prove(bitrow(['single']*8),bitrow(['t'+str(len(w))]*8),8)]
  for j in range(8):
   L.append(f'start{j} = turn(g32,a{j})');s='a'+str(j)
   for k,a in enumerate(w):
    d=f'r{j}v{k}';L.append(f'{d} = turn(g{a},{s})');s=d
   L.append(prove(bitrow([s]*8),bitrow(['start'+str(j)]*8),8))
  for j in range(8):L.append(f'read ans{j} = [compare(a{j},single),compare(a{j},t{len(w)})]')
  L+=['read once = [1,0]','refute covers([ans0,ans1,ans2,ans3,ans4,ans5,ans6,ans7],once)',
      'prove force(other(ans0,ans0),0,once,"free")']
  v=verify(save(name,L))['values']
  assert [v[f't{j}']['answers']for j in range(len(w)+1)]==[[x>>i&1 for i in range(8)]for x in run(w,96)]
def ask(h,X,probes):
 # Only the answer array is forwarded to the next choice.
 L=header('Ask')+[f'g{a} = '+profile(a)for a in sorted(set(probes))]
 L+=['read answers = '+vec([f'compare(g{a},{profile(B[x])})'for x,a in zip(X,probes)])]
 L+=[prove('answers','answers',128)]
 return execute(('\n'.join(L)+'\n').encode())['values']['answers']
def sweep(tabs,h):
 X=[x for x in V if par(x&h)]
 r=ask(h,X,[tabs[0]['probes'][0]]*128)
 U=[tabs[v]['probes']for v in r]
 f=[r,ask(h,X,[q[1]for q in U]),ask(h,X,[q[2]for q in U])]
 def plane(j):
  mu=dict(zip(U[j],(a[j]for a in f)))
  z=span(U[j])
  def readout(k):return par(z.index(k)&sum(u<<a for a,u in enumerate(mu.values())))
  return next(g for g in tabs[r[j]]['planes']if not any(map(readout,g[0])))
 T=[plane(j)for j in range(128)]
 f4=ask(h,X,[t[1]for t in T])
 words=[z[2+v] for z,v in zip(T,f4)]
 assert len(set(map(tuple,words)))==14
 L=header('Run')+[f'g{i} = '+profile(i)for i in sorted(set(sum(words,[])+[h]))]
 hit=[];dst=[];ref=[]
 for j,(x,w) in enumerate(zip(X,words)):
  s='i'+str(j);L.append(s+' = '+profile(B[x]))
  L.append(f'f{j} = turn(g{h},{s})')
  for k,a in enumerate(w):
   d=f'u{j}v{k}';hit.append(f'compare(g{a},{s})')
   L.append(f'{d} = turn(g{a},{s})');s=d
  dst+=[s]*8;ref+=[f'f{j}']*8
 L+=['read allhits = '+vec(hit),f'prove force({[0]*len(hit)},0,allhits,1)',
    prove(row(dst,E*len(X)),row(ref,E*len(X)),len(dst))]
 raw=('\n'.join(L)+'\n').encode()
 v=execute(raw)['values']
 for j,x in enumerate(X):
  assert [v[f'u{j}v{k}']['answers']for k in range(7)]==[[y>>i&1 for i in range(8)]for y in run(words[j],x)[1:]]
 return sha(raw)
def partition():
 blocks=json.loads(Path('evidence/parses.json').read_text())['blocks']
 L=header('Partition')+[f'g{a} = '+profile(a) for a in sorted(set(sum(blocks,[])+[B[219]]))]
 L+=['s0 = g'+str(B[219])]
 acts=[]
 for j,a in enumerate(sum(blocks,[])):
  L+=[f's{j+1} = turn(g{a},s{j})'];acts.append(f'compare(g{a},s{j})')
 L+=['read live = '+vec(acts),f'prove force({[0]*16},0,live,1)']
 for n in [0,8]:
  for r,(a,b) in enumerate([(19,113),(113,19)]):
   L+=[f'm{n}p{r} = turn(g{a},s{n})',f't{n}p{r} = turn(g{b},m{n}p{r})',
       prove(bitrow([f't{n}p{r}']*8),bitrow([f's{n+8}']*8),8)]
  L+=['refute force('+str([0]*8)+f',0,other('+bitrow([f'm{n}p0']*8)+','+bitrow([f'm{n}p1']*8)+'),0)']
 L+=['read beforeSecond = [0,1]','read traceClass = [0,0]','read blocks = [2,2]',
     'refute covers([traceClass,blocks],beforeSecond)','prove force(traceClass,0,beforeSecond,"free")']
 v=verify(save('Partition',L))['values']
 assert [v[f's{j}']['answers']for j in range(17)]==[[x>>i&1 for i in range(8)]for x in run(sum(blocks,[]),219)]
cert={}
with tempfile.TemporaryDirectory() as td:
 tmp=Path(td)/'proof.obl'
 fixtures();partition()
 print('Native examples and reversed judgments',len(cert),sum(z['reversed']for z in cert.values()),flush=True)
 if '--quick'not in sys.argv:
  for name in ['parent','integration']:
   menus=json.loads(Path('evidence/'+name+'.json').read_text())
   cert[name]=[sweep(menus[str(h)],h)for h in A]
   print('Native batch',name,'four comparisons and seven positive turns on 15360 inputs',flush=True)
  save_cert=cert
  Path('evidence/native.json').write_text(json.dumps(save_cert,sort_keys=True,indent=1)+'\n')
