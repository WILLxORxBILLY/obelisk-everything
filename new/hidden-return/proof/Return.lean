import Checkpoint
namespace Echo
open Blueprint.Dec21 Blueprint.Pinned

/-- Probes of the gated prefix with total supplied for the selected subpopulation. -/
def gated (hist : Table (Nat × Nat)) (g : Nat → Bool) : Table Nat :=
  project (advance hist (requireAt fun z => g z.1)) Prod.snd

theorem gated_bins (t u : Table (Nat × Nat)) (g : Nat → Bool) (y : Nat → Bool)
    (total : tail (gated t g) 0 = tail (gated u g) 0)
    (h : ∀ i, probe (gated t g) (y i) i = probe (gated u g) (y i) i) :
    ∀ i, bin (gated t g) i = bin (gated u g) i :=
  (same_iff_bins _ _).mp (recover_from_sites _ _ y total h)

def flip (y k : Bool) := y ^^ k
theorem undo (y k : Bool) : flip (flip y k) k = y := by
  cases y <;> cases k <;> rfl

/-- Histories may be any attained type. Same record must give equal replies
    under every bit gate in the supplied list of actions. -/
def Exact {H R G : Type} (r : H → R) (out : H → G → Bool) :=
  ∀ i j, r i = r j → ∀ g, out i g = out j g

theorem return_iff {H R : Type} (r : H → R) (k : H → Bool) :
    Exact r (fun i (_ : Unit) => flip (flip (flip false (k i)) (k i)) (k i)) ↔
    ∀ i j, r i = r j → k i = k j := by
  simp [Exact, undo, show ∀ b, flip false b = b from by intro b; cases b <;> rfl]

theorem markov_gates {H R : Type} (r : H → R) (a k : H → Bool) :
    Exact r (fun i (g : Bool → Bool) => g (a i) && k i) ↔
    ∀ i j, r i = r j → (k i = k j ∧ (k i = true → a i = a j)) := by
  constructor
  · intro h i j hr
    have hk : k i = k j := by simpa using h i j hr (fun _ => true)
    refine ⟨hk, fun t => ?_⟩
    have v := h i j hr id
    simpa [← hk, t, hk.symm.trans t] using v
  · intro h i j hr g
    obtain ⟨hk, ha⟩ := h i j hr
    dsimp only
    rw [← hk]
    cases e : k i with
    | false => simp
    | true => rw [ha e]

/-- Entries are ordered 00,01,10,11. Margins leave exactly the 11 cell free. -/
theorem margin_repair (a b c d i j k l : Int)
    (rows : a+b = i+j ∧ c+d = k+l) (col : b+d = j+l) :
    (d = l ↔ a = i ∧ b = j ∧ c = k ∧ d = l) := by omega

/-- Clearing denominators. Counts n, row total p, column q and overlap z.
    The explained signed variance times n² p (n-p) equals four times
    the squared feedback discrepancy numerator. -/
theorem discrepancy (n p q z : Int) :
    n * ((p-2*z)^2 * (n-p) + (n-p-2*(q-z))^2*p) -
    (n-2*q)^2 * p*(n-p) = 4*(n*z-p*q)^2 := by grind

theorem adjoint_cell (w x y : Int) : (w*x)*y = x*(w*y) := by grind

/-- Replacing an occurrence on a bit by an independent copy loses the sign
    indicated by the cross-pair mass. -/
theorem independent_defect (x y : Int) :
    (x+y)^2 - (x-y)^2 = 4*x*y := by grind

#print axioms gated_bins
#print axioms undo
#print axioms return_iff
#print axioms markov_gates
#print axioms margin_repair
#print axioms discrepancy
#print axioms adjoint_cell
#print axioms independent_defect
end Echo
