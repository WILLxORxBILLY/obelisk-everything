import Init
set_option autoImplicit false
namespace Custody
variable {A P R : Type}
structure Device (A P R : Type) where
  read : A → P → R
  step : A → P → P
  back : A → P → P
  law : ∀ a p, back a (step a p) = p

inductive Policy (A R : Type) where
| stop
| ask (a : A) (next : R → Policy A R)
variable (m : Device A P R)
def run : Policy A R → P → List (A × R) × P
| .stop,p => ([],p)
| .ask a next,p =>
  let r := m.read a p
  let later := run (next r) (m.step a p)
  ((a,r)::later.1,later.2)
def rewind : List (A × R) → P → P
| [], p => p
| (a,_)::xs,p => m.back a (rewind xs p)

theorem reconstruct (t : Policy A R) (p : P) :
    rewind m (run m t p).1 (run m t p).2 = p := by
  induction t generalizing p with
  | stop => rfl
  | ask a next ih =>
    simp only [run,rewind]
    rw [ih,m.law]

theorem conservation (t : Policy A R) (p q : P) :
    (run m t p).1 = (run m t q).1 ∧ (run m t p).2 = (run m t q).2 ↔ p = q := by
  constructor
  · intro ⟨x,y⟩
    calc
      p = rewind m (run m t p).1 (run m t p).2 := (reconstruct m t p).symm
      _ = rewind m (run m t q).1 (run m t q).2 := by rw [x,y]
      _ = q := reconstruct m t q
  · rintro rfl
    exact ⟨rfl,rfl⟩

theorem no_public_resume (t : Policy A R) (p q : P) (diff : p ≠ q)
    (same : (run m t p).1 = (run m t q).1) :
    ¬ ∃ decoder : List (A × R) → P, ∀ x, decoder (run m t x).1 = (run m t x).2 := by
  rintro ⟨d,h⟩
  apply diff
  apply (conservation m t p q).mp
  exact ⟨same,(h p).symm.trans ((congrArg d same).trans (h q))⟩
end Custody
#print axioms Custody.reconstruct
#print axioms Custody.conservation
#print axioms Custody.no_public_resume
