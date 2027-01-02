import Bracket
import Mixed
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
open scoped Classical
variable {d : ℕ}

theorem outerPivots (eps : ℕ → Bool) (m : Multi d) (h : m ≠ 0) :
    ∃ i j : Site d, i < j ∧ (∀ k, m k ≠ 0 → i.val ≤ k.val ∧ k.val < j.val) ∧
      D eps 0 i m ≠ 0 ∧ D eps 0 j m ≠ 0 := by
  let s := univ.filter fun k => 0 < m k
  have nh : s.Nonempty := by
    by_contra bad
    apply h
    funext k
    by_contra b
    exact bad ⟨k,mem_filter.mpr ⟨mem_univ _,Nat.pos_of_ne_zero b⟩⟩
  let a := s.min' nh
  let b := s.max' nh
  have ha : a ∈ s := min'_mem s nh
  have hb : b ∈ s := max'_mem s nh
  have ab : a ≤ b := min'_le s _ hb
  have pa : 0 < m a := (mem_filter.mp ha).2
  have pb : 0 < m b := (mem_filter.mp hb).2
  have x : cut 0 m a = 0 := by
    unfold cut
    split
    · rfl
    split
    next u =>
      by_contra e
      have lt : a ≤ (⟨a.val-1,by omega⟩ : Fin d) :=
        min'_le s _ (mem_filter.mpr ⟨mem_univ _,Nat.pos_of_ne_zero e⟩)
      change a.val ≤ a.val - 1 at lt
      omega
    · rfl
  have y : cut 0 m (b.val+1+1) = 0 := by
    unfold cut
    split
    · rfl
    split
    next u =>
      by_contra e
      have lt : (⟨b.val+1+1-1,by omega⟩ : Fin d) ≤ b :=
        le_max' s _ (mem_filter.mpr ⟨mem_univ _,Nat.pos_of_ne_zero e⟩)
      change b.val + 1 + 1 - 1 ≤ b.val at lt
      omega
    · rfl
  have atCut (k : Fin d) : cut 0 m (k.val+1) = m k := by
    simp [cut,show k.val+1 ≤ d by omega]
  refine ⟨a.castSucc,b.succ,by change a.val < b.val+1; omega,?_,?_,?_⟩
  · intro k hk
    have v : k ∈ s := mem_filter.mpr ⟨mem_univ _,Nat.pos_of_ne_zero hk⟩
    have x : a ≤ k := min'_le s k v
    have y : k ≤ b := le_max' s k v
    change a.val ≤ k.val ∧ k.val < b.val+1
    omega
  · simp only [D,Fin.val_castSucc,x,atCut,Nat.cast_zero,sub_zero]
    apply div_ne_zero _ (by norm_num)
    apply Int.cast_ne_zero.mpr
    have := Pivot.first (eps a) (eps (a.val+1)) (m a) (by omega)
    omega
  · simp only [D,Fin.val_succ,y,atCut,Nat.cast_zero,zero_sub]
    apply div_ne_zero _ (by norm_num)
    exact Int.cast_ne_zero.mpr (backward _ _ (by omega)).ne'

theorem twoPivots (eps : ℕ → Bool) (m : Multi d) (h : m ≠ 0) :
    ∃ i j : Site d, i < j ∧ D eps 0 i m ≠ 0 ∧ D eps 0 j m ≠ 0 := by
  obtain ⟨i,j,a,_,b,c⟩ := outerPivots eps m h
  exact ⟨i,j,a,b,c⟩

theorem oneOmission (eps : ℕ → Bool) (j : Site d) (f : Series d) (seed : f 0 = 0)
    (h : ∀ i, i ≠ j → ∀ m, Closure.Lower wt m f 0 → L eps 0 i f m = 0) : f = 0 := by
  funext m
  induction m using WellFounded.induction (measure wt).wf with
  | h m ih =>
    by_cases z : m = 0
    · subst m; exact seed
    obtain ⟨a,b,ab,s,t⟩ := twoPivots eps m z
    obtain ⟨i,ne,p⟩ : ∃ i, i ≠ j ∧ D eps 0 i m ≠ 0 := by
      by_cases e : a = j
      · exact ⟨b,e ▸ ab.ne',t⟩
      exact ⟨a,e,s⟩
    have q := tri eps 0 i m f 0 ih
    rw [h i ne m ih,vanish,sub_zero] at q
    exact sub_eq_zero.mp ((mul_eq_zero.mp q.symm).resolve_left p)

theorem ratioSeed {i j : Site d} (ne : i ≠ j) (f : Series d) :
    (ratio i j • f) 0 = if j < i then f 0 else 0 := by
  simp [seriesRatio ne,wt,shift,hits]
theorem thirdSeed {i j : Site d} (ne : i ≠ j) (eps : ℕ → Bool) (f : Series d) :
    Weyl.third (ratio i j) (E eps 0 i) (E eps 0 j) f 0 +
    Weyl.pole (ratio i j) (E eps 0 j) f 0 =
    if j < i then (reg eps 0 (0 : Multi d) j - reg eps 0 (0 : Multi d) (j.val+1)) *
      (-(5/2) * weight eps 0 i 0 * f 0) else 0 := by
  simp only [Weyl.third,Weyl.pole,Pi.add_apply,Pi.sub_apply,Pi.smul_apply]
  simp only [nsmul_eq_mul,Nat.cast_ofNat,ratioSeed ne,eAt,← regEq]
  split <;> ring

theorem Hseed (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (i : Site d) (f : Series d) (eq : (action eps 0).scaledD i f = 0) :
    (action eps 0).scaledH i f 0 = 0 := by
  have g : (action eps 0).scaledH i f 0 + (action eps 0).scaledD i f 0 =
      (reg eps 0 (0 : Multi d) 0 - reg eps 0 (0 : Multi d) i) * (-(5/2)*weight eps 0 i 0*f 0) := by
    unfold Weyl.Euler.scaledH Weyl.Euler.scaledD
    rw [Pi.sub_apply,Pi.add_apply,← add_assoc,sub_add_cancel,Finset.sum_apply,Finset.sum_apply,
      ← sum_add_distrib,← tel i,Finset.sum_mul,← sum_erase_add _ _ (mem_univ i)]
    simp only [lt_self_iff_false,ite_false,zero_mul,add_zero]
    apply sum_congr rfl
    intro j h
    rw [ite_mul,zero_mul]
    exact thirdSeed (mem_erase.mp h).1.symm eps f
  rw [eq,Pi.zero_apply,add_zero] at g
  rw [g]
  have a := legal i (by omega)
  have z (n : ℕ) : cut 0 (0 : Multi d) n = 0 := by simp [cut]
  simp only [reg,weight,z,bit,Pivot.inc,start]
  split_ifs <;> first | (push_cast; ring1) | grind

theorem ratioLower {i j : Site d} (ne : i ≠ j) (f : Series d) (m : Multi d)
    (h : Closure.Lower wt m f 0) :
    (ratio i j • ratio i j • f) m - (ratio i j • f) m = 0 := by
  rw [← Pi.sub_apply,← neg_sub,mulRatio ne,neg_neg,seriesMom ne]
  apply sum_eq_zero
  intro p _
  unfold shift
  split
  next a => rw [h _ (smaller i j p m a),Pi.zero_apply,mul_zero]
  · exact mul_zero _

theorem allThird (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (f : Series d) (eq : ∀ i, (action eps 0).scaledD i f = 0) (j : Site d) :
    (action eps 0).scaledH j f = 0 := by
  apply oneOmission eps j _ (Hseed eps start legal j f (eq j))
  intro i ne m h
  have c := (action eps 0).mixed i j ne f
  have zero : (action eps 0).scaledH j 0 = 0 := by
    simp [Weyl.Euler.scaledH,Weyl.Euler.auxH,Weyl.third,Weyl.free]
  rw [eq,eq,zero,sub_zero] at c
  simp only [Weyl.mixRhs,map_zero,smul_zero,sub_zero,add_zero] at c
  have b := congrFun c m
  rw [legalAction eps start legal,Pi.smul_apply,Pi.sub_apply] at b
  have z := ratioLower ne _ m h
  change (((action eps 0).r i j • (action eps 0).r i j •
    (action eps 0).scaledH j f) m - ((action eps 0).r i j •
    (action eps 0).scaledH j f) m) = 0 at z
  rw [z,smul_zero] at b
  simpa using b

#print axioms outerPivots
#print axioms twoPivots
#print axioms oneOmission
#print axioms Hseed
#print axioms allThird
end Radial
