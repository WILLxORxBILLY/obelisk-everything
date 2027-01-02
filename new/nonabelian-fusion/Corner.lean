import Polar
import Mathlib.Data.ZMod.Basic
/- Rigidity on a downward closed charge family. Edge ratios in G are
measured from deletion to insertion. Only one comparison per nontree
edge is required. -/
noncomputable section
set_option autoImplicit false
namespace Corner
variable {I G : Type} [DecidableEq I] [CommGroup G]
open Finset

theorem diagonal {K : Type} [Field K] {a b x y v w : K}
    (nz : y ≠ 0) (ne : a+b ≠ 0)
    (e : (a*b*x+y)*v = y*(a+b)) (f : (a*b*x+y)*w = y*(a+b)) :
    v = w := by
  have k : a*b*x+y ≠ 0 := by
    intro h
    rw [h,zero_mul] at e
    exact mul_ne_zero nz ne e.symm
  exact mul_left_cancel₀ k (e.trans f.symm)

theorem reciprocal {K : Type} [Field K] {s t u v : K}
    (p : s*t = u*v) (nz : u*v ≠ 0) : s/u * (t/v) = 1 := by
  rw [div_mul_div_comm,p,div_self nz]

variable (R : Finset I → I → G)

def gauge (S : Finset I) : G :=
  if h : S.Nonempty then R S h.choose * gauge (S.erase h.choose) else 1
termination_by S.card
decreasing_by exact card_erase_lt_of_mem h.choose_spec

variable (ok : Finset I → Prop)
def coherent : Prop :=
  ∀ S, ok S → ∀ h : S.Nonempty, ∀ i ∈ S, h.choose ≠ i →
  R S h.choose * R (S.erase h.choose) i = R S i * R (S.erase i) h.choose

theorem recover (down : ∀ S i, ok S → ok (S.erase i))
    (c : coherent R ok) (S : Finset I) (q : ok S) (i : I) (hi : i ∈ S) :
    gauge R S = R S i * gauge R (S.erase i) := by
  induction S using Finset.strongInductionOn generalizing i with
  | _ S ih =>
    have n : S.Nonempty := ⟨i,hi⟩
    let j := n.choose
    have hj : j ∈ S := n.choose_spec
    have a : gauge R S = R S j * gauge R (S.erase j) := by
      conv => lhs; rw [gauge,dite_eq_left n]
    by_cases h : j = i
    · rw [← h]; exact a
    have b : R S j * R (S.erase j) i = R S i * R (S.erase i) j := c S q n i hi h
    have e := mem_erase.mpr ⟨Ne.symm h,hi⟩
    have f := mem_erase.mpr ⟨h,hj⟩
    rw [a,ih _ (erase_ssubset hj) (down _ _ q) i e,
      ih _ (erase_ssubset hi) (down _ _ q) j f,← mul_assoc,b,mul_assoc,
      erase_right_comm]

theorem criterion (down : ∀ S i, ok S → ok (S.erase i)) :
    coherent R ok ↔ ∃ u : Finset I → G, ∀ S, ok S → ∀ i ∈ S, u S = R S i * u (S.erase i) := by
  refine ⟨fun c => ⟨gauge R,recover R ok down c⟩,?_⟩
  rintro ⟨u,h⟩ S k n i hi ne
  have a := h S k n.choose n.choose_spec
  have b := h S k i hi
  rw [h _ (down S _ k) i (mem_erase.mpr ⟨ne.symm,hi⟩),← mul_assoc] at a
  rw [h _ (down S _ k) n.choose (mem_erase.mpr ⟨ne,n.choose_spec⟩),
    ← mul_assoc,erase_right_comm] at b
  exact mul_right_cancel (a.symm.trans b)

#print axioms diagonal
#print axioms reciprocal
#print axioms recover
#print axioms criterion

/-- Label the occupied eigenspaces of a unitary comparison along a
single orbit. Omit an empty slot, so both orientations have honest
integer steps. The assumptions are on multiplicities, not a grading. -/
theorem unwrap (n : ℕ) [NeZero n] [Fact (1 < n)] (s : Finset (ZMod n)) (h : s.card < n) :
    ∃ f : ZMod n → ℕ, Function.Injective f ∧
      (∀ i ∈ s, 1 ≤ f i ∧ f i < n) ∧
      (∀ i ∈ s, i+1 ∈ s → f (i+1) = f i + 1) ∧
      (∀ i ∈ s, i-1 ∈ s → f i = f (i-1)+1) := by
  obtain ⟨g,_,ng⟩ := exists_mem_notMem_of_card_lt_card
    (show s.card < (univ : Finset (ZMod n)).card by simpa [ZMod.card] using h)
  let f (i : ZMod n) := (i-g).val
  have pos (i) (hi : i ∈ s) : 1 ≤ f i ∧ f i < n := by
    have a : i ≠ g := by rintro rfl; contradiction
    have b : f i ≠ 0 := by simpa [f,sub_eq_zero] using a
    exact ⟨Nat.pos_of_ne_zero b,ZMod.val_lt _⟩
  have step (i : ZMod n) (hi : i ∈ s) (hj : i+1 ∈ s) : f (i+1) = f i + 1 := by
    have k := (pos i hi).2
    have b := (pos (i+1) hj).1
    have a : f (i+1) = (f i+1)%n := by
      unfold f
      rw [add_sub_right_comm,ZMod.val_add,ZMod.val_one]
    rw [a]
    by_cases eq : f i+1 = n
    · rw [eq,Nat.mod_self] at a; omega
    exact Nat.mod_eq_of_lt (by omega)
  refine ⟨f,?_,pos,step,?_⟩
  · intro i j e
    exact sub_left_inj.mp (ZMod.val_injective n e)
  · intro i hi hj
    simpa using step (i-1) hj (by simpa using hi)

theorem signedStep (l k : ℕ) (h : l = k+1 ∨ k = l+1) :
    (-1:ℂ)^l = -((-1:ℂ)^k) := by
  rcases h with rfl|rfl <;> simp [pow_succ]

#print axioms unwrap
#print axioms signedStep
end Corner
