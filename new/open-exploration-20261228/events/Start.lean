import Std
set_option autoImplicit false
namespace Start

variable {X Y E : Type}
def Forces (ok goal : X → Prop) := (∃ x, ok x) ∧ ∀ x, ok x → goal x
def Happens (r : E → Prop) := ∃ i, r i
def noneDone : E → Prop := fun _ => False

-- Any predicate on expansions, including simultaneous equations and constraints.
theorem erase (ok : (E → Prop) → Prop) :
    Forces ok Happens ↔ (∃ r, ok r) ∧ ¬ok noneDone := by
  constructor
  · rintro ⟨ex,h⟩
    refine ⟨ex, fun n => ?_⟩
    obtain ⟨_,bad⟩ := h _ n
    exact bad
  · rintro ⟨ex,h⟩
    refine ⟨ex, fun r hr => ?_⟩
    apply Classical.byContradiction
    intro empty
    have eq : r=noneDone := by
      funext i
      exact propext ⟨fun ri => empty ⟨i,ri⟩,False.elim⟩
    exact h (eq ▸ hr)

theorem fixed (F : (E → Prop) → (E → Prop)) :
    Forces (fun r => F r = r) Happens ↔
    (∃ r, F r = r) ∧ F noneDone ≠ noneDone := erase _

structure Clause (E : Type) where
  guard : Prop
  requires : E → Prop
  out : E

def Applies (c : Clause E) (r : E → Prop) :=
  c.guard ∧ ∀ i, c.requires i → r i
def Closed (rules : Clause E → Prop) (r : E → Prop) :=
  ∀ c, rules c → Applies c r → r c.out

theorem launch (rules : Clause E → Prop) :
    Forces (Closed rules) Happens ↔ ∃ c, rules c ∧ Applies c noneDone := by
  rw [erase]
  constructor
  · rintro ⟨_,h⟩
    exact Classical.byContradiction fun k => h (fun c hc a => k ⟨c,hc,a⟩)
  · rintro ⟨c,r,a⟩
    exact ⟨⟨fun _ => True,fun _ _ _ => trivial⟩,fun h => h c r a⟩

-- Derive exactly the inevitable individual events, allowing infinite premises.
inductive Ground (rules : Clause E → Prop) : E → Prop where
  | fire (c : Clause E) : rules c → c.guard →
      (∀ i, c.requires i → Ground rules i) → Ground rules c.out

theorem certain (rules : Clause E → Prop) (i : E) :
    Forces (Closed rules) (fun r => r i) ↔ Ground rules i := by
  have closed : Closed rules (Ground rules) :=
    fun c rc a => Ground.fire c rc a.1 a.2
  constructor
  · exact fun h => h.2 _ closed
  · intro g
    refine ⟨⟨_,closed⟩,fun r h => ?_⟩
    induction g with
    | fire c rc q _ ih => exact h c rc ⟨q,ih⟩

theorem invisible (record : X → Y) (evt : X → Prop)
    (x y : X) (same : record x = record y) (off : ¬evt x) (onE : evt y) :
    ¬∃ f : Y → Prop, ∀ z, evt z ↔ f (record z) := by
  rintro ⟨f,h⟩
  apply off
  rw [h,same,← h]
  exact onE

#print axioms erase
#print axioms fixed
#print axioms launch
#print axioms certain
#print axioms invisible
end Start
