"""One clean, reversible trit mixer and a controlled reflection on E and U."""
from bridge import *

sys.path.insert(0,'native')
from generate import execute,vec
from searchphase import meet
F='XBAXADXAYABYBAYA'
G='VUZVUVUZVU'
ops=dict(A=(0,2),B=(1,2),C=(0,3),D=(1,3),X=(3,2),Y=(2,3))
def H(x,y):return ((x+y)%3,(x-y)%3)
def minimal():
 # A symbol stores both complete four-bit vector coordinates, including radicals.
 def pair(x,y,clean=True):return ((x+1+(4 if clean else 0))<<4)+(y+1+(8 if clean else 0))
 def step(op,k):
  a,b=ops[op];v=[1,2,k>>4,k&15]
  if v[a]%4!=v[b]%4:v[b]^=v[a]
  return v[2]*16+v[3]
 perm={c:bytes(step(c,x)for x in V)for c in ops}
 start,goal=[bytes(pair(*f(i,j))for i,j in product(range(3),repeat=2))for f in [lambda i,j:(i,j),H]]
 def act(s,w):
  for c in w:s=s.translate(perm[c])
  return s
 assert act(start,F)==goal
 assert all(all(step(c,step(c,x))==x for x in V if (x&3) and (x>>4)&3)for c in ops)
 def ball(S,n,letters):
  reached={S};wave={S};counts=[1]
  for _ in range(n):
   wave={x.translate(perm[c])for x in wave for c in letters}-reached
   reached|=wave;counts.append(len(wave))
  return reached,counts
 A,na=ball(start,8,ops);B_,nb=ball(goal,7,ops)
 assert not A&B_
 view=lambda a:bytes(k&51 for k in a)
 assert not any(view(x)==view(goal)for x in ball(start,3,ops)[0])
 assert view(act(start,'AYAX'))==view(goal)
 Q,nq=ball(start,32,'ACXY')
 assert nq[-1]==0 and goal not in Q
 print('Radius 8 and 7',na,nb,'intersection 0. Without D anchor',len(Q),'states, no clean mixer')
 return dict(front=na,back=nb,one=len(Q))
def calibration(bank):
 init,menu=([(0,4),(1,5),(5,7)],[4,6,5,7]) if bank==E else ([(0,5),(5,4)],[4,5,7,6])
 h=bank[:]
 for a,b in init:
  assert B(h[a],h[b]);h[b]^=h[a]
 m=[h[i]for i in menu]
 assert [B(i,j)for i in m[:2]for j in m[2:]]==[0,0,0,1]
 opt=meet(10,(init,0,h[4:],[i-4 for i in menu]),[bank])
 assert opt==G
 print('Arms',m,'shortest local gate with all 6 constant choices plus U,V:',opt)
 for u,v in product(m[:2],m[2:]):
  z=bank[0];p=B(v,z)*u^B(u,z)*v
  if B(u,v):assert p and all(not B(p,t)for t in [z,bank[1],bank[3]])
  for x in V:
   y=x
   for c in G:y=T({'Z':z,'U':u,'V':v}[c],y)
   assert y==(T(p,T(z,x)) if B(u,v)else x)
 return init,menu
def trial(tmp,name,bank,mount,x,y,a,b,move=False,four=False):
 init,m=mount
 names=['p'+str(i)for i in range(8)]
 src=['model TwoPaths {',' port '+vec(names),' compare = '+vec(vec(B(x,y)for x in bank)for y in bank),'}']
 f=bank[:];trace=[];cols={};tests={};ends={}
 z,d=bank[:2];P=[z,d,z^d];rx=bank[2]^d;ry=bank[3]^z
 def pair(i,j):return [P[i]^rx,P[j]^ry]
 def update(i,j):
  v,w=f[i],f[j];k=len(trace);t='v'+str(k)
  src.append(f'{t} = turn({names[i]},{names[j]})')
  names[j]=t;f[j]=T(v,w);cols[t]=[B(f[j],u)for u in bank]
  trace.append([i,j,v,w,B(v,w),f[j]])
 def seq(word):
  for i,j in word:update(i,j)
 def finish(label):ends[label]=len(trace)
 seq(init);finish('mount')
 prep=['AB','','A'][x]+['','DC','D'][y]
 seq([ops[c] for c in prep]);assert f[2:4]==pair(x,y);finish('input')
 seq([ops[c]for c in F]);assert f[2:4]==pair(*H(x,y));finish('split')
 selector=[(a,b)] if not four else [(a>>i&1,B(spec[1<<i],spec[b]))for i in range(4)]
 for l,r0 in selector:
  phase=dict(V=m[2+r0],U=m[l],Z=0)
  for ix,c in enumerate(G):
   if move and ix==2:
    before=f[:]
    seq([(1,0),(0,1)])
    assert f[1]==z and f[0]==z^d
    update(1,3)
    seq([(0,1),(1,0)])
    before[3]=T(z,before[3])
    assert f==before
   else:update(phase[c],3)
 v,w=H(x,y)
 gamma=B(spec[a],spec[b])if four else a*b
 if gamma:w=(-w)%3
 assert f[2:4]==pair(v,w);finish('phase')
 seq([ops[c]for c in F[::-1]])
 out=[y,x]if gamma else [x,y]
 assert f[2:4]==pair(*out);finish('return')
 for i in range(2):
  k='bit'+str(i);p='port'+str(i)
  src+=[f'{k} = compare([{names[0]}],[{names[i+2]}])',f'read {p} = [{k}]']
  tests[k]=int(out[i]!=0);tests[p]=[tests[k]]
 seq([(t[0],t[1])for t in trace[::-1]])
 assert f==bank
 src+=['read available = [1]']+[f'prove force(available,1,port{i},{tests["bit"+str(i)]})' for i in range(2)]
 raw='\n'.join(src)+'\n'
 key=name+str(x)+str(y)+str(a)+str(b)+('M' if move else '');p=Path('runs/T'+key+'.obl')
 if four:
  key=name+format(a,'x')+format(b,'x')
  p=Path('runs/Full'+key+'.obl')
 if not four or (a,b) in [(1,2),(9,13),(15,15)]:
  if '--record'in sys.argv:p.write_text(raw)
  assert p.read_text()==raw
 rec=execute(tmp,raw,cols,tests,trace)
 rec.update(ends=ends,out=out,actors=selector if four else [m[a],m[2+b]])
 return key,rec
if __name__=='__main__':
 result={'search':minimal(),'cases':{}}
 with tempfile.TemporaryDirectory()as td:
  for n,bank in [('E',E),('U',U)]:
   mount=calibration(bank)
   for x,y,a,b in product(range(3),range(3),range(2),range(2)):
    k,r0=trial(Path(td)/'run.obl',n,bank,mount,x,y,a,b)
    result['cases'][k]=r0
    key,ctrl=trial(Path(td)/'run.obl',n,bank,mount,x,y,a,b,True)
    assert ctrl['out']==r0['out'] and ctrl['reply']==r0['reply']
    assert ctrl['turns']==r0['turns']+8
    result['cases'][key]=ctrl
 print('72 full native mixers and 72 moved references including return and reverse. 288 individually reversed judgments.')
 Path('trit.json').write_text(json.dumps(result,separators=(',',':'))+'\n')

 full={}
 with tempfile.TemporaryDirectory()as td:
  for n,bank,mount in [('E',E,([(0,4),(1,5),(5,7)],[4,6,5,7])),('U',U,([(0,5),(5,4)],[4,5,7,6]))]:
   for a,b in product(range(16),repeat=2):
    key,rec=trial(Path(td)/'run.obl',n,bank,mount,1,0,a,b,four=True)
    del rec['trace']
    full[key]=rec
 Path('full.json').write_text(json.dumps(full,separators=(',',':'))+'\n')
 print('All 512 full-pair native launches and 1024 independent judgment reversals passed.')
