import Forest
import Mathlib.Data.Fintype.EquivFin

/-!
# Which families of assignments support every forest?

Ω is arbitrary. It need not be closed under reindexing or relabeling.
On finitely many places, realizing every pattern on every forest is equivalent
to realizing, somewhere in Ω, each partition into at most two blocks.
The latter condition is about equality of values. It does not prescribe which
values are used, or require that all assignments be binary.
-/

namespace Otherness

universe v w
variable {V : Type v} {A : Type w}

/-- The empty forest is included, so freedom also requires an actual assignment. -/
def FreeOnForests (Ω : (V → A) → Prop) : Prop :=
  ∀ {E : Type v} [Finite E] (g : E → V × V), Forest g →
    ∀ same : E → Prop, ∃ f : V → A, Ω f ∧ ∀ e, f (g e).1 = f (g e).2 ↔ same e

def RealizesBinary (Ω : (V → A) → Prop) : Prop :=
  ∀ c : V → Bool, ∃ f : V → A, Ω f ∧ ∀ x y, f x = f y ↔ c x = c y

variable {Ω : (V → A) → Prop}

/-- A pair of colors already realizes each prescribed pattern on a forest. -/
theorem RealizesBinary.free (h : RealizesBinary Ω) : FreeOnForests Ω := by
  intro E _ g hg same
  obtain ⟨c, hc⟩ := hg.independent (by decide : false ≠ true) same
  obtain ⟨f, hf, eq⟩ := h c
  exact ⟨f, hf, fun e => (eq _ _).trans (hc e)⟩

/-- Each non-root vertex is compared to its parent. When every grandparent
is the root these edges form a forest. To see this, realize arbitrary edge
answers by the parity of disagreements on the two steps to the root. -/
private theorem shallow (r : V) (p : V → V) (depth : ∀ x, p (p x) = r) :
    Forest (fun i : {x : V // x ≠ r} => (i.val, p i.val)) := by
  classical
  apply Independent.forest (A := Prop)
  intro same
  let ans := fun x : V => if h : x ≠ r then same ⟨x, h⟩ else True
  have root : ans r := by simp [ans]
  refine ⟨fun x => (ans x ↔ ans (p x)), ?_⟩
  intro i
  change ((ans i.val ↔ ans (p i.val)) = (ans (p i.val) ↔ ans (p (p i.val)))) ↔ same i
  have edge : ans i.val = same i := by simp [ans, i.property]
  rw [depth, edge]
  by_cases h : ans (p i.val) <;> simp [root, h]

private theorem twoColors (a b r : Bool) : (a = r ↔ b = r) ↔ a = b := by
  cases a <;> cases b <;> cases r <;> decide

/-- Choose a representative of each occupied color. Join every other vertex
to its representative and join the two representatives if both exist.
The comparisons on this tree force the entire equality pattern. -/
theorem FreeOnForests.realizesBinary [Finite V] (h : FreeOnForests Ω) :
    RealizesBinary Ω := by
  classical
  intro c
  by_cases inhabitedV : Nonempty V
  · obtain ⟨v⟩ := inhabitedV
    have reps : ∀ b : Bool, ∃ y : V, ∀ x, c x = b → c y = b := by
      intro b
      by_cases occurs : ∃ x, c x = b
      · obtain ⟨y, hy⟩ := occurs
        exact ⟨y, fun _ _ => hy⟩
      · exact ⟨v, fun x hx => False.elim (occurs ⟨x, hx⟩)⟩
    let rep := fun b => Classical.choose (reps b)
    let center := fun x => rep (c x)
    have color (x : V) : c (center x) = c x :=
      Classical.choose_spec (reps (c x)) x rfl
    have fixed (x : V) : center (center x) = center x := congrArg rep (color x)
    let r := center v
    let p := fun x => if x = center x then r else center x
    have link (x : V) : p (center x) = r := by simp [p, fixed x]
    have depth (x : V) : p (p x) = r := by
      by_cases hx : x = center x
      · rw [show p x = r by simp only [p, ite_eq_left hx]]
        exact link v
      · rw [show p x = center x by simp [p, hx]]
        exact link x
    obtain ⟨f, hf, edge⟩ := h _ (shallow r p depth) (fun i => c i.val = c (p i.val))
    have matchEdge (x : V) : f x = f (p x) ↔ c x = c (p x) := by
      by_cases hx : x = r
      · have hr : p r = r := link v
        simp [hx, hr]
      · exact edge ⟨x, hx⟩
    have inBlock (x : V) : f x = f (center x) := by
      by_cases hx : x = center x
      · exact congrArg f hx
      · have step := matchEdge x
        rw [show p x = center x by simp [p, hx]] at step
        exact step.mpr (color x).symm
    have atRoot (x : V) : f x = f r ↔ c x = c r := by
      have bridge := matchEdge (center x)
      rw [link x, color x, ← inBlock x] at bridge
      exact bridge
    refine ⟨f, hf, fun x y => ⟨fun eq => ?_, fun eq => ?_⟩⟩
    · apply (twoColors (c x) (c y) (c r)).mp
      rw [← atRoot x, ← atRoot y, eq]
    · have centers : center x = center y := congrArg rep eq
      exact (inBlock x).trans ((congrArg f centers).trans (inBlock y).symm)
  · let g : V → V × V := fun x => (x, x)
    have hg : Forest g := fun x => False.elim (inhabitedV ⟨x⟩)
    obtain ⟨f, hf, _⟩ := h g hg (fun _ => True)
    exact ⟨f, hf, fun x _ => False.elim (inhabitedV ⟨x⟩)⟩

theorem free_iff_realizesBinary [Finite V] (Ω : (V → A) → Prop) :
    FreeOnForests Ω ↔ RealizesBinary Ω :=
  ⟨FreeOnForests.realizesBinary, RealizesBinary.free⟩

#print axioms RealizesBinary.free
#print axioms FreeOnForests.realizesBinary
#print axioms free_iff_realizesBinary

end Otherness
