import Std
set_option autoImplicit false

namespace Nine

-- Every step here has separate geometric hypotheses in THICKENING.md.
-- Generic ordered form of the curvature comparison, also valid for reals.
theorem curvature {K : Type} [LE K] (two : K → K) (add : K → K → K)
    (trans : ∀ x y z : K, x ≤ y → y ≤ z → x ≤ z)
    (mono : ∀ x y z : K, x ≤ y → add z x ≤ add z y)
    (cancel : ∀ x y z : K, add x z ≤ add y z → x ≤ y)
    (reflect : ∀ x y : K, two x ≤ two y → x ≤ y)
    (lam one a b : K) (levi : add (two lam) a ≤ add (two one) b)
    (adj : b ≤ a) : lam ≤ one := by
  exact reflect _ _ (cancel _ _ a (trans _ _ _ levi (mono _ _ _ adj)))

-- An equivariant contraction on a disk bundle induces one on its zero section.
theorem fixedContraction {H D Y T : Type} (actD : H → D → D) (actY : H → Y → Y)
    (i : Y → D) (p : D → Y) (f : T → D → D) (a b : T) (z : D)
    (retract : ∀ y, p (i y) = y)
    (iEq : ∀ h y, actD h (i y) = i (actY h y))
    (pEq : ∀ h d, actY h (p d) = p (actD h d))
    (fEq : ∀ h t d, actD h (f t d) = f t (actD h d))
    (start : ∀ d, f a d = d) (finish : ∀ d, f b d = z) :
    (∀ h, actY h (p z) = p z) ∧
    (∀ y, p (f a (i y)) = y ∧ p (f b (i y)) = p z) ∧
    (∀ y, (∀ h, actY h y = y) → ∀ t h, actY h (p (f t (i y))) = p (f t (i y))) := by
  refine ⟨?_,?_,?_⟩
  · intro h
    have hz : actD h z = z := by
      calc
        actD h z = actD h (f b z) := congrArg (actD h) (finish z).symm
        _ = z := (fEq h b z).trans (finish _)
    rw [pEq, hz]
  · intro y
    rw [start, finish, retract]
    exact ⟨rfl,rfl⟩
  · intro y hy t h
    rw [pEq, fEq, iEq, hy]

-- The two separate conjugacies need no common point of the row and column groups.
theorem transport {G X : Type} (act : G → X → X) (compose : G → G → G)
    (law : ∀ g h x, act (compose g h) x = act g (act h x))
    (cell row col rowStd colStd : X) (r d : G)
    (rfix : act r cell = cell) (dfix : act d cell = cell)
    (hr : act r row = rowStd) (hd : act d colStd = col) :
    act (compose r d) cell = cell ∧ act r row = rowStd ∧
      act r col = act (compose r d) colStd := by
  exact ⟨by rw [law, dfix, rfix], hr, by rw [law, hd]⟩

theorem degree (d r : Int) :
    (2 + r) + (d - 2 - r) - d = 0 := by omega

theorem sharedRatio (missing : Bool) :
    2 + 2 + 2 + (if missing then 5 else 0) = if missing then 11 else 6 := by
  cases missing <;> decide

def hit (x y z : Bool) := decide (x.toNat + y.toNat + z.toNat ≠ 1)
def blind (x y z : Bool) := !(x ^^ y ^^ z)
def linear (a b c x y z : Bool) := (a && x) ^^ (b && y) ^^ (c && z)

theorem nonlinearRepair : ∀ x y z : Bool,
    (blind x y z || (x && y)) = hit x y z := by decide

theorem linearObstruction : ∀ a b c : Bool, ∃ x y z : Bool,
    blind x y z = blind true true true ∧
    linear a b c x y z = linear a b c true true true ∧
    hit x y z ≠ hit true true true := by decide

#print axioms curvature
#print axioms fixedContraction
#print axioms transport
#print axioms degree
#print axioms sharedRatio
#print axioms nonlinearRepair
#print axioms linearObstruction
end Nine
