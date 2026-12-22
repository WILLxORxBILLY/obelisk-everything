import LiveCoupling

/-! No prescribed replacement or parity. Test a two-output device on
one input. Can its comparison differ actively from the previous one?
The field-specific reading follows. A live handoff additionally needs
distinct outputs, because the product of coincident inputs echoes them. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def Fresh (u v : Term) :=
  ∃ i b, other (symbol i) (compare (output u) (output v) i b) = true
def Productive (u v : Term) := ∃ i b,
  other (output u i b) (output v i b) = true ∧
  other (symbol i) (compare (output u) (output v) i b) = true
def FieldLaw (u v : Term) :=
  ∃ d, ∀ i b, compare (output u) (output v) i b = symbol (answer i b d)
def Faithful (f h : Row) := ∀ i b j c,
    f i b = f j c → h i b = h j c → i = j ∧ b = c

theorem productive_class (u v : Term) :
    Productive u v ↔ (run 1 2 0 u = 3 ∧ (run 1 2 0 v = 1 ∨ run 1 2 0 v = 2)) ∨
      (run 1 2 0 v = 3 ∧ (run 1 2 0 u = 1 ∨ run 1 2 0 u = 2)) := by
  unfold Productive compare
  rw [forms,forms]
  generalize run 1 2 0 u = a
  generalize run 1 2 0 v = t
  revert a t; decide +kernel

theorem productive_faithful (u v : Term) (h : Productive u v) :
    Faithful (output u) (output v) ∧ (Sensitive (output u) ∨ Sensitive (output v)) := by
  rw [productive_class] at h
  rw [depends_on_both,depends_on_both,forms,forms]
  generalize run 1 2 0 u = a at *
  generalize run 1 2 0 v = t at *
  revert a t
  unfold Faithful
  decide +kernel

theorem fresh_iff (u v : Term) : Fresh u v ↔ FieldLaw u v := by
  constructor
  · intro h
    unfold Fresh compare at h
    unfold FieldLaw compare
    rw [forms,forms] at h ⊢
    generalize run 1 2 0 u = a at *
    generalize run 1 2 0 v = t at *
    revert a t; decide +kernel
  · rintro ⟨d,h⟩
    exact ⟨0,false,by rw [h]; cases d <;> decide⟩

theorem minimal (u v : Term) : Productive u v ↔
    Rich (output u) (output v) ∧ (Sensitive (output u) ∨ Sensitive (output v)) :=
  ⟨fun h => ⟨faithful_rich _ _ (productive_faithful u v h).1,(productive_faithful u v h).2⟩,
    by
      rintro ⟨h,d⟩
      rw [productive_class]
      rw [depends_on_both,depends_on_both] at d
      rcases d with a|a
      · exact .inl ⟨a,by have n := mt (loss u v a) (fun k => k h); exact (by decide : ∀ k : Field, ¬(k = 0 ∨ k = 3) → k = 1 ∨ k = 2) _ n⟩
      · have p : Rich (output v) (output u) := by
          rintro ⟨code,k⟩
          exact h ⟨code,fun i b j c e => (k i b j c e).symm⟩
        exact .inr ⟨a,by have n := mt (loss v u a) (fun k => k p); exact (by decide : ∀ k : Field, ¬(k = 0 ∨ k = 3) → k = 1 ∨ k = 2) _ n⟩⟩

theorem duplicate : Fresh .first .first ∧ ¬Productive .first .first := by
  exact ⟨⟨0,false,rfl⟩,mt (productive_class _ _).mp (by decide)⟩

-- A single changed coordinate, dependence on both inputs and a retained
-- participant already force a fresh response, for every active pair.
theorem held (u : Term) (a : Sensitive (output u)) :
    (∀ i b, output u i b = symbol i) ∧ Productive u .second ∧ Productive .first u := by
  have e := (depends_on_both u).mp a
  refine ⟨?_,(productive_class _ _).mpr (.inl ⟨e,.inr rfl⟩),
    (productive_class _ _).mpr (.inr ⟨e,.inl rfl⟩)⟩
  rw [forms,e]; exact fun _ _ => rfl

theorem exchange_test (u v : Term) (e : Fresh u v) :
    ∀ i b, compare (output u) (output v) i b ≠ compare (output u) (output v) i (!b) := by
  obtain ⟨d,h⟩ := (fresh_iff _ _).mp e
  intro i b
  rw [h,h]
  exact fun a => (by decide : ∀ b : Bool, b ≠ !b) b
    ((unique_color _ _ _ _).mp (symbol_inj _ _ a))

-- Any such device applied to an attainable current pair gives a
-- separating experiment over every doubled write.
def DeviceRead (g : Moves) (x : Point) (s : Label) (b : Bool) (u v : Term) :=
  Recovers (observe g x (s := s)) (fun h => compare (output u) (output v)
    h.last (color b h.path))

theorem device_iff {g : Moves} {x : Point} (p : Base g x) (alt : Fixed g x ∨ Double g x)
    (s : Label) (b : Bool) (u v : Term) (h : Fresh u v) :
    DeviceRead g x s b u v ↔ Fixed g x := by
  obtain ⟨d,l⟩ := (fresh_iff _ _).mp h
  have eq : DeviceRead g x s b u v ↔ Solves g x s b (follow d) := by
    unfold DeviceRead Solves reply follow
    rw [criterion,criterion]
    constructor
    · intro a y z e
      have k := a y z e
      rw [l,l] at k
      exact symbol_inj _ _ k
    · intro a y z e; rw [l,l,a y z e]
  rw [eq,policy_iff p alt]
  exact or_iff_left (follows d).2

#print axioms productive_class
#print axioms duplicate
#print axioms productive_faithful
#print axioms fresh_iff
#print axioms minimal
#print axioms held
#print axioms exchange_test
#print axioms device_iff
end TwistStudy.Memory.React.Formation.Handoff
