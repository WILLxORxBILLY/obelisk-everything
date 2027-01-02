import Mathlib.Logic.Function.Basic

/-!
One live input occurrence. Constant subtrees are represented by their
values. Nothing in the syntax restricts the live input to the probe slot.
-/
namespace Obelisk.Recursion.Linear

variable {P : Type*}

structure Laws (s : P → P → P → P) : Prop where
  diag : ∀ a z, s a a z = z
  anchor : ∀ a b, s a b a = a
  sym : ∀ a b z, s a b z = s b a z
  invol : ∀ a b z, s a b (s a b z) = z

inductive Term (P : Type*) where
  | hole
  | left (t : Term P) (b z : P)
  | right (a : P) (t : Term P) (z : P)
  | probe (a b : P) (t : Term P)

def eval (s : P → P → P → P) : Term P → P → P
  | .hole => id
  | .left t b z => fun x => s (eval s t x) b z
  | .right a t z => fun x => s a (eval s t x) z
  | .probe a b t => fun x => s a b (eval s t x)

def ProbeOnly : Term P → Prop
  | .hole => True
  | .left _ _ _ => False
  | .right _ _ _ => False
  | .probe _ _ t => ProbeOnly t

/-- The outermost exchange comes first in the list. -/
def run (s : P → P → P → P) : List (P × P) → P → P
  | [] => id
  | (a,b) :: l => fun x => s a b (run s l x)

variable {s : P → P → P → P}

theorem run_bijective (h : Laws s) (l : List (P × P)) : Function.Bijective (run s l) := by
  induction l with
  | nil => exact Function.bijective_id
  | cons p l ih =>
    obtain ⟨a,b⟩ := p
    have e : Function.Involutive (s a b) := h.invol a b
    exact e.bijective.comp ih

theorem probe_word (t : Term P) (ok : ProbeOnly t) : ∃ l, eval s t = run s l := by
  induction t with
  | hole => exact ⟨[],rfl⟩
  | left _ _ _ _ | right _ _ _ _ => exact False.elim ok
  | probe a b t ih =>
    obtain ⟨l,hl⟩ := ih ok
    exact ⟨(a,b)::l, by simp only [eval,run,hl]⟩

/-- If b = z the map is constant. Otherwise b and z collide. -/
theorem anchor_collision [Nontrivial P] (h : Laws s) (b z : P) :
    ¬ Function.Injective (fun x => s x b z) := by
  intro hi
  by_cases e : b = z
  · subst z
    obtain ⟨x,hx⟩ := exists_ne b
    apply hx
    apply hi
    exact (h.sym x b b).trans ((h.anchor b x).trans (h.diag b b).symm)
  · exact e (hi ((h.diag b z).trans (h.anchor z b).symm))

private theorem collision_after [Nontrivial P] (h : Laws s) (b z : P) {f : P → P}
    (sur : Function.Surjective f) : ¬ Function.Injective (fun x => s (f x) b z) := by
  intro hi
  apply anchor_collision h b z
  intro x y hxy
  obtain ⟨u,rfl⟩ := sur x
  obtain ⟨v,rfl⟩ := sur y
  exact congrArg f (hi hxy)

theorem injective_probe [Nontrivial P] (h : Laws s) (t : Term P)
    (hi : Function.Injective (eval s t)) : ProbeOnly t := by
  induction t with
  | hole => trivial
  | left t b z ih =>
    have it : Function.Injective (eval s t) := fun _ _ e => hi (congrArg (fun x => s x b z) e)
    obtain ⟨l,hl⟩ := probe_word (s := s) t (ih it)
    have sur : Function.Surjective (eval s t) := hl.symm ▸ (run_bijective h l).2
    exact collision_after h b z sur hi
  | right a t z ih =>
    have it : Function.Injective (eval s t) := fun _ _ e => hi (congrArg (fun x => s a x z) e)
    obtain ⟨l,hl⟩ := probe_word (s := s) t (ih it)
    have sur : Function.Surjective (eval s t) := hl.symm ▸ (run_bijective h l).2
    apply collision_after h a z sur
    intro x y e
    exact hi ((h.sym a _ z).trans (e.trans (h.sym _ a z)))
  | probe a b t ih => exact ih (fun _ _ e => hi (congrArg (s a b) e))

theorem bijective_iff_probe [Nontrivial P] (h : Laws s) (t : Term P) :
    Function.Bijective (eval s t) ↔ ProbeOnly t := by
  refine ⟨fun hb => injective_probe h t hb.1, fun ok => ?_⟩
  obtain ⟨l,hl⟩ := probe_word (s := s) t ok
  rw [hl]
  exact run_bijective h l

theorem single_use_iff_word [Nontrivial P] (h : Laws s) (f : P → P) :
    (Function.Injective f ∧ ∃ t : Term P, f = eval s t) ↔
    ∃ l : List (P × P), f = run s l := by
  constructor
  · rintro ⟨hi,t,rfl⟩
    exact probe_word t (injective_probe h t hi)
  · rintro ⟨l,rfl⟩
    refine ⟨(run_bijective h l).1,?_⟩
    induction l with
    | nil => exact ⟨.hole,rfl⟩
    | cons p l ih =>
      obtain ⟨a,b⟩ := p
      obtain ⟨t,ht⟩ := ih
      exact ⟨.probe a b t, by simp only [eval,run,ht]⟩

end Obelisk.Recursion.Linear
#print axioms Obelisk.Recursion.Linear.anchor_collision
#print axioms Obelisk.Recursion.Linear.injective_probe
#print axioms Obelisk.Recursion.Linear.bijective_iff_probe
#print axioms Obelisk.Recursion.Linear.single_use_iff_word
