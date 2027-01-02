import Closure

/- Euler operators on actual multi-indices. Include a translated origin
of weight h+l to test the order-l residuals of the two null equations. -/
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
abbrev Multi (d : ℕ) := Fin d → ℕ
abbrev Site (d : ℕ) := Fin (d+1)
abbrev Series (d : ℕ) := Multi d → ℚ
variable {d : ℕ}
def wt (m : Multi d) := ∑ i, m i
def cut (l : ℕ) (m : Multi d) (k : ℕ) :=
  if hk : k = 0 then l else if h : k ≤ d then m ⟨k-1,by omega⟩ else 0
def D (eps : ℕ → Bool) (l : ℕ) (k : Site d) (m : Multi d) : ℚ :=
  let x : ℤ := cut l m k
  let y : ℤ := cut l m (k.val+1)
  (Pivot.diag (Pivot.inc (eps k) (eps (k.val+1))) (y-x) x : ℚ) / 2

theorem backward (a b : Bool) {u : ℤ} (h : 0 < u) :
    0 < Pivot.diag (Pivot.inc a b) (-u) u := by
  have hi : Pivot.inc a b ≤ 2 := by cases a <;> cases b <;> decide
  unfold Pivot.diag
  nlinarith

theorem zero {m : Multi d} (h : wt m = 0) : m = 0 := by
  funext i
  exact (sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp h i (mem_univ i)

theorem last (eps : ℕ → Bool) (l : ℕ) (m : Multi d) (g : 0 < l ∨ 0 < wt m) :
    ∃ i : Site d, D eps l i m ≠ 0 := by
  let s := (univ : Finset (Site d)).filter fun i : Site d => 0 < cut l m i
  have n : s.Nonempty := by
    rcases g with h|h
    · exact ⟨0,by simp [s,cut,h]⟩
    by_contra bad
    have e : m = 0 := by
      funext i
      have f : i.succ ∉ s := fun k => bad ⟨_,k⟩
      simpa [s,cut,Nat.succ_le_of_lt i.isLt] using f
    simp [wt,e] at h
  let i := s.max' n
  have a : 0 < cut l m i := (mem_filter.mp (max'_mem s n)).2
  have b : cut l m (i.val+1) = 0 := by
    by_contra h
    have u : i.val+1 ≤ d := by
      by_contra e
      simp [cut,e] at h
    let j : Site d := ⟨i.val+1,by omega⟩
    have v : j ∈ s := mem_filter.mpr ⟨mem_univ _,Nat.pos_of_ne_zero h⟩
    have w : j ≤ i := le_max' s j v
    exact (Nat.not_succ_le_self _) w
  refine ⟨i,?_⟩
  simp only [D,b,Int.natCast_zero,zero_sub]
  have p := backward (eps i) (eps (i.val+1)) (show 0 < (cut l m i : ℤ) by omega)
  exact div_ne_zero (Int.cast_ne_zero.mpr p.ne') (by norm_num)

def interval (k j : Site d) (p : ℕ) (m : Multi d) : Multi d :=
  fun i => if min k.val j.val ≤ i.val ∧ i.val < max k.val j.val then m i - p else m i

def weight (eps : ℕ → Bool) (l : ℕ) (j : Site d) (m : Multi d) : ℚ :=
  (Pivot.inc (eps j) (eps (j.val+1)) : ℚ)/5 + cut l m (j.val+1) - cut l m j

def hits (k j : Site d) (p : ℕ) (m : Multi d) :=
  k ≠ j ∧ p ≠ 0 ∧ ∀ i : Fin d, min k.val j.val ≤ i.val → i.val < max k.val j.val → p ≤ m i
open scoped Classical

theorem smaller (k j : Site d) (p : ℕ) (m : Multi d) (h : hits k j p m) :
    wt (interval k j p m) < wt m := by
  have a : min k.val j.val < max k.val j.val := by have hn : k.val ≠ j.val := fun e => h.1 (Fin.ext e); omega
  let i : Fin d := ⟨min k.val j.val,by omega⟩
  apply Finset.sum_lt_sum
  · intro v _
    simp only [interval]
    split <;> omega
  · refine ⟨i,mem_univ _,?_⟩
    have e := h.2.2 i le_rfl a
    have := h.2.1
    simp only [interval,ite_eq_left (show min k.val j.val ≤ i.val ∧
      i.val < max k.val j.val from ⟨le_rfl,a⟩)]
    omega

def L (eps : ℕ → Bool) (l : ℕ) (k : Site d) (f : Series d) (m : Multi d) : ℚ :=
  D eps l k m * f m - ∑ j : Site d, ∑ p ∈ range (wt m+1),
    if hits k j p m then
      ((if j < k then weight eps l j (interval k j p m) - (p+1:ℚ)/5
        else (1-(p:ℚ))/5 - weight eps l j (interval k j p m)) * f (interval k j p m))
    else 0

theorem tri (eps : ℕ → Bool) (l : ℕ) (k : Site d) (m : Multi d) (x y : Series d)
    (h : Closure.Lower wt m x y) : L eps l k x m - L eps l k y m =
      D eps l k m * (x m-y m) := by
  unfold L
  rw [sub_sub_sub_comm,← mul_sub]
  apply sub_eq_self.mpr
  apply sub_eq_zero.mpr
  refine sum_congr rfl fun j _ => sum_congr rfl fun p _ => ?_
  split
  next a => rw [h _ (smaller k j p m a)]
  · rfl

theorem vanish (eps : ℕ → Bool) (l : ℕ) (k : Site d) (m : Multi d) :
    L eps l k 0 m = 0 := by simp [L]

theorem residual (eps : ℕ → Bool) (l : ℕ) (hl : 0 < l) (f : Series d)
    (eq : ∀ k m, L eps l k f m = 0) : f = 0 := by
  funext m
  induction m using WellFounded.induction (measure wt).wf with
  | h m ih =>
    obtain ⟨i,nz⟩ := last eps l m (.inl hl)
    have p := tri eps l i m f 0 ih
    rw [eq,vanish,sub_zero] at p
    exact sub_eq_zero.mp ((mul_eq_zero.mp p.symm).resolve_left nz)

def Bracket (d : ℕ) (eps : ℕ → Bool) : Prop :=
  ∀ (i j : Site d) (m : Multi d) (x : Series d),
    L eps 0 i (L eps 0 j x) m - L eps 0 j (L eps 0 i x) m =
    ∑ p ∈ range (wt m+1), if hits i j p m then
      -2 * (p:ℚ) * (L eps 0 i x (interval i j p m) - L eps 0 j x (interval i j p m))
      else 0

theorem init (eps : ℕ → Bool) (i : Site d) (m : Multi d) (e : wt m = 0)
    (x : Series d) : L eps 0 i x m = 0 := by
  have k (n : ℕ) : cut 0 m n = 0 := by rw [zero e]; simp [cut]
  simp [L,D,Pivot.diag,k,e,hits]

theorem consistent (eps : ℕ → Bool) (h : Bracket d eps) :
    ∃! f : Series d, f 0 = 1 ∧ ∀ k m, L eps 0 k f m = 0 := by
  let s : Closure.System (Multi d) (Site d) ℚ := {
    w := wt
    D := D eps 0
    L := L eps 0
    triangular := tri eps 0
    init := init eps
    pivot := fun m a => last eps 0 m (.inr a)
    bracket := by
      intro i j m x a b
      apply sub_eq_zero.mp
      rw [h]
      apply Finset.sum_eq_zero
      intro p _
      split
      next g => rw [a _ (smaller i j p m g), b _ (smaller i j p m g),sub_zero,mul_zero]
      · rfl
  }
  obtain ⟨f,⟨a,b⟩,u⟩ := s.forced (vanish eps 0) (fun _ => 1)
  refine ⟨f,⟨a 0 ?_,b⟩,?_⟩
  · change wt _ = _
    simp [wt]
  · rintro y ⟨c,g⟩
    exact u y ⟨fun m h0 => by rw [zero h0,c],g⟩

#print axioms backward
#print axioms last
#print axioms smaller
#print axioms tri
#print axioms residual
#print axioms consistent
end Radial
