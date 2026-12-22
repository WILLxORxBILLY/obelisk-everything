import Unbounded

/-!
A simultaneous update on a nonempty collection of wires that each
have an allowed predecessor in the collection. Every active target
is exchanged once, controlled by just its predecessor. Even if we
exclude skipped exchanges and unchanged active targets, infinitely
many different initial states give the same entire output.
-/
namespace Obelisk.Reversibility.Cycle
open Obelisk.One Function Classical
noncomputable section

variable {P I : Type} {H : Op P} {i o e x : P} {C : Set I} {pred : I → I}

/-- The membership test is part of the fixed wiring, independent of v. -/
def joint (H : Op P) (i o : P) (C : Set I) (pred : I → I) (v : I → P) (k : I) : P :=
  if k ∈ C then s H i (s H (v (pred k)) o i) (v k) else v k

def trial (o : P) (C : Set I) (x : P) (k : I) : P :=
  if k ∈ C then x else o

theorem trial_injective (o : P) (ne : C.Nonempty) : Injective (trial o C) := by
  obtain ⟨k,hk⟩ := ne
  intro x y eq
  simpa only [trial,ite_eq_left hk] using congrFun eq k

theorem frozen (h : Axiom H) (i o y : P) :
    Involutive (s H i (s H y o i)) :=
  ((axiom_iff H).mp h).twice _ _

theorem collapse (h : Axiom H) (io : i ≠ o) (xi : x ≠ i) (xo : x ≠ o)
    (closed : ∀ k ∈ C, pred k ∈ C) :
    joint H i o C pred (trial o C x) = fun _ => o := by
  funext k
  by_cases hk : k ∈ C
  · simp only [joint,trial,ite_eq_left hk,ite_eq_left (closed k hk)]
    exact (h.fourth x o i xo xi io.symm).2.2.2.2.1
  · simp [joint,trial,hk]

/-- On every active wire both calls have distinct anchors, both calls
move their respective targets, and the last call returns o. -/
def Active (H : Op P) (i o : P) (C : Set I) (pred : I → I) (v : I → P) : Prop :=
  ∀ k ∈ C, v (pred k) ≠ o ∧ i ≠ s H (v (pred k)) o i ∧
    joint H i o C pred v k ≠ v k

theorem moved (h : Axiom H) (io : i ≠ o) (xi : x ≠ i) (xo : x ≠ o)
    (closed : ∀ k ∈ C, pred k ∈ C) :
    Active H i o C pred (trial o C x) := by
  intro k hk
  rw [collapse h io xi xo closed]
  simp only [trial,ite_eq_left hk,ite_eq_left (closed k hk)]
  exact ⟨xo,(h.fourth x o i xo xi io.symm).2.2.1.symm,xo.symm⟩

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem infinite_fiber (ne : C.Nonempty) (closed : ∀ k ∈ C, pred k ∈ C) :
    {v : I → P | joint H i o C pred v = (fun _ => o) ∧
      (∀ k, k ∉ C → v k = o) ∧ Active H i o C pred v}.Infinite := by
  have inf := h.infinite io ie oe
  have many : {x : P | x ≠ i ∧ x ≠ o}.Infinite := by
    have large := Set.infinite_univ.sdiff ((Set.finite_singleton o).insert i)
    apply large.mono
    intro y hy
    simpa only [Set.mem_sdiff,Set.mem_univ,Set.mem_insert_iff,Set.mem_singleton_iff,
      Set.mem_ofPred_eq,Ne,true_and,not_or] using hy
  apply (many.image (Set.injOn_of_injective (trial_injective o ne))).mono
  rintro _ ⟨x,⟨xi,xo⟩,rfl⟩
  exact ⟨collapse h io xi xo closed,fun k hk => by simp [trial,hk],moved h io xi xo closed⟩

/-- The two trials can be taken at e and d = S_{io}e. -/
theorem obstruction (ne : C.Nonempty) (closed : ∀ k ∈ C, pred k ∈ C) :
    ∃ v w : I → P, v ≠ w ∧ (∀ k, k ∉ C → v k = w k) ∧
      joint H i o C pred v = joint H i o C pred w := by
  obtain ⟨di,do',de,_⟩ := h.fourth i o e io ie oe
  exact ⟨trial o C e,trial o C (s H i o e),(trial_injective o ne).ne de.symm,
    fun k hk => by simp [trial,hk],
    (collapse h io ie.symm oe.symm closed).trans (collapse h io di do' closed).symm⟩

end
end Obelisk.Reversibility.Cycle
#print axioms Obelisk.Reversibility.Cycle.frozen
#print axioms Obelisk.Reversibility.Cycle.collapse
#print axioms Obelisk.Reversibility.Cycle.moved
#print axioms Obelisk.Reversibility.Cycle.infinite_fiber
#print axioms Obelisk.Reversibility.Cycle.obstruction
