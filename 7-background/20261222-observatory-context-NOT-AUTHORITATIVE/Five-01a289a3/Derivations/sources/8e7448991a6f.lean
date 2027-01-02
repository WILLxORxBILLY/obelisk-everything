import OrbitTransport

/-! Matrix coefficients on the four lifts of an orbit. Equal images
select a block. The multiplication sums matching lifted indices.
The splitting inserts every such index with equal weight. The two outer
indices retain their colours, so these are also equations per colour. -/
namespace Resolve
open Junction Med Lean.Grind
abbrev Mat := K4 → K4 → Rat
abbrev Tensor := K4 → K4 → K4 → K4 → Rat
def sum (v : K4 → Rat) := v 0 + v 1 + v 2 + v 3
def mul (A B : Mat) : Mat := fun i l => sum (fun j => A i j * B j l)
def ident : Mat := fun i j => if i = j then 1 else 0
def product (a : Tensor) : Mat := fun i l => sum (fun j => a i j j l)
def left (A : Mat) (q : Tensor) : Tensor :=
  fun i j k l => sum (fun u => A i u * q u j k l)
def right (q : Tensor) (B : Mat) : Tensor :=
  fun i j k l => sum (fun u => q i j k u * B u l)

theorem sumCong {v w : K4 → Rat} (h : ∀ i, v i = w i) : sum v = sum w :=
  congrArg sum (funext h)

theorem mulSum (a : Rat) (f : K4 → Rat) :
    a * sum f = sum (fun j => a * f j) := by unfold sum; grind
theorem sumMul (a : Rat) (f : K4 → Rat) :
    sum f * a = sum (fun j => f j * a) := by unfold sum; grind

theorem associative (a b c : Mat) : mul (mul a b) c = mul a (mul b c) := by
  funext i j
  simp only [mul,sum]
  grind

theorem units (a : Mat) : mul ident a = a ∧ mul a ident = a := by
  have all : ∀ x : K4, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by decide
  constructor <;> funext i j
  · rcases all i with h|h|h|h <;> subst i <;> simp [mul,ident,sum] <;> grind
  · rcases all j with h|h|h|h <;> subst j <;> simp [mul,ident,sum] <;> grind

variable {X : Type} (f : K4 → X)
def Block (A : Mat) := ∀ i j, f i ≠ f j → A i j = 0

open Classical in
noncomputable def indicator (i j : K4) : Rat := if f i = f j then 1 else 0
noncomputable def count (i : K4) := sum (indicator f i)
noncomputable def weight (i j : K4) := indicator f i j / count f i
noncomputable def split (A : Mat) : Tensor :=
  fun i j k l => if j = k then weight f i j * A i l else 0

theorem pos (i : K4) : 0 < count f i := by
  have h (j) : 0 ≤ indicator f i j := by unfold indicator; split <;> decide
  have k : indicator f i i = 1 := by simp [indicator]
  have v : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 :=
    (by decide : ∀ i : K4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
  have a := h 0
  have b := h 1
  have c := h 2
  have d := h 3
  unfold count sum
  grind

theorem normalized (i : K4) : sum (weight f i) = 1 := by
  have h := pos f i
  have d : count f i ≠ 0 := by grind
  have v (j) : weight f i j = indicator f i j * (count f i)⁻¹ := by
    simp [weight,Rat.div_def]
  rw [sumCong v,← sumMul]
  change count f i * (count f i)⁻¹ = 1
  exact Rat.mul_inv_cancel _ d

theorem internal {A : Mat} (a : Block f A) (i j k l : K4)
    (h : split f A i j k l ≠ 0) : j = k ∧ f i = f j ∧ f k = f l := by
  by_cases v : j = k
  · subst k
    have b : f i = f j := by
      apply Classical.byContradiction
      intro d
      simp [split,weight,indicator,d,Rat.div_def] at h
    have c : f i = f l := by
      apply Classical.byContradiction
      intro d
      simp [split,a i l d] at h
    exact ⟨rfl,b,b.symm.trans c⟩
  · simp [split,v] at h

theorem closed {A B : Mat} (a : Block f A) (b : Block f B) :
    Block f (mul A B) ∧ Block f ident := by
  constructor
  · intro i j k
    have z (u : K4) : A i u * B u j = 0 := by
      by_cases v : f i = f u
      · simp [b u j (by grind)]
      · simp [a i u v]
    simp [mul,sum,z] <;> grind
  · intro i j h
    simp [ident,show i ≠ j by grind]

theorem retract (A : Mat) : product (split f A) = A := by
  funext i l
  simp only [product,split,ite_true]
  rw [← sumMul,normalized]
  simp

theorem bimodule {A : Mat} (a : Block f A) (B : Mat) :
    left A (split f B) = split f (mul A B) ∧
    right (split f A) B = split f (mul A B) := by
  constructor <;> funext i j k l
  · by_cases h : j = k
    · simp only [left,split,h,ite_true,mul]
      rw [mulSum]
      apply sumCong
      intro u
      by_cases v : f i = f u
      · have m : indicator f i = indicator f u := by funext w; unfold indicator; split <;> split <;> grind
        have n : weight f i k = weight f u k := by simp [weight,count,m]
        rw [n]
        grind
      · simp [a i u v]
    · simp [left,split,h,sum] <;> grind
  · by_cases h : j = k
    · simp only [right,split,h,ite_true,mul]
      rw [mulSum]
      apply sumCong
      intro u
      grind
    · simp [right,split,h,sum] <;> grind

theorem invariantWeight (h : ∀ i j, f (turn i) = f (turn j) ↔ f i = f j)
    (i j : K4) : weight f (turn i) (turn j) = weight f i j := by
  have k (a b) : indicator f (turn a) (turn b) = indicator f a b := by unfold indicator; have := h a b; split <;> split <;> grind
  have c : count f (turn i) = count f i := by
    have a := k i 0
    have b := k i 1
    have d := k i 2
    have e := k i 3
    change indicator f (turn i) 1 = _ at a
    change indicator f (turn i) 2 = _ at b
    change indicator f (turn i) 3 = _ at d
    change indicator f (turn i) 0 = _ at e
    unfold count sum
    grind
  rw [weight,weight,c,k]

end Resolve
#print axioms Resolve.sumCong
#print axioms Resolve.mulSum
#print axioms Resolve.sumMul
#print axioms Resolve.associative
#print axioms Resolve.units
#print axioms Resolve.pos
#print axioms Resolve.normalized
#print axioms Resolve.internal
#print axioms Resolve.closed
#print axioms Resolve.retract
#print axioms Resolve.bimodule
#print axioms Resolve.invariantWeight
