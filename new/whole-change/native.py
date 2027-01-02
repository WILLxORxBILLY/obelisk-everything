"""Execute the native checks, flip every judgment separately, and cross-check the returned data."""
import hashlib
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
def grade(x):
 return fold(['x'+str(i)for i in cube.E if x&i]) if x else 'other(x1,x1)'
def vals(v,k):
 t=v[k];return t if isinstance(t,list)else t['values']
def header(M,name):
 return [f'model {name} {{ port '+vec('x'+str(i) for i in M.E)+' compare = '+str([[M.B[i][j]for j in M.E]for i in M.E])+' }']
def comp(a,b):return f'compare({a},{b})'
def rows(M,L,X,labels):
 for t in labels:
  for b in M.E:
   L+=['read '+t+'r'+str(b)+' = '+vec(comp('x'+str(b),t+str(x))for x in X)]
def row(M,R,t,i):return sum(vals(R,t+'r'+str(b))[i]*b for b in M.E)
def branch():
 # Two positive ports. A directed split returns one chosen endpoint on its entire hot pair.
 lines=header(small,'Directed')
 for x in small.V:
  lines += [f'g{x} = '+grade(x),f'u{x} = other(x1,g{x})',f'y{x} = produce(x2,u{x})',
    f'h{x} = other(x1,y{x})',f'r{x} = turn(h{x},g{x})',f'l{x} = turn(x1,r{x})',
    f'w{x} = turn(x1,g{x})',f't{x} = other(g{x},other(l{x},r{x}))']
 rows(small,lines,small.V,'rlwt')
 lines+=['read q = [compare(x2,g2),compare(x2,g3)]',
 'read hot = [compare(x1,g2),compare(x1,g3)]',
 'read A = [compare(x1,r2),compare(x1,r3)]',
 'read B = [compare(x2,r2),compare(x2,r3)]',
 'refute covers([A,B,hot],q)','prove force(A,1,q,"free")']
 for b in small.E:lines.append(f'prove force([0,0,0,0],0,other(wr{b},tr{b}),0)')
 v=verify(save('Directed',lines))['values']
 for x in small.V:
  y=small.T(1,x)
  for t,z in zip('rlwt',[y if small.B[2][x] else x,x if small.B[2][x]else y,y,y]):
   assert row(small,v,t,x)==small.mat[z]
def split(M,a,b,name):
 L=header(M,name)
 assert not M.B[a][b]
 for x in M.V:
  L += [f'g{x} = '+grade(x),f'y{x} = produce(x{b},g{x})',f'h{x} = turn(y{x},x{a})',
        f'l{x} = turn(h{x},g{x})',f'r{x} = turn(x{a},l{x})',f'w{x} = turn(x{a},g{x})',
        f'm{x} = produce(x{b},r{x})',f'n{x} = turn(m{x},x{a})',f'k{x} = turn(n{x},r{x})']
 rows(M,L,M.V,'lrwk')
 for t in [a,b]:L+=['read bit'+str(t)+' = '+vec(comp('x'+str(t),f'g{x}')for x in M.V)]
 z=next(i for i in M.E if M.B[i][a])
 L+=['read pre = '+vec(comp('x'+str(z),f'g{x}')for x in M.V),f'read changed = other(pre,rr{z})',
     f'prove force({[0]*len(M.V)},0,other(changed,change(bit{a},bit{b})),0)']
 x,y=next((i,j) for i in M.hot(a)for j in M.hot(a) if M.B[b][i]!=M.B[b][j])
 L += [f'read defect = [compare(g{x},g{y}),compare(r{x},r{y})]',
       'refute force([0,0],0,defect,0)','refute force([0,0],0,defect,1)']
 v=verify(save(name,L))['values']
 for x in M.V:
  y=M.T(a,x)
  for t,w in zip('lrwk',[x if M.B[b][x] else y,y if M.B[b][x]else x,y,y]):
   assert row(M,v,t,x)==M.mat[w]
 print(name,len(M.V),'inputs, both restricted maps and composite match. Defect readings', vals(v,'defect'))
def reads():
 M=cube
 a=32
 h=M.hot(a)
 res=quadcheck(M,a)
 rows0=header(M,'FourCorners')
 for i in M.V:rows0.append(f'g{i} = '+grade(i))
 # a fixed charge value is computed natively from the elementary coefficients.
 # Grade is known in this control. Read all translated quadratic flags via the polar form.
 H=[t for t in M.V if not M.B[a][t]]
 P=list(set(sum([list(z)for z in res['probes']],[])))
 for x in sorted(P):
  rows0+=['read f'+str(x)+' = other('+vec([M.q[x]]*128)+','+vec(comp('g'+str(x),'g'+str(t))for t in H)+')']
 preds=[]
 for j,(x,y) in enumerate(res['probes']):
  rows0.append(f'read d{j} = other(f{x},f{y})')
  preds.append('d'+str(j))
 rows0+=['prove force('+vec([0]*128)+',0,other(d0,d6),1)',
         'prove force('+vec([0]*128)+',0,d0,"free")','prove force('+vec([0]*128)+',0,d6,"free")',
         'refute covers('+vec(preds)+',f2)']
 v=verify(save('FourCorners',rows0))['values']
 assert len(set(zip(*(vals(v,k)for k in preds))))==64
 for i,t in enumerate(H):
  for j,(x,y)in enumerate(res['probes']):
   assert vals(v,preds[j])[i]==M.q[x]^M.q[y]^M.B[x][t]^M.B[y][t]
 print('Quadratic probes on 128 possible refinements, 64 cuts, complement witness confirmed')
cert={}
with tempfile.TemporaryDirectory()as f:
 tmp=Path(f)/'run.obl'
 verify(Path('native/Whole.obl'))
 verify(Path('native/Third.obl'))
 branch()
 split(four,1,4,'Silent')
 split(cube,32,64,'Historical')
 reads()
 print('Native models',len(cert),'reversed judgments',sum(t['reversed']for t in cert.values()))
 Path('evidence/native.json').write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
