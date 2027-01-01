"""Emit explicit identities. No external solver result is imported."""
import json
C=json.load(open('results.json'))['chart'][0]
print("""import Std
namespace Atlas
set_option maxHeartbeats 3000000
theorem wall (f : α → Bool) (add : α → α → α)
    (lin : ∀ x y, f (add x y) = (f x ^^ f y))
    (pool : α → α → α)
    (stable : ∀ x y, f x = false → f y = false → f (pool x y) = false)
    (x y : α) (hx : f x = false) (hy : f y = false) :
    f (add x y) = false ∧ f (pool x y) = false := by
  simp [lin,hx,hy,stable x y hx hy]

-- Invisibility at every adaptive finite depth, including initial probes.
inductive Policy (Q A : Type) where
 | done (v : Bool)
 | ask (q : Q) (next : A → Policy Q A)
def run (reply : S → Q → A × S) (s : S) : Policy Q A → Bool
 | .done v => v
 | .ask q k => run reply (reply s q).2 (k (reply s q).1)
theorem indist (r : S → Q → A × S) (R : S → S → Prop)
    (h : ∀ x y, R x y → ∀ q, (r x q).1 = (r y q).1 ∧ R (r x q).2 (r y q).2)
    (p : Policy Q A) (x y : S) (u : R x y) : run r x p = run r y p := by
  induction p generalizing x y with
  | done v => rfl
  | ask q k ih =>
    simp only [run, (h x y u q).1]
    exact ih _ _ _ (h x y u q).2

def X (z : Bool × Bool) := (!z.1,z.2)
def Z (z : Bool × Bool) := (z.1,z.2 ^^ z.1)
theorem cross (x s : Bool) : X (Z (X (Z (x,s)))) = (x,!s) := by
  cases x <;> cases s <;> decide

-- Every edge in these fifteen parity expressions occurs twice.
theorem parity (e : Nat → Nat) :""")
faces=['('+' + '.join('e '+str(i)for i in f['sides'])+')'for f in C['F']]
print('    '+' +\n    '.join(faces)+' = 2 * ('+' + '.join('e '+str(i)for i in range(30))+') := by omega')
print('theorem obstruction (e : Nat → Nat)')
for i,f in enumerate(faces):print(f'    (h{i} : {f} % 2 = 1)')
print('    : False := by\n  have v := parity e\n  omega')
print("""#print axioms parity
#print axioms obstruction
#print axioms cross
#print axioms indist
#print axioms wall
end Atlas""")
