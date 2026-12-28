import ForceDictionary
open ObeliskUnified ObeliskDictionary
namespace Preservation
variable {X R Y Z : Type}

theorem append_keeps {r : X → R} {q : X → Y} (ok : Covers r q) (extra : X → Z) :
    Covers (fun x => (r x, extra x)) q :=
  fun x y h => ok x y (congrArg Prod.fst h)

theorem no_repair {r : X → R} {q : X → Y} (bad : ¬ Covers r q) (f : R → Z) :
    ¬ Covers (fun x => f (r x)) q :=
  fun ok => bad (fun x y h => ok x y (congrArg f h))

-- Start at any available state. Zero further actions is the empty suffix
-- of F20. There is no identity action added to the alphabet.
inductive Path (E : X → X → Prop) (x : X) : X → Prop
| nil : Path E x x
| more {y z : X} : Path E x y → E y z → Path E x z

abbrev Cases (E : X → X → Prop) := {p : X × X // Path E p.1 p.2}
def Pool (E : X → X → Prop) (r : X → R) (q : X → Y) :=
  Covers (fun i : Cases E => r i.val.2) (fun i => q i.val.1)

theorem pool_iff (E : X → X → Prop) (r : X → R) (q : X → Y) :
    Pool E r q ↔ Covers r q ∧ ∀ x y, E x y → q x = q y := by
  constructor
  · intro h
    exact ⟨fun x y e => h ⟨(x,x),.nil⟩ ⟨(y,y),.nil⟩ e,
      fun x y e => h ⟨(x,y),.more .nil e⟩ ⟨(y,y),.nil⟩ rfl⟩
  · rintro ⟨h,k⟩
    have survives : ∀ x y, Path E x y → q x = q y := by
      intro x y p
      induction p with
      | nil => rfl
      | more _ edge ih => exact ih.trans (k _ _ edge)
    intro i j eq
    exact (survives _ _ i.property).trans
      ((h _ _ eq).trans (survives _ _ j.property).symm)

-- Removing any set of continuations cannot invalidate this requirement.
theorem restrict_pool {E E' : X → X → Prop} {r : X → R} {q : X → Y}
    (h : Pool E r q) (sub : ∀ x y, E' x y → E x y) : Pool E' r q :=
  (pool_iff _ _ _).mpr ⟨((pool_iff _ _ _).mp h).1,
    fun x y e => ((pool_iff _ _ _).mp h).2 x y (sub x y e)⟩

-- Any test of a final record on a given family of traces. If it already
-- succeeds on the empty suffix it cannot require execution. Existence is
-- necessary to avoid vacuity when claiming a nonempty successful route.
theorem need_nonempty {A : Type} (r : List A → X → R) (q : X → Y)
    (ok : ∃ w, Covers (r w) q) :
    ((∃ w, Covers (r w) q) ∧ ∀ w, Covers (r w) q → w ≠ []) ↔
      ¬ Covers (r []) q := by
  constructor
  · exact fun h empty => h.2 [] empty rfl
  · exact fun bad => ⟨ok, fun _ h e => bad (e ▸ h)⟩

#print axioms append_keeps
#print axioms no_repair
#print axioms pool_iff
#print axioms restrict_pool
#print axioms need_nonempty
end Preservation
