import json
import sympy as sy
d=json.load(open('hadamard.json'))
A=sy.Matrix([x[-1] for x in d['rows']])[:,d['minor']]
z=int(d['det'])
B=A.adjugate()
assert B*A==z*sy.eye(16)
print("""import Std
namespace Moment
set_option maxHeartbeats 3000000
-- All entries of adj(A) times the selected 16 by 16 minor.
-- This checks the exhibited rational left inverse (after division).""")
for i in range(16):
 print(f'theorem row{i} :')
 for j in range(16):
  t=' + '.join(f'({B[i,k]})*({A[k,j]})' for k in range(16))
  print(f"  (({t} : Int) = ({z if i==j else 0}))"+(" ∧" if j<15 else " := by decide +kernel"))
print('theorem nonzero : ('+str(z)+' : Int) ≠ 0 := by decide +kernel')
print('#print axioms row0\n#print axioms row15\nend Moment')
