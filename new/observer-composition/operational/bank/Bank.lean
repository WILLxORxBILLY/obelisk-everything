import Origin
namespace Bank
open Origin
set_option autoImplicit false
variable {V : Type} (M : Rows V) (U A : V → Prop)

/-- Start with the queried profiles, adjoining an available actor at an exposed hit. -/
inductive Reach : V → Prop where
  | seed (u : V) : U u → Reach u
  | next (u a : V) : Reach u → A a → M.B u a = true → Reach a

def Guarded (x y : V) := Same M U x y ∧ Same M A x y
def Stable (R : V → V → Prop) :=
  ∀ x y, R x y → ∀ a, A a → R (turn M a x) (turn M a y)
def Safe (R : V → V → Prop) :=
  ∀ x y, R x y → ∀ a, A a → M.B x a = M.B y a ∧
    (M.B x a = true → R (turn M a x) (turn M a y))

theorem column (a x u : V) :
    M.B (turn M a x) u = (M.B x u ^^ (M.B x a && M.B a u)) := by
  unfold turn
  cases h : M.B x a <;> simp [M.lin]

theorem pull (a x y u : V) (hit : M.B u a = true)
    (now : M.B x u = M.B y u)
    (later : M.B (turn M a x) u = M.B (turn M a y) u) : M.B x a = M.B y a := by
  rw [column,column,now,M.sym a u,hit] at later
  cases h : M.B y u <;> cases i : M.B x a <;> cases j : M.B y a <;> simp_all

theorem exact_total (x y : V) :
    Same M (Reach M U A) x y ↔
      ∃ R : V → V → Prop, R x y ∧ (∀ v w, R v w → Same M U v w) ∧ Stable M A R := by
  constructor
  · intro h
    refine ⟨Same M (Reach M U A),h,fun _ _ s u k => s _ (.seed u k),?_⟩
    intro v w s a ha u hu
    rw [column,column,s u hu,M.sym a u]
    cases k : M.B u a with
    | false => simp
    | true => rw [s _ (.next u a hu ha k)]
  · rintro ⟨R,e,i,j⟩ u hu
    induction hu generalizing x y with
    | seed u h => exact i _ _ e u h
    | next u a _ ha k ih => exact pull M _ _ _ _ k (ih _ _ e) (ih _ _ (j _ _ e a ha))

theorem safe_iff (R : V → V → Prop) : Safe M A R ↔
    Stable M A R ∧ (∀ x y, R x y → Same M A x y) := by
  constructor
  · intro s
    refine ⟨?_, fun x y h a ha => (s x y h a ha).1⟩
    intro x y h a ha
    obtain ⟨i,j⟩ := s x y h a ha
    cases z : M.B x a with
    | false => simpa [turn,← i,z] using h
    | true => exact j z
  · rintro ⟨i,j⟩ x y h a ha
    exact ⟨j x y h a ha,fun _ => i x y h a ha⟩

theorem exact_guarded (x y : V) :
    Guarded M U A x y ↔
      ∃ R : V → V → Prop, R x y ∧ (∀ v w, R v w → Same M U v w) ∧ Safe M A R := by
  constructor
  · intro h
    refine ⟨Guarded M U A,h,fun _ _ s => s.1,(safe_iff M A _).mpr ⟨?_,fun _ _ s => s.2⟩⟩
    intro v w s a ha
    constructor
    · intro u hu
      rw [column,column,s.1 u hu,s.2 a ha]
    · intro u hu
      rw [column,column,s.2 u hu,s.2 a ha]
  · rintro ⟨R,e,i,j⟩
    exact ⟨i x y e,((safe_iff M A R).mp j).2 x y e⟩

theorem return_guard (a x : V) :
    M.B (turn M a x) a = M.B x a ∧ turn M a (turn M a x) = x := by
  have h : M.B (turn M a x) a = M.B x a := by simp [column,M.alt]
  refine ⟨h, M.sep _ _ ?_⟩
  intro u
  rw [column,h,column]
  cases M.B x u <;> cases M.B x a <;> cases M.B a u <;> rfl

end Bank
#print axioms Bank.column
#print axioms Bank.pull
#print axioms Bank.exact_total
#print axioms Bank.safe_iff
#print axioms Bank.exact_guarded
#print axioms Bank.return_guard
