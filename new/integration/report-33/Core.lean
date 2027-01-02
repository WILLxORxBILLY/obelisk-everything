import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration33
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
def odd (x : Nat) := (x / 4) % 2 == 1
def high (x : Nat) := (x / 32) % 2 == 1
def ext (x : Fin 64) := odd x.val || high x.val
theorem repaired (x : Fin 64) (h : odd x.val = false) (f : high x.val = false) :
    ext x = false := by simp [ext,h,f]
theorem collision : odd 0 = odd 32 := by decide
theorem fixed : high 32 = true := by decide
theorem anticommute (a b c d : Bool) :
    ((a ^^ b) && (c ^^ d)) = ((a && c) ^^ (a && d) ^^ (b && c) ^^ (b && d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem sector (q r n m : Nat)
    (whiten : 256*r ≤ 4*q*8) (trace : 8 ≤ r ∨ (r = 2*(n+m) ∧ 64 ≤ q*n ∧ 64 ≤ q*m)) :
    64 ≤ q := by
  apply Classical.byContradiction
  intro sm
  have aux : ∀ z : Nat, 64 ≤ q*z → 2 ≤ z := by
    intro z hz
    apply Classical.byContradiction
    intro h
    have k : z = 0 ∨ z = 1 := by omega
    rcases k with h1|h1 <;> simp [h1] at hz <;> omega
  rcases trace with a|⟨a,b,c⟩
  · omega
  · have x := aux n b
    have y := aux m c
    omega
theorem rotations (t r s k m : Nat) (h : m+2*s ≥ 8*k)
    (d : m+2 ≤ r+2*k) (g : m+r ≤ t+2*k) : 12*k+2 ≤ t+4*s := by omega
theorem two (t r m : Nat) (h : m ≥ 6) (f : m ≤ r+2) (g : m+r ≤ t+4) : 6 ≤ t := by omega
theorem four (w : Nat) (h : 16 ≤ w) (d : w ≤ 15) : False := by omega
theorem through : 350 + 162 = 512 := by decide
theorem total : 350*128 + 162*128 = 65536 := by decide
theorem excess : 4096-3908 = 188 := by decide
theorem budget : 62*64+8*16 = 4096 := by decide
theorem width : 62*62+8*8 = 3908 := by decide
theorem margin : 1000000^2 - 65528*3002^2 = 409461401888 := by decide
#print axioms sector
#print axioms repaired
#print axioms anticommute
#print axioms rotations
#print axioms two
#print axioms twin
end Integration33
