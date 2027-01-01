import Std
namespace Evidence

def sat (T a : Nat) := min (T+1) a

theorem residual (T a b : Nat) :
    sat T a = sat T b ↔ ∀ n : Nat, (a+n ≤ T ↔ b+n ≤ T) := by
  unfold sat
  constructor
  · intro h n
    omega
  · intro h
    have ha := h (T-a)
    have hb := h (T-b)
    omega

-- l and r private debits, d shared. A saturated child can never revive.
theorem union_cost (T l r d : Nat) :
    sat T (l+r+d) =
      if sat T (l+d) > T ∨ sat T (r+d) > T then T+1
      else sat T (sat T (l+d) + sat T (r+d) - d) := by
  unfold sat
  split <;> omega

-- Eight evaluations of a trilinear map indexed by inside/outside flags.
theorem partition (i a b c ab ac bc abc : Bool) :
    ((((((i ^^ a) ^^ b) ^^ c) ^^ ab) ^^ ac) ^^ bc) ^^ abc =
    ((i ^^ (((a ^^ ab) ^^ ac) ^^ abc)) ^^ (b ^^ bc)) ^^ c := by
  cases i <;> cases a <;> cases b <;> cases c <;> cases ab <;>
    cases ac <;> cases bc <;> cases abc <;> rfl

-- Every logical discrepancy consumes at least one fresh bad occurrence.
theorem parity_charge (a b c : Bool) :
    (a ^^ b ^^ c).toNat ≤ a.toNat + b.toNat + c.toNat := by
  cases a <;> cases b <;> cases c <;> decide

-- If full detection were achieved, total incidences must pay this product.
theorem coverage (N K T q incidence : Nat)
    (upper : incidence ≤ q*K) (lower : N*(T+1) ≤ incidence) :
    N*(T+1) ≤ q*K := Nat.le_trans lower upper

-- On distinct axes a,b,c in S the fourth selected row contributes the defect.
def row (x y z : Bool) : Bool := (!x && !y && !z)
theorem distinct_three :
    (row true false false ^^ row false true false ^^ row false false true ^^
      row false false false) = true := by decide

-- The fourth coordinate disappears from the defect through affine differencing.
def minor (x y z : Bool) : Bool := x && y && z
theorem translate (x y z u v w : Bool) :
    minor (x ^^ u) (y ^^ v) (z ^^ w) =
      ((((((minor x y z ^^ minor u y z) ^^ minor x v z) ^^ minor x y w)
         ^^ minor u v z) ^^ minor u y w) ^^ minor x v w) ^^ minor u v w := by
  cases x <;> cases y <;> cases z <;> cases u <;> cases v <;> cases w <;> decide

#print axioms translate
theorem split_source {X Y Z : Type} (readout : X → Y) (decode : Y → Z)
    (goal : X → Z) (x y : X) (same : readout x = readout y)
    (different : goal x ≠ goal y) :
    ¬ (decode (readout x) = goal x ∧ decode (readout y) = goal y) := by
  rintro ⟨hx, hy⟩
  exact different (hx.symm.trans ((congrArg decode same).trans hy))

#print axioms residual
#print axioms union_cost
#print axioms partition
#print axioms parity_charge
#print axioms coverage
#print axioms distinct_three
#print axioms split_source
end Evidence

namespace Evidence
-- Prefix proof for the adaptive verifier. Before the last required cover
-- incidence, one rival is still possible. Following this rival for the
-- remaining proposal budget leaves both alive.
theorem common_tail (T p a n debt : Nat) (ha : a ≤ T)
    (hp : p ≤ T) (hu : n ≤ T-p) (cost : debt ≤ n) :
    a ≤ T ∧ p+debt ≤ T := by omega

-- An accepted episode embeds the entire clean cover as a subsequence.
theorem cover_excludes (T old need hits total : Nat)
    (cover : old + need > T) (issued : need ≤ hits) (debit : hits ≤ total) :
    old + total > T := by omega

-- At final reject at most K-1 matches, at final accept at most T-p misses.
theorem price (T p K hit miss : Nat)
    (last : (hit = K ∧ miss ≤ T-p) ∨ (hit < K ∧ miss = T-p+1)) :
    hit+miss ≤ K+(T-p) := by omega

-- All-or-nothing identity of the derived planted binary answers.
theorem constant_leg (x y a b : Bool) :
    ((x && a) ^^ (x && b) ^^ (y && a) ^^ (y && b)) =
    ((x ^^ y) && (a ^^ b)) := by
  cases x <;> cases y <;> cases a <;> cases b <;> decide
#print axioms common_tail
#print axioms cover_excludes
#print axioms price
#print axioms constant_leg
end Evidence
