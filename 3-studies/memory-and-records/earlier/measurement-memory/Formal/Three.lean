import FirstReading
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.ZMod.Defs

/-! Equal readings along ordered arithmetic progressions on a 33-read cycle.
The report at each time is the full tuple of four bin indices. -/
set_option autoImplicit false
namespace ExchangeMemory.Persistent.Three
open Precision FirstReading
abbrev Tick := Fin 33

/-- All additions here take place modulo 33. The term at d=0 is zero. -/
def T {R : Type} [DecidableEq R] (w : Tick → R) : ℕ :=
  ∑ d : Tick, ∑ i : Tick,
    if d ≠ 0 ∧ w i = w (i+d) ∧ w i = w (i+d+d) then 1 else 0

section
open scoped Fin.CommRing
/-- A unit stride and arbitrary phase preserve the count. The reports
    may even be renamed, provided they preserve and reflect equality. -/
theorem affine {R S : Type} [DecidableEq R] [DecidableEq S]
    (w : Tick → R) (v : Tick → S) (a : Tickˣ) (b : Tick)
    (h : ∀ i j, v i = v j ↔ w (↑a*i+b) = w (↑a*j+b)) : T v = T w := by
  unfold T
  refine Fintype.sum_equiv a.mulLeft _ _ ?_
  intro d
  refine Fintype.sum_equiv (a.mulLeft.trans (Equiv.addRight b)) _ _ ?_
  intro i
  have nz : d ≠ 0 ↔ (↑a : Tick) * d ≠ 0 := by
    have hh : (↑a : Tick)*d = ↑a*0 ↔ d = 0 := a.mulLeft.apply_eq_iff_eq (x := d) (y := 0)
    rw [mul_zero] at hh
    exact not_congr hh.symm
  apply if_congr _ rfl rfl
  change _ ↔ ↑a*d ≠ 0 ∧ w (↑a*i+b) = w (↑a*i+b+↑a*d) ∧
    w (↑a*i+b) = w (↑a*i+b+↑a*d+↑a*d)
  have step (j : Tick) : ↑a*(j+d)+b = ↑a*j+b+↑a*d := by
    rw [mul_add, add_right_comm]
  rw [nz,h,h,step,step (i+d),step i]

def two : Tickˣ := ⟨2,17,by decide,by decide⟩
theorem double_eq (j : Tick) : clock j = ↑two*j + 0 :=
  (show ∀ k : Tick, clock k = ↑two*k + 0 by decide +kernel) j
end

def triples (x : Start) := T fun i => cycleRead partialWrite i x

theorem both (x : Start) : T (fun i => cycleRead passive i x) = triples x := by
  apply affine _ _ two 0
  intro i j
  rw [permutes,permutes,double_eq,double_eq]

def pairs (x : Start) (g : ℕ) : ℕ :=
  ∑ d : Tick, ∑ i : Tick,
    if d.val.gcd 33 = g ∧ cycleRead partialWrite i x = cycleRead partialWrite (i+d) x
      then 1 else 0

def profile (x : Start) := (pairs x 1, pairs x 3, pairs x 11)

def score (x : Start) : ℕ :=
  match x.val with
  | 0 => 60
  | 1 => 54
  | 2 => 46
  | 3 => 50
  | 4 => 52
  | 5 => 36
  | 6 => 48
  | _ => 108

theorem scores : ∀ x, triples x = score x := by decide +kernel

theorem distinct : Function.Injective triples := by
  intro x y h
  rw [scores, scores] at h
  exact (show ∀ u v, score u = score v → u = v by decide +kernel) _ _ h

/- A transformed word need only preserve equality of answers after
    changing phase and (unit) stride. Neither parameter is given to T. -/
open scoped Fin.CommRing in
def compatible {S : Type} (x : Start) (v : Tick → S) : Prop :=
  ∃ (a : Tickˣ) (b : Tick), ∀ i j, v i = v j ↔
    cycleRead partialWrite (↑a*i+b) x = cycleRead partialWrite (↑a*j+b) x

theorem anonymous {S : Type} [DecidableEq S] {v : Tick → S} {x : Start}
    (h : compatible x v) : T v = score x := by
  obtain ⟨a,b,h⟩ := h
  exact (affine (fun i => cycleRead partialWrite i x) v a b h).trans (scores x)

theorem identify {S : Type} {v : Tick → S} {x y : Start}
    (hx : compatible x v) (hy : compatible y v) : x = y := by
  classical
  apply distinct
  rw [scores,scores,← anonymous hx,← anonymous hy]

def pairTable (x : Start) : ℕ × ℕ × ℕ :=
  match x.val with
  | 0 => (136,56,4)
  | 1 => (126,52,6)
  | 2 => (118,48,8)
  | 3 => (138,58,10)
  | 4 => (138,58,10)
  | 5 => (98,42,2)
  | 6 => (110,44,6)
  | _ => (188,72,8)

theorem pair_table : ∀ x, profile x = pairTable x := by decide +kernel

theorem tie : profile 3 = (138,58,10) ∧ profile 4 = (138,58,10) :=
  ⟨pair_table 3,pair_table 4⟩

def sideBit (x : Start) : Fin 2 := if x = 3 then 1 else 0

theorem split_pair (x y : Start) (e : sideBit x = sideBit y) (f : profile x = profile y) :
    x = y := by
  rw [pair_table,pair_table] at f
  exact (show ∀ u v, sideBit u = sideBit v → pairTable u = pairTable v → u = v
    by decide +kernel) _ _ e f

theorem pair_cost (k : ℕ) : Recovers profile k ↔ 2 ≤ k := by
  constructor
  · rintro ⟨bank,label,good⟩
    let lab (x : Start) := label ⟨x,Finset.mem_univ _⟩
    have ok (x : Start) : bank (lab x) (profile x) = x := good ⟨x,Finset.mem_univ _⟩
    have ne : lab 3 ≠ lab 4 := by
      intro e
      have h := ok 3
      rw [tie.1.trans tie.2.symm,e,ok] at h
      exact (by decide : (4 : Start) ≠ 3) h
    omega
  · intro enough
    apply Feasible.mono _ enough
    let combined (x : Start) := (sideBit x,profile x)
    have inj : Function.Injective combined := by
      intro x y e
      obtain ⟨s,p⟩ := Prod.mk.inj e
      exact split_pair x y s p
    exact ⟨fun bit value => Function.invFun combined (bit,value), fun x => sideBit x.val,
      fun x => Function.leftInverse_invFun inj x.val⟩

/-- The Three-Reading Invariant Theorem. A full anonymous word with
    unknown unit stride and phase identifies the start by the triple
    score. The three pair aggregates require one additional bit. -/
theorem three_reading_invariant :
    (∀ x, triples x = score x) ∧ Function.Injective triples ∧
    (∀ x, T (fun i => cycleRead passive i x) = triples x) ∧
    (∀ (S : Type) (v : Tick → S) (x y : Start), compatible x v → compatible y v → x = y) ∧
    (profile 3 = (138,58,10) ∧ profile 4 = (138,58,10)) ∧
    (triples 3 = 50 ∧ triples 4 = 52) ∧ Recovers triples 1 ∧
    (∀ k, Recovers profile k ↔ 2 ≤ k) :=
  ⟨scores, distinct, both, fun _ _ _ _ => identify, tie, ⟨scores 3,scores 4⟩,
   injective_cost _ distinct, pair_cost⟩

end ExchangeMemory.Persistent.Three
open ExchangeMemory.Persistent
#print axioms Three.affine
#print axioms Three.both
#print axioms Three.scores
#print axioms Three.distinct
#print axioms Three.anonymous
#print axioms Three.identify
#print axioms Three.pair_table
#print axioms Three.tie
#print axioms Three.split_pair
#print axioms Three.pair_cost
#print axioms Three.three_reading_invariant
