import Return
namespace Continuing
open Compatibility
open Moving (compose active axis)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul aa gmul_assoc)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X name state step)
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

abbrev Law := G → G → G
def run (f : Law) (u : G) : List G → G
  | [] => u
  | v :: w => run f (f u v) w
def live (u : G) : List G → Prop
  | [] => True
  | v :: w => active u v ∧ live (gmul v u) w
def ordinary (u : G) (w : List G) := run (compose true) u w
def execute (x : X) : List G → X
  | [] => x
  | v :: w => execute (step v x) w
def primitive (w : List G) := ∀ v ∈ w, aa v = 1
def mark (b : Bool) (u : G) := if b then minus u else u
def parity : List G → Bool
  | [] => false
  | _ :: w => !(parity w)

theorem native (u : G) (w : List G) :
    execute (state u) w = state (ordinary u w) := by
  induction w generalizing u with
  | nil => rfl
  | cons v w ih =>
    have p : ∀ x : G, name (state x) = x := by decide
    rw [execute,step,p,ih]
    rfl

theorem table : ∀ u v, active u v → ∀ b : Bool,
    active (mark b u) v ∧ compose false (mark b u) v = mark (!b) (gmul v u) :=
  by decide +kernel

theorem compare (u : G) (w : List G) (h : live u w) (b : Bool) :
    run (compose false) (mark b u) w = mark (b ^^ parity w) (ordinary u w) := by
  induction w generalizing u b with
  | nil => cases b <;> rfl
  | cons v w ih =>
    obtain ⟨a,t⟩ := h
    rw [run,(table u v a b).2,ih _ t]
    change mark ((!b) ^^ parity w) _ = mark (b ^^ !(parity w)) (ordinary (gmul v u) w)
    rw [(by decide : ∀ x y : Bool, (!x ^^ y) = (x ^^ !y)) b]

theorem distinct : ∀ x, minus x ≠ x := by decide

theorem sign (u : G) (w : List G) (h : live u w) :
    run (compose false) u w = mark (parity w) (ordinary u w) := by
  have d := compare u w h false
  rw [Bool.false_xor] at d
  exact d

theorem sameFace (u : G) (w : List G) (h : live u w) :
    axis (run (compose false) u w) = axis (ordinary u w) := by
  rw [sign u w h]
  exact (by decide : ∀ b x, axis (mark b x) = axis x) _ _

def high (x : G) := decide (aa x = 1)
theorem primitiveBit (u : G) (w : List G) (p : primitive w) :
    high (ordinary u w) = (high u ^^ parity w) := by
  induction w generalizing u with
  | nil => simp [parity,ordinary,run]
  | cons v w ih =>
    have h : high (gmul v u) = !(high u) :=
      (by decide : ∀ x y : G, aa x = 1 → high (gmul x y) = !(high y)) v u (p v (by simp))
    change high (ordinary (gmul v u) w) = (high u ^^ !(parity w))
    rw [ih _ (fun z e => p z (List.mem_cons_of_mem _ e)),h]
    cases high u <;> cases parity w <;> rfl

theorem primitiveNull (u : G) (w : List G) (p : primitive w) (h : live u w)
    (e : ordinary u w = u) :
    parity w = false ∧ run (compose false) u w = u := by
  have a := primitiveBit u w p
  rw [e] at a
  have d : parity w = false := by
    revert a;cases high u <;> cases parity w <;> decide
  rw [sign u w h,d,e];exact ⟨rfl,rfl⟩

theorem internal (r : Bool) (u v w : G) :
    compose r (compose r u v) w = compose r u (compose r v w) := by
  cases r
  · exact gmul_assoc u v w
  · exact (gmul_assoc w v u).symm
