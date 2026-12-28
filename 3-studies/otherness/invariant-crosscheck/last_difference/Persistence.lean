import Network

namespace LastDifference
open Obelisk.One
noncomputable section
variable {I P : Type} {H : Op P} {L R : I → I}

def Other (x : I → P) := ∃ i j, x i ≠ x j

theorem unchanged {x : I → P} (no : ¬ Other x) :
    run H L R x = x := by
  funext i
  have same (j : I) : x j = x i := by
    by_contra ne
    exact no ⟨j,i,ne⟩
  rw [run,same (L i),same (R i),diag,id_eq]

theorem survives (h : Axiom H) (m : Room P) (symm : Mutual L R)
    (small : ¬ DoubleRay L R) (x : I → P) : Other (run H L R x) ↔ Other x := by
  constructor
  · intro d
    by_contra no
    rw [unchanged no] at d
    exact no d
  · rintro ⟨i,j,k⟩
    by_contra no
    let p := run H L R x i
    have out (v : I) : run H L R x v = p := by
      by_contra bad
      exact no ⟨v,i,bad⟩
    have allp (v : I) : p = x v := by
      by_contra ne
      obtain ⟨e,_,t,inj,_⟩ := necessity h m symm out ne
      exact small ⟨e,fun _ _ g => inj (congrArg x g),t⟩
    exact k ((allp i).symm.trans (allp j))

-- Each step may choose fresh wiring, even as a function of the old state.
inductive Follows (H : Op P) : (I → P) → (I → P) → Prop
  | stay (x) : Follows H x x
  | add {x y L R} : Follows H x y → Mutual L R → Follows H x (run H L R y)

theorem rounds [Finite I] (h : Axiom H) (m : Room P) {x y : I → P} (w : Follows H x y) :
    Other y ↔ Other x := by
  induction w with
  | stay => exact Iff.rfl
  | add _ reciprocates ih =>
    refine (survives h m reciprocates ?_ _).trans ih
    rintro ⟨e,inj,_⟩
    exact (inferInstance : Infinite ℤ).not_finite (Finite.of_injective e inj)

theorem exactOther (h : Axiom H) (symm : Mutual L R)
    {p a b : P} (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    Encounter.Rec (run H L R) Other ↔ ¬ DoubleRay L R := by
  rw [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro dec big
    obtain ⟨x,out,i,k⟩ := sufficiency h symm pa pb ab big
    let y := fun _ : I => p
    have ny : ¬ Other y := by rintro ⟨u,v,d⟩; exact d rfl
    have eq : run H L R x = run H L R y := (funext out).trans (unchanged ny).symm
    have nx : ¬ Other x := fun d => ny ((dec x y eq).mp d)
    have v := out i
    rw [unchanged nx] at v
    exact k v.symm
  · intro small x y e
    have v := survives h (of_triple pa pb ab) symm small
    exact propext ((v x).symm.trans (e ▸ v y : Other (run H L R x) ↔ Other y))

#print axioms unchanged
#print axioms survives
#print axioms rounds
#print axioms exactOther
end
end LastDifference
