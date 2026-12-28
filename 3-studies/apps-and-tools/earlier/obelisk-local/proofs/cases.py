"""Exact model construction and a separate Lean replay on complete joint supports."""
from fractions import Fraction as Q
from itertools import product,combinations,permutations
from collections import Counter
from pathlib import Path
import json,os,math
os.chdir(Path(__file__).resolve().parent)
cases=[]
def test(name,domain,record,target,expect,reading,question):
 rows=[(x,record(x),target(x)) for x in domain]
 rvals={};tvals={};mapping={};twin=None;codes=[]
 for x,r,t in rows:
  a=rvals.setdefault(r,len(rvals));b=tvals.setdefault(t,len(tvals))
  if (a,b) not in codes:codes.append((a,b))
  if r in mapping and mapping[r][1]!=t:
   if twin is None:twin=(mapping[r][0],x,r,mapping[r][1],t)
  else:mapping[r]=(x,t)
 assert (twin is None)==expect,(name,twin)
 cases.append(dict(name=name,verdict='recovers' if expect else 'collision',tested=len(rows),records=len(rvals),targets=len(tvals),input=reading,target=question,witness=repr(twin) if twin else None,record_keys=list(map(repr,rvals)),target_keys=list(map(repr,tvals)),joint_support=codes))
def both(a):return (a[0]^a[1],a[1]^a[2])
def outer(a):return a[0]^a[2]
I=lambda x:x
B=range(2);four=range(4)
test('loop',product(four,repeat=3),both,outer,True,'Two adjacent XOR changes on four labels','Outer change')
test('relations',product(four,repeat=3),lambda a:(a[0]==a[1],a[1]==a[2]),lambda a:a[0]==a[2],False,'Two adjacent equality answers','Outer equality')
test('oneProbe',four,lambda x:x&1,I,False,'One closing answer','Open two-probe question')
test('twoProbes',four,lambda x:(x&1,x>>1),I,True,'Both answers','Open question')
surv=[i for i in range(16) if bin(i>>1).count('1')%2==0]
assert set(surv)=={(a*7)^(b*11)^(c*13) for a,b,c in product(B,repeat=3)}
test('deleteD',surv,lambda i:i>>1,I,False,'ABC answers in the surviving span','Original word')
test('replaceD',surv,lambda i:(i>>1,(i%2)^((i>>2)%2)),I,True,'ABC plus D XOR B','Original word')
def checkbit(dom):
 return sum(len({(x>>1,(w>>j)&1) for j,x in enumerate(dom)})==len(dom) for w in range(2**len(dom)))
assert [checkbit(surv),checkbit(range(16))]==[16,256]
def pair(x,v):
 def p(a,b):return ((a&1)&(b>>1))^((b&1)&(a>>1))
 return p(x>>2,v>>2)^p(x%4,v%4)
def T(x,v):return x^v if pair(x,v) else x
def step(x,seq):
 for v in seq:x=T(x,v)
 return x
assert all(any(step(x,[a,b])>3 for x in (0,4,8,12)) for a,b in product(range(16),repeat=2))
assert all(step(x,[5,10,15])==(x%4)*4+(x>>2) for x in range(16))
test('transfer',range(16),lambda x:step(x,[5,10,15]),I,True,'Three transvections on both registers','Input pair')
test('halfTransfer',range(16),lambda x:step(x,[5,10,15])%4,I,False,'Output right register alone','Whole original pair')
def occ(v):
 c=Counter({t:((6,2,0),(9,1,1))[v][len(set(t))-1] for t in product(four,repeat=3)})
 assert sum(c.values())==96
 joins=set(both(t) for t in c if c[t])
 return tuple(sum(n for t,n in c.items() if (t[i],t[j])==(a,b)) for i,j in combinations(range(3),2) for a,b in product(four,repeat=2)),len(joins),any(n > 0 and len(set(t))==3 for t,n in c.items())
o=list(map(occ,B));assert [x[1] for x in o]==[10,16]
test('occurrence',o,lambda x:x[0],lambda x:x[1],False,'All three pair histograms','Number of joins')
test('joint',o,lambda x:(x[0],x[2]),lambda x:x[1],True,'Pair histograms and presence of a third name','Number of joins in the two models')
def assignments():
 for x,y,z in product(B,repeat=3):
  for a,b,c,d in product(range(3),repeat=4):
   data=dict(F=0,T=1,B=2,x=x,y=y,z=z,a=a,b=b,c=c,d=d)
   if all(data[i]!=data[j] for i,j in 'FT TB BF Bx By Bz Ba za Fb xb ab Tc xc bc yd ad bd'.split()):yield x,y,z,a,b,c,d
g=list(assignments());assert len(g)==4 and all(z==1-x*y for x,y,z,*_ in g)
test('nand',g,lambda a:a[:2],lambda a:a[2:],True,'Inputs of the fixed gate','Output and four hidden colors')
test('nandLost',g,lambda a:a[2],lambda a:a[:2],False,'NAND output','Inputs')
test('constantBit',B,lambda x:0,I,False,'A constant answer in a two-value illustration','Arbitrary desired bit')
test('hiddenPhase',[-1,1],lambda y:(0,0),I,False,'X and Z on opposite Y preparations','Y')
test('phaseReference',[-1,1],lambda y:Q(3-y,6),I,True,'Pooled mismatch with +Y','Y for the same two states')
test('directions',[(i,s) for i in range(3) for s in (-1,1)],lambda x:Q(1,3),I,False,'Self-disagreement of six pure axial states','Direction')
test('radius',range(6),lambda x:(1-Q(x,5)**2/3)/2,lambda x:1-Q(x,5),True,'Uniform self-disagreement at radii 0,.2,…,1','Maximum height')
test('bias',[0,1],lambda x:Q(1,2)*(1-[Q(1,4),Q(1,2)][x]*[Q(1,2),Q(1,4)][x]),lambda x:[Q(1,2),Q(1,4)][x],False,'Unequal selection weights on two axial inputs','Squared radius')
test('detector',[Q(13,18),Q(768437,1062882)],lambda _:Q(4,9),I,False,'Shared prepared and test pair, same t and tie constraints','Acceptance across two detector laws')
test('calibration',[1,2],lambda n:(9,3),lambda n:Q(9**n,9**n+3**n),False,'Complementary counts, unknown power normalization','Acceptance')
test('code',range(1,11),lambda j:math.comb(10,j)//(2 if j==5 else 1),lambda j:min(j,10-j),True,'Number of patterns at ten positions','Smaller class size')
test('entropy',[tuple([Q(1,2)]*2+[0]),(Q(2,3),Q(1,6),Q(1,6))],lambda x:1-sum(t*t for t in x),lambda x:sum(t>0 for t in x),False,'Three-symbol independent disagreement','Support size')
test('signs',product([-1,1],repeat=3),lambda x:tuple(abs(t) for t in x),lambda x:x[0]*x[1],False,'Three absolute axial coordinates','Relative sign')
test('fiveLines',product([-1,1],repeat=3),lambda x:tuple(abs(sum(a*b for a,b in zip(x,d))) for d in ((1,0,0),(0,1,0),(0,0,1),(1,2,2),(2,1,-2))),lambda x:tuple(a*x[0] for a in x),True,'Five absolute projections of scaled cube vertices','Vertex modulo reversal')
test('path',range(4),lambda i:(1,1),lambda i:[2,1,0,1][i],False,'Unit magnitudes with relative phase multiple of pi/2','Half the squared amplitude sum')
test('parity',product(B,repeat=4),lambda x:tuple(x[j]^x[(j+1)%4] for j in range(4)),I,False,'Four cycle vertex parities','Edge labels')
test('parityBit',product(B,repeat=4),lambda x:(x[0],tuple(x[j]^x[(j+1)%4] for j in range(4))),I,True,'The same parities and one edge','Edge labels')
test('weak',[(a,b) for a,b in product(range(3),repeat=2)],lambda x:x[0]-x[1],lambda x:Q(4**x[0],4**x[0]+4**x[1]),True,'Signed count in the bounded weak model','Posterior for an equal prior')
test('past',[(a,a) for a in range(3)],lambda x:0,lambda x:Q(4,25)**x[0],False,'Same restored state','Probability of one specified balanced word')
test('future',range(1,17),lambda i:int(i<=8),I,False,'Whether slot eight was bright','Beginning of the bright arc')
test('arcs',range(1,17),lambda i:tuple(int(i<=k<i+16) for k in range(1,17)),I,True,'Slots 1 through 16 of 0 to 31','Arc beginning')
test('clock',range(1,6),lambda k:Q(1,1),lambda k:k*k,False,'One fixed tick strength','Matched gain when record length is erased')
test('fall',range(3),lambda l:(1,0),lambda l:1-l,False,'Initial separation and slope for three compatible laws','Initial acceleration')
test('fallRepair',range(3),lambda l:1-l,I,True,'Initial acceleration within the lambda family','Law parameter')
def rate(t):
 v=(t,4,1,1);return 1-Q(sum(z*z for z in v),sum(v)**2)
test('localRate',[6,30],lambda t:1,rate,False,'Score to center (12,4,1,1)','Within-bag rate')
test('scale',[6,30],lambda t:1+rate(t)/3,rate,True,'Score against a named doubled copy','Within-bag rate')
test('light',[-1,1],lambda x:(3,1),lambda x:2*x,False,'Front and back readings','Side contrast')
test('roll',[-1,1],lambda x:tuple(sorted([3,2+x,1,2-x])),I,False,'Unindexed quadrature intensities','Sign of the sine coefficient')
test('turn',[-1,1],lambda x:(3,1,2+x),I,True,'Front, back and indexed side','Sign of the sine coefficient')
test('mixed',[0,1],lambda _: (Q(1,2),Q(1,2)),I,False,'Same qubit populations for a pure equal superposition and a mixture','Purity class')
test('feedback',product(B,repeat=4),lambda x:tuple(x[j]^x[j-1] for j in range(4)),I,False,'Simultaneous XOR around a directed loop','Old state')
test('backup',product(B,repeat=4),lambda x:(x[0],tuple(x[j]^x[j-1] for j in range(4))),I,True,'Same XOR loop and one backup','Old state')
test('pairDistance',[0,1,2,3],lambda n:n+1,lambda n:3-n,True,'Alternating components on the four drawn matchings','Flip distance to the target')
test('placement',range(4),lambda _:15,lambda n:[17,17,16,15][n],False,'Petersen, three layers, free shared randomness, movement budget hidden','Required installed total (archived optimum)')
out=Path('fresh/Trials.lean')
src="""import Otherness
/-! These are exact support checks. The construction and indexing of the
finite models are in cases.py, outside Lean. The subtype ranges over rows. -/
set_option autoImplicit false
namespace Trial
open Obeliskal Forcing
abbrev Row := Nat × Nat
def recoverable (xs : List Row) : Prop :=
  Recovers (fun a : {x // x ∈ xs} => a.val.1) (fun a => a.val.2)
theorem table (xs : List Row) :
    verify xs Prod.fst Prod.snd = true ↔ recoverable xs := by
  unfold recoverable
  rw [fibre]
  simp only [verify,List.all_eq_true,decide_eq_true_eq]
  constructor
  · exact fun h a b => h a.val a.property b.val b.property
  · exact fun h x hx y hy => h ⟨x,hx⟩ ⟨y,hy⟩
#print axioms table
"""
for c in cases:
 claim='recoverable' if c['verdict']=='recovers' else '¬ recoverable'
 src+='\n/-- '+c['input']+' → '+c['target']+' -/\ntheorem '+c['name']+' : '+claim+' '+str(c['joint_support'])+' := by\n  rw [← table]\n  decide\n#print axioms '+c['name']+'\n'
out.write_text(src+'end Trial\n')
Path('cases.json').write_text(json.dumps(cases,ensure_ascii=False,indent=1))
Path('Cases.md').write_text('# Obelisk recovery checks\n\nEach row gives the full finite test used here. A positive verdict covers only those cases. A collision disproves recovery for any larger class admitting that pair unchanged. cases.json gives exact witnesses and codings. Trials.lean checks the joint support, with Python constructing the support.\n\n|Name|Cases|Record|Question|Verdict|\n|---|---:|---|---|---|\n'+''.join('|{name}|{tested}|{input}|{target}|{verdict}|\n'.format(**c) for c in cases))
print(len(cases),'supports',Counter(c['verdict'] for c in cases))
