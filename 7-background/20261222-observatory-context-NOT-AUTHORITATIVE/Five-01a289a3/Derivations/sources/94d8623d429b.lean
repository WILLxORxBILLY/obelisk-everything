import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Obelisk
import Obelisk.Readings.Continuations

namespace Factor
open Finset

/-- Sidon form stated at every nonzero translate a XOR b.
    The sum is the nonconstant Fourier coefficient of a squared sign,
    scaled by the square of the number of inputs. -/
theorem single_frequency {n : Nat} (S : Finset (BitVec n)) (c : BitVec n → Int)
    (outside : ∀ x, x ∉ S → c x = 0)
    (uniquePair : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ∀ x ∈ S,
      x ^^^ (a ^^^ b) ∈ S → x = a ∨ x = b)
    (square : ∀ d : BitVec n, d ≠ 0 → ∑ x ∈ S, c x * c (x ^^^ d) = 0)
    (a b : BitVec n) (ha : c a ≠ 0) (hb : c b ≠ 0) : a = b := by
  by_contra ne
  have ma : a ∈ S := Classical.byContradiction (fun h => ha (outside _ h))
  have mb : b ∈ S := Classical.byContradiction (fun h => hb (outside _ h))
  have ab : a ^^^ (a ^^^ b) = b := by simp [← BitVec.xor_assoc]
  have ba : b ^^^ (a ^^^ b) = a := by rw [BitVec.xor_comm a b]; simp [← BitVec.xor_assoc]
  have nz : a ^^^ b ≠ 0 := by
    intro h
    rw [h] at ab
    apply ne
    simpa using ab
  have sub : ({a,b} : Finset (BitVec n)) ⊆ S := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact ma
    · exact mb
  have eq := Finset.sum_subset (f := fun x => c x * c (x ^^^ (a ^^^ b))) sub (by
    intro x mx hx
    have off : x ^^^ (a ^^^ b) ∉ S := by
      intro h
      apply hx
      simpa using uniquePair a ma b mb ne x mx h
    rw [outside _ off, Int.mul_zero])
  rw [square _ nz, Finset.sum_pair ne, ab, ba, mul_comm (c b)] at eq
  have z : c a * c b = 0 := by omega
  exact (Int.mul_eq_zero.mp z).elim ha hb

/-- Reverse convolution. The sum may have cancellations. Its nonzero value
    still forces one admissible partner in the current support bound. -/
theorem partner {n : Nat} (q : Int) (hq : q ≠ 0)
    (f g fg : BitVec n → Int) (D : Finset (BitVec n))
    (conv : ∀ x, q * f x = ∑ y ∈ D, g y * fg (x ^^^ y))
    (x : BitVec n) (hx : f x ≠ 0) :
    ∃ y ∈ D, g y ≠ 0 ∧ fg (x ^^^ y) ≠ 0 := by
  by_contra h
  have bad : q * f x = 0 := by
    rw [conv]
    apply Finset.sum_eq_zero
    intro y hy
    by_cases z : g y = 0
    · rw [z, Int.zero_mul]
    · have w : fg (x ^^^ y) = 0 := Classical.byContradiction
        (fun t => h ⟨y,hy,z,t⟩)
      rw [w, Int.mul_zero]
  exact (Int.mul_eq_zero.mp bad).elim hq hx

def trim {n : Nat} {I : Type} (allowed : I → I → BitVec n → Prop)
    (base : I → BitVec n → Prop) : Nat → I → BitVec n → Prop
  | 0 => base
  | k+1 => fun i x => trim allowed base k i x ∧
      ∀ j, j ≠ i → ∃ y, trim allowed base k j y ∧ allowed i j (x ^^^ y)

theorem persistent {n : Nat} {I : Type} (q : Int) (hq : q ≠ 0)
    (D : Finset (BitVec n)) (f : I → BitVec n → Int)
    (p : I → I → BitVec n → Int) (allowed : I → I → BitVec n → Prop)
    (base : I → BitVec n → Prop)
    (init : ∀ i x, f i x ≠ 0 → base i x)
    (admit : ∀ i j x, i ≠ j → p i j x ≠ 0 → allowed i j x)
    (conv : ∀ i j, i ≠ j → ∀ x, q * f i x = ∑ y ∈ D, f j y * p i j (x ^^^ y)) :
    ∀ k i x, f i x ≠ 0 → trim allowed base k i x := by
  intro k
  induction k with
  | zero => exact init
  | succ k ih =>
    intro i x hx
    refine ⟨ih i x hx, ?_⟩
    intro j h
    obtain ⟨y,_,hy,hz⟩ := partner q hq _ _ _ D (conv i j (Ne.symm h)) x hx
    exact ⟨y,ih j y hy,admit i j _ (Ne.symm h) hz⟩

theorem recovery_failure {X Y : Type} (v : X → Y)
    (x y : X) (hx : x ≠ y) (he : v x = v y) :
    ¬ ∃ d : {z // ∃ w, v w = z} → X, ∀ w, d ⟨v w,w,rfl⟩ = w := by
  intro h
  exact hx ((Obelisk.recovery_iff_constant_on_fibres v id).mp h x y he)

open ObeliskSearch
theorem reusable {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms single_frequency
#print axioms partner
#print axioms persistent
#print axioms recovery_failure
#print axioms reusable
end Factor

namespace Factor
/-- A general four-step certificate on the three vertices of a path constraint.
    Every supported entry needs partners along both incident pair tests. -/
theorem path_obstruction {X : Type} (a b c : X → Prop)
    (A B C : X → Prop) (R S T : X → X → Prop)
    (ha : ∀ x, a x → A x) (hb : ∀ y, b y → B y) (hc : ∀ z, c z → C z)
    (ab : ∀ x, a x → ∃ y, b y ∧ R x y)
    (ba : ∀ y, b y → ∃ x, a x ∧ R x y)
    (bc : ∀ y, b y → ∃ z, c z ∧ S y z)
    (ac : ∀ x, a x → ∃ z, c z ∧ T x z)
    (cb : ∀ z, c z → ∃ y, b y ∧ S y z)
    (empty : ∀ x y, A x → B y → R x y →
      (∃ z, C z ∧ S y z) →
      (∃ z, C z ∧ T x z ∧ ∃ t, B t ∧ S t z ∧ ∃ w, A w ∧ R w t) → False) :
    ¬ ∃ x, a x := by
  rintro ⟨x,hx⟩
  obtain ⟨y,hy,r⟩ := ab x hx
  obtain ⟨z,hz,s⟩ := bc y hy
  obtain ⟨v,hv,t⟩ := ac x hx
  obtain ⟨u,hu,s'⟩ := cb v hv
  obtain ⟨w,hw,r'⟩ := ba u hu
  exact empty x y (ha x hx) (hb y hy) r ⟨z,hc z hz,s⟩
    ⟨v,hc v hv,t,u,hb u hu,s',w,ha w hw,r'⟩

def mass (m : Nat) : Nat :=
  m%2 + m/2%2 + m/4%2 + m/8%2 + m/16%2 + m/32%2

def forbidden (m : Nat) : Bool :=
  [7,13,25,26,28,35,37,42,50].any fun t => m &&& t == t

theorem nine_cover : ∀ m : Fin 64, mass m.val ≥ 4 → forbidden m.val = true := by
  decide +kernel

theorem repair (feasible : Fin 64 → Prop)
    (avoid : ∀ m, feasible m → forbidden m.val = false) (w : feasible 52) :
    (∀ m, feasible m → 3 ≤ 6 - mass m.val) ∧
    (∃ m, feasible m ∧ 6 - mass m.val = 3) := by
  constructor
  · intro m hm
    have h : ¬ mass m.val ≥ 4 := by
      intro he
      have h' := nine_cover m he
      rw [avoid m hm] at h'
      contradiction
    omega
  · exact ⟨52,w,by decide⟩
#print axioms path_obstruction
#print axioms nine_cover
#print axioms repair
end Factor

namespace Factor
/-- A repeated unique difference forces the whole product support to one point.
    Inputs are integer Fourier sums. D contains the partner frequencies. -/
theorem product_rigidity {n : Nat} (q : Int) (hq : q ≠ 0)
    (p f g : BitVec n → Int) (D : Finset (BitVec n))
    (conv : ∀ t, q * p t = ∑ x ∈ D, f x * g (t ^^^ x))
    (A B K : BitVec n → Prop) (a : BitVec n)
    (left : ∀ x, f x ≠ 0 → A x) (right : ∀ y, g y ≠ 0 → B y)
    (allowed : ∀ t, p t ≠ 0 → K t)
    (matching : ∀ x y, A x → B y → K (x ^^^ y) → x ^^^ y = a)
    (t : BitVec n) (ht : p t ≠ 0) : t = a := by
  obtain ⟨x,_,hx,hy⟩ := partner q hq p f g D conv t ht
  have e : x ^^^ (t ^^^ x) = t := by
    rw [BitVec.xor_comm t x]
    simp [← BitVec.xor_assoc]
  have k : K (x ^^^ (t ^^^ x)) := by rw [e]; exact allowed t ht
  exact e.symm.trans (matching _ _ (left _ hx) (right _ hy) k)

theorem binary_ceiling : ∀ m : Fin 64, 2 < mass m.val → 4 ≤ mass m.val ∨
    [7,11,13,14,19,21,22,25,26,28,35,37,38,41,42,44,49,50,52,56].any
      (fun t => m.val &&& t == t) = true := by
  decide +kernel
#print axioms product_rigidity
#print axioms binary_ceiling
end Factor

namespace Factor
def triple (m : Nat) : Bool :=
  [7,11,13,14,19,21,22,25,26,28,35,37,38,41,42,44,49,50,52,56].any
    (fun t => m &&& t == t)

theorem triple_cover : ∀ m : Fin 64, mass m.val ≥ 3 → triple m.val = true := by
  decide +kernel

theorem full_repair (feasible : Fin 64 → Prop)
    (avoid : ∀ m, feasible m → triple m.val = false) (w : feasible 3) :
    (∀ m, feasible m → 4 ≤ 6 - mass m.val) ∧
    (∃ m, feasible m ∧ 6 - mass m.val = 4) := by
  constructor
  · intro m hm
    have h : ¬ mass m.val ≥ 3 := by
      intro he
      have h' := triple_cover m he
      rw [avoid m hm] at h'
      contradiction
    omega
  · exact ⟨3,w,by decide⟩
#print axioms triple_cover
#print axioms full_repair
end Factor
