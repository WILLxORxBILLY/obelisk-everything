import Profiles

/-!
Changes of comparison class. The only equality imposed on endpoints is that
a repeated label records no change and reversing the comparison does not matter.
No v6 type or multiplication table is used to define or characterize fusion.
-/
namespace Obelisk.Second
open Kind
private theorem ex_kind (p : Kind → Prop) :
    (∃ t, p t) ↔ p I ∨ p O ∨ p D := by
  constructor
  · rintro ⟨_ | _ | _, h⟩
    · exact .inl h
    · exact .inr (.inl h)
    · exact .inr (.inr h)
  · rintro (h | h | h)
    · exact ⟨I,h⟩
    · exact ⟨O,h⟩
    · exact ⟨D,h⟩

private theorem all_kind (p : Kind → Prop) :
    (∀ t, p t) ↔ p I ∧ p O ∧ p D := by
  exact ⟨fun h => ⟨h I, h O, h D⟩, fun ⟨hi,ho,hd⟩ t =>
    match t with | I => hi | O => ho | D => hd⟩

inductive Change | nil | io | od | di deriving DecidableEq, Repr
open Change

def delta : Kind → Kind → Change
  | I, O | O, I => io
  | O, D | D, O => od
  | D, I | I, D => di
  | _, _ => .nil

/-- Which tests of the form "is the label t?" changed answer? -/
def seen : Change → Kind → Bool
  | .nil, _ => false
  | io, t => decide (t ≠ D)
  | od, t => decide (t ≠ I)
  | di, t => decide (t ≠ O)

theorem probe (r s t : Kind) :
    seen (delta r s) t = (decide (r = t) ^^ decide (s = t)) := by
  cases r <;> cases s <;> cases t <;> rfl

theorem same (r s : Kind) : delta r s = .nil ↔ r = s := by
  cases r <;> cases s <;> decide

theorem reversed (r s : Kind) : delta r s = delta s r := by
  cases r <;> cases s <;> rfl

/-- No independent choice of the middle test once the other two are known. -/
theorem even (x : Change) : seen x O = (seen x I ^^ seen x D) := by
  cases x <;> rfl

def pack : Bool → Bool → Change
  | false, false => .nil
  | true, false => io
  | false, true => od
  | true, true => di

theorem recover (x : Change) : pack (seen x I) (seen x D) = x := by
  cases x <;> rfl

/-- An implementation. Its uniqueness will follow from the endpoint law. -/
def fuse (x y : Change) : Change :=
  pack (seen x I ^^ seen y I) (seen x D ^^ seen y D)

theorem fusion_probe (x y : Change) (t : Kind) :
    seen (fuse x y) t = (seen x t ^^ seen y t) := by
  cases x <;> cases y <;> cases t <;> rfl

def Endpoint (m : Change → Change → Change) : Prop :=
  ∀ r s t, m (delta r s) (delta s t) = delta r t

theorem endpoint : Endpoint fuse := by
  intro r s t
  cases r <;> cases s <;> cases t <;> rfl

/-- Each pair can be represented on one chain, including either empty change. -/
theorem chain (x y : Change) :
    ∃ r s t, delta r s = x ∧ delta s t = y := by
  simp only [ex_kind]
  cases x <;> cases y <;> decide

theorem unique_fusion : ∃! m, Endpoint m := by
  refine ⟨fuse, endpoint, ?_⟩
  intro m h
  funext x y
  obtain ⟨r,s,t,rfl,rfl⟩ := chain x y
  exact (h r s t).trans (endpoint r s t).symm

theorem group_laws (x y z : Change) :
    fuse .nil x = x ∧ fuse x .nil = x ∧ fuse x x = .nil ∧
    fuse x y = fuse y x ∧ fuse (fuse x y) z = fuse x (fuse y z) := by
  cases x <;> cases y <;> cases z <;> decide

/-- Parity of the intersection, computed using just the tests above. -/
def other (x y : Change) : Bool :=
  (seen x I && seen y I) ^^ (seen x O && seen y O) ^^ (seen x D && seen y D)

theorem one_common (x y : Change) :
    other x y = true ↔ ∃! t : Kind, seen x t = true ∧ seen y t = true := by
  simp only [ExistsUnique, ex_kind, all_kind]
  cases x <;> cases y <;> decide

theorem activity (x y : Change) :
    other x y = true ↔ x ≠ .nil ∧ y ≠ .nil ∧ x ≠ y := by
  cases x <;> cases y <;> decide

theorem bilinear (x y z : Change) :
    other (fuse x y) z = (other x z ^^ other y z) ∧
    other x (fuse y z) = (other x y ^^ other x z) := by
  cases x <;> cases y <;> cases z <;> decide

theorem separates (x y : Change)
    (h : ∀ z, other x z = other y z) : x = y := by
  have h₁ := h io
  have h₂ := h od
  cases x <;> cases y <;> first | rfl | contradiction

def active (x : Change) : Bool := decide (x ≠ .nil)

def Refines (q : Change → Bool) : Prop :=
  ∀ x y, q (fuse x y) = (q x ^^ q y ^^ other x y)

theorem polarization : Refines active := by
  intro x y
  cases x <;> cases y <;> rfl

/-- Symmetry of all active changes is an additional requirement on a refinement.
Renaming the underlying ports alone leaves each of I, O and D fixed. -/
theorem unique_symmetric (q : Change → Bool) (h : Refines q)
    (ho : q io = q od) (hd : q od = q di) : q = active := by
  have hz := h .nil .nil
  change q .nil = (q .nil ^^ q .nil ^^ false) at hz
  have hx := h io od
  change q di = (q io ^^ q od ^^ true) at hx
  rw [ho, hd] at hx
  have one : q di = true := by simp at hx; exact hx
  have z : q .nil = false := by simp at hz; exact hz
  funext x
  cases x with
  | nil => exact z
  | io => exact ho.trans (hd.trans one)
  | od => exact hd.trans one
  | di => exact one

end Obelisk.Second
#print axioms Obelisk.Second.probe
#print axioms Obelisk.Second.fusion_probe
#print axioms Obelisk.Second.chain
#print axioms Obelisk.Second.unique_fusion
#print axioms Obelisk.Second.group_laws
#print axioms Obelisk.Second.one_common
#print axioms Obelisk.Second.activity
#print axioms Obelisk.Second.bilinear
#print axioms Obelisk.Second.separates
#print axioms Obelisk.Second.polarization
#print axioms Obelisk.Second.unique_symmetric
