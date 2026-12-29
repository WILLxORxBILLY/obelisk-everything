import Return
import Futures
set_option autoImplicit false

namespace Turn
open Futures
variable {V : Type} (W : Bil V) (M : V → Prop)

def turn (c x : V) := if W.B c x then W.add x c else x

def run (x : V) : List {v // M v} → V
  | [] => x
  | c::t => run (turn W c.val x) t

theorem exec (x : V) (w : List {v // M v}) :
    Return.shift (run W M x) w = run W M (run W M x w) := by
  induction w generalizing x with
  | nil => rfl
  | cons c w ih => exact ih _

theorem fixed (c x : V) : (x = turn W c x) ↔ W.B c x = false := by
  unfold turn
  cases e : W.B c x with
  | false => simp
  | true =>
    simp
    intro h
    have k := congrArg (W.add x) h
    rw [W.add_self,← W.assoc,W.add_self,W.zero_add] at k
    rw [← k,B_zero] at e
    contradiction

theorem translate (d : V) (sil : ∀ c, M c → W.B c d = false) (x : V)
    (t : List {v // M v}) :
    run W M (W.add x d) t = W.add (run W M x t) d := by
  induction t generalizing x with
  | nil => rfl
  | cons c t ih =>
    rw [run,run, ← ih (turn W c.val x)]
    unfold turn
    rw [B_add_r, sil _ c.property]
    cases W.B c.val x <;> simp [W.assoc, W.comm d c.val]

theorem criterion (x : V) (w : List {v // M v})
    (ys : List V) (small : ∀ t, run W M x t ∈ ys) :
    Return.keeps (run W M x) w ↔
    ∀ c, M c → W.B c (W.add x (run W M x w)) = false := by
  let y := run W M x w
  constructor
  · intro h c hc
    have e := Return.same_partition h ys small [] [⟨c,hc⟩]
    rw [exec] at e
    change y = turn W c y ↔ x = turn W c x at e
    rw [fixed,fixed] at e
    change W.B c (W.add x y) = false
    rw [B_add_r]
    cases ex : W.B c x <;> cases ey : W.B c y <;> simp [ex,ey] at e ⊢
  · intro sil u v h
    rw [exec] at h
    have e : W.add y (W.add x y) = x := by
      rw [W.comm x y,← W.assoc,W.add_self,W.zero_add]
    rw [← e,translate W M _ sil,translate W M _ sil]
    exact congrArg (fun a => W.add a (W.add x y)) h

theorem active (x c : V) (hc : M c) (pos : W.B c x = true)
    (ys : List V) (small : ∀ t, run W M x t ∈ ys) :
    Return.keeps (run W M x) [⟨c,hc⟩] ↔ ∀ b, M b → W.B b c = false := by
  rw [criterion W M x _ ys small]
  simp only [run,turn,pos,ite_true,← W.assoc,W.add_self,W.zero_add]

#print axioms criterion
#print axioms active
end Turn
