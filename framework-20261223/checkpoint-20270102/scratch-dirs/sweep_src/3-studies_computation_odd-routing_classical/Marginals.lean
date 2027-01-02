import Bits
/-! Finite preparations. A list models an empirical ensemble with repetitions.
The parity inequality is for integer weights, hence also for rational
probabilities after clearing denominators. -/
namespace Joint
open Shared
variable {I X : Type} {Y : I → Type} {m : Device X} {d : ∀ i, Device (Y i)}

theorem marginal (r : ∀ i, Reduction m (d i)) (C : I → Prop)
    (xs : List X) (w : W) :
    (xs.map (fun x => joint r (run m.step x w))).map (restriction C) =
    xs.map (fun x => fun i : {i // C i} => run (d i.val).step ((r i.val).get x) w) := by
  rw [List.map_map]
  have e : (restriction C ∘ fun x => joint r (run m.step x w)) =
      (fun x => fun i : {i // C i} => run (d i.val).step ((r i.val).get x) w) := by
    funext x i
    exact later (r i.val) x w
  rw [e]

structure Weights where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  parity : a+d = b+c
  first : Bool
  second : Bool

def mass (p : Weights) := p.a + p.b + p.c + p.d
def score (p : Weights) :=
  (if p.first then p.c+p.d else p.a+p.b) +
  (if p.second then p.b+p.d else p.a+p.c)

theorem pointwise (p : Weights) : 2*score p ≤ 3*mass p := by
  have h := p.parity
  unfold score mass
  split <;> split <;> omega
theorem threeQuarters (ps : List Weights) :
    2*(ps.map score).sum ≤ 3*(ps.map mass).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons,List.sum_cons]
    have h := pointwise p
    omega
theorem sharp : ∃ ps : List Weights, (ps.map score).sum = 6 ∧ (ps.map mass).sum = 4 := by
  exact ⟨[⟨1,1,0,0,rfl,false,false⟩,⟨0,0,1,1,rfl,true,false⟩],rfl,rfl⟩
end Joint
