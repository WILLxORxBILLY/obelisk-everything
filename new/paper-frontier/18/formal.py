"""Lean statements on finite signs, cube parity and the elementary branching lemma."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
from packets import TAG
print('''import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace FrameTest
def sym (x y : Nat) : Bool :=
  let v := ((x &&& (y >>> 2)) ^^^ (y &&& (x >>> 2))) &&& 3
  v == 1 || v == 2
theorem eitherSide {P Q : Prop} (h : ¬P → Q) (a : ¬P) (b : ¬Q) : False :=
  b (h a)
theorem clash (a b : Bool) (x : a = b) (y : a = !b) : False := by
  have h : b = (!b) := x.symm.trans y
  cases b <;> contradiction
#print axioms eitherSide
#print axioms clash''')
def lemma(k,r):
 print('theorem '+k+' : '+r+' := by decide\n#print axioms '+k)
lemma('five','('+' && '.join(f'sym {x} {y}'for x,y in C(TAG,2))+') = true')
witness=json.load(open('cubes.json'));cnt=collections.Counter();wt=[]
for t,a,c,h in witness:
 z=0
 for i,j,k in ((a,c,h),(c,h,a),(h,a,c)):
    z^=D[I[edge(t,t^i)]]
    for u in [t,t^i]:
        f=tuple(sorted(square(u,j,k)));cnt[f]+=1
        x=u
        for y in (j,k):
            if u^f[0] in [y,j^k]:z^=D[I[edge(x,x^y)]];x^=y
        assert x==f[0]
 wt.append(z)
for n in range(0,len(cnt),36):
 lemma('faces'+str(n),'('+str(list(cnt.values())[n:n+36])+' : List Nat).all (fun x => x % 2 == 0) = true')
for n in range(0,len(wt),20):lemma('part'+str(n),'('+str(wt[n:n+20])+' : List Nat).sum = '+str(sum(wt[n:n+20])))
lemma('corner','('+str([sum(wt[n:n+20])for n in range(0,len(wt),20)])+' : List Nat).sum % 2 = 1')
lemma('pairedRanks','2 * (3 + (62^2 - 30^2)) + 2 * 62 * 2 = (6142 : Nat)')
lemma('surfaceRank','600 - 99 - 14 = (487 : Nat)')
lemma('signatureRank','7 * 7 + 2 - 12 = (39 : Nat)')
print('end FrameTest')
