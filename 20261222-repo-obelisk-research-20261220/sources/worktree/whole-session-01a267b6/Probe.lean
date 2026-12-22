import Obelisk.Readings.PortRecovery
namespace Session
#print axioms Obelisk.recovery_iff_constant_on_fibres
abbrev Axis := Fin 16
def dot (a b : Nat) : Bool :=
  let x := a &&& b
  (x.testBit 0 ^^ x.testBit 1 ^^ x.testBit 2 ^^ x.testBit 3)
def row (a : Nat) (x y : Axis) : Bool :=
  let u := a % 16
  dot u y.val ^^ dot (a/16) x.val ^^ (u != 0 && x.val != 0 && u != x.val)
def literal (xs : List Nat) (x y : Axis) :=
  xs.foldl (fun b a => b ^^ row a x y) false
def answer (xs : List Nat) := xs.foldl (fun a b => a ^^^ b) 0
def left : List Nat := [1,3,5]
def right : List Nat := [23,9,11,13,15]
def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x
theorem agreement : literal left = literal right := by
  have h : ∀ x y : Axis, literal left x y = literal right x y := by decide +kernel
  exact funext fun x => funext (h x)
theorem answers : answer left = 7 ∧ answer right = 23 := by decide +kernel
theorem lost : ¬ Recovers literal answer := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e := h left right agreement
  rw [answers.1,answers.2] at e
  contradiction

theorem criterion {X Y Z W : Type} (r : X → Y) (f : X → Z) (t : X → W) :
    Recovers (fun x => (r x, f x)) t ↔
    ∀ x y, r x = r y → f x = f y → t x = t y := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.mk.injEq, and_imp]

def sample (i : Axis) : List Nat :=
  match i.val with
  | 0 => [1, 3, 5]
  | 1 => [23, 9, 11, 13, 15]
  | 2 => [32, 3, 4, 8, 9, 12, 13]
  | 3 => [50, 3, 6, 9, 10, 13, 14]
  | 4 => [64, 2, 5, 8, 9, 10, 11]
  | 5 => [84, 5, 6, 9, 11, 12, 14]
  | 6 => [97, 2, 4, 10, 11, 12, 13]
  | 7 => [112, 1, 6, 8, 11, 13, 14]
  | 8 => [128, 2, 4, 6, 7]
  | 9 => [151, 8, 10, 12, 14]
  | 10 => [160, 3, 4, 10, 11, 14, 15]
  | 11 => [178, 3, 6, 8, 11, 12, 15]
  | 12 => [192, 2, 5, 12, 13, 14, 15]
  | 13 => [212, 5, 6, 8, 10, 13, 15]
  | 14 => [225, 2, 4, 8, 9, 14, 15]
  | _ => [240, 1, 6, 9, 10, 12, 15]

set_option maxHeartbeats 5000000 in
theorem common (i : Axis) : literal (sample i) = literal left := by
  have h : ∀ j x y : Axis, literal (sample j) x y = literal left x y := by decide +kernel
  exact funext fun x => funext (h i x)

theorem sharp {Z : Type} (f : Axis → Z) :
    Recovers (fun i => (literal (sample i), f i)) (fun i => answer (sample i)) ↔
    ∀ i j, f i = f j → i = j := by
  rw [criterion (fun i => literal (sample i)) f (fun i => answer (sample i))]
  have sep : ∀ i j : Axis, answer (sample i) = answer (sample j) → i = j := by decide +kernel
  constructor
  · exact fun h i j e => sep i j (h i j ((common i).trans (common j).symm) e)
  · exact fun h i j _ e => congrArg (fun k => answer (sample k)) (h i j e)
def hidden : List Nat := [18,4,6,8,10,12,14]
theorem masquerade : literal hidden = literal [0] ∧ answer hidden = 16 ∧ answer [0] = 0 := by
  have h : ∀ x y : Axis, literal hidden x y = literal [0] x y := by decide +kernel
  exact ⟨funext fun x => funext (h x), by decide +kernel⟩
theorem consistencyLost :
    ¬ Recovers literal (fun xs => literal xs = literal [answer xs]) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e := h hidden [0] masquerade.1
  rw [masquerade.2.1,masquerade.2.2,masquerade.1] at e
  have z : literal [0] = literal [16] := Eq.mpr e rfl
  have neq : literal [0] 1 0 ≠ literal [16] 1 0 := by decide +kernel
  exact neq (congrFun (congrFun z 1) 0)
end Session
#print axioms Session.consistencyLost
#print axioms Session.agreement
#print axioms Session.answers
#print axioms Session.lost
#print axioms Session.sharp
