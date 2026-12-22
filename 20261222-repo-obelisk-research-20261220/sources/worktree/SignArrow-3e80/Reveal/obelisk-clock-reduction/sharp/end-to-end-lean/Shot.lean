import Realty
import Max
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
def Pass (M : Device H d) (b : Bool) (S D : Space H)
    (u : M.pitch b D →ₗ[ℂ] M.pitch b S) :=
  ∀ (x : M.pitch b D) (B : Space H), Keeps (M.cycleOp (!b)) B → M.cycleOp (!b) (x:H) ∈ B →
    (u x : H) ∈ B.map (M.T b)
structure Shot (M : Device H d) (b : Bool) (S D : Space H)
    (A : M.pitch b D →ₗ[ℂ] M.pitch b S) where
  op : M.pitch b D →ₗ[ℂ] M.pitch b S
  mark : Prop
  base : ¬ mark → op = A
  pass : mark → Pass M b S D op
namespace Shot
variable {A : M.pitch b D →ₗ[ℂ] M.pitch b S}
def empty (A : M.pitch b D →ₗ[ℂ] M.pitch b S) : Shot M b S D A :=
  ⟨A,False,fun _ => rfl,False.elim⟩
def tag (A : M.pitch b D →ₗ[ℂ] M.pitch b S) {u} (p : Pass M b S D u) : Shot M b S D A :=
  ⟨u,True,fun h => False.elim (h trivial),fun _ => p⟩
lemma kills (t : Shot M b S D A) (h : t.mark) (x : M.pitch b D) (e : M.cycleOp (!b) (x:H) = 0) :
    t.op x = 0 := by
  have v := t.pass h x ⊥ (by intro a ha;rw [show a = 0 from ha,map_zero];exact zero_mem _) e
  rw [Submodule.map_bot] at v
  exact Subtype.ext v
end Shot
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
lemma diffWave (z : Phase) (x : M.pitch b D) (B : Space H) (k : Keeps (M.cycleOp (!b)) B)
    (u : M.cycleOp (!b) (x:H) ∈ B) : f.wave g z x - (x:H) ∈ B := by
  let W := B.comap S.subtype
  have h : Keeps (f.line z) W := by
    intro v hv
    change (v:H) - z.val • M.cycleOp (!b) (v:H) ∈ B
    exact sub_mem hv (smul_mem _ _ (k _ hv))
  let y := (f.loop z).symm (g.entry x) - g.entry x
  have a : f.line z y ∈ W := by
    rw [show f.line z y = g.entry x - f.line z (g.entry x) from
      (map_sub (f.line z) _ _).trans (congrArg (fun r => r - f.line z (g.entry x))
        ((f.loop z).apply_symm_apply (g.entry x)))]
    change (x:H) - ((x:H) - z.val • M.cycleOp (!b) (x:H)) ∈ B
    rw [sub_sub_cancel];exact smul_mem _ _ u
  obtain ⟨v,hv,eq⟩ := ontoKeep h (f.faithful z) _ a
  exact (show y ∈ W from f.faithful z eq ▸ hv)
lemma ripple (z : Phase) {B : Space H} (k : Keeps (M.cycleOp (!b)) B)
    (x : M.pitch b D) (u : (x:H) ∈ B) : (f.feed g z x : H) ∈ B.map (M.T b) := by
  have q := f.diffWave g z x B k (k _ u)
  exact ⟨_,(sub_mem_iff_left _ u).mp q,rfl⟩
lemma gradPass (z : Phase) : Pass M b S D ((f.leg g).grad z) := by
  obtain ⟨w,c,_,l⟩ := (f.leg g).move (g.leg f.flip) z
  intro x B k u
  apply l.mem x ((B.map (M.T b)).comap (M.pitch b S).subtype)
  intro n
  have t := sub_mem (f.diffWave g (w n) x B k u) (f.diffWave g z x B k u)
  rw [sub_sub_sub_cancel_right] at t
  change c n • (M.T b (f.wave g (w n) x) - M.T b (f.wave g z x)) ∈ B.map (M.T b)
  rw [← map_sub];exact smul_mem _ _ ⟨_,t,rfl⟩
#print axioms gradPass
