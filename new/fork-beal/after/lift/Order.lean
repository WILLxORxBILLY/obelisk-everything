import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Max

namespace TaggedEvent
open Finset
set_option autoImplicit false
abbrev K := ZMod 2
variable {I : Type} [Fintype I] [DecidableEq I]
variable (A : Finset (I → K)) (f : (I → K) → K)

-- A payload disagreement on known occupied tags.
def mixed (s : Finset I) := ∑ x ∈ A, f x * ∏ i ∈ s, x i
def part (s : Finset I) (b : I → K) :=
  ∑ x ∈ A, f x * ∏ i ∈ s, (x i + (1+b i))

theorem test (x b : K) : x + (1+b) = if x = b then 1 else 0 := by decide +revert

omit [Fintype I] in
theorem expand (s : Finset I) (b : I → K) :
    part A f s b = ∑ t ∈ s.powerset, mixed A f t * ∏ i ∈ s \ t, (1+b i) := by
  simp only [part, mixed, prod_add _ _ s, sum_mul, mul_sum, mul_assoc]
  rw [sum_comm]

omit [DecidableEq I] in
theorem point (b : I → K) (h : b ∈ A) : part A f univ b = f b := by
  unfold part
  rw [sum_eq_single_of_mem b h]
  · simp [test]
  intro x _ ne
  obtain ⟨i,hi⟩ := Function.ne_iff.mp ne
  rw [prod_eq_zero (mem_univ i) (by rw [test,ite_eq_right hi]), mul_zero]

-- Independent weighted adaptation of ../../Cube.lean and ../packets/Site.lean.
-- The support is one common set of tags, rather than a sum of two set sizes.
theorem onKnownTags (r : ℕ) (small : A.card < 2^(r+1))
    (silent : ∀ s : Finset I, s.card ≤ r → mixed A f s = 0) :
    ∀ b ∈ A, f b = 0 := by
  classical
  intro b hb
  by_contra bad
  let U := univ.powerset.filter (fun s : Finset I => mixed A f s ≠ 0)
  have active : U.Nonempty := by
    by_contra empty
    apply bad
    rw [← point A f b hb, expand]
    apply sum_eq_zero
    intro t h
    have eq : mixed A f t = 0 := by
      by_contra ne
      exact empty ⟨t, mem_filter.mpr ⟨h,ne⟩⟩
    rw [eq,zero_mul]
  obtain ⟨s,hs,minim⟩ := exists_min_image U Finset.card active
  have diff := (mem_filter.mp hs).2
  have lo : r+1 ≤ s.card := Nat.lt_of_not_ge (fun h => diff (silent s h))
  have allWords (w : I → K) : part A f s w ≠ 0 := by
    rw [expand,← sum_erase_add _ _ (mem_powerset_self s)]
    have e : (∑ t ∈ s.powerset.erase s, mixed A f t * ∏ i ∈ s \ t, (1+w i)) = 0 := by
      apply sum_eq_zero
      intro t ht
      have eq : mixed A f t = 0 := by
        by_contra ne
        have sub := mem_powerset.mp (mem_erase.mp ht).2
        have lt := card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨sub,(mem_erase.mp ht).1⟩)
        exact lt.not_ge (minim t (mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _),ne⟩))
      rw [eq,zero_mul]
    simpa [e] using diff
  have cover : Function.Surjective (fun x : ↥A => fun i : s => x.val i) := by
    intro y
    let a : I → K := fun i => if hi : i ∈ s then y ⟨i,hi⟩ else 0
    by_contra! miss
    apply allWords a
    apply sum_eq_zero
    intro x hx
    obtain ⟨i,ne⟩ := Function.ne_iff.mp (miss ⟨x,hx⟩)
    have ht : x i ≠ a i := by simpa [a] using ne
    rw [prod_eq_zero i.property (by rw [test, ite_eq_right ht]),mul_zero]
  have card := Fintype.card_le_of_surjective _ cover
  rw [Fintype.card_fun,Fintype.card_coe,Fintype.card_coe,ZMod.card] at card
  exact small.not_ge ((Nat.pow_le_pow_right (n:=2) (by decide) lo).trans card)

theorem payload (g : (I → K) → K) (r : ℕ) (small : A.card < 2^(r+1))
    (equal : ∀ s : Finset I, s.card ≤ r → mixed A f s = mixed A g s) :
    ∀ b ∈ A, f b = g b := by
  have silent (s : Finset I) (h : s.card ≤ r) : mixed A (f-g) s = 0 := by
    unfold mixed
    simp only [Pi.sub_apply,sub_mul,sum_sub_distrib]
    exact sub_eq_zero.mpr (equal s h)
  intro b hb
  exact sub_eq_zero.mp (onKnownTags A (f-g) r small silent b hb)

#print axioms payload
#print axioms onKnownTags
end TaggedEvent

namespace OrderedRegister
set_option autoImplicit false

-- Fixed-letter update p. All snapshots in a delay layer differ from normal words.
variable {M L T : Type} {p : M → M} {out : L → M} {top : T → L} {e : ℕ}

theorem noCollision (step : Function.Injective p) (clean : Function.Injective out)
    (last : Function.Injective top)
    (apart : ∀ i : ℕ, 0 < i → i ≤ e → ∀ x y, p^[i] (out (top x)) ≠ out y)
    (x y : T) (i j : ℕ) (hi : i ≤ e) (hj : j ≤ e)
    (eq : p^[i] (out (top x)) = p^[j] (out (top y))) : i = j ∧ x = y := by
  rcases lt_trichotomy i j with h|h|h
  · have bad := apart (j-i) (by omega) (by omega) y (top x)
    apply False.elim
    apply bad
    apply step.iterate i
    rw [← Function.iterate_add_apply, Nat.add_sub_of_le h.le, eq]
  · subst j
    exact ⟨rfl,last (clean (step.iterate i eq))⟩
  · have bad := apart (i-j) (by omega) (by omega) x (top y)
    apply False.elim
    apply bad
    apply step.iterate j
    rw [← Function.iterate_add_apply, Nat.add_sub_of_le h.le, eq]

theorem memory [Fintype M] [Fintype L] [Fintype T]
    (step : Function.Injective p) (clean : Function.Injective out)
    (last : Function.Injective top)
    (apart : ∀ i : ℕ, 0 < i → i ≤ e → ∀ x y, p^[i] (out (top x)) ≠ out y) :
    Fintype.card L + e * Fintype.card T ≤ Fintype.card M := by
  let send : L ⊕ (Fin e × T) → M :=
    Sum.elim out (fun z => p^[z.1.val+1] (out (top z.2)))
  have inj : Function.Injective send := by
    intro a b eq
    rcases a with x|⟨i,x⟩ <;> rcases b with y|⟨j,y⟩
    · exact congrArg Sum.inl (clean eq)
    · exact False.elim (apart (j.val+1) (by omega) j.isLt y x eq.symm)
    · exact False.elim (apart (i.val+1) (by omega) i.isLt x y eq)
    · obtain ⟨h,k⟩ := noCollision step clean last apart x y _ _ i.isLt j.isLt eq
      have : i = j := Fin.ext (Nat.succ.inj h)
      rw [this,k]
  simpa only [Fintype.card_sum,Fintype.card_prod,Fintype.card_fin] using
    Fintype.card_le_of_injective send inj

-- Terminal transposition at age zero. 'room' means fewer than t OTHER active cells.
def exchange [DecidableEq T] (room : Bool) (x : T) (v : Option T) : Option T :=
  if room then if v = none then some x else if v = some x then none else v else v

theorem reversible [DecidableEq T] (room : Bool) (x : T) :
    Function.Involutive (exchange room x) := by
  intro v
  cases room <;> cases v with
  | none => simp [exchange]
  | some a => by_cases h : a=x <;> simp [exchange,h]

-- The modular update on live words before adding the optional delay layers.
theorem rankInverse (B L : ℕ) (x : ZMod (B*L+1)) :
    Function.LeftInverse (fun y => -(L : ZMod (B*L+1)) * (y - 1 - x))
      (fun r => (B : ZMod (B*L+1))*r + 1 + x) := by
  have h : (B : ZMod (B*L+1))*L+1 = 0 := by
    simpa only [Nat.cast_add,Nat.cast_mul,Nat.cast_one] using ZMod.natCast_self (B*L+1)
  intro r
  calc
    _ = r - ((B : ZMod (B*L+1))*L+1)*r := by ring
    _ = r := by rw [h,zero_mul,sub_zero]

#print axioms rankInverse
#print axioms memory
#print axioms reversible
end OrderedRegister

namespace TransportPrice
set_option autoImplicit false

-- Two possible observations differ only at slot k, and may differ at the extra check.
-- Reading the first with a changed check is also reading the second with a changed slot.
theorem oneCheckFails {I W : Type} (k : I) (a b : I → W)
    (common : ∀ i, i ≠ k → a i = b i) (change : a k ≠ b k)
    (check : (I → W) → W) :
    ¬ ∃ dec : (I → W) → W → (I → W),
       (∀ c, dec a c = a) ∧
       (∀ y, (∀ i, i ≠ k → y i = b i) → dec y (check b) = b) := by
  rintro ⟨dec,readCheck,readSlot⟩
  have eq : a = b := (readCheck (check b)).symm.trans (readSlot a common)
  exact change (congrFun eq k)

-- Invertibility of differences of position maps also gives the two-erasure solve.
theorem twoMissing {V : Type} [AddCommGroup V] (A B : V →+ V)
    (faith : Function.Injective (fun v => A v - B v))
    (x y x' y' : V) (p : x+y=x'+y') (q : A x+B y=A x'+B y') :
    x=x' ∧ y=y' := by
  have diff : A x - B x = A x' - B x' := by
    have r := congrArg B p
    rw [map_add,map_add] at r
    rw [sub_eq_sub_iff_add_eq_add]
    apply add_right_cancel (b := B y)
    calc
      A x + B x' + B y = A x + B y + B x' := add_right_comm _ _ _
      _ = A x' + (B x' + B y') := by rw [q,add_assoc,add_comm (B y')]
      _ = A x' + B x + B y := by rw [← r,add_assoc]
  have h := faith diff
  exact ⟨h,add_left_cancel (h ▸ p : x'+y=x'+y')⟩

#print axioms oneCheckFails
#print axioms twoMissing
end TransportPrice
