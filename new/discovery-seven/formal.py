from check import *
from fractions import Fraction as Q
from itertools import permutations
def encode(name):
    data,trees,labels=parse(name)
    ps=[p for p in permutations(range(8)) if all(B(E[p[i]],E[p[j]])==B(a,b) for i,a in enumerate(E) for j,b in enumerate(E))]
    rs=list(trees);code=[];entries=[]
    def emit(tree,f):
        if tree is None:
            r,p,_=data[labels[f]]
            code.extend([0,rs.index(r),ps.index(tuple(p))])
        elif tree[0]<0:
            a=-1-tree[0]
            code.extend([1,a,0]);emit(tree[1],moves(f)[a])
        else:
            code.extend([2,tree[0],0]);j=len(code)-1
            if tree[1]:emit(tree[1],f)
            code[j]=len(code)//3;emit(tree[2],f)
    for r in rs:
        entries.append(len(code)//3);emit(trees[r],data[r][2])
    return code,entries,[list(data[r][2]) for r in rs],ps
def nums(x):return ' '.join(map(str,x))
code,ent,frames,ps=encode('plan')
base=Path('../discovery-internal/Stream.in').read_text().split('def oneWrites')[0]
assert base.count('(turns-1)')==1 and base.count('(reads-1) turns')==2
base=(base.replace('frames.size == 16','frames.size == 90')
      .replace('turns > 0 &&','reads > 0 && turns > 0 &&')
      .replace('s span reads (turns-1)','s span (reads-1) (turns-1)')
      .replace('(cold : Nat)','(cold cap : Nat)')
      .replace('[0] 19 (if i == 0 then cold else 5)','[0] (if i == 0 then cold else 24) cap')
      .replace('program 6','program 25 7').replace('program 5','program 24 7'))
txt=(D/'Joint.lean').read_text()+base+'''
theorem sixFails : valid program 25 6 = false := by native_decide
end Stream
#print axioms Stream.closed
#print axioms Stream.coldCut
#print axioms Stream.sixFails
'''
rows=(D/'final.cost').read_text().splitlines()
g,s,c=rows[0].split()
g=Q(g);s=int(s)*270
assert (g*s).denominator==1
bias=[int(c)-int(g*s)]+[270*int(l.split()[1]) for l in rows[1:]]
old=Q(Path('../discovery-exact/evidence/final.cost').read_text().split()[0])
penalty=g-old
tally=Path('../discovery-average/Average.in').read_text().split('abbrev Bill')[1].split('def certificate')[0]
txt+='\nnamespace Seven\nopen Stream\nabbrev Bill'+tally+Path('Seven.in').read_text()
for k,v in dict(CODE=nums(code),ENTRY=nums(ent),FRAMES=frames,PERMS=','.join('#'+str(list(p)) for p in ps),BIAS=bias,GAIN=int(g*s),SCALE=s,PNUM=penalty.numerator,PDEN=penalty.denominator,ONUM=old.numerator,ODEN=old.denominator).items():
    txt=txt.replace('@'+k+'@',str(v))
(D/'Budget.lean').write_text(txt)
