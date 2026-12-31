import Mark
open OnlyThoseTwo
namespace Quadratic

variable {V : Type} (F : Frame V) (Q : V → Bool)
def read (d z : V) := Q z ^^ F.B d z
def advance (x d : V) :=
  if read F Q d x then d else F.add d x

theorem calibrated (law : Mark.Polar F Q) (d : V) : Mark.Polar F (read F Q d) := by
  intro x y
  unfold read
  rw [law x y,F.B_add]
  cases Q x <;> cases Q y <;> cases F.B x y <;> cases F.B d x <;> cases F.B d y <;> rfl

theorem stable (law : Mark.Polar F Q) (x : V) (active : ∃ y, F.B x y = true) :
    (∀ y, Q (turn F x y) = Q y) ↔ Q x = true := by
  constructor
  · intro h
    obtain ⟨y,t⟩ := active
    have z := h y
    rw [Mark.transport F Q law,t] at z
    cases e : Q x with
    | true => rfl
    | false => rw [e] at z; cases Q y <;> simp_all
  · intro h y
    rw [Mark.transport F Q law,h]
    simp

theorem closure (law : Mark.Polar F Q) (x y : V) (e : F.B x y = true) :
    Q (F.add x y) = true ↔ Q x = Q y := by
  rw [law x y,e]
  cases Q x <;> cases Q y <;> decide

-- The same formula counts possible ordered first makers and erasing actors.
theorem reversibleEdge (law : Mark.Polar F Q) (a z : V) (p : Q a = false) (m : Q z = true) :
    (Q (F.add z a) = false ∧ F.B a (F.add z a) = true) ↔ F.B a z = true := by
  rw [law z a,m,p,F.symm z a,F.B_add,F.self]
  cases F.B a z <;> decide

theorem fixedType (law : Mark.Polar F Q) (x d : V) :
    Q (advance F Q x d) = Q d := by
  unfold advance read
  split
  · rfl
  · rename_i h
    rw [law d x]
    cases e : Q x <;> cases k : F.B d x <;> simp [e,k] at h ⊢

theorem diagonal (law : Mark.Polar F Q) (x d z : V) :
    read F Q (advance F Q x d) (turn F x z) = read F Q d z := by
  unfold advance
  split
  · rename_i e
    rw [Mark.transport F _ (calibrated F Q law d),e]
    simp
  · rename_i e
    unfold read at *
    rw [Mark.transport F Q law,B_add',Mark.defect F,Mark.defect F x x z,F.self]
    cases h : Q x <;> cases k : F.B d x <;> cases t : F.B x z <;>
      cases a : Q z <;> cases b : F.B d z <;> simp [h,k,t,a,b] at e ⊢

theorem undo (x d : V) : advance F Q x (advance F Q x d) = d := by
  unfold advance read
  by_cases h : (Q x ^^ F.B d x) = true
  · simp [h]
  · simp [h,B_add',F.self,F.back]

-- Observations at named points impose linear orthogonality.
theorem alternatives (d : V) (R : V → Prop) :
    (∀ x, R x → read F Q d x = Q x) ↔ (∀ x, R x → F.B d x = false) := by
  unfold read
  constructor
  · intro h x m
    have g := h x m
    cases a : Q x <;> cases b : F.B d x <;> simp [a,b] at g ⊢
  · intro h x m
    rw [h x m]
    simp

-- Any common chart receiving every possible payload must distinguish its functions.
theorem separatesCharts {S : Type} (code : V → S) (decode : S → V → Bool)
    (chart : V → Prop) (ok : ∀ d, chart d → ∀ z, decode (code d) z = read F Q d z)
    (sep : ∀ a b, (∀ z, F.B a z = F.B b z) → a = b)
    {a b : V} (ma : chart a) (mb : chart b) (k : code a = code b) : a=b := by
  apply sep
  intro z
  have u := ok a ma z
  rw [k,ok b mb z] at u
  unfold read at u
  cases e : Q z <;> simp [e] at u <;> exact u.symm

#print axioms stable
#print axioms closure
#print axioms reversibleEdge
#print axioms fixedType
#print axioms diagonal
#print axioms undo
#print axioms alternatives
#print axioms separatesCharts
end Quadratic
