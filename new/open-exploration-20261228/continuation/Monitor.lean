import End
set_option autoImplicit false
namespace Continuation
variable {X : Type} [Mul X] {v : X → Bool}

-- Liveness itself defines a new future function on the very same words.
def Residual (x : X) : X → Prop := fun t => Live (x*t)

theorem row_test (m : Model v) {c : X} (h : Reports v c) (x t : X) :
    v (c*x*t)=true ↔ Residual x t := by
  rw [m.assoc,m.reciprocal,h]
  rfl

theorem row_eq (m : Model v) {c : X} (h : Reports v c) (x y : X) :
    c*x=c*y ↔ Residual x=Residual y := by
  constructor
  · intro a
    funext t
    apply propext
    rw [← row_test m h, ← row_test m h,a]
  · intro a
    apply m.separate
    intro t
    have k : v (c*x*t)=true ↔ v (c*y*t)=true := by
      rw [row_test m h,row_test m h,a]
    revert k
    cases v (c*x*t) <;> cases v (c*y*t) <;> decide

-- A path which keeps changing the answers about possible future activity
-- would make the reporter live, contradicting self-silence.
theorem no_stream (m : Model v) {c : X} (h : Reports v c)
    (r a : Nat → X) (path : ∀ n, r n * a n=r (n+1))
    (moving : ∀ n, Residual (r n) ≠ Residual (r (n+1))) : False := by
  have dead : ¬Live c := fun l => Bool.false_ne_true ((m.quiet c).symm.trans ((h c).mpr l))
  apply dead
  apply first (y:=r 0)
  refine ⟨fun n => c*r n,rfl,fun n => ⟨?_,a n,?_⟩⟩
  · exact fun e => moving n ((row_eq m h _ _).mp e)
  · rw [m.assoc,path]

theorem no_pair (m : Model v) {c x y u w : X} (h : Reports v c)
    (f : x*u=y) (g : y*w=x) : Residual x=Residual y := by
  apply Classical.byContradiction
  intro ne
  let r : Nat → X := fun n => if n%2=0 then x else y
  let a : Nat → X := fun n => if n%2=0 then u else w
  apply no_stream m h r a
  · intro n
    by_cases z : n%2=0
    · have k : (n+1)%2≠0 := by omega
      simpa [r,a,z,k] using f
    · have k : (n+1)%2=0 := by omega
      simpa [r,a,z,k] using g
  · intro n
    by_cases z : n%2=0
    · have k : (n+1)%2≠0 := by omega
      simpa [r,z,k] using ne
    · have k : (n+1)%2=0 := by omega
      simpa [r,z,k] using Ne.symm ne

-- A truth claim about ALL possible maximal futures, including the one
-- after evaluation. Only its necessary positive direction is assumed.
theorem no_prophecy (m : Model v) (d : ∃ z : X, ¬Live z) {x : X}
    (noEnd : ¬ Terminal x ∧ ∀ a : X, x≠x*a → ¬ Terminal (x*a)) : False := by
  obtain ⟨z,b,_⟩ := (dichotomy m).mp d
  have hz : x≠x*z := fun e => noEnd.1 ((e.trans (b.2 x)).symm ▸ b.1)
  exact noEnd.2 z hz (by rw [b.2]; exact b.1)

#print axioms no_stream
#print axioms no_pair
#print axioms no_prophecy
end Continuation
