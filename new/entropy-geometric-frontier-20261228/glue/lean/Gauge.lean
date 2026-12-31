import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
set_option autoImplicit false

namespace PacketGauge
noncomputable section

/-- Area divided by pi when there is exactly one mixed cell. -/
def disk (x y : ℝ) := 4*x*y/(x+y)

theorem variance {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    (x+y)*(1-((x-y)/(x+y))^2) = disk x y := by
  unfold disk
  field_simp
  ring

theorem reciprocal {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    4/(disk x y) = x⁻¹ + y⁻¹ := by
  unfold disk
  field_simp
  ring

theorem edge_iff {x y u v : ℝ} (hx : 0<x) (hy : 0<y) (hu : 0<u) (hv : 0<v) :
    disk x y = disk u v ↔ u⁻¹-x⁻¹ = y⁻¹-v⁻¹ := by
  have a := reciprocal hx hy
  have b := reciprocal hu hv
  constructor
  · intro h
    rw [h] at a
    linarith only [a,b]
  · intro h
    have c : 4/(disk x y) = 4/(disk u v) := by linarith only [h,a,b]
    have d : 0 < disk x y := by unfold disk; positivity
    have e : 0 < disk u v := by unfold disk; positivity
    linarith only [(div_eq_div_iff d.ne' e.ne').mp c]

variable {I J : Type*}

/-- Walk in the undirected graph of admitted pair readings. -/
inductive Walk (E : I → J → Prop) (s : Sum I J) : Sum I J → Prop
  | start : Walk E s s
  | right {i : I} {j : J} : Walk E s (.inl i) → E i j → Walk E s (.inr j)
  | left {i : I} {j : J} : Walk E s (.inr j) → E i j → Walk E s (.inl i)

def Connected (E : I → J → Prop) := ∀ s t, Walk E s t

def shift (p p' : I → ℝ) (q q' : J → ℝ) : Sum I J → ℝ :=
  Sum.elim (fun i => (p' i)⁻¹ - (p i)⁻¹) (fun j => (q j)⁻¹ - (q' j)⁻¹)

def Same (E : I → J → Prop) (p p' : I → ℝ) (q q' : J → ℝ) :=
  ∀ i j, E i j → disk (p i) (q j) = disk (p' i) (q' j)

variable {E : I → J → Prop} {p p' : I → ℝ} {q q' : J → ℝ}

theorem component_iff (hp : ∀ i, 0 < p i) (hp' : ∀ i, 0 < p' i)
    (hq : ∀ j, 0 < q j) (hq' : ∀ j, 0 < q' j) :
    Same E p p' q q' ↔ ∀ s t, Walk E s t →
      shift p p' q q' s = shift p p' q q' t := by
  constructor
  · intro h s t w
    induction w with
    | start => rfl
    | @right i j _ e ih =>
      exact ih.trans ((edge_iff (hp i) (hq j) (hp' i) (hq' j)).mp (h i j e))
    | @left i j _ e ih =>
      exact ih.trans ((edge_iff (hp i) (hq j) (hp' i) (hq' j)).mp (h i j e)).symm
  · intro h i j e
    exact (edge_iff (hp i) (hq j) (hp' i) (hq' j)).mpr
      (h (.inl i) (.inr j) (.right .start e))

theorem common (hc : Connected E) (hp : ∀ i, 0 < p i) (hp' : ∀ i, 0 < p' i)
    (hq : ∀ j, 0 < q j) (hq' : ∀ j, 0 < q' j) (he : Same E p p' q q') (i : I) :
    ∃ c : ℝ, (∀ k, (p' k)⁻¹ - (p k)⁻¹ = c) ∧ (∀ j, (q j)⁻¹ - (q' j)⁻¹ = c) := by
  have h := (component_iff hp hp' hq hq').mp he
  exact ⟨shift p p' q q' (.inl i),
    fun k => h _ _ (hc (.inl k) (.inl i)), fun j => h _ _ (hc (.inr j) (.inl i))⟩

theorem zero_shift {c : ℝ} (h : c = 0)
    (a : ∀ i, (p' i)⁻¹ - (p i)⁻¹ = c) (b : ∀ j, (q j)⁻¹ - (q' j)⁻¹ = c) :
    p = p' ∧ q = q' := by
  exact ⟨funext fun i => (inv_inj.mp (sub_eq_zero.mp ((a i).trans h))).symm,
    funext fun j => inv_inj.mp (sub_eq_zero.mp ((b j).trans h))⟩

/-- One known positive-side total over any nonempty subset pins the entire component. -/
theorem total (hc : Connected E) (hp : ∀ i, 0 < p i) (hp' : ∀ i, 0 < p' i)
    (hq : ∀ j, 0 < q j) (hq' : ∀ j, 0 < q' j) (he : Same E p p' q q')
    {S : Finset I} (hne : S.Nonempty) (h : ∑ i ∈ S, p i = ∑ i ∈ S, p' i) :
    p = p' ∧ q = q' := by
  obtain ⟨i,hi⟩ := hne
  have hne : S.Nonempty := ⟨i,hi⟩
  obtain ⟨c,a,b⟩ := common hc hp hp' hq hq' he i
  refine zero_shift ?_ a b
  rcases lt_trichotomy c 0 with l|e|r
  · apply False.elim
    apply (ne_of_lt (Finset.sum_lt_sum_of_nonempty hne
      (f:=p) (g:=p') (fun k _ => (inv_lt_inv₀ (hp' k) (hp k)).mp (sub_neg.mp ((a k).trans_lt l))))) h
  · exact e
  · apply False.elim
    apply (ne_of_lt (Finset.sum_lt_sum_of_nonempty hne
      (f:=p') (g:=p) (fun k _ => (inv_lt_inv₀ (hp k) (hp' k)).mp (sub_pos.mp (r.trans_eq (a k).symm))))) h.symm

private theorem difference {x u c : ℝ} (hx : 0<x) (hu : 0<u) (h : u⁻¹-x⁻¹=c) :
    x-u=c*x*u := by
  field_simp at h
  linarith only [h]

/-- A single additional pooling of two positive vertices against one negative
vertex fixes the common shift, without using normalization. -/
theorem pooled (hc : Connected E) (hp : ∀ i, 0 < p i) (hp' : ∀ i, 0 < p' i)
    (hq : ∀ j, 0 < q j) (hq' : ∀ j, 0 < q' j) (he : Same E p p' q q')
    (i k : I) (j : J)
    (h : disk (p i + p k) (q j) = disk (p' i + p' k) (q' j)) :
    p = p' ∧ q = q' := by
  obtain ⟨c,a,b⟩ := common hc hp hp' hq hq' he i
  have s := (edge_iff (add_pos (hp i) (hp k)) (hq j)
    (add_pos (hp' i) (hp' k)) (hq' j)).mp h
  have u := difference (hp i) (hp' i) (a i)
  have v := difference (hp k) (hp' k) (a k)
  have w := difference (add_pos (hp i) (hp k)) (add_pos (hp' i) (hp' k)) (s.trans (b j))
  have t : c*(p i*p' k + p k*p' i) = 0 := by linarith only [u,v,w]
  have r := add_pos (mul_pos (hp i) (hp' k)) (mul_pos (hp k) (hp' i))
  exact zero_shift ((mul_eq_zero.mp t).resolve_right r.ne') a b

/-- Even both totals need not identify across two disconnected singleton edges. -/
theorem disconnected :
    disk (1/6) (1/3) = disk (1/3) (1/6) ∧
    disk (1/3) (1/6) = disk (1/6) (1/3) ∧
    (1:ℝ)/6 + 1/3 = 1/2 ∧ (1:ℝ)/3 + 1/6 = 1/2 ∧ (1:ℝ)/3 ≠ 1/6 := by
  unfold disk
  norm_num

/-- Equivalent on finite graphs to a common ratio of squared masses on components.
Indicators of components recover the individual equalities. -/
def Balanced [Fintype I] [Fintype J] (E : I → J → Prop)
    (p : I → ℝ) (q : J → ℝ) (r : ℝ) :=
  ∀ (a : I → ℝ) (b : J → ℝ), (∀ i j, E i j → a i = b j) →
    ∑ i, a i * (p i)^2 = r * ∑ j, b j * (q j)^2

private theorem square_sum {K : Type*} [Fintype K] {x y : K → ℝ}
    (hx : ∀ k, 0 < x k) (hy : ∀ k, 0 < y k) (tot : ∑ k, x k = ∑ k, y k) :
    0 ≤ ∑ k, ((y k)⁻¹-(x k)⁻¹)*(x k)^2 ∧
    ((∑ k, ((y k)⁻¹-(x k)⁻¹)*(x k)^2) = 0 → x = y) := by
  have eq : ∑ k, ((y k)⁻¹-(x k)⁻¹)*(x k)^2 = ∑ k, (x k - y k)^2 / y k := by
    have row (k : K) :
        ((y k)⁻¹-(x k)⁻¹)*(x k)^2 = (x k-y k)^2 / y k + x k - y k := by
      have hp := hx k
      have hq := hy k
      field_simp
      ring
    simp_rw [row,Finset.sum_sub_distrib,Finset.sum_add_distrib,tot,add_sub_cancel_right]
  rw [eq]
  have nn (k : K) (_ : k ∈ Finset.univ) : 0 ≤ (x k-y k)^2 / y k :=
    div_nonneg (sq_nonneg _) (hy k).le
  refine ⟨Finset.sum_nonneg nn,?_⟩
  intro h
  funext k
  have zero := (Finset.sum_eq_zero_iff_of_nonneg nn).mp h k (Finset.mem_univ k)
  have sq := (div_eq_zero_iff.mp zero).resolve_right (hy k).ne'
  nlinarith only [sq]

/-- In the balanced case both totals can jointly fix all component shifts. -/
theorem balanced_pin [Fintype I] [Fintype J] (hp : ∀ i, 0 < p i) (hp' : ∀ i, 0 < p' i)
    (hq : ∀ j, 0 < q j) (hq' : ∀ j, 0 < q' j) (he : Same E p p' q q')
    (h : ∑ i, p i = ∑ i, p' i) (k : ∑ j, q j = ∑ j, q' j)
    {r : ℝ} (hr : 0 < r) (balance : Balanced E p q r) : p = p' ∧ q = q' := by
  obtain ⟨a,b⟩ := square_sum hp hp' h
  obtain ⟨c,d⟩ := square_sum hq hq' k
  have link := balance (fun i => (p' i)⁻¹-(p i)⁻¹) (fun j => (q j)⁻¹-(q' j)⁻¹)
    (fun i j e => (edge_iff (hp i) (hq j) (hp' i) (hq' j)).mp (he i j e))
  have neg (j : J) : ((q j)⁻¹-(q' j)⁻¹)*(q j)^2 =
      -(((q' j)⁻¹-(q j)⁻¹)*(q j)^2) := by ring
  simp_rw [neg,Finset.sum_neg_distrib] at link
  have z : (∑ j, ((q' j)⁻¹-(q j)⁻¹)*(q j)^2) = 0 := by
    by_contra hn
    have pos := mul_pos hr (lt_of_le_of_ne c (Ne.symm hn))
    linarith only [a,pos,link]
  exact ⟨b (by rw [link,z]; ring),d z⟩

#print axioms balanced_pin

#print axioms variance
#print axioms reciprocal
#print axioms edge_iff
#print axioms component_iff
#print axioms common
#print axioms zero_shift
#print axioms total
#print axioms pooled
#print axioms disconnected
end
end PacketGauge
