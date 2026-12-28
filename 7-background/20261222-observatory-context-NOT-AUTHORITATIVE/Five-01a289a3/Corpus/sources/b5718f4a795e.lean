import BoundaryMatrix

/-! Which part of the boundary record can act back? Include arbitrary
additive operations on the fields (also unnormalised outcome branches),
reference labels, and adaptive control from the whole reduced matrix.
A local boundary operation is an explicit extra capability. -/
namespace TwistStudy.Memory.Auxiliary.Back
open Joint Return

-- Algebraic hypotheses satisfied by real rational channels. We only
-- use linearity, transpose compatibility and trace preservation.
structure Local where
  op : Block → Block
  linear : ∀ D E, op (add D E) = add (op D) (op E)
  scalar : ∀ r D, op (scale r D) = scale r (op D)
  trans : ∀ D, op (transpose D) = transpose (op D)
  norm : ∀ D, trace (op D) = trace D

def idle : Local where
  op := id
  linear := by intros; rfl
  scalar := by intros; rfl
  trans := by intros; rfl
  norm := by intros; rfl

def ReadsValue (L : Local) := contrast (L.op (basis false)) ≠ contrast (L.op (basis true))

theorem preserve (L : Local) (quiet : ¬ ReadsValue L) (D E : Block)
    (h : sameBlock D E) : sameBlock (L.op D) (L.op E) := by
  have eq := Classical.byContradiction (p := contrast (L.op (basis false)) =
    contrast (L.op (basis true))) quiet
  let r := 2 * (E false false - D false false)
  have balance : add (add D (transpose D)) (scale r (basis false)) =
      add (add E (transpose E)) (scale r (basis true)) := by
    obtain ⟨a,b⟩ := h
    unfold trace at a
    unfold contrast at b
    funext i j
    cases i <;> cases j <;> simp [r,add,scale,basis,transpose] <;> grind
  have sum (A B : Block) : contrast (add A B) = contrast A + contrast B := by
    unfold contrast add; grind
  have sym (A : Block) : contrast (transpose A) = contrast A := Rat.add_comm _ _
  have z := congrArg contrast (congrArg L.op balance)
  simp only [L.linear,L.trans,L.scalar,sum,sym,(scaled _ _).2,eq] at z
  exact ⟨by rw [L.norm,L.norm,h.1],by grind⟩

variable {F : Type}
def agree (ρ σ : JointState F) := ∀ i j, sameBlock (ρ i j) (σ i j)
def cross (ρ : JointState F) : Matrix F := fun i j => contrast (ρ i j)

theorem agree_iff (ρ σ : JointState F) :
    agree ρ σ ↔ reduce ρ = reduce σ ∧ cross ρ = cross σ := by
  constructor
  · intro h
    exact ⟨funext fun i => funext fun j => (h i j).1,funext fun i => funext fun j => (h i j).2⟩
  · rintro ⟨a,b⟩ i j
    exact ⟨congrFun (congrFun a i) j,congrFun (congrFun b i) j⟩

structure FieldMap (F : Type) where
  op : Matrix F → Matrix F
  additive : ∀ D E, op (fun i j => D i j + E i j) = fun i j => op D i j + op E i j
def act (T : FieldMap F) (ρ : JointState F) : JointState F :=
  fun i j r s => T.op (fun x y => ρ x y r s) i j

theorem act_agree (T : FieldMap F) (ρ σ : JointState F) (h : agree ρ σ) :
    agree (act T ρ) (act T σ) := by
  have a (r : JointState F) : reduce (act T r) = T.op (reduce r) ∧
      cross (act T r) = T.op (cross r) := by
    unfold reduce trace cross contrast act
    rw [T.additive,T.additive]
    exact ⟨rfl,rfl⟩
  rw [agree_iff,(a ρ).1,(a σ).1,(a ρ).2,(a σ).2]
  rw [agree_iff] at h
  rw [h.1,h.2]; exact ⟨rfl,rfl⟩

inductive Step (F : Type) where
  | field (T : FieldMap F)
  | interact (f : F → Bool)
  | boundary

def advance (L : Local) (ρ : JointState F) : Step F → JointState F
  | .field T => act T ρ
  | .interact f => controlled f ρ
  | .boundary => fun i j => L.op (ρ i j)

theorem keep (L : Local) (q : ¬ ReadsValue L) (ρ σ : JointState F) (h : agree ρ σ)
    (a : Step F) : agree (advance L ρ a) (advance L σ a) := by
  cases a with
  | field T => exact act_agree T ρ σ h
  | interact f =>
    intro i j
    simp only [advance,controlled,sameBlock,tr_shift,co_shift,(h i j).1,(h i j).2,and_self]
  | boundary => exact fun i j => preserve L q _ _ (h i j)

abbrev Plan (F : Type) := List (Matrix F → Step F)
def observeAll (L : Local) (ρ : JointState F) : Plan F → List (Matrix F)
  | [] => [reduce ρ]
  | f::fs => reduce ρ :: observeAll L (advance L ρ (f (reduce ρ))) fs

theorem all_plans (L : Local) (q : ¬ ReadsValue L) (ρ σ : JointState F) (h : agree ρ σ)
    (plan : Plan F) : observeAll L ρ plan = observeAll L σ plan := by
  have e := ((agree_iff _ _).mp h).1
  induction plan generalizing ρ σ with
  | nil => simp [observeAll,e]
  | cons f fs ih =>
    simp only [observeAll,e]
    have k := keep L q ρ σ h (f (reduce σ))
    exact congrArg _ (ih _ _ k ((agree_iff _ _).mp k).1)

theorem product_agree (Y : Matrix F) (D E : Block) (h : sameBlock D E) :
    agree (product Y D) (product Y E) := by
  intro i j
  simp only [product,sameBlock,(scaled _ _).1,(scaled _ _).2,h.1,h.2,and_self]

theorem hidden (L : Local) (q : ¬ ReadsValue L) (Y : Matrix F) (plan : Plan F) :
    observeAll L (product Y (basis false)) plan = observeAll L (product Y (basis true)) plan :=
  all_plans _ q _ _ (product_agree Y _ _ (by unfold sameBlock; decide +kernel)) plan

theorem idle_hidden (Y : Matrix F) (plan : Plan F) :
    observeAll idle (product Y (basis false)) plan = observeAll idle (product Y (basis true)) plan :=
  hidden idle (by unfold ReadsValue; decide +kernel) Y plan
#print axioms preserve
#print axioms act_agree
#print axioms all_plans
#print axioms hidden
#print axioms idle_hidden
end TwistStudy.Memory.Auxiliary.Back
