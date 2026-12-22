"""Instances of the existing Possibilities expression. The only continuing logical input is its .obl source."""
if __package__:
 from .kernel import run,require,col,sha,synth
else:
 from kernel import run,require,col,sha,synth
import re

def readings(n):
 return ''.join(f'f{n}p{i} = force(m{n},1,p{i})\n' for i in range(4))
def initial():
 # Same 16 cases and supplied coordinate order as kernel.support.
 rows=['model Possibilities {',' case ['+','.join('f'+str(i) for i in range(16))+']','}',col('unit',[1]*16)]
 rows += [col('p'+str(i),[(m>>i)&1 for m in range(16)])for i in range(4)]
 return '\n'.join(rows)+'\nread m0 = unit\n'+readings(0)
def extend(source,kind,key,bit=None):
 require(type(key)is int and 0<=key<4,'bad input')
 n=source.count('\nread m')
 prior='m'+str(n-1)
 # History is executable. A question and a conjecture do not restrict the fibre.
 if kind in ('observe','receive','proposal'):
  require(type(bit)is int and bit in (0,1),'bad reading')
  leaf=f'p{key}' if bit else f'other(unit,p{key})'
  name=f'{kind}{n}p{key}'
  body=f'read {name} = {leaf}\n'
  if kind=='proposal':
   body+=f'check{n} = force({prior},1,{name})\n'
   step=prior
  else:step=f'change({prior},{name})'
 else:
  require(kind in ('probe','publish','offer'),'unknown expression operation')
  body=f'{kind}{n}p{key} = force({prior},1,p{key})\n'
  step=prior
 return source+body+f'read m{n} = {step}\n'+readings(n)
def answer(v):
 if v['status']=='forced':return int(v['value'])
 require(v['status']=='free','empty or invalid fibre')
 return None
class Expression:
 def __init__(self,source,folder=None):
  self.source=source
  self.values,self.receipt=run(source,folder)
  self.n=source.count('\nread m')-1
  self.fibre=self.values['m'+str(self.n)]
  self.readings=[self.values[f'f{self.n}p{i}'] for i in range(4)]
  self.empty=self.readings[0]['status']=='infeasible'
  require(all((v['status']=='infeasible')==self.empty for v in self.readings),'misaligned readings')
 def at(self,k):return answer(self.readings[k])
 def publication(self,folder=None):
  bits=[self.at(i) for i in range(4)]
  if None in bits:return None
  # Instantiate the installed derive operation. Its returned expression is replayed
  # on every input, independently of the pre-existing compact polynomial.
  head='\n'.join(['model Discovered {',' case [zz,zo,oz,oo]','}',col('x',[0,0,1,1]),col('y',[0,1,0,1]),col('unit',[1]*4),col('target',bits),'term = derive([x,y],target)'])+'\n'
  first,_=run(head,folder)
  term=first['term']['expr']
  expr=term.replace('bit(0)','other(unit,unit)').replace('bit(1)','unit').replace('read(0)','x').replace('read(1)','y')
  require(re.fullmatch('[a-z(), 0-9]+',expr) is not None,'unexpected derived formula')
  body=head+'read evaluation = '+expr+'\n'
  val,r=run(body,folder)
  require(val['term']==first['term'] and val['evaluation']==bits,'derived term disagrees')
  return dict(source=body,receipt=r,term=term),synth(val['evaluation'])
def restore_legacy(data,folder=None):
 # Read-only compatibility for the old sealed snapshots. Replay operations first.
 code=initial()
 for op,k,b,reply in data['history']:
  if op=='proposal':b=reply['candidate']
  code=extend(code,op,k,b)
 m=Expression(code,folder)
 require(not m.empty and all(m.at(i)==data['facts'].get(str(i)) for i in range(4)),'legacy state disagrees')
 return m

def trace(events,owner,through):
 """Reconstruct just the public mathematical terms. No access to private model text."""
 require(type(owner)is int and 0<=owner<4 and type(through)is int and 0<=through<=len(events),'Invalid position')
 source=initial()
 verified=None
 steps=[]
 for e in events[:through]:
  if e['status']!='committed':continue
  before=source
  op=e['op'];k=e['key'];modern='expressions'in e
  if op in ('exchange','share'):
   if modern:
    for x,y,key,b in e['transfers']:
     if owner==x:source=extend(source,'offer',key)
   for x,y,key,b in e['transfers']:
    if owner==y:source=extend(source,'receive' if modern else 'observe',key,b)
  elif owner==e['i'] and (modern or op!='probe'):
   source=extend(source,op,k,e.get('candidate') if op=='proposal' else e.get('bit'))
  if source==before:continue
  verified=e.get('expressions',{}).get(str(owner))
  require(not modern or verified,'Missing expression receipt')
  steps.append([e['seq'],source.count('\nread m')-1])
 obj=Expression(source)
 require(not obj.empty and (verified is None or verified==obj.receipt),'Public replay disagrees with owner')
 return dict(source=source,receipt=obj.receipt,owner=owner,through=through,verified=bool(verified),
             readings=obj.readings,steps=steps,survivors=[i for i,b in enumerate(obj.fibre)if b])
