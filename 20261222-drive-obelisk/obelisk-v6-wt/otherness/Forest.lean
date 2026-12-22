import Mathlib.Basic.Finite.Defs

/-!
# Independent equality comparisons

An edge index names a pair of places. A proposed answer specifies which pairs
should agree. Independence means that every answer pattern is realized by some
assignment of values to the places. There is no probability distribution.

We use the following definition of a forest. Deleting any one edge leaves its
two endpoints disconnected, even allowing a finite walk in either direction
along the remaining edges. This excludes loops and parallel edges.

The edge type is finite in the sufficiency proof. Places and values may be
infinite. Two distinct values suffice, even when more are available. No
ordering or distinguished values are required of the carrier. The theorem
does not count edges or prove the rank formula.
-/

namespace Otherness

universe u v w
variable {E : Type u} {V : Type v} {A : Type w}

/-- A finite undirected walk avoiding one specified edge index. -/
inductive WalkWithout (g : E → V × V) (skip : E) (start : V) : V → Prop where
  | here : WalkWithout g skip start start
  | along {e : E} : e ≠ skip → WalkWithout g skip start (g e).1 →
      WalkWithout g skip start (g e).2
  | against {e : E} : e ≠ skip → WalkWithout g skip start (g e).2 →
      WalkWithout g skip start (g e).1

def Forest (g : E → V × V) : Prop :=
  ∀ e, ¬WalkWithout g e (g e).1 (g e).2

def Independent (g : E → V × V) (A : Type w) : Prop :=
  ∀ same : E → Prop, ∃ f : V → A, ∀ e, f (g e).1 = f (g e).2 ↔ same e

variable {g : E → V × V}

/-- One disagreement surrounded by agreements cannot close a cycle. -/
theorem Independent.forest (h : Independent g A) : Forest g := by
  intro e cycle
  obtain ⟨f, hf⟩ := h (fun i => i ≠ e)
  have constant : ∀ v, WalkWithout g e (g e).1 v → f (g e).1 = f v := by
    intro v path
    induction path with
    | here => rfl
    | @along i hi _ ih => exact ih.trans ((hf i).mpr hi)
    | @against i hi _ ih => exact ih.trans ((hf i).mpr hi).symm
  exact (hf e).mp (constant _ cycle) rfl

/-- In a forest one can reverse the answer at e alone by exchanging the
two colors throughout the component of its first endpoint after deletion. -/
theorem Forest.toggle (h : Forest g) (e : E) (f : V → Bool) :
    ∃ t : V → Bool,
      (t (g e).1 = t (g e).2 ↔ f (g e).1 ≠ f (g e).2) ∧
      ∀ i, i ≠ e → (t (g i).1 = t (g i).2 ↔ f (g i).1 = f (g i).2) := by
  classical
  let side := WalkWithout g e (g e).1
  let t := fun v => if side v then !(f v) else f v
  have left : side (g e).1 := .here
  have right : ¬side (g e).2 := h e
  refine ⟨t, ?_, ?_⟩
  · simp only [t, ite_eq_left left, ite_eq_right right]
    cases f (g e).1 <;> cases f (g e).2 <;> decide
  · intro i hi
    have together : side (g i).1 ↔ side (g i).2 :=
      ⟨WalkWithout.along hi, WalkWithout.against hi⟩
    by_cases first : side (g i).1
    · simp only [t, ite_eq_left first, ite_eq_left (together.mp first)]
      cases f (g i).1 <;> cases f (g i).2 <;> decide
    · simp only [t, ite_eq_right first, ite_eq_right (mt together.mpr first)]

/-- Correct the requested comparisons in a finite list, preserving any
answers already established. The list may contain repetitions. -/
theorem Forest.realizeList (h : Forest g) (same : E → Prop) (edges : List E) :
    ∃ f : V → Bool, ∀ i ∈ edges, f (g i).1 = f (g i).2 ↔ same i := by
  classical
  induction edges with
  | nil => exact ⟨fun _ => false, by simp⟩
  | cons e es ih =>
    obtain ⟨f, hf⟩ := ih
    by_cases ok : f (g e).1 = f (g e).2 ↔ same e
    · refine ⟨f, ?_⟩
      intro i hi
      rcases List.mem_cons.mp hi with rfl | hin
      · exact ok
      · exact hf i hin
    · obtain ⟨t, flip, keep⟩ := h.toggle e f
      refine ⟨t, ?_⟩
      intro i hi
      by_cases eq : i = e
      · subst i
        apply flip.trans
        by_cases yes : same e
        · exact iff_of_true (fun he => ok (iff_of_true he yes)) yes
        · exact iff_of_false (fun he => ok (iff_of_false he yes)) yes
      · exact (keep i eq).trans (hf i ((List.mem_cons.mp hi).resolve_left eq))

/-- A finite forest realizes every answer pattern using only two values. -/
theorem Forest.independent [Finite E] (h : Forest g) {a b : A} (ab : a ≠ b) :
    Independent g A := by
  intro same
  obtain ⟨_, ⟨idx⟩⟩ := Finite.exists_equiv_fin E
  obtain ⟨f, hf⟩ := h.realizeList same (List.ofFn idx.symm)
  let code := fun x : Bool => if x then a else b
  have faithful : ∀ x y, code x = code y ↔ x = y := by
    intro x y
    cases x <;> cases y <;> simp [code, ab, Ne.symm ab]
  refine ⟨fun v => code (f v), fun e => (faithful _ _).trans (hf e ?_)⟩
  exact List.mem_ofFn.mpr ⟨idx e, idx.symm_apply_apply e⟩

theorem independent_iff_forest [Finite E] (g : E → V × V) {a b : A} (ab : a ≠ b) :
    Independent g A ↔ Forest g :=
  ⟨Independent.forest, fun h => h.independent ab⟩

#print axioms Independent.forest
#print axioms Forest.toggle
#print axioms Forest.independent
#print axioms independent_iff_forest

end Otherness
