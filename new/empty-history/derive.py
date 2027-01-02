"""Acquire the signed source with source.py first. Learn the incidence update from native turns."""
from source import *
from pathlib import Path
def save(key,obj):
 (data/(key+'.json')).write_text(json.dumps(obj,indent=1)+'\n')
src=json.loads((data/'input.json').read_text())
G=tuple(src['rows'])
def B(x,y):return sum(p(a&y) for a,r in zip(G,E) if x&r)%2
def expr(x):return reduce(lambda a,b:f'other({a},{b})',[f'p{i}' for i,a in enumerate(E) if a&x])
head=['model Source { port '+vec(f'p{i}' for i in range(8)),'compare = '+vec(G)+' }']
def main():
 pairs={}
 for a,x in it.permutations([i for i in V if src['q'][i] and i!=1],2):
  pairs.setdefault(B(x,1)+2*B(a,1)+4*B(a,x),(a,x))
 ins=[pairs[i] for i in range(8)]
 h=head+['case actor = '+vec(expr(a)for a,x in ins),'case before = '+vec(expr(x)for a,x in ins),
  'case after = '+vec(f'turn({expr(a)},{expr(x)})'for a,x in ins),
  'read old = compare(p0,before)','read cross = compare(p0,actor)',
  'read contact = '+vec(B(a,x)for a,x in ins),'read fresh = compare(p0,after)']
 js=checks('Rule',h,[(True,'derive([old,cross,contact],fresh)'),(False,'covers([old,cross],fresh)'),
 (False,'covers([old,contact],fresh)'),(False,'covers([cross,contact],fresh)')])
 formula=js[0]['evidence']['formula']
 def ev(n,j):
  if isinstance(n,ast.Constant):return n.value
  return {'read':lambda k:(j>>k)&1,'other':xor,'change':int.__and__,'bit':int}[n.func.id](*(ev(t,j) for t in n.args))
 t=[ev(ast.parse(formula,mode='eval').body,j) for j in range(8)]
 assert t==[0,1,0,1,0,1,1,0]
 save('law',dict(table=t,formula=formula,pairs=ins))
 print('native table',t)
if __name__=='__main__':main()
