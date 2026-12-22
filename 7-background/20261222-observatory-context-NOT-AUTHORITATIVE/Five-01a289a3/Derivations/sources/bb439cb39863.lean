import SilentCentre

/-! Interpret the restricted language by actual operators on the
persistent register space. A test is an optional extra binary filter.
The conclusion concerns the output coefficients on the orbit. -/
namespace Erasure.Access
open Obelisk.Readings.MixedWrites.Persistent
inductive Program (Q : (S → Bool) → Prop) : (Amp → Amp) → Prop
| idle : Program Q id
| stepLap : Program Q (fun v s => v (lap s))
| test {q} : Q q → Program Q (fun v s => if q s then v s else 0)
| add {f g} : Program Q f → Program Q g → Program Q (fun v s => f v s + g v s)
| scale (r : Rat) {f} : Program Q f → Program Q (fun v s => r * f v s)
| chain {f g} : Program Q f → Program Q g → Program Q (fun v => g (f v))
variable {a b : V} (h : State) (Q : (S → Bool) → Prop)
def inputs (a b : V) (h : State) (Q : (S → Bool) → Prop) : Tests :=
  fun p => ∃ q, Q q ∧ ∀ i, p i = q (orbit a b h i)
def implements (a b : V) (h : State) (Q : (S → Bool) → Prop) (f : Vec → Vec) :=
  ∃ g, Program Q g ∧ ∀ v, restrict a b h (g v) = f (restrict a b h v)

theorem shiftLift (k : active a b) (i : I) :
    implements a b h Q (slide i) := by
  have z : implements a b h Q (slide 0) :=
    ⟨id,.idle,fun v => by funext j; simp only [slide,Fin.add_zero]; rfl⟩
  have succ (d : I) (w : implements a b h Q (slide d)) :
      implements a b h Q (slide (d+1)) := by
    obtain ⟨g,c,e⟩ := w
    refine ⟨_,.chain c .stepLap,fun v => ?_⟩
    funext j
    change g v (lap (orbit a b h j)) = v (orbit a b h (j+(d+1)))
    rw [rotates k]
    have u := congrFun (e v) (j+1)
    rw [show j+(d+1)=j+1+d from (by decide : ∀ x y : I, x+(y+1)=x+1+y) j d]
    exact u
  rcases (by decide : ∀ d : I, d=0 ∨ d=1 ∨ d=2 ∨ d=3) i with e|e|e|e <;> subst i
  · exact z
  · exact succ 0 z
  · exact succ 1 (succ 0 z)
  · exact succ 2 (succ 1 (succ 0 z))

theorem liftOperator (k : active a b) {f} (c : Can (inputs a b h Q) f) :
    implements a b h Q f := by
  induction c with
  | move d => exact shiftLift h Q k d
  | gate e =>
    obtain ⟨q,w,t⟩ := e
    refine ⟨_,.test w,fun v => ?_⟩
    funext i
    simp only [maskAt,restrict,t]
  | add _ _ ih jh =>
    obtain ⟨f,c,e⟩ := ih
    obtain ⟨g,d,u⟩ := jh
    refine ⟨_,.add c d,fun v => ?_⟩
    simp only [← e,← u]
    rfl
  | scale r _ ih =>
    obtain ⟨f,c,e⟩ := ih
    refine ⟨_,.scale r c,fun v => ?_⟩
    simp only [← e]
    rfl
  | chain _ _ ih jh =>
    obtain ⟨f,c,e⟩ := ih
    obtain ⟨g,d,u⟩ := jh
    refine ⟨_,.chain c d,fun v => ?_⟩
    rw [u,e]

def displaces (a b : V) (h : State) (Q : (S → Bool) → Prop) :=
  ∃ q, Q q ∧ ∃ i, q (orbit a b h i) ≠ q (offset high (orbit a b h i))

theorem testRule (k : active a b) :
    full (inputs a b h Q) ↔ displaces a b h Q := by
  rw [access]
  constructor
  · rintro ⟨p,⟨q,u,v⟩,i,e⟩
    rw [v,v,half k] at e
    exact ⟨q,u,i,e⟩
  · rintro ⟨q,u,i,e⟩
    refine ⟨fun x => q (orbit a b h x),⟨q,u,fun _ => rfl⟩,i,?_⟩
    simp only [half k]
    exact e

def firstHigh (s : S) := decide (2 ≤ s.1.2.val)
theorem implementUnits (k : active a b) (i j : I) :
    implements a b h (fun q => q = firstHigh) (unitAt i j) := by
  apply liftOperator h _ k
  have u : inputs a b h (fun q => q = firstHigh) = (fun p => p = upper a b h) := by
    funext p
    apply propext
    exact ⟨fun ⟨_,e,z⟩ => by subst_vars; exact funext z,
      fun e => ⟨_,rfl,fun i => congrFun e i⟩⟩
  rw [u]
  exact hiddenSuffices h k i j
end Erasure.Access
#print axioms Erasure.Access.shiftLift
#print axioms Erasure.Access.liftOperator
#print axioms Erasure.Access.testRule
#print axioms Erasure.Access.implementUnits
