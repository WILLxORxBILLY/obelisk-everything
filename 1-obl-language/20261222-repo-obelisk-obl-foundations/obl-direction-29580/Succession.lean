import After
open Reconstruction
namespace Succession
variable {V : Type} [DecidableEq V] {G : Graph V}

def Twins (r : Rel V) (a b : V) :=
  r a b = true ∧ r b a = true ∧ ∀ z, z ≠ a → z ≠ b → r a z = r b z

theorem copy (e : Move G) (leaf : ∀ z, z ≠ e.src → G.edge e.dst z = false) :
    Twins (turn G.edge e) e.src e.dst := by
  have d := distinct e
  refine ⟨?_,?_,?_⟩
  · simp [turn,d,G.loop,e.ok]
  · simp [turn,Ne.symm d,G.loop,(G.symm _ _).trans e.ok]
  · intro z a b
    simp [turn,d,b,Ne.symm a,Ne.symm b,leaf z a]

-- Restrict the post-copy graph to the old roles, with the leaf now in the actor's place.
def swapIn (a b : V) (x : {z : V // z ≠ b}) := if x.val = a then b else x.val

theorem inherit (e : Move G) (leaf : ∀ z, z ≠ e.src → G.edge e.dst z = false)
    (x y : {z : V // z ≠ e.dst}) :
    turn G.edge e (swapIn e.src e.dst x) (swapIn e.src e.dst y) = G.edge x.val y.val := by
  have d := distinct e
  obtain ⟨x,hx⟩ := x
  obtain ⟨y,hy⟩ := y
  by_cases a : x = e.src
  · subst x
    by_cases b : y = e.src
    · subst y
      simp [turn,swapIn,G.loop]
    simp [swapIn,turn,b,Ne.symm hy,leaf y b]
  by_cases b : y = e.src
  · subst y
    have l := (G.symm x e.dst).trans (leaf x a)
    simp [swapIn,turn,a,hx,l,G.symm e.src x]
  by_cases c : x = y
  · simp [swapIn,c,b,turn,G.loop]
  simp [swapIn,a,b,turn,c,hx,hy]

-- A frozen anonymous snapshot cannot orient a symmetric two-element choice.
omit [DecidableEq V] in
theorem symmetricChoice {a b : V} (read : V → Bool)
    (symm : read a = read b) :
    ¬ ((read a = true ∧ read b = false) ∨ (read b = true ∧ read a = false)) := by
  simp [symm]
end Succession
#print axioms Succession.copy
#print axioms Succession.inherit

namespace Succession
variable {V : Type} [DecidableEq V] {G : Graph V}
theorem onlyCopy (e f : Move G) (leaf : ∀ z, z ≠ e.src → G.edge e.dst z = false)
    (outside : ∀ z, ∃ y, y ≠ z ∧ y ≠ e.src ∧ y ≠ e.dst ∧ G.edge e.src y = true)
    (tw : Twins (turn G.edge f) e.src e.dst) : f = e := by
  have n := distinct f
  by_cases dest : f.dst = e.dst
  · have edge := f.ok
    rw [dest, G.symm] at edge
    have actor : f.src = e.src := by
      by_cases a : f.src = e.src
      · exact a
      rw [leaf _ a] at edge
      contradiction
    cases f; cases e; simp_all
  by_cases actor : f.dst = e.src
  · have a : f.src ≠ e.src := actor ▸ n
    by_cases l : f.src = e.dst
    · obtain ⟨y,_,u,v,yes⟩ := outside e.dst
      have bad := tw.2.2 y u v
      simp [turn,actor,l,Ne.symm u,Ne.symm v,yes,leaf _ u,Ne.symm (distinct e),u] at bad
    have bad := tw.2.2 f.src a l
    have yes : G.edge e.src f.src = true := (G.symm _ _).trans (actor ▸ f.ok)
    simp [turn,actor,Ne.symm a,Ne.symm l,yes,leaf _ a,G.loop,Ne.symm (distinct e),a] at bad
  obtain ⟨y,k,u,v,yes⟩ := outside f.dst
  have bad := tw.2.2 y u v
  simp [turn,Ne.symm u,Ne.symm v,Ne.symm actor,Ne.symm dest,k,yes,leaf _ u] at bad
end Succession
#print axioms Succession.onlyCopy
