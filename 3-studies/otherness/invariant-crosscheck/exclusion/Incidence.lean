-- Inputs are two types and two endpoint maps. Parallel records are allowed.
namespace Incidence
structure Net where
  Point : Type
  Record : Type
  left : Record → Point
  right : Record → Point

namespace Net
variable (N : Net)
def links (x y : N.Point) := ∃ e, (N.left e = x ∧ N.right e = y) ∨
                                      (N.left e = y ∧ N.right e = x)
def clean := ∀ e, N.left e ≠ N.right e

theorem flip {x y : N.Point} (e : N.links x y) : N.links y x := by
  obtain ⟨r,h⟩ := e
  exact ⟨r,h.symm⟩

theorem silent (d : N.clean) (x : N.Point) : ¬ N.links x x := by
  rintro ⟨e,h|h⟩ <;> exact d e (h.1.trans h.2.symm)

-- Question about existing records. No proposed operation is part of a net.
def covered (x y : N.Point) := ∀ t, N.links x t → N.links y t
def strict (x y : N.Point) := N.covered x y ∧ ¬ N.covered y x
def safe (R : N.Point → N.Point → Prop) :=
  ∀ x y a b, R x a → R y b → N.links x y → N.links a b

theorem self (x : N.Point) : N.covered x x := fun _ h => h
theorem chain {x y z : N.Point} (p : N.covered x y) (q : N.covered y z) :
    N.covered x z := fun t h => q t (p t h)

theorem largest (R : N.Point → N.Point → Prop) (r : ∀ t, R t t) :
    N.safe R ↔ ∀ x y, R x y → N.covered x y := by
  constructor
  · exact fun h x y a t e => h x t y t a (r t) e
  · intro h x y a b u v e
    exact N.flip (h y b v a (N.flip (h x a u y e)))

theorem compatible : N.safe N.covered :=
  (N.largest _ N.self).mpr (fun _ _ h => h)

theorem conflict (d : N.clean) {x y : N.Point} (p : N.links x y)
    (a : N.Point) (l : N.covered x a) (r : N.covered y a) : False :=
  N.silent d a (N.compatible x y a a l r p)

theorem incomparable (d : N.clean) {x y : N.Point} (p : N.links x y) :
    ¬ N.covered x y ∧ ¬ N.covered y x :=
  ⟨fun h => N.silent d y (h y p),fun h => N.silent d x (h x (N.flip p))⟩

theorem identity : N.safe Eq := by
  rintro _ _ _ _ rfl rfl h
  exact h

-- Add one explicit record with just one pre-existing endpoint.
def leaf (x : N.Point) : Net where
  Point := Option N.Point
  Record := Option N.Record
  left
    | none => some x
    | some e => some (N.left e)
  right
    | none => none
    | some e => some (N.right e)

theorem leafClean (d : N.clean) (x : N.Point) : (N.leaf x).clean := by
  intro e
  cases e with
  | none => exact fun h => by cases h
  | some e => exact fun h => d e (Option.some.inj h)

theorem old (x a b : N.Point) :
    (N.leaf x).links (some a) (some b) ↔ N.links a b := by
  constructor
  · rintro ⟨_ | e,h⟩
    · simp [leaf] at h
    · exact ⟨e,by simpa [leaf] using h⟩
  · rintro ⟨e,h⟩
    exact ⟨some e,by simpa [leaf] using h⟩

theorem new (x a : N.Point) :
    (N.leaf x).links (some a) none ↔ x = a := by
  constructor
  · rintro ⟨_ | e,h⟩
    · simpa [leaf] using h
    · simp [leaf] at h
  · intro h
    exact ⟨none,Or.inl ⟨congrArg some h,rfl⟩⟩

theorem fragility (x y : N.Point) :
    (N.leaf x).covered (some x) (some y) ↔ x = y := by
  constructor
  · exact fun h => (N.new x y).mp (h none ((N.new x x).mpr rfl))
  · rintro rfl
    exact (N.leaf x).self _
end Net
end Incidence

namespace Incidence
-- Conditional comparison of descriptions, not an assumption about reality.
def Stable (R : (N : Net) → N.Point → N.Point → Prop) :=
  ∀ N : Net, N.clean → ∀ x y, R N x y → R (N.leaf x) (some x) (some y)

theorem rigidity (R : (N : Net) → N.Point → N.Point → Prop)
    (r : ∀ N : Net, N.clean → ∀ x, R N x x)
    (s : ∀ N : Net, N.clean → N.safe (R N))
    (p : Stable R) (N : Net) (h : N.clean) (x y : N.Point) :
    R N x y ↔ x = y := by
  constructor
  · intro k
    have d := N.leafClean h x
    exact (N.fragility x y).mp (((N.leaf x).largest _ (r _ d)).mp
      (s _ d) _ _ (p N h x y k))
  · rintro rfl
    exact r N h x

-- Every prescribed preorder can occur inside the structural test.
namespace Encoding
variable {I : Type} (P : I → I → Prop)
def diagram : Net where
  Point := Sum I I
  Record := {p : I × I // P p.1 p.2}
  left e := .inl e.val.2
  right e := .inr e.val.1

theorem clean : (diagram P).clean := by
  intro e h
  cases h

theorem cross (x t : I) : (diagram P).links (.inl x) (.inr t) ↔ P t x := by
  constructor
  · rintro ⟨⟨⟨a,b⟩,h⟩,k⟩
    simp [diagram] at k
    exact k.1 ▸ k.2 ▸ h
  · intro e
    exact ⟨⟨(t,x),e⟩,.inl ⟨rfl,rfl⟩⟩

theorem induced (r : ∀ x, P x x) (t : ∀ a b c, P a b → P b c → P a c)
    (x y : I) : (diagram P).covered (.inl x) (.inl y) ↔ P x y := by
  constructor
  · exact fun h => (cross P y x).mp (h _ ((cross P x x).mpr (r x)))
  · intro h z e
    cases z with
    | inl a => obtain ⟨_,g⟩ := e; simp [diagram] at g
    | inr a => exact (cross P y a).mpr (t a x y ((cross P x a).mp e) h)
end Encoding
end Incidence
#print axioms Incidence.Net.largest
#print axioms Incidence.Net.conflict
#print axioms Incidence.Net.old
#print axioms Incidence.Net.fragility
#print axioms Incidence.rigidity
#print axioms Incidence.Encoding.induced
