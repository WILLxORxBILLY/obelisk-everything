"""Finite permutation proofs via explicit images and Lean reduction."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from many import hit,swap
def table(f,i):
    return [2*x+y for t in range(16)for x,y in [f(4,i,divmod(t,2))]]
print("""import Std
namespace Exchange
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
abbrev Map := List Nat
def applyTo (A : Map) (i : Nat) := A[i]?.getD 99
def comp (A B : Map) : Map := B.map (applyTo A)
infixr:65 " ** " => comp
def unit : Map := List.range 16
def neg : Map := [1,0,3,2,5,4,7,6,9,8,11,10,13,12,15,14]""")
for a,m,f in [('x',4,hit),('p',3,swap)]:
    for i in range(m):print(f'def {a}{i} : Map := {table(f,i)}')
def proof(name,terms):
    print('theorem '+name+' :\n    '+' ∧\n    '.join(terms)+' := by decide\n#print axioms '+name)
for a,m in [('x',4),('p',3)]:
    for i in range(m):
        r=f'{a}{i}'
        proof(r+'Id',[r+' ** '+r+' = unit', r+' ** neg = neg ** '+r])
for i in range(4):
    for j in range(i):
        proof(f'anti{i}{j}',[f'x{i} ** x{j} = neg ** x{j} ** x{i}'])
for i in range(3):
    for j in range(4):
        proof(f'relabel{i}{j}',[f'p{i} ** x{j} = x{j+int(j==i)-int(j==i+1)} ** p{i}'])
for i in range(2):
    j=i+1
    proof('braid'+str(i),[f'p{i} ** p{j} ** p{i} = p{j} ** p{i} ** p{j}'])
proof('far',['p0 ** p2 = p2 ** p0'])
print('''abbrev B := BitVec 1
theorem collision216 (a b c : B) (h : a ≠ b) (u : a = c) (v : b = c) : False :=
  h (u.trans v.symm)
theorem update (u s x y z : B) :
    let v := u ^^^ x
    let t := s ^^^ z ^^^ (y &&& u)
    (v ^^^ x = u) ∧ (t ^^^ z ^^^ (y &&& (v ^^^ x)) = s) := by
  bv_decide
theorem difference (x y a b s t : B) :
    (s ^^^ (y &&& t) ^^^ (b &&& (t ^^^ x))) ^^^
    (s ^^^ (b &&& t) ^^^ (y &&& (t ^^^ a))) =
    ((x &&& b) ^^^ (a &&& y)) := by
  bv_decide
#print axioms collision216
#print axioms update
#print axioms difference
end Exchange''')
