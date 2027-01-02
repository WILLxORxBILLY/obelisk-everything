import Std
namespace Penalty

-- If neither branch separates a vector from ker b, the first U
-- coefficient in each continuation and the y coefficient in B
-- obey these equations. The last step must not kill y.
theorem fork (g w f last : Bool)
    (branchA : (true ^^ g) = false)
    (entryB : g = true → w = true)
    (u₁ : (g ^^ f) = false)
    (coverY : (true ^^ g ^^ w ^^ last) = false)
    (exitB : (true ^^ g ^^ w ^^ f) = false → last = false) : False := by
  revert branchA entryB u₁ coverY exitB
  cases g <;> cases w <;> cases f <;> cases last <;> decide

-- Coordinates of a kernel vector after the first two common moves
-- and after any number of A's u-edges. P denotes the remaining sum.
theorem clearA (s t P J E q : Bool)
    (first : E = true → J = true)
    (other : E = false → J = true → q = false)
    (sensor : s = P)
    (remaining : P = ((J && (s ^^ t)) ^^ (E && s)))
    (late : t = ((J && (s ^^ t)) ^^ (E && q && s) ^^ (q && s))) :
    s = false ∧ t = false := by
  revert first other sensor remaining late
  cases s <;> cases t <;> cases P <;> cases J <;> cases E <;> cases q <;> decide

theorem clearB (s t P E q : Bool)
    (sensor : (P ^^ t ^^ (E && s)) = s)
    (remaining : P = (E && s))
    (late : t = ((E && q && s) ^^ (q && P))) : s = false ∧ t = false := by
  revert sensor remaining late
  cases s <;> cases t <;> cases P <;> cases E <;> cases q <;> decide

theorem room (n k h l i : Nat)
    (ready : n ≥ k+1+i+k+2) (visible : h ≥ i) (rank : l ≤ k+1+i) :
    n + h ≥ (k+1+i)+1+l := by omega

theorem tight (n k h l i : Nat)
    (ready : n ≥ k+1+i+k+1) (visible : h ≥ i) (rank : l ≤ k+1+i)
    (blocked : n + h < (k+1+i)+1+l) :
    l = k+1+i ∧ h = i ∧ n = k+1+i+k+1 := by omega

theorem lastOnly (n k t i : Nat)
    (live : i < min t (n-(2*k+1))) (blocked : n = k+1+i+k+1) :
    i+1 = min t (n-(2*k+1)) := by omega

theorem oddExact (n k r : Nat) (width : n=2*k+1) (fits : r ≤ n) (existsGame : k+1 ≤ r) :
    r-(n+1)/2 = r-(k+1) ∧ r-(k+1) ≤ k := by omega

theorem leading (r : Nat) (h : r ≥ 3) :
    r-2 ≤ 2*((r-1)/2) ∧ 2*(r-(r+1)/2) ≤ r := by omega

#print axioms fork
#print axioms clearA
#print axioms clearB
#print axioms room
#print axioms tight
#print axioms lastOnly
#print axioms oddExact
#print axioms leading
end Penalty
