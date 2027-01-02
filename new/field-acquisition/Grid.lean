import Std
namespace Grid

-- Prefix fork. p is the visible rank at the first failed lift.
theorem bound (k m t h p : Nat) (steps : k+1 ≤ t) (time : t ≤ m)
    (exit : k+h ≤ p+(m-t)) (suffix : k+(k+p) ≤ (m-t)+h) :
    5*k+2 ≤ 2*m ∧ 3*k+1+p ≤ m+h ∧ 2*k+1+h ≤ m+p := by omega

theorem flat (k m t p : Nat) (steps : k+1 ≤ t) (time : t ≤ m)
    (suffix : k+(k+p) ≤ (m-t)+1) : 3*k+p ≤ m := by omega

def det (x z U V G S : Bool) :=
  ((true ^^ (U && x) ^^ V) && (true ^^ (G && z))) ^^
  ((U && z) && ((G && x) ^^ S))

theorem low (x z U V S : Bool) :
    det x z U V false S = (true ^^ V ^^ (U && (x ^^ (S && z)))) := by
  cases x <;> cases z <;> cases U <;> cases V <;> cases S <;> decide

theorem high (p U G S : Bool) :
    det p true U false G S = (true ^^ (p && U) ^^ G ^^ (U && S)) := by
  cases p <;> cases U <;> cases G <;> cases S <;> decide

theorem addCheck (u g s h t : Bool) (a : g = (u && s)) (b : h = (u && t)) :
    (g ^^ h) = (u && (s ^^ t)) := by
  rw [a,b]
  cases u <;> cases s <;> cases t <;> decide

theorem checksum (u g s : Bool) (same : g = (u && s))
    (pass : det true true u false g s = true) : u = false := by
  rw [same] at pass
  cases u <;> cases s <;> revert pass <;> decide

theorem anchor (aw gw gv : Bool)
    (pass : det true false aw false gw gv = true) : aw = false := by
  cases aw <;> cases gw <;> cases gv <;> revert pass <;> decide

theorem triple (x y : Bool) : x = false ∨ y = false ∨ (x ^^ y) = false := by
  cases x <;> cases y <;> decide

theorem square (l j : Nat) : 4*l*j ≤ (l+j)*(l+j) := by
  have h : (l:Int)*j + (l:Int)*j ≤ (l:Int)*l + (j:Int)*j := by
    have a : (0:Int) ≤ (l-j : Int)*(l-j : Int) := by
      cases Int.le_total 0 (l-j : Int) with
      | inl h => exact Int.mul_nonneg h h
      | inr h => exact Int.mul_nonneg_of_nonpos_of_nonpos h h
    grind
  grind

theorem price (m l w : Nat) (fit : 2*l+w ≤ m+2) (tight : m < 2*l+w) :
    20*l+3*w ≤ 3*m+14*l+6 ∧ 3*m+14*l ≤ 20*l+3*w-3 := by omega

#print axioms bound
#print axioms flat
#print axioms low
#print axioms high
#print axioms addCheck
#print axioms checksum
#print axioms anchor
#print axioms triple
#print axioms square
#print axioms price
end Grid
