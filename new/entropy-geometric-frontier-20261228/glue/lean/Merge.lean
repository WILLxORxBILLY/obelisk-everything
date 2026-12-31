import Gauge

set_option autoImplicit false
namespace ClosedMerge
open Finset
noncomputable section
def loss (s t u v : ℝ) :=
  (s+t)*(1-((s*u+t*v)/(s+t))^2)-s*(1-u^2)-t*(1-v^2)

theorem square {s t : ℝ} (hs : 0<s) (ht : 0<t) (u v : ℝ) :
    loss s t u v = s*t/(s+t)*(u-v)^2 := by
  unfold loss
  field_simp
  ring

theorem zero {s t u v : ℝ} (hs : 0<s) (ht : 0<t) :
    loss s t u v = 0 ↔ u=v := by
  rw [square hs ht]
  have h : 0 < s*t/(s+t) := by positivity
  constructor
  · intro z
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp z).resolve_left h.ne'))
  · intro z
    rw [z,sub_self]
    ring

variable {I A : Type*} [Fintype I] [Nonempty I]
/-- Average over a finite list of settings on one initial mass table. -/
theorem anchor (f : I → I → ℝ) (balanced : ∀ i, ∑ j, f j i = 0)
    (p : I → ℝ) {s t b : ℝ} (hs : 0<s) (ht : 0<t) :
    (∀ j, loss s t b ((∑ i, f j i*p i)/t) = 0) ↔
    b=0 ∧ ∀ j, ∑ i, f j i*p i = 0 := by
  have hz : ∑ j, ∑ i, f j i*p i = 0 := by
    rw [sum_comm]
    exact sum_eq_zero (fun i _ => by rw [← sum_mul, balanced i, zero_mul])
  simp_rw [zero hs ht,eq_div_iff ht.ne']
  constructor
  · intro he
    have h : ∑ _ : I, b*t = 0 :=
      (sum_congr rfl (fun j _ => he j)).trans hz
    rw [sum_const, card_univ, nsmul_eq_mul] at h
    have hp : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
    have hb := (mul_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hp.ne')).resolve_right ht.ne'
    exact ⟨hb, fun j => by rw [← he j,hb,zero_mul]⟩
  · rintro ⟨rfl,h⟩ j
    rw [zero_mul,h j]

/-- Translate the vanishing test into equality along every address difference.
The span of real translates is a stated hypothesis checked on the chronological trace. -/
theorem bank [AddCommGroup A] {G : Type*}
    (f : I → I → ℝ) (balanced : ∀ i, ∑ j, f j i = 0)
    (complete : ∀ p : I → ℝ, (∀ j, ∑ i, f j i*p i=0) ↔ ∀ i l, p i=p l)
    (σ : G → I → A) (w : A → ℝ) (s : ℝ) (t : G → A → ℝ)
    (hs : 0<s) (ht : ∀ g a, 0<t g a) :
    (∀ g a j, loss s (t g a) 0 ((∑ i, f j i*w (a+σ g i))/t g a)=0) ↔
    ∀ g a i l, w a=w (a+(σ g l-σ g i)) := by
  constructor
  · intro h g a i l
    let z := a-σ g i
    have hh := (complete (fun r => w (z+σ g r))).mp
      ((anchor f balanced _ hs (ht g z)).mp (h g z)).2 i l
    dsimp [z] at hh
    rwa [sub_add_cancel, sub_add_eq_add_sub, add_sub_assoc] at hh
  · intro h g a
    apply (anchor f balanced (fun i => w (a+σ g i)) hs (ht g a)).mpr
    refine ⟨rfl,(complete _).mpr ?_⟩
    intro i l
    have hh := h g (a+σ g i) i l
    rwa [add_assoc, add_comm (σ g i), sub_add_cancel] at hh

#print axioms square
#print axioms zero
#print axioms anchor
#print axioms bank
end
end ClosedMerge
