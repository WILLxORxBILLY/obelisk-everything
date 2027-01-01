"""Generate the finite F12 columns from certified signed programs."""
from pathlib import Path
from fractions import Fraction as F
import json
assert __debug__
m=json.load(open('menu.json'));p=json.load(open('path.json'))
def emit(name,lines):
 Path(name+'.obl').write_text('\n'.join(lines)+'\n')
def row(tag,entries):return 'read '+tag+' = ['+','.join(map(str,entries))+']'
def bits(name,a,n):return [row(name+str(i),[(v>>i)&1 for v in a])for i in range(n)]
def r2(u):
 a,b,c=map(F,u)
 return (a+b+c)**2-3*(a*b+b*c+c*a)
R=F(16,21);l=F(1024,9261)
eligible=[t for t in m['rows']if t[6]]
w=['8/21','128/21','8','200/21']
def recipe(i,j):
 return next(t for t in eligible if t[:4]==[i,j,1,1])
C=recipe(1,0);A=recipe(1,3);B=recipe(3,0)
assert A[4]==C[4]
trials=[]
for k,(x,y,choice,h,count)in enumerate(p['path']):
 f=F(4**x,441**y)
 hit=int(f*r2(C[4])<=1)
 take=int(hit and f*r2(C[5])<=1)
 assert hit==int(k%3==2)
 assert take==int(choice==2)
 route=C if take else A if hit else B
 assert w[choice]==route[-1]
 assert l*l<=f*r2(route[4])<=1 and l*l<=f*r2(route[5])<=1
 # If Y is refused an adaptive fallback needs the original target.
 # If P is refused on the new target, Q needs the same intermediate.
 trials.append((hit,take,int(choice==1),int(not hit),2+(1-hit)+(hit-take)))
assert sum(t[-1]for t in trials)==9*512-231
print('All 1536 return choices replayed, successful products',1536*2,'attempts',sum(t[-1]for t in trials))
# Use all 1536 concrete states for determination. Only Y and completed P success are seen.
N=len(trials)
L=['model Gate { case '+str(N)+' }']
for i,k in enumerate(['hit','take','less','shrink']):L.append(row(k,[x[i]for x in trials]))
L+=['read z = other(hit,hit)','read needed = other(hit,take)',
    'prove covers([hit,take],[less,shrink])','prove derive([hit,take],less)',
    'prove force(z,0,other(needed,less),0)','prove force(hit,0,shrink,1)',
    'prove force(hit,1,less,"free")','prove force(take,0,less,"free")',
    'refute covers([hit],take)','refute derive([take],shrink)',
    'prove force([hit,take],3,less,"infeasible")']
emit('Gate',L)
L=['model Orders { case 10 }']+bits('rate',[w.index(t[-1])for t in eligible],2)
L+=[row('flip',[t[2]for t in eligible]),row('end',[int(t[1]==3)for t in eligible])]
L+=bits('left',[t[0]for t in eligible],3)
L+=[f'prove force([rate0,rate1],{i},flip,"free")' for i in range(4)]
L+=['refute covers([rate0,rate1],flip)','refute derive([rate0,rate1],flip)',
    'prove covers([left0,left1,left2],flip)','prove derive([left0,left1,left2],flip)',
    'refute covers([rate0,rate1,flip],end)','prove covers([rate0,rate1,flip,end],[left0,left1,left2])']
emit('Orders',L)
# Exact 623-state surrogate. Counter cases 0..622, and phase values 0 and 512 share low nine bits.
s=623;k=281
L=['model Window { case 623 }']+bits('r',range(s),10)
rs=','.join('r'+str(i)for i in range(9))
L+=[row('wrap',[int(i+k>=s)for i in range(s)]),
    'prove covers(['+rs+',r9],wrap)','refute covers(['+rs+'],wrap)',
    'prove force(['+rs+'],0,wrap,"free")','prove force(r9,1,wrap,1)']
emit('Window',L)
# Exact grades of the signed triples, reduced mod 2. Only this quotient is represented.
def grade(v):
 x,y,z=[F(t)for t in v]
 assert all(t.denominator%2 for t in [x,y,z])
 return (x.numerator^z.numerator)%2+2*((y.numerator^z.numerator)%2)
assert all(grade(t[4])==grade(t[5])==0 for t in eligible)
assert grade(m['B'])==0
g=[grade(u)for u in m['seeds']]
assert g==[1,2,3,2,3,1]
print('Marked seed parities',g,'all ten legal first and final products grade zero')
L=['model Grade { port [a,b]','compare = [[0,1],[1,0]]','}',
   'ab = other(a,b)','o = other(a,a)','case roles = [o,a,b,ab]',
   'read u = compare(a,roles)','read v = compare(b,roles)',
   'prove perp([u,v])','refute reuse(roles,[u],[turn(a),turn(b)])',
   'prove reuse(roles,[u,v],[turn(a),turn(b)])',
   'prove compile(roles,u,[turn(a),turn(b)],4)',
   'prove reversible(roles,[u,v],u,[turn(a),turn(b)])',
   'case seeds = [a,b,ab,b,ab,a]',
   'read ca = compare(a,seeds)','read cb = compare(b,seeds)',
   row('nativeY',[int(i==1)for i in range(6)]),
   'refute covers([ca,cb],nativeY)','refute derive([ca,cb],nativeY)',
   'prove force([ca,cb],1,nativeY,"free")']
emit('Grade',L)
print('Rational history compressed to X=1536,10,623,4+6 labelled cases')
