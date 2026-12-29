import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.Convex.Slope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! An entropy comparison for two pairs of finite measures.
All logarithms in this file are natural. No differentiability
or endpoint log convention beyond Mathlib's negMulLog is needed. -/
set_option autoImplicit false
noncomputable section
namespace SignDisk
open Real Finset
open Set (Icc Ico Ioc)

def hinge (t x : ℝ) : ℝ := max (x-t) 0

theorem interpolate {f : ℝ → ℝ} (hf : ConcaveOn ℝ (Icc 0 1) f)
    (P : (ℝ → ℝ) → Prop) (lin : ∀ a b : ℝ, P (fun x => a+b*x))
    (bend : ∀ g t k, P g → 0 ≤ k → t ∈ Icc (0:ℝ) 1 →
      P (fun x => g x - k*hinge t x))
    (S : Finset ℝ) (hs : S.Nonempty) (h : ∀ x ∈ S, x ∈ Ioc (0:ℝ) 1) :
    ∃ g, P g ∧ g 0 = f 0 ∧ (∀ x ∈ S, g x = f x) ∧
      ∃ a, a ∈ Ico 0 (S.max' hs) ∧ ∀ t ≥ S.max' hs,
        g t = f (S.max' hs) + (f (S.max' hs)-f a)/(S.max' hs-a)*(t-S.max' hs) := by
  classical
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    let b := S.max' hs
    have hb : b ∈ S := S.max'_mem hs
    have hpos := (h b hb).1
    by_cases ht : (S.erase b).Nonempty
    · let a := (S.erase b).max' ht
      obtain ⟨hne,ha⟩ := mem_erase.mp (show a ∈ S.erase b from max'_mem _ _)
      have hab : a < b := lt_of_le_of_ne (le_max' _ _ ha) hne
      have hai : a ∈ Icc (0:ℝ) 1 := ⟨(h a ha).1.le,(h a ha).2⟩
      obtain ⟨g,pg,g0,ge,c,hc,tail⟩ :=
        ih _ (erase_ssubset hb) ht (fun x hx => h x (mem_of_mem_erase hx))
      let l := (f a-f c)/(a-c)
      let r := (f b-f a)/(b-a)
      have hr : r ≤ l := hf.slope_anti_adjacent (x := c) (y := a) (z := b)
        ⟨hc.1,le_trans hc.2.le hai.2⟩ ⟨hpos.le,(h b hb).2⟩ hc.2 hab
      have eq : r*(b-a) = f b-f a := div_mul_cancel₀ _ (sub_ne_zero.mpr hab.ne')
      have post (t : ℝ) (bt : b ≤ t) :
          g t - (l-r)*hinge a t = f b+r*(t-b) := by
        have aux : g t = f a + l*(t-a) := tail t (hab.le.trans bt)
        rw [aux,hinge,max_eq_left (sub_nonneg.mpr (hab.le.trans bt))]
        linarith
      refine ⟨_, bend g a (l-r) pg (sub_nonneg.mpr hr) hai, ?_, ?_, a, ⟨(h a ha).1.le,hab⟩,post⟩
      · simp [hinge,hai.1,g0]
      · intro x hx
        by_cases e : x = b
        · subst x
          simpa using post b le_rfl
        · have q := mem_erase.mpr ⟨e,hx⟩
          have le : x ≤ a := le_max' _ _ q
          simp [hinge,max_eq_right (sub_nonpos.mpr le),ge x q]
    · let r := (f b-f 0)/(b-0)
      have eq : r*(b-0) = f b - f 0 := div_mul_cancel₀ _ (sub_ne_zero.mpr hpos.ne')
      refine ⟨_, lin (f 0) r, by simp, ?_, 0, ⟨le_rfl,hpos⟩, ?_⟩
      · intro x hx
        have e : x = b := by
          by_contra he
          exact ht ⟨x,mem_erase.mpr ⟨he,hx⟩⟩
        rw [e]
        linarith
      · intro t _
        change f 0+r*t = f b+r*(t-b)
        linarith

variable {I J : Type} [Fintype I] [Fintype J]

def avg (w x : I → ℝ) (f : ℝ → ℝ) : ℝ := ∑ i, w i * f (x i)

theorem hinge_comparison (w x : I → ℝ) (v y : J → ℝ)
    (hx : ∀ i, x i ∈ Icc (0:ℝ) 1) (hy : ∀ j, y j ∈ Icc (0:ℝ) 1)
    (tot : ∑ i, w i = ∑ j, v j) (mom : ∑ i, w i*x i = ∑ j, v j*y j)
    (tests : ∀ t ∈ Icc (0:ℝ) 1, avg v y (hinge t) ≤ avg w x (hinge t))
    (f : ℝ → ℝ) (hf : ConcaveOn ℝ (Icc 0 1) f) :
    avg w x f ≤ avg v y f := by
  classical
  let P (g : ℝ → ℝ) := avg w x g ≤ avg v y g
  have aff {K : Type} [Fintype K] (u z : K → ℝ) (a b : ℝ) :
      avg u z (fun r => a+b*r) = (∑ i, u i)*a + b*(∑ i, u i*z i) := by
    rw [avg, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact sum_congr rfl fun i _ => by ring
  have lin (a b : ℝ) : P (fun r => a+b*r) := by
    unfold P
    rw [aff, aff, tot, mom]
  have sub {K : Type} [Fintype K] (u z : K → ℝ) (g : ℝ → ℝ) (k t : ℝ) :
      avg u z (fun r => g r-k*hinge t r) = avg u z g-k*avg u z (hinge t) := by
    unfold avg
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact sum_congr rfl fun i _ => by ring
  have bend (g : ℝ → ℝ) (t k : ℝ) (hg : P g) (hk : 0 ≤ k) (ht : t ∈ Icc (0:ℝ) 1) :
      P (fun r => g r-k*hinge t r) := by
    unfold P
    rw [sub,sub]
    exact sub_le_sub hg (mul_le_mul_of_nonneg_left (tests t ht) hk)
  let S := insert (1:ℝ) ((Finset.univ.image x ∪ Finset.univ.image y).filter (0 < ·))
  have hs : ∀ a ∈ S, a ∈ Ioc (0:ℝ) 1 := by
    intro a ha
    rcases mem_insert.mp ha with rfl|ha
    · exact ⟨zero_lt_one,le_rfl⟩
    obtain ⟨hmem,hpos⟩ := mem_filter.mp ha
    refine ⟨hpos,?_⟩
    rcases mem_union.mp hmem with e|e
    · obtain ⟨i,_,rfl⟩ := mem_image.mp e
      exact (hx i).2
    · obtain ⟨j,_,rfl⟩ := mem_image.mp e
      exact (hy j).2
  obtain ⟨g,pg,g0,ge,_⟩ := interpolate hf P lin bend S (insert_nonempty _ _) hs
  have gx (i : I) : g (x i) = f (x i) := by
    rcases (hx i).1.eq_or_lt with a|a
    · rw [← a,g0]
    · exact ge _ (mem_insert_of_mem (mem_filter.mpr
        ⟨mem_union_left _ (mem_image_of_mem x (mem_univ i)),a⟩))
  have gy (j : J) : g (y j) = f (y j) := by
    rcases (hy j).1.eq_or_lt with a|a
    · rw [← a,g0]
    · exact ge _ (mem_insert_of_mem (mem_filter.mpr
        ⟨mem_union_right _ (mem_image_of_mem y (mem_univ j)),a⟩))
  unfold P avg at pg
  simpa only [avg,gx,gy] using pg

def ent (a : I → ℝ) : ℝ := ∑ i, negMulLog (a i)

def mass (a b : I → ℝ) (i : I) := a i + b i
def post (a b : I → ℝ) (i : I) := a i / mass a b i
def cut (a b : I → ℝ) (u v : ℝ) := ∑ i, max (u*a i-v*b i) 0

structure PairOK (a b : I → ℝ) : Prop where
  left : ∀ i, 0 ≤ a i
  right : ∀ i, 0 ≤ b i

variable {a b : I → ℝ} {c d : J → ℝ}

omit [Fintype I] in
theorem posterior (h : PairOK a b) (i : I) :
    post a b i ∈ Icc (0:ℝ) 1 ∧ mass a b i * post a b i = a i := by
  have ha := h.left i
  have hb := h.right i
  unfold post mass
  rcases (add_nonneg ha hb).eq_or_lt with e|e
  · simp [show a i = 0 by linarith, show b i = 0 by linarith]
  · exact ⟨⟨div_nonneg ha e.le, (div_le_iff₀ e).mpr (by linarith)⟩,
      mul_div_cancel₀ _ e.ne'⟩

theorem posterior_cut (h : PairOK a b) (t : ℝ) :
    avg (mass a b) (post a b) (hinge t) = cut a b (1-t) t := by
  refine sum_congr rfl fun i _ => ?_
  have hn : 0 ≤ mass a b i := add_nonneg (h.left i) (h.right i)
  rw [hinge,mul_max_of_nonneg _ _ hn,mul_zero,mul_sub,(posterior h i).2,mass]
  congr 1
  ring

theorem chain (h : PairOK a b) :
    ent (mass a b) + avg (mass a b) (post a b) binEntropy = ent a + ent b := by
  unfold ent avg
  rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  have hx := (posterior h i).2
  have hy : mass a b i * (1-post a b i) = b i := by
    rw [mul_sub,mul_one,hx,mass]
    ring
  have f := negMulLog_mul (mass a b i) (post a b i)
  have g := negMulLog_mul (mass a b i) (1-post a b i)
  rw [hx] at f
  rw [hy] at g
  rw [binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  linarith

theorem sum_comparison (hab : PairOK a b) (hcd : PairOK c d)
    (e : ∑ i, a i = ∑ j, c j) (f : ∑ i, b i = ∑ j, d j)
    (g : ent c + ent d ≤ ent a + ent b)
    (tests : ∀ u v, 0 ≤ u → 0 ≤ v → cut c d u v ≤ cut a b u v) :
    ent (mass c d) ≤ ent (mass a b) := by
  have total : ∑ i, mass a b i = ∑ j, mass c d j := by
    simp only [mass,Finset.sum_add_distrib,e,f]
  have moment : ∑ i, mass a b i*post a b i = ∑ j, mass c d j*post c d j := by
    simp only [fun i => (posterior hab i).2,fun j => (posterior hcd j).2,e]
  have est := hinge_comparison _ _ _ _ (fun i => (posterior hab i).1)
    (fun j => (posterior hcd j).1) total moment
    (fun t ht => by
      rw [posterior_cut hcd,posterior_cut hab]
      exact tests _ _ (sub_nonneg.mpr ht.2) ht.1)
    binEntropy strictConcave_binEntropy.concaveOn
  linarith [chain hab,chain hcd]

def scaled (u : ℝ) (a : I → ℝ) := fun i => u*a i

theorem scale_entropy (u : ℝ) (x : I → ℝ) :
    ent (scaled u x) = (∑ i, x i)*negMulLog u + u*ent x := by
  simp only [ent,scaled,negMulLog_mul,Finset.sum_add_distrib,Finset.sum_mul,Finset.mul_sum]

/-- Comparison on the whole segment, and even the full nonnegative cone. -/
theorem mixture (hab : PairOK a b) (hcd : PairOK c d)
    (e : ∑ i, a i = ∑ j, c j) (f : ∑ i, b i = ∑ j, d j)
    (left : ent c ≤ ent a) (right : ent d ≤ ent b)
    (tests : ∀ u v, 0 ≤ u → 0 ≤ v → cut c d u v ≤ cut a b u v)
    (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    ent (mass (scaled s c) (scaled t d)) ≤ ent (mass (scaled s a) (scaled t b)) := by
  refine sum_comparison
    ⟨fun i => mul_nonneg hs (hab.left i),fun i => mul_nonneg ht (hab.right i)⟩
    ⟨fun j => mul_nonneg hs (hcd.left j),fun j => mul_nonneg ht (hcd.right j)⟩ ?_ ?_ ?_ ?_
  · simp only [scaled,← Finset.mul_sum,e]
  · simp only [scaled,← Finset.mul_sum,f]
  · rw [scale_entropy,scale_entropy,scale_entropy,scale_entropy,e,f]
    exact add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left left hs))
      (add_le_add le_rfl (mul_le_mul_of_nonneg_left right ht))
  · intro u v hu hv
    simpa only [cut,scaled,mul_assoc] using
      tests (u*s) (v*t) (mul_nonneg hu hs) (mul_nonneg hv ht)

#print axioms interpolate
#print axioms hinge_comparison
#print axioms posterior
#print axioms posterior_cut
#print axioms chain
#print axioms sum_comparison
#print axioms scale_entropy
#print axioms mixture

end SignDisk
end
