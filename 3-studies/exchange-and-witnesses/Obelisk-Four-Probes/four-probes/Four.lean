import Std
/-! The actual table and a control. No counting or threshold premises. -/
set_option autoImplicit false
namespace Four

def diff {X : Type} (D : X → X → Bool) (a b t : X) : Bool :=
  xor (D a t) (D b t)

theorem endpoint {X : Type} (D : X → X → Bool) (a b : X)
    (edge : D a b = true) (off : D b b = false) : diff D a b b = true := by
  simp [diff,edge,off]

/-- The minimal edge has no single original representative.
The two probes together suffice to refute every one. -/
theorem twoPoint :
    let D := fun a b : Bool => xor a b
    D false true = true ∧ (∀ t, ∃ z, D z t = diff D false true t) ∧
      ¬∃ z, ∀ t, D z t = diff D false true t := by decide

/-- The triangle uses ordinary inequality. A single original realizes the entire target. -/
theorem triangle :
    let D := fun a b : Fin 3 => a != b
    D 0 1 = true ∧ ∀ t, D 2 t = diff D 0 1 t := by decide

/-- Same convention as balance/audit.py, with bits 0,1,2 in the second word. -/
abbrev Idx := Fin 64
def perm (v : Nat) : Nat := if v == 1 then 2 else if v == 2 then 3 else if v == 3 then 1 else v
def form (twist : Bool) (n : Nat) : Bool :=
  let v := n % 8
  let d := n / 8 &&& (if twist then perm v else v)
  (d ^^^ (d >>> 1) ^^^ (d >>> 2)) % 2 == 1
def table (twist : Bool) (a b : Idx) : Bool :=
  xor (xor (form twist a.val) (form twist b.val)) (form twist (a.val ^^^ b.val))
def D := table true
def F := diff D 4 39

set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

theorem untwisted : table false 4 39 = true ∧
    ∀ t, table false 35 t = diff (table false) 4 39 t := by decide +kernel

theorem actual : D 4 39 = true ∧ F 5 = true ∧ F 8 = true ∧ F 16 = true ∧ F 21 = true ∧
    F 7 = true ∧ F 36 = true ∧ F 1 = false ∧ F 2 = false ∧ F 33 = false ∧ F 34 = false := by
  decide +kernel

theorem incompatibility : ¬∃ z,
    D z 5 = F 5 ∧ D z 8 = F 8 ∧ D z 16 = F 16 ∧ D z 21 = F 21 := by
  decide +kernel

theorem eachDeletion :
    (D 2 8 = F 8 ∧ D 2 16 = F 16 ∧ D 2 21 = F 21) ∧
    (D 14 5 = F 5 ∧ D 14 16 = F 16 ∧ D 14 21 = F 21) ∧
    (D 13 5 = F 5 ∧ D 13 8 = F 8 ∧ D 13 21 = F 21) ∧
    (D 34 5 = F 5 ∧ D 34 8 = F 8 ∧ D 34 16 = F 16) := by decide +kernel

theorem twoRows : ∀ t, F t = xor (D 7 t) (D 36 t) := by decide +kernel

/-- A one-bit decoder knows only its input, with no probe identity. -/
theorem noUnary (z : Idx) (g : Bool → Bool) (h : ∀ t, g (D z t) = F t) : False := by
  have sil : ∀ i, D i 0 = false := by decide +kernel
  have hf : g false = false := by simpa only [sil, show F 0 = false by decide] using h 0
  have ht : g true = true := by
    have e := h 5
    rw [show F 5 = true by decide] at e
    cases wz : D z 5 <;> rw [wz] at e
    · rw [hf] at e; contradiction
    · exact e
  have id (t : Idx) : D z t = F t := by
    have e := h t
    cases wz : D z t <;> simpa only [wz,hf,ht] using e
  exact incompatibility ⟨z,id 5,id 8,id 16,id 21⟩

/-- A table entry, not a count, routes the target to two different rows. -/
theorem split : ∀ t,
    F t = (if D 32 t then !(D 1 t) else D 2 t) ∧
    D 33 t = xor (D 1 t) (D 32 t) ∧ D 34 t = xor (D 2 t) (D 32 t) := by
  decide +kernel

def s (b : Bool) : Int := if b then -1 else 1
theorem signed (t : Idx) :
    2 * s (F t) = -s (D 1 t) + s (D 2 t) + s (D 33 t) + s (D 34 t) := by
  obtain ⟨f,a,b⟩ := split t
  rw [f,a,b]
  cases D 1 t <;> cases D 2 t <;> cases D 32 t <;> decide

end Four
#print axioms Four.endpoint
#print axioms Four.twoPoint
#print axioms Four.triangle
#print axioms Four.untwisted
#print axioms Four.actual
#print axioms Four.incompatibility
#print axioms Four.eachDeletion
#print axioms Four.twoRows
#print axioms Four.noUnary
#print axioms Four.split
#print axioms Four.signed
