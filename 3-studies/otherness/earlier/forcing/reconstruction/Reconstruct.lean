import Odd
import ComplexForm
import Pooling
import Calibration

/-! A weight need not be presented by a matrix. The impossibility witness
is not prescribed. The comparison makes no mention of a complex structure. -/
namespace Forcing.Reconstruction
noncomputable section

def OrderTest (w : V → ℝ) : Prop :=
  ∀ F G, Blind F → Blind G → ∀ v, w (F (G v)) = w (G (F v))

structure DetectorAt (u : V) (w : V → ℝ) : Prop where
  bound : Pooling.BoundedWeight w
  pool : Pooling.Parallelogram w
  compare : OrderTest w
  yes : w u = 1
  no : ∃ v, n v = 1 ∧ w v = 0

/-- The missing direction is deduced even if the impossible outcome was unnamed. -/
theorem opposite_zero {A : V → V} {u : V} (sa : Sym A) (hu : n u = 1)
    (test : DetectorAt u (score A)) : score A (antipode u) = 0 := by
  obtain ⟨bd,_,ord,hit,⟨v,hv,zero⟩⟩ := test
  obtain ⟨p,q,x,y,e⟩ := (complex_iff sa).mp ord
  have tr (s : V) : score A s + score A (antipode s) = (p+q)*n s := by
    rw [e]
    simp only [score,obs,dot,n,antipode]; ring
  have vu := tr u
  have vv := tr v
  rw [hu,hit] at vu
  rw [hv,zero] at vv
  have le : score A (antipode v) ≤ n (antipode v) := (bd _).2
  rw [(antipode_values v).1,hv] at le
  linarith only [le,vu,vv,(bd (antipode u)).1]

theorem born_rule {u : V} (hu : n u = 1) {w : V → ℝ} :
    DetectorAt u w ↔ w = transition u := by
  constructor
  · intro h
    obtain ⟨A,⟨sa,e⟩,_⟩ := (Pooling.iff_unique h.bound).mp h.pool
    have eq : w = score A := funext e
    rw [eq] at h ⊢
    exact unique_weight sa h.compare hu ⟨h.bound,h.yes,opposite_zero sa hu h⟩
  · rintro rfl
    obtain ⟨b,y,z⟩ := born_valid hu
    obtain ⟨sa,ord,e⟩ := realizes u
    refine ⟨b,?_,?_,y,antipode u, (antipode_values u).1.trans hu,z⟩
    · intro x v
      simp only [transition,Pooling.plus,Pooling.minus,dot,K]; ring
    · rw [← e]; exact ord

theorem complex_rule {u : V} (hu : n u = 1) {w : V → ℝ} :
    DetectorAt u w ↔ ∀ v, w v =
      ‖ComplexForm.braket (ComplexForm.encode u) (ComplexForm.encode v)‖^2 := by
  rw [born_rule hu]
  simp only [← ComplexForm.overlap,← show ∀ v, transition u v =
    (dot u v)^2 + (dot (K u) v)^2 from fun v => rfl]
  exact funext_iff

/-- Hermitian representation for every order-compatible pooled bounded weight. -/
theorem weight_form {w : V → ℝ} (b : Pooling.BoundedWeight w) (p : Pooling.Parallelogram w)
    (ord : OrderTest w) :
    ∃ a d x y, w = score (obs a d x y) := by
  obtain ⟨A,⟨sa,e⟩,_⟩ := (Pooling.iff_unique b).mp p
  have eq : w = score A := funext e
  rw [eq] at ord ⊢
  obtain ⟨a,d,x,y,rfl⟩ := (complex_iff sa).mp ord
  exact ⟨a,d,x,y,rfl⟩

/-- Sending every hidden change to a gauge leaves only the disk. -/
theorem invisible_iff {w : V → ℝ} (b : Pooling.BoundedWeight w) (p : Pooling.Parallelogram w) :
    (∀ F, Blind F → ∀ v, w (F v) = w v) ↔ ∃ a d x, w = score (obs a d x 0) := by
  obtain ⟨A,⟨sa,e⟩,_⟩ := (Pooling.iff_unique b).mp p
  have eq : w = score A := funext e
  constructor
  · intro fixed
    rw [eq] at fixed ⊢
    obtain ⟨a,d,x,rfl⟩ := (real_iff sa).mp fixed
    exact ⟨a,d,x,rfl⟩
  · rintro ⟨a,d,x,rfl⟩
    exact (real_iff (sym_obs _ _ _ _)).mpr ⟨a,d,x,rfl⟩

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.born_rule
#print axioms Forcing.Reconstruction.complex_rule
#print axioms Forcing.Reconstruction.weight_form
#print axioms Forcing.Reconstruction.invisible_iff
