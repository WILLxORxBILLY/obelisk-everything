import Graph

/-! The Eight State Theorem. The eight states encode precisely the
unavoidable distinctions between histories in the nine records. -/
namespace ChangeQuestion.Profile
open Return Record Conflict Boundary Graph
set_option autoImplicit false

inductive State where
  | root
  | first (i : I)
  | last (j : I)
  | empty
  deriving DecidableEq

def code : Word → State
  | [] => .root
  | [i] => .first i
  | [i,j] => if i=j then .empty else .last j
  | _ => .empty

def next (p : State) (i : I) : State :=
  match p with
  | .root => .first i
  | .first j => if j=i then .empty else .last i
  | _ => .empty

theorem advance (u : Word) (i : I) : code (u ++ [i]) = next (code u) i := by
  rcases u with _|⟨j,_|⟨k,_|⟨l,u⟩⟩⟩
  · rfl
  · rfl
  · simp only [List.cons_append,List.nil_append,code]; split <;> rfl
  · rfl

end ChangeQuestion.Profile
#print axioms ChangeQuestion.Profile.advance

namespace ChangeQuestion.Profile
open Return Record Conflict Boundary Graph
set_option autoImplicit false

def other (j : I) : I := if j=0 then 1 else 0

theorem different (j : I) : other j ≠ j := by
  unfold other; split
  · subst j; decide
  · exact Ne.symm (by assumption)

def rep : State → Word
  | .root => []
  | .first i => [i]
  | .last j => [other j,j]
  | .empty => [0,0]

theorem section_code (p : State) : code (rep p) = p := by
  cases p <;> simp [rep,code,different]

def relation : State → State → Prop
  | .root, .first _ | .first _, .root => True
  | .root, .last _ | .last _, .root => True
  | .first i, .last j | .last j, .first i => i=j
  | _, _ => False

theorem symm (a b : State) : relation a b → relation b a := by
  cases a <;> cases b <;> simp [relation,eq_comm]

theorem allows {u v : Word} (h : Forward u v) : relation (code u) (code v) := by
  cases h with
  | first => trivial
  | second d => simp [code,d,relation]
  | side d => simp [code,d,relation]

theorem at_root (w : Word) (r : relation .root (code w)) : Edge [] w := by
  rcases w with _|⟨j,_|⟨k,_|⟨l,u⟩⟩⟩
  · exact False.elim r
  · exact .inl (.first _)
  · by_cases d : j=k
    · simp [code,d,relation] at r
    · exact .inl (.second d)
  · exact False.elim r

theorem at_first (i : I) (w : Word) (r : relation (.first i) (code w)) : Edge [i] w := by
  rcases w with _|⟨j,_|⟨k,_|⟨l,u⟩⟩⟩
  · exact .inr (.first _)
  · exact False.elim r
  · by_cases d : j=k
    · simp [code,d,relation] at r
    simp [code,d,relation] at r
    subst i
    exact .inl (.side d)
  · exact False.elim r

theorem at_last (i j : I) (a : i ≠ j) (w : Word) (r : relation (.last j) (code w)) :
    Edge [i,j] w := by
  rcases w with _|⟨k,_|⟨l,_|⟨m,u⟩⟩⟩
  · exact .inr (.second a)
  · change k=j at r
    subst k; exact .inr (.side a)
  · by_cases e : k=l <;> simp [relation,code,e] at r
  · exact False.elim r

theorem lookup (u v : Word) : Apart Nine u v ↔ relation (code u) (code v) := by
  rw [exactly]
  constructor
  · rintro (h|h)
    · exact allows h
    · exact symm _ _ (allows h)
  intro r
  rcases u with _|⟨i,_|⟨j,_|⟨k,w⟩⟩⟩
  · exact at_root _ r
  · exact at_first _ _ r
  · by_cases d : i=j
    · simp [code,d,relation] at r
    · rw [code,ite_eq_right d] at r
      exact at_last _ _ d _ r
  · exact False.elim r

theorem rows (p q : State) (h : ∀ t, relation p t ↔ relation q t) : p=q := by
  have a := h .root
  have b := h (.first 0)
  have c := h (.last 0)
  cases p <;> cases q <;> try rfl
  all_goals simp [relation] at a b c
  all_goals
    rename_i i j
    have d := h (.first i)
    have e := h (.last i)
    simp [relation] at d e <;> grind

theorem equal_iff (u v : Word) :
    code u = code v ↔ ∀ w, Apart Nine u w ↔ Apart Nine v w := by
  constructor
  · intro h w; rw [lookup,lookup,h]
  · intro h
    apply rows
    intro t
    simpa only [lookup,section_code] using h (rep t)

/-- No restriction on how the two stored codes are compared. Even a
completely static representation must have at least eight values. -/
theorem lower {C : Type} (store : Word → C) (read : C → C → Prop)
    (exactly : ∀ u v, Apart Nine u v ↔ read (store u) (store v)) :
    Function.Injective (fun p => store (rep p)) := by
  intro p q h
  change store (rep p) = store (rep q) at h
  have d : code (rep p) = code (rep q) := by
    apply (equal_iff _ _).mpr
    intro w
    rw [exactly,exactly,h]
  simpa [section_code] using d

end ChangeQuestion.Profile
#print axioms ChangeQuestion.Profile.different
#print axioms ChangeQuestion.Profile.section_code
#print axioms ChangeQuestion.Profile.symm
#print axioms ChangeQuestion.Profile.allows
#print axioms ChangeQuestion.Profile.at_root
#print axioms ChangeQuestion.Profile.at_first
#print axioms ChangeQuestion.Profile.at_last
#print axioms ChangeQuestion.Profile.lookup
#print axioms ChangeQuestion.Profile.rows
#print axioms ChangeQuestion.Profile.equal_iff
#print axioms ChangeQuestion.Profile.lower
