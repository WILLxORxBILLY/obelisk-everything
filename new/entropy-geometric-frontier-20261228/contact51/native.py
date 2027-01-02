from pathlib import Path
from itertools import product
import sys,json
sys.path.insert(0,str(Path.cwd()))
import schedule as sc
assert __debug__
ref=Path('../present50/Section.obl').read_text().split('case lhs')[0]
def col(name,ls,case=False):
 return ('case 'if case else 'read ')+name+' = ['+','.join(str(x)for x in ls)+']\n'
def save(n,s):
 print(n,sum(k.startswith(('prove ','refute '))for k in s.splitlines()))
 Path(n+'.obl').write_text(ref.replace('model Section','model '+n)+s)
D=json.load(open('wires.json'));R=D['rows']
s=col('public',[0]*len(R))
for i in range(6):
 s+=col('wire'+str(i),[r['bits'][i]for r in R])
s+=col('wrong',[int(any(r['bits']))for r in R])
s+='''refute covers(public,wire0)
prove force(public,0,wire0,"free")
prove force(public,0,wrong,"free")
prove force(public,1,wrong,"infeasible")
prove perp([wire0,wire1,wire2,wire3,wire4,wire5])
refute derive([wire1,wire2,wire3,wire4,wire5],wire0)
prove derive([wire0,wire1,wire2,wire3,wire4,wire5],wrong)
refute covers(wire0,wrong)
'''
save('Source',s)
# Attained cuts with x0 available under simple exclusion, before applying the progress test.
cuts=[]
for b,c,d in product(range(2),repeat=3):
 path=([1,2,3]if d else [])+([12]if b else [])+([24]if c else [])
 x=0
 for j in path:
  assert sc.options(x)[0]>>j&1
  x|=1<<j
 assert sc.options(x)[0]&1 and not sc.doomed(x)
 cuts.append([b,c,d,int(sc.doomed(x|1)),path])
assert [r[3]for r in cuts]==[0]*6+[1,0]
Path('cuts.json').write_text(json.dumps(cuts)+'\n')
s=''.join(col(t,[r[i]for r in cuts])for i,t in enumerate(['b','c','d','trap']))
s+='''read pair = change(b,c)
read veto = other(pair,change(pair,d))
read zero = other(b,b)
prove force(zero,0,other(veto,trap),0)
prove force(pair,1,trap,"free")
prove force(pair,0,trap,0)
refute covers(zero,trap)
refute derive([b,c],trap)
refute derive([b,d],trap)
refute derive([c,d],trap)
prove derive([b,c,d],trap)
prove perp([b,c,d])
'''
save('Guard',s)
s=col('donor',['g1','g2','g3'],True)+col('code',[0,1,1])+col('same',[0]*3)
s+='''read a = compare(g1,donor)
read b = compare(g2,donor)
prove force(same,0,code,"free")
refute covers(same,code)
prove force(a,1,code,1)
prove force(a,0,code,0)
prove derive([a],code)
prove reuse(donor,a,[turn(g1)])
refute reuse(donor,a,[turn(g2)])
prove reuse(donor,[a,b],[turn(g1),turn(g2)])
'''
save('Read',s)
