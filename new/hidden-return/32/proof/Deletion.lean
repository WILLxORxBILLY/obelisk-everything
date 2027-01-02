import Std

set_option autoImplicit false
namespace Deletion
-- A pointwise probe cannot tell two histories claimed to have the same answer.
variable {S X V W A B : Type}

theorem agreement (read : S → V) (ideal : X → V) (write : X → S)
    (act : S → S) (move : X → X)
    (h₀ : ∀ x, read (write x) = ideal x)
    (h₁ : ∀ x, read (act (write x)) = ideal (move x)) (x : X) :
    read (act (write x)) = read (write (move x)) :=
  (h₁ x).trans (h₀ (move x)).symm

theorem fixedMixture (read : S → V) (act : A → S → S) (ideal : A → V)
    (w : S) (fixed : ∀ a, act a w = w)
    (law : ∀ a, read (act a w) = ideal a) (a : A) :
    ideal a = read w := by rw [← law a, fixed a]

theorem pullback (map : S → W) (history : X → S) (target : X → V)
    (bad : ¬ ∃ f : S → V, ∀ x, f (history x) = target x) :
    ¬ ∃ f : W → V, ∀ x, f (map (history x)) = target x := by
  rintro ⟨f,hf⟩
  exact bad ⟨fun s => f (map s), hf⟩

-- Homogeneous phase pencil. A hypothetical zero supplies an eigenvector.
theorem escape (m : V → V) (a b y : V → W) (zero : W)
    (v : V) (eig : W → W) (eig0 : eig zero = zero)
    (eigenOrbit : ∀ n : Nat, y (Nat.repeat m n v) = Nat.repeat eig n (y v))
    (stack : ∀ x, (∀ n : Nat, y (Nat.repeat m n x) = zero) → b x = zero)
    (pencil : b v = zero → a v = zero) (nonzero : a v ≠ zero) :
    y v ≠ zero := by
  intro hy
  apply nonzero
  apply pencil
  apply stack
  intro n
  rw [eigenOrbit n, hy]
  induction n with
  | zero => rfl
  | succ k ih => exact (congrArg eig ih).trans eig0

theorem extension (small large : V → Prop) (plus actual : A → V → V)
    (inside : ∀ v, small v → large v)
    (step : ∀ a v, large v → large (actual a v))
    (adjust : ∀ a v, large (actual a v) → large (plus a v)) :
    ∀ a v, small v → large (plus a v) := by
  intro a v h
  exact adjust a v (step a v (inside v h))

theorem augment (op cols : Nat) (upper : op ≤ 2401)
    (lower : 2402 ≤ cols) : ¬ cols ≤ op := by omega
theorem floorBound :
    6*(260000000:Nat)^2 > 992*11*(900*49*135)^2 := by decide
theorem oddEleven (plus minus : Nat) (size : plus+minus=11) :
    plus ≠ minus := by omega
theorem oddAll (plus minus : Nat) (size : plus+minus=135) :
    plus ≠ minus := by omega
theorem twoCeiling (d k : Nat) (small : d ≤ 49)
    (room : k+113 ≤ d*d) : k ≤ 2288 := by
  have h := Nat.mul_le_mul small small
  omega
theorem blocks (k : Nat) (span : 49*49-1 ≤ 135*k) : 18 ≤ k := by omega
theorem intermediate : 17*135=2295 ∧ 49^2-113=2288 := by decide
theorem plane : 5*5*2160-2*2*2160=45360 := by decide
theorem phaseNorm : 135*16=2160 ∧ 16=1+15 := by decide
theorem splitPrimes : (127^2+15)%1009=0 ∧ (60^2+15)%241=0 := by decide

theorem residualCoin (m r o d : Nat) (hr : 225*r=m) (total : r+o+d=m) :
    225*o ≤ 224*m ∧ 225*(o+d)=224*m := by omega
theorem publicTable : 2+223+15+225-15=450 ∧ 223-15=208 ∧ 225+15=240 := by decide
theorem menu : 135*4*3*3=4860 ∧ 2^4=16 := by decide
theorem sameCut (emit : V → W) (post : A → V → V)
    (slot : B → V → W) (label : A → B)
    (swap : ∀ a v, emit (post a v) = slot (label a) v)
    (x : V) (a b : A) (silent : label a = label b) :
    emit (post a x) = emit (post b x) := by rw [swap,swap,silent]

end Deletion
#print axioms Deletion.agreement
#print axioms Deletion.fixedMixture
#print axioms Deletion.pullback
#print axioms Deletion.escape
#print axioms Deletion.extension
#print axioms Deletion.augment
#print axioms Deletion.floorBound
#print axioms Deletion.oddEleven
#print axioms Deletion.oddAll
#print axioms Deletion.twoCeiling
#print axioms Deletion.blocks
#print axioms Deletion.intermediate
#print axioms Deletion.plane
#print axioms Deletion.phaseNorm
#print axioms Deletion.splitPrimes
#print axioms Deletion.residualCoin
#print axioms Deletion.publicTable
#print axioms Deletion.menu
#print axioms Deletion.sameCut
