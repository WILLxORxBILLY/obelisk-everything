import OrbitAccess

/-! Even if paths leave the four coded states and return by arbitrary
extended routes, every visible filter commutes with the half return. -/
namespace Erasure.Access
open Obelisk.Readings.MixedWrites.Persistent
def visible (a b : V) (h : State) : Tests := fun p =>
  ∃ (w : List Wire) (q : State → Bool), ∀ i, p i = q (view (run (orbit a b h i) w))
def upper (a b : V) (h : State) (i : I) := decide (2 ≤ (orbit a b h i).1.2.val)
variable {a b : V} (h : State)

theorem hiddenSuffices (k : active a b) :
    full (fun p => p = upper a b h) := by
  apply access.mpr
  refine ⟨_,rfl,0,?_⟩
  have d : ∀ x : V, decide (2 ≤ x.val) ≠ decide (2 ≤ (xor 2 x).val) := by decide
  unfold upper
  rw [half k]
  exact d _

theorem visibleFails (k : active a b) : ¬ full (visible a b h) := by
  intro c
  obtain ⟨p,⟨w,q,e⟩,i,d⟩ := access.mp c
  apply d
  rw [e,e,half k,dirty]
  rfl

def translate (v : Amp) : Amp := fun s => v (offset high s)
def restrict (a b : V) (h : State) (v : Amp) : Vec := fun i => v (orbit a b h i)

inductive Paths : (Amp → Amp) → Prop
| walk (w : List Wire) : Paths (branch w)
| filter (q : State → Rat) : Paths (fun v s => q (view s) * v s)
| add {f g} : Paths f → Paths g → Paths (fun v s => f v s + g v s)
| chain {f g} : Paths f → Paths g → Paths (fun v => g (f v))

theorem commutes {f} (c : Paths f) (v : Amp) :
    f (translate v) = translate (f v) := by
  induction c generalizing v with
  | walk w => funext s; simp only [branch,translate,dirty]
  | filter q => rfl
  | add _ _ ih jh => funext i; simp only [ih,jh]; rfl
  | chain _ _ ih jh => simp only [ih,jh]

theorem obstruction (k : active a b) {f} (c : Paths f) :
    ¬ ∀ i, restrict a b h (f (atom (orbit a b h i))) =
      unitAt 0 0 (restrict a b h (atom (orbit a b h i))) := by
  intro e
  have t : translate (atom (orbit a b h 0)) = atom (orbit a b h (0+2)) := by
    funext s
    have l : offset high s = orbit a b h 0 ↔ s = offset high (orbit a b h 0) :=
      ⟨fun w => by rw [← w,(quarter _).1],fun w => by rw [w,(quarter _).1]⟩
    simp only [translate,atom,half k,l]
  have d := congrFun (e (0+2)) (0+2)
  have y := congrFun (e 0) 0
  simp only [unitAt,restrict,atom,ite_true] at y
  simp only [unitAt,restrict,show (0:I)+2 ≠ 0 by decide,ite_false] at d
  rw [← t,commutes c] at d
  unfold translate at d
  rw [half k,(quarter _).1,y] at d
  exact (by decide : (1 : Rat) ≠ 0) d

theorem compress (A : Tests) (v : Vec) (i : I) :
    Can A mean ∧ mean (mean v) = mean v ∧ mean (slide i v) = mean v ∧
    slide i (mean v) = mean v ∧ mean (fun j => if j = i then 1 else 0) =
      fun _ => 1/4 := by
  refine ⟨averageAvailable A,?_,?_,rfl,?_⟩
  · funext x; simp only [mean]; grind
  · funext x
    rcases (by decide : ∀ d : I, d=0 ∨ d=1 ∨ d=2 ∨ d=3) i with z|z|z|z <;>
      subst i <;> simp [mean,slide] <;> grind
  · funext x
    rcases (by decide : ∀ d : I, d=0 ∨ d=1 ∨ d=2 ∨ d=3) i with z|z|z|z <;>
      subst i <;> simp [mean] <;> grind
end Erasure.Access
#print axioms Erasure.Access.hiddenSuffices
#print axioms Erasure.Access.visibleFails
#print axioms Erasure.Access.commutes
#print axioms Erasure.Access.obstruction
#print axioms Erasure.Access.compress
