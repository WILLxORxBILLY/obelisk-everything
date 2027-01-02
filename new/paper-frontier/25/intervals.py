from memory import enclose
print("""import Std
namespace Price
set_option maxHeartbeats 4000000
set_option maxRecDepth 5000
-- Sign of A + B sqrt(n), n > 0. Strict, with exact integer arithmetic.
def pos (A B n : Int) : Bool :=
 if B ≥ 0 then decide (A > 0 ∨ B*B*n > A*A)
 else decide (A > 0 ∧ A*A > B*B*n)
def bracket (d i : Int) (upper : Bool) : Bool :=
 let v := 1000000000000000000 - (254*d+1)*i
 let n := 256*(256-d)
 let z := d*i
 let A := (255*255+n)*z*z - (510*d+1)*z*v + d*(d-1)*v*v
 let B := 510*z*z-2*d*z*v
 decide (0 < v ∧ 0 < z ∧ 0 < n) &&
   (if upper then pos A B n else pos (-A) (-B) n)
def ok (d i : Int) := bracket d i false && bracket d (i+1) true
""")
for j in range(1,256,10):
 terms=[]
 for d in range(j,min(j+10,256)):
  lo,hi=enclose(256,d)
  i=int(lo*10**18)
  assert i==int(hi*10**18)
  terms.append(f'ok {d} {i}')
 print(f'theorem row{j} : (', ' &&\n  '.join(terms),') = true := by decide +kernel')
print('#print axioms row1\n#print axioms row251\nend Price')
