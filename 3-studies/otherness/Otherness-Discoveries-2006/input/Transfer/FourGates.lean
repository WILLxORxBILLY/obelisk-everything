import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Ring.Int.Defs

/-! Both registers use the same orbit unit T. Classify the ordered pairs
of two advances and two controlled displacements on the integer orbit. -/
namespace Obelisk.Transfer.FourGates

abbrev Point := ℤ × ℤ

inductive Gate where
  | Vx | Vy | Uxy | Uyx
  deriving DecidableEq

open Gate

def step (g : Gate) (p : Point) : Point :=
  match g with
  | Vx => (p.1+1,p.2)
  | Vy => (p.1,p.2+1)
  | Uxy => (p.1,p.2+2*p.1)
  | Uyx => (p.1+2*p.2,p.2)

def undo (g : Gate) (p : Point) : Point :=
  match g with
  | Vx => (p.1-1,p.2)
  | Vy => (p.1,p.2-1)
  | Uxy => (p.1,p.2-2*p.1)
  | Uyx => (p.1-2*p.2,p.2)

def act (g : Gate) : Equiv.Perm Point where
  toFun := step g
  invFun := undo g
  left_inv := by intro p; cases g <;> simp [step,undo]
  right_inv := by intro p; cases g <;> simp [step,undo]

def K (g h : Gate) := act g * act h * (act g)⁻¹ * (act h)⁻¹

def Chain (g h : Gate) :=
  (g = Vx ∧ h = Uxy) ∨ (g = Uxy ∧ h = Vx) ∨
  (g = Vy ∧ h = Uyx) ∨ (g = Uyx ∧ h = Vy)

def Feedback (g h : Gate) := (g = Uxy ∧ h = Uyx) ∨ (g = Uyx ∧ h = Uxy)

def response (g h : Gate) (p : Point) : Point :=
  match g,h with
  | Uxy,Vx => (p.1,p.2+2)
  | Vx,Uxy => (p.1,p.2-2)
  | Uyx,Vy => (p.1+2,p.2)
  | Vy,Uyx => (p.1-2,p.2)
  | Uxy,Uyx => (-3*p.1+8*p.2,-8*p.1+21*p.2)
  | Uyx,Uxy => (21*p.1-8*p.2,8*p.1-3*p.2)
  | _,_ => p

theorem table (g h : Gate) (p : Point) : K g h p = response g h p := by
  change step g (step h (undo g (undo h p))) = _
  obtain ⟨x,y⟩ := p
  cases g <;> cases h <;> simp [step,undo,response] <;> omega

theorem quiet_iff (g h : Gate) : K g h = 1 ↔ Commute (act g) (act h) := by
  rw [K,mul_inv_eq_one,mul_inv_eq_iff_eq_mul]
  rfl

theorem active_iff (g h : Gate) : K g h ≠ 1 ↔ Chain g h ∨ Feedback g h := by
  constructor
  · intro nz
    by_contra bad
    apply nz
    apply Equiv.ext
    intro p
    rw [table]
    cases g <;> cases h <;> first | rfl | simp [Chain,Feedback] at bad
  · intro which eq
    have e := DFunLike.congr_fun eq (1,0)
    rw [table] at e
    cases g <;> cases h <;> first | exact (by decide : ¬ _ ) e | simp [Chain,Feedback] at which

theorem commute_iff (g h : Gate) :
    Commute (act g) (act h) ↔ ¬Chain g h ∧ ¬Feedback g h := by
  rw [← quiet_iff,← not_or,← active_iff,not_ne_iff]

theorem feedback_witness (g h : Gate) (cross : Feedback g h) :
    K g h (act g (1,0)) ≠ act g (K g h (1,0)) ∧
    K g h (act h (1,0)) ≠ act h (K g h (1,0)) := by
  rcases cross with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide

theorem feedback_fails (g h : Gate) (cross : Feedback g h) :
    ¬Commute (K g h) (act g) ∧ ¬Commute (K g h) (act h) := by
  obtain ⟨a,b⟩ := feedback_witness g h cross
  exact ⟨fun eg => a (DFunLike.congr_fun eg.eq (1,0)),
    fun eh => b (DFunLike.congr_fun eh.eq (1,0))⟩

theorem chain_central (g h : Gate) (c : Chain g h) :
    Commute (K g h) (act g) ∧ Commute (K g h) (act h) := by
  rcases c with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  all_goals
    constructor <;> apply Equiv.ext <;> intro p <;>
      simp only [Equiv.Perm.mul_apply,table] <;>
      simp [response,act,step]; omega

/-- The Unique Chain Theorem. -/
theorem unique_chain (g h : Gate) :
    (K g h ≠ 1 ∧ Commute (K g h) (act g) ∧ Commute (K g h) (act h)) ↔ Chain g h := by
  constructor
  · rintro ⟨nz,central,_⟩
    exact ((active_iff g h).mp nz).resolve_right
      (fun c => (feedback_fails g h c).1 central)
  · exact fun c => ⟨(active_iff g h).mpr (.inl c),chain_central g h c⟩

end Obelisk.Transfer.FourGates
#print axioms Obelisk.Transfer.FourGates.table
#print axioms Obelisk.Transfer.FourGates.commute_iff
#print axioms Obelisk.Transfer.FourGates.feedback_witness
#print axioms Obelisk.Transfer.FourGates.feedback_fails
#print axioms Obelisk.Transfer.FourGates.unique_chain
