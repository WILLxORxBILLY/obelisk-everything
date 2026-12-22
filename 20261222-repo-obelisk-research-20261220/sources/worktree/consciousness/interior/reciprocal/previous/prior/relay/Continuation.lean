import LegalParity
namespace Continuation
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege LegalParity
set_option maxHeartbeats 5000000
set_option synthInstance.maxSize 4096

def lastResult (w : Path) : Option Key := w.head?
theorem sufficient {m : Machine} {x : X} (r : Reuse m x) (start : Key)
    (h : Reads (fun w : Short start => Joint.actual m x w.val) (fun w => lastResult w.val)) :
    m.Regular := by
  have fib := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have distinct (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
      (e : Joint.actual m x [i] = Joint.actual m x [j,k]) : False := by
    obtain ⟨a,b,c,d,_⟩ := testWords start i j k ij jk ik
    let w := lead start j
    have q := fib ⟨i::w,a,d⟩ ⟨j::k::w,b,c⟩ (Privilege.shift r e w)
    exact ij (Option.some.inj q)
  have ok (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) : Pass m x i j k :=
    (decode _ _ _ _).mpr ⟨distinct i j k ij jk ik, distinct i k j ik (Ne.symm jk) ij⟩
  exact (classification r).2.1.mp ⟨ok _ _ _ (by decide) (by decide) (by decide),
    ok _ _ _ (by decide) (by decide) (by decide),ok _ _ _ (by decide) (by decide) (by decide)⟩


-- The asymmetric machine has two legal histories with the same endpoint
-- but different next permitted letters. Paths act rightmost first.
theorem collision :
    legal 0 [2,0] ∧ legal 0 [0,1,0] ∧
    Joint.actual Control.machine (0,0) [2,0] = Joint.actual Control.machine (0,0) [0,1,0] ∧
    lastResult [2,0] ≠ lastResult [0,1,0] := by decide +kernel

theorem noDecoder :
    ¬ Reads (fun w : Short 0 => Joint.actual Control.machine (0,0) w.val)
      (fun w => lastResult w.val) := by
  intro h
  have ⟨a,b,e,n⟩ := collision
  exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h
    ⟨[2,0],a,by decide⟩ ⟨[0,1,0],b,by decide⟩ e)

-- A fixed permitted continuation remains infinite without a separate control state.
def loop (x : X) : Nat → X
  | 0 => x
  | n+1 => Control.machine.P (loop x n)
theorem loopContinues (x : X) (n : Nat) : loop x (n+1) ≠ loop x n :=
  fun e => (by decide +kernel : ∀ a b, Control.machine.P (a,b) ≠ (a,b))
    (loop x n).1 (loop x n).2 e
end Continuation
#print axioms Continuation.sufficient

#print axioms Continuation.collision
#print axioms Continuation.noDecoder
#print axioms Continuation.loopContinues
