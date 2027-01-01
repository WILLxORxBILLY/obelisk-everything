"""Run from boundary/. Synthesize a shadow operand by erasing the E-issue indicator."""
import sys
sys.path.insert(0,'../joint')
from derive import *
from functools import reduce
from operator import xor
src=json.load(open('../Atlas/src/contract.json'));form=src['form']
V=dict(zip('ABCDE',[36,96,67,99,100]))
def B(x,y):return sum((row&y).bit_count() for i,row in enumerate(form) if x>>i&1)%2
def T(x,w):
 for c in w:x^=V[c]*B(x,V[c])
 return x
def bitrow(x):return tuple(B(x,a) for a in V.values())
def profile(z):return reduce(xor,(V[a] for a,b in zip('ABCD',z) if b),0)
def expr(x):
 p=['p'+str(i) for i in range(8) if x>>i&1]
 return reduce(lambda a,b:f'other({a},{b})',p)
def vec(x):return '['+','.join(map(str,x))+']'
head=['model Source { port [p0,p1,p2,p3,p4,p5,p6,p7]','compare = '+vec(form)+' }']
def call(tag,lines):
 for reverse in (False,True):
  text='\n'.join(('prove '+l[7:] if l.startswith('refute ') else 'refute '+l[6:] if l.startswith('prove ') else l) if reverse else l for l in lines)+'\n'
  p=out/(tag+('Reverse' if reverse else '')+'.obl');p.write_text(text)
  def run():
   r=subprocess.run([os.environ['OBL'],'run',str(p)],capture_output=True)
   assert r.returncode==reverse*2,(r.stderr[:320],r.stdout[:100])
   return r.stdout
  b=run();assert run()==b
  a=json.loads(b)['payload']
  assert a['input']['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
  assert len(a['result']['judgments'])==sum(l.startswith(('refute ','prove ')) for l in lines) and all(j['satisfied']!=reverse for j in a['result']['judgments']),tag
  p.with_suffix('.json').write_bytes(b)
def turns(w,x):
 for c in w:x='turn('+expr(V[c])+','+x+')'
 return x
def readQ(case):
 # dual basis inside the nondegenerate 4-space
 return [f'read {c} = compare({expr(100^a)},{case})' for c,a in zip('abcd',V.values())]+[
 'read left = change(other(a,b),other(a,c))','read right = change(d,other(other(a,b),c))',
 'read mark = other(other(left,right),other(other(b,c),d))']
def test():
 raw=[''.join('ABCDE'[i] for i in h) for h in local(4,{0,2},4)]
 H=sorted(set(raw)|{h.replace('E','') for h in raw},key=lambda h:(len(h),h))
 assert len(H)<=512
 issued=[int('E'in h) for h in H];grades=[T(128,h) for h in H]
 # No preselected witness. Try all 256 grades, inspect the eight installed roots.
 winners=[];classes=defaultdict(list);keys=[]
 for a in range(256):
  r=tuple(T(a,h) for h in H)
  if len(set(zip(r,issued)))==len(set(r)):winners.append(a);classes[''.join(map(str,bitrow(a)))].append(a)
  if a in src['roots']['E']:keys.append(list(r))
 result=core('resident',grades,issued,probes=keys)
 ix=result['repair']['probes']
 print('prefixes',len(H),'winning sole W',len(winners),dict(classes),'given X',ix)
 assert [a for a in src['roots']['E'] if a in winners]==[64]
 W=64;marks=[T(W,h) for h in H]
 assert len(set(marks))==15
 # Show kernel obstruction to ANY three linear taps even with target known.
 collisions={}
 for i,j in it.combinations(range(len(H)),2):
  if grades[i]==grades[j] and issued[i]!=issued[j]:
   collisions.setdefault(marks[i]^marks[j],[H[i],H[j]])
 assert set(collisions)==set(marks)
 save('differences.json',collisions)
 assert [i for i in src['roots']['E'] if i in winners]==[W]
 # Find basis readings and candidate repairs by the actual upstream Core.
 probes=[[B(a,x) for x in marks] for a in src['roots']['E']]
 for k,r in [('free',[0]*len(H)),('withX',grades)]:
  s=core(k,r,issued,probes=probes)
  print(k,s['repair']['minimum'],s['repair']['probes'])
 # Missing E cannot be reconstructed from the X trajectory alone. D doubles cancel on every co-turn.
 for h in H:
  if 'E'in h:assert T(128,h)==T(128,h.replace('E',''))
 assert all(T(i,'AACBEBC')==T(i,'AACBEBDDC') for i in range(256))
 # Check the whole transvection menu on the two attained orbits.
 co={profile(z):z for z in it.product(range(2),repeat=4)}
 def q(x):
  n=sum(co[x]);return (n*(n+1)//2)%2
 assert set(marks)==set(co)-{0} and list(map(q,marks))==issued
 assert all(q(T(x,c))==q(x) for x in co for c in 'ABCD')
 xs=sorted(co)
 z=core('steady',list(map(q,xs)),list(map(q,xs)),actions=[[xs.index(T(x,c)) for x in xs] for c in 'ABCD'])
 assert z['memory']['states']==2
 z=core('unrestricted',list(map(q,xs)),list(map(q,xs)),actions=[[xs.index(T(x,c)) for x in xs] for c in 'ABCDE'])
 print('with arbitrary E closure',z['memory']['states'])
 # Direct native expressions evaluate turns from the original actor profiles. One representative per endpoint.
 reps=[H[marks.index(x)] for x in sorted(set(marks))]
 lines=head+['case actual = '+vec(turns(h,'p6') for h in reps)]+readQ('actual')+[
 'read expected = '+vec(int('E'in h) for h in reps),'read mismatch = other(expected,mark)','read z = other(a,a)',
 'prove force(z,0,mismatch,0)','prove build([a,b,c,d],[expected],2)','refute build([a,b,c,d],[expected],1)',
 'prove covers(mark,expected)','refute covers([a,b,c],expected)']
 call('Shadow',lines)
 # No assertion on empty record classes.
 forks=['ABC','ADC','CBA','CDA']
 call('Order',head+['case moved = '+vec(turns(h,'p6') for h in forks),'case target = '+vec(turns(h,'p7') for h in forks),
 'read oldA = '+vec(int(h.startswith('A')) for h in forks),'read stamp = compare('+expr(100)+',moved)',
 'read ordinary = compare('+expr(100)+',target)','read errorbit = other(stamp,oldA)','read z = other(oldA,oldA)',
 'refute covers(ordinary,oldA)','prove covers(stamp,oldA)','prove force(z,0,errorbit,0)'])
 for tag,words in [('NoCoupling',['AACB','AACBE']),('Replay',['AACB','AACBEE']),('Twins',['AACBEBC','AACBEBDDC'])]:
  work=[h.replace('E','') if tag=='NoCoupling' else h for h in words]
  call(tag,head+['case actual = '+vec(turns(h,'p6') for h in work)]+readQ('actual')+['read demand = [0,1]','refute covers([a,b,c,d],demand)','prove force(mark,0,demand,"free")' if tag!='Twins' else 'prove force(mark,1,demand,"free")'])
 save('witness.json',dict(winners=winners,classes=classes,words=H,grade=grades,shadow=marks,issued=issued,representatives=reps,profile={i:list(v) for i,v in co.items()}))
if __name__=='__main__':test()
