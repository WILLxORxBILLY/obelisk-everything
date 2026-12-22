import Cycle
import Recover

/-! A fixed set of old coordinates guarantees recovery for every legal
choice of local updates exactly when the remaining dependencies are
well founded. The counterexample uses only nested exchange terms. -/
namespace Obelisk.Reversibility
open Obelisk.One Function Classical
noncomputable section

variable {I P : Type} {G : I → I → Prop} {B : Set I}
variable {H : Op P} {i o e : P}

def Protects (G : I → I → Prop) (B : Set I) (P : Type) :=
  ∀ L : Rule I P, Local G L → Injective (record L B)

def simple (h : Axiom H) (i o : P) (C : Set I) (p : I → I) : Rule I P :=
  fun k v => if k ∈ C then Involutive.toPerm _ (Cycle.frozen h i o (v (p k)))
    else Equiv.refl P

theorem acts (h : Axiom H) (i o : P) (C : Set I) (p : I → I) :
    parallel (simple h i o C p) = Cycle.joint H i o C p := by
  funext v k
  by_cases hk : k ∈ C
  · simp only [parallel,simple,Cycle.joint,ite_eq_left hk]
    rfl
  · simp [parallel,simple,Cycle.joint,hk]

theorem missed (bad : ¬WellFounded (cut G B)) :
    ∃ C : Set I, ∃ p : I → I, C.Nonempty ∧
      (∀ k ∈ C, k ∉ B) ∧ (∀ k ∈ C, p k ∈ C) ∧ (∀ k ∈ C, G (p k) k) := by
  rw [cut_iff] at bad
  push Not at bad
  obtain ⟨C,ne,outside,prev⟩ := bad
  let p : I → I := fun k => if hk : k ∈ C then Classical.choose (prev k hk) else k
  have ok (k : I) (hk : k ∈ C) : p k ∈ C ∧ G (p k) k := by
    simp only [p,dite_eq_left hk]
    exact Classical.choose_spec (prev k hk)
  exact ⟨C,p,ne,outside,fun k hk => (ok k hk).1,fun k hk => (ok k hk).2⟩

theorem simple_local (h : Axiom H) (i o : P) {C : Set I} {p : I → I}
    (edges : ∀ k ∈ C, G (p k) k) : Local G (simple h i o C p) := by
  intro k v w eq
  by_cases hk : k ∈ C
  · simp only [simple,ite_eq_left hk,eq _ (edges k hk)]
  · simp [simple,hk]

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

/-- The failed instance uses only one allowed predecessor per active
register. Even the augmented record has an infinite fiber. -/
theorem lost (bad : ¬WellFounded (cut G B)) :
    ∃ C p, Local G (simple h i o C p) ∧
      {v : I → P | record (simple h i o C p) B v = ((fun _ => o),fun _ => o) ∧
        Cycle.Active H i o C p v}.Infinite := by
  obtain ⟨C,p,ne,outside,inside,edges⟩ := missed bad
  refine ⟨C,p,simple_local h _ _ edges,?_⟩
  apply (Cycle.infinite_fiber h io ie oe ne inside).mono
  rintro v ⟨out,blank,active⟩
  refine ⟨Prod.ext ?_ ?_,active⟩
  · simp only [record,acts,out]
  · funext k
    exact blank k (fun hk => outside k hk k.property)

theorem criterion : Protects G B P ↔ WellFounded (cut G B) := by
  constructor
  · intro all
    by_contra bad
    obtain ⟨C,p,ne,outside,inside,edges⟩ := missed bad
    obtain ⟨v,w,ne',agree,same⟩ := Cycle.obstruction h io ie oe ne inside
    apply ne'
    apply all _ (simple_local h i o edges)
    refine Prod.ext ?_ ?_
    · simp only [record,acts,same]
    · funext k
      exact agree k (fun hk => outside k hk k.property)
  · exact fun wf _ ok => recover ok wf

/-- In the absence of backup, the universal injectivity and bijectivity
guarantees coincide. No finiteness of the alphabet is used. -/
theorem all_bijective :
    (∀ L : Rule I P, Local G L → Bijective (parallel L)) ↔ WellFounded G := by
  constructor
  · intro all
    have safe : Protects G ∅ P := by
      intro L ok v w eq
      exact (all L ok).injective (congrArg Prod.fst eq)
    exact ((criterion h io ie oe).mp safe).mono (fun _ _ edge => ⟨edge,by simp⟩)
  · exact fun wf _ ok => bijective ok wf

end
end Obelisk.Reversibility
#print axioms Obelisk.Reversibility.missed
#print axioms Obelisk.Reversibility.lost
#print axioms Obelisk.Reversibility.criterion
#print axioms Obelisk.Reversibility.all_bijective
