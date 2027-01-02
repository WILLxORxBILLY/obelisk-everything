from geometry import *
from pathlib import Path
def arr(l):return '['+','.join(map(str,l))+']'
def names(l):return arr('p'+str(i) for i in l)
def make():
 out=['model Frame {',' port '+names(e),' compare = '+arr(arr(B(x,y) for y in e) for x in e),'}']
 seen=e[:]
 def add(x,y):
  assert B(x,y) and x in seen and y in seen and x^y not in seen
  out.append(f'p{x^y} = produce(p{x},p{y})')
  seen.append(x^y)
 add(1,2);add(3,8)
 for x in seen:
  for y in e:
   if B(x,y) and x^y not in seen:add(x,y)
 assert sorted(seen)==A
 readers=[2,4,16,32,64,128,11]
 assert [x for x in X if not any(B(x,a) for a in readers)]==[0,144]
 assert [x for x in X if not any(B(x,a) for a in readers[:-1])]==[0,22,134,144]
 # Use the whole charged population in the occupied-fibre test.
 out+=['case pop = '+names(A),'case original = '+names(e),
       'case fake = '+arr(f'turn(p22,p{x})' for x in e),
       'read empty = '+arr([0]*8)]
 reads=[]
 for a in readers+[1]:
  out.append(f'read r{a} = compare(p{a},pop)')
  reads.append(f'r{a}')
  out.append(('prove' if a in readers[:6] else 'refute')+
      f' force(empty,0,other(compare(p{a},original),compare(p{a},fake)),0)')
 out+=['refute derive('+arr(reads[:6])+',r11)','refute derive('+arr(reads[:7])+',r1)',
       'prove derive('+arr(reads)+',r1)']
 # Compare against E8 as a charged change of basis. Recover nontrivial output from the repaired reads.
 for a in v:
  out.append(f'read y{a} = compare(p{a},pop)')
  out.append('prove derive('+arr(reads)+f',y{a})')
 out.append("case dyn = "+names(v))
 for i,x in enumerate(v):
  out.append(f'prove force(empty,0,other(compare(p{x},dyn),{arr(B(x,y) for y in v)}),0)')
 out+=['case twins = [p2,p146]','read tw = compare(p1,twins)']
 for a in readers:out.append(f'read t{a} = compare(p{a},twins)')
 out.append('prove force('+arr('t'+str(a) for a in readers)+',0,tw,"free")')
 return '\n'.join(out)+'\n'
if __name__=='__main__':
 out=make();print(sum(x.startswith(('prove','refute')) for x in out.splitlines()))
 Path('Frame.obl').write_text(out)
