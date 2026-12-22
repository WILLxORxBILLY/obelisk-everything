import Closure
import Terms
namespace Route
open Generated Recursive Recursive.Term
def expr (u v w : W) := Term.diff (Term.diff (atom u) (atom v)) (atom w)
theorem finalOnly (a b : W) (s : Term W) :
    pair D (expr a (J a) b) s = pair D (atom (J b)) s ∧
    pair D (expr a b (J a)) s = pair D (atom (J b)) s ∧
    pair D (expr (J a) b a) s = pair D (atom (J b)) s := by
  have h : ∀ x y t : W, pair D (expr x (J x) y) (atom t) = D (J y) t ∧
      pair D (expr x y (J x)) (atom t) = D (J y) t ∧
      pair D (expr (J x) y x) (atom t) = D (J y) t := by decide
  exact ⟨(complete _ _).mp (fun t => (h a b t).1) s,
    (complete _ _).mp (fun t => (h a b t).2.1) s,
    (complete _ _).mp (fun t => (h a b t).2.2) s⟩

-- Each identity is pointwise in a probe, hence valid on whole rows.
theorem recover (x y z : Bool) :
    let r := xor (xor x y) z
    let e := xor x y
    let f := xor y z
    xor r e = z ∧ xor r f = x ∧ xor (xor r e) f = y ∧ xor e f = xor x z := by
  cases x <;> cases y <;> cases z <;> decide

variable {A : Type}
def turn (p : (A → Bool) × (A → Bool)) := (p.2, fun i => xor (p.1 i) (p.2 i))
def swap (p : (A → Bool) × (A → Bool)) := (p.2,p.1)
theorem period (p : (A → Bool) × (A → Bool)) : turn (turn (turn p)) = p := by
  apply Prod.ext <;> funext i <;> simp only [turn] <;>
    cases p.1 i <;> cases p.2 i <;> decide
theorem reversal (p : (A → Bool) × (A → Bool)) :
    swap (turn (swap p)) = turn (turn p) := by
  apply Prod.ext <;> funext i <;> simp only [swap,turn] <;>
    cases p.1 i <;> cases p.2 i <;> decide
#print axioms finalOnly
#print axioms recover
#print axioms period
#print axioms reversal
end Route
