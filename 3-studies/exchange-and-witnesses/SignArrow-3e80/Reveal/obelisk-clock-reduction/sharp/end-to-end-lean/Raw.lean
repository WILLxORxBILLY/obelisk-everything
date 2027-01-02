import Quiet
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device.Pair
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
include f g in
lemma repeated (j : ℕ) (x : M.pitch b D) :
    (M.cycleOp (!b)^j) (x:H) ∈ S := by
  induction j with
  | zero => rw [pow_zero,one_apply_eq_self];exact g.receive x.property
  | succ j ih => rw [pow_succ',mul_apply_eq_comp];exact f.bounce _ ih
def raw (j : ℕ) : M.pitch b D →ₗ[ℂ] M.pitch b S :=
  ((M.T b).comp ((M.cycleOp (!b)^j).comp (M.pitch b D).subtype)).codRestrict _
    (fun x => ⟨_,f.repeated g j x,rfl⟩)
lemma rawPass (j : ℕ) : Pass M b S D (f.raw g (j+1)) := by
  intro x B k u
  have a : (M.cycleOp (!b)^(j+1)) (x:H) ∈ B := by
    induction j with
    | zero => rw [zero_add,pow_one];exact u
    | succ j ih => rw [pow_succ',mul_apply_eq_comp];exact k _ ih
  exact ⟨_,a,rfl⟩
lemma basePass (z : Phase) : Pass M b S D (f.feed g z - f.raw g 0) := by
  intro x B k u
  refine ⟨_,f.diffWave g z x B k u,?_⟩
  change M.T b (f.wave g z x - (x:H)) =
    M.T b (f.wave g z x) - M.T b ((M.cycleOp (!b)^0) (x:H))
  rw [map_sub,pow_zero,one_apply_eq_self]
variable {z : Phase} {p : Prop} {X : Space (M.pitch b D)} {Y : Space (M.pitch b S)}
lemma physical (h : Link M b S D (f.feed g z) p X Y) {x} (v : x ∈ X) (j) :
    f.raw g j x ∈ Y := by
  cases j with
  | zero =>
    have a : f.feed g z x ∈ Y := (h _ v (Shot.empty _)).1
    have q : (f.feed g z - f.raw g 0) x ∈ Y := (h _ v (Shot.tag _ (f.basePass g z))).1
    rw [LinearMap.sub_apply] at q
    exact (sub_mem_iff_right _ a).mp q
  | succ j => exact (h _ v (Shot.tag _ (f.rawPass g j))).1
lemma ban (h : Link M b S D (f.feed g z) p X Y) {x} (v : x ∈ X) (a : p) :
    M.T (!b) (x:H) = 0 := by
  have u : (f.leg g).grad z x = 0 := (h _ v (Shot.tag _ (f.gradPass g z))).2 a trivial
  have k : gram (f.echo g z) x = 0 := f.faithfulFeed g z (u.trans (map_zero _).symm)
  have e := (f.dark g z x).mp ((gramZero _ _).mp k)
  apply M.inj
  rw [map_zero,f.returnU (g.receive x.property),e]
#print axioms physical
#print axioms ban
