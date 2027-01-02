"""Lean 4.15 finite certificates. No external mathematics library."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from experiment import *
print("""import Std
namespace SignedCylinder
theorem sign (x y u v b c : Bool) :
  (true ^^ ((x && v) ^^ (y && u)) ^^ (b && ((x || y) ^^ (!(x ^^ y))))
    ^^ (c && ((u || v) ^^ (!(u ^^ v))))) =
  (true ^^ (((x ^^ y) && u) ^^ ((u ^^ v) && x))
    ^^ (b && (!( !(x ^^ y) && x))) ^^ (c && (!( !(u ^^ v) && u)))) := by
  cases x <;> cases y <;> cases u <;> cases v <;> cases b <;> cases c <;> decide
theorem stripe (x y side : Bool) (h : x ≠ y) :
  (x ^^ (if side then y else x)) = side := by
  revert h
  cases x <;> cases y <;> cases side <;> decide
theorem noOdd (n : Int) : 2*n ≠ 1 := by omega
#print axioms sign
#print axioms stripe
#print axioms noOdd""")
def theorem(s,e):
 print('theorem '+s+' : '+e+' := by decide')
 print('#print axioms '+s)
for i in sorted({i for j in weights for i in coeff(fs[j])}):
 terms=' + '.join('('+str(h*coeff(fs[j])[i])+')'for j,h in weights.items()if i in coeff(fs[j]))
 theorem('edge'+str(i),'('+terms+' : Int) = 0')
theorem('odd','('+' + '.join('('+str(h*sign(fs[j],tags))+')'for j,h in weights.items())+' : Int) = 1')
theorem('allLabels','('+' ^^^ '.join(str(affine(fs[j]))for j in weights)+' : Nat) = 1')
# Concrete prefix codes for all 254 promised records are strictly increasing after sorting.
def code(u):return sum(b<<j for j,b in enumerate(u))
for k,(i,j)in enumerate(zip((cs:=sorted(map(code,map(stages,data)))),cs[1:])):
 theorem('code'+str(k),str(i)+' < '+str(j))
print('end SignedCylinder')
