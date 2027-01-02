import Mathlib.Tactic

/-!
Report 52. The observable is reconstructed from external debits and the
present multiset of live output labels. Neither arrival order nor event IDs
appear in this observable. Multiplicities and the inventory update law matter.
-/
namespace Flux52
variable {A B E G : Type*}

/-- A port is either a newly debited external leaf or a previously live label.
    An absent output means that no label survives this event. -/
structure Gate (A B : Type*) where
  x : A ⊕ B
  y : A ⊕ B
  z : Option B

structure Cut (A B : Type*) where
  debits : Multiset A
  live : Multiset B

def ext : A ⊕ B → Multiset A
  | .inl x => {x}
  | .inr _ => 0

def used : A ⊕ B → Multiset B
  | .inl _ => 0
  | .inr y => {y}

def out : Option B → Multiset B
  | none => 0
  | some z => {z}

/-- Exact atomic cut law. The two consumed occurrences have a common
    residual inventory with the post-state. No debit or output is duplicated. -/
def Fires (g : Gate A B) (s t : Cut A B) : Prop :=
  t.debits = s.debits + ext g.x + ext g.y ∧
  ∃ rest, s.live = rest + used g.x + used g.y ∧ t.live = rest + out g.z

variable [AddCommGroup G] (q : A → G) (w : B → G)

def potential (s : Cut A B) : G :=
  (s.debits.map q).sum - (s.live.map w).sum

def flux (g : Gate A B) : G :=
  Sum.elim q w g.x + Sum.elim q w g.y - (g.z.map w).getD 0

theorem port (x : A ⊕ B) :
    ((ext x).map q).sum + ((used x).map w).sum = Sum.elim q w x := by
  cases x <;> simp [ext, used]

theorem commit {g : Gate A B} {s t : Cut A B} (h : Fires g s t) :
    potential q w t = potential q w s + flux q w g := by
  obtain ⟨spent, rest, before, after⟩ := h
  have hz : ((out g.z).map w).sum = (g.z.map w).getD 0 := by
    cases g.z <;> simp [out]
  unfold potential flux
  rw [spent, before, after, ← port q w g.x, ← port q w g.y, ← hz]
  simp only [Multiset.map_add, Multiset.sum_add]
  abel

inductive Mark where
  | X | U | other

def step : Mark → ℤ
  | .X => 1
  | .U => -1
  | .other => 0

def balance (mark : E → Mark) (es : List E) : ℤ :=
  (es.map (step ∘ mark)).sum

/-- The extra predicate can restrict legality further at each cut. -/
inductive Trace (gate : E → Gate A B) (legal : Cut A B → E → Prop) :
    Cut A B → List E → Cut A B → Prop
  | nil (s) : Trace gate legal s [] s
  | cons {s t u e es} : legal s e → Fires (gate e) s t → Trace gate legal t es u →
      Trace gate legal s (e :: es) u

variable (leaf : A → ZMod 3) (label : B → ZMod 3)
variable {gate : E → Gate A B} {legal : Cut A B → E → Prop} (mark : E → Mark)
variable {s t : Cut A B} {es : List E}

/-- The integer balance of the actual committed events is reduced modulo
    three. The calibration condition is an explicit hypothesis on legal gates. -/
theorem conservation (cal : ∀ s e, legal s e →
    flux leaf label (gate e) = (step (mark e) : ZMod 3)) (h : Trace gate legal s es t) :
    potential leaf label t = potential leaf label s + (balance mark es : ZMod 3) := by
  induction h with
  | nil => simp [balance]
  | cons ok fired _ ih =>
    rw [ih, commit leaf label fired, cal _ _ ok]
    simp [balance, add_assoc]

theorem fromZero (cal : ∀ s e, legal s e →
    flux leaf label (gate e) = (step (mark e) : ZMod 3))
    (h : Trace gate legal s es t) (init : potential leaf label s = 0) :
    potential leaf label t = (balance mark es : ZMod 3) := by
  rw [conservation leaf label mark cal h, init, zero_add]

/-- Paired gates with the same output. The difference of their charges
    is a discrete gradient around the permutation of input labels. Every
    finite union of complete cycles annihilates its size times the unit. -/
theorem annihilator {I : Type*} [Fintype I] (next : Equiv.Perm I)
    (H L Z : I → G) (unit : G)
    (one : ∀ i, H i + L (next i) - Z i = unit)
    (zero : ∀ i, L i + H (next i) - Z i = 0) :
    Fintype.card I • unit = 0 := by
  let d (i : I) := H i - L i
  have diff (i : I) : unit = d i - d (next i) := by
    calc
      _ = (H i + L (next i) - Z i) - (L i + H (next i) - Z i) := by
        rw [one, zero, sub_zero]
      _ = _ := by dsimp [d]; abel
  calc
    _ = ∑ _ : I, unit := by simp
    _ = ∑ i, (d i - d (next i)) := Finset.sum_congr rfl (fun i _ => diff i)
    _ = 0 := by rw [Finset.sum_sub_distrib, Equiv.sum_comp next d, sub_self]

theorem three (H L Z : Fin 3 → G) (unit : G)
    (one : ∀ i, H i + L (i+1) - Z i = unit)
    (zero : ∀ i, L i + H (i+1) - Z i = 0) :
    (3 : ℕ) • unit = 0 := by
  simpa using annihilator (Equiv.addRight (1 : Fin 3)) H L Z unit one zero

/-- The three collision pairs in isolation admit precisely the 3-torsion
    signals. Realizing the other gates still requires their own equations. -/
theorem threeIff (unit : G) :
    (∃ H L Z : Fin 3 → G, (∀ i, H i + L (i+1) - Z i = unit) ∧
      (∀ i, L i + H (i+1) - Z i = 0)) ↔ (3 : ℕ) • unit = 0 := by
  constructor
  · rintro ⟨H, L, Z, h, k⟩
    exact three H L Z unit h k
  · intro h
    let L (i : Fin 3) := i.val • unit
    refine ⟨fun _ => 0, L, L, ?_, fun i => by simp⟩
    intro i
    have last : (2 : ℕ) • unit + unit = 0 := by rw [← succ_nsmul]; exact h
    fin_cases i
    · change 0 + (1 : ℕ) • unit - (0 : ℕ) • unit = unit
      simp
    · change 0 + (2 : ℕ) • unit - (1 : ℕ) • unit = unit
      rw [two_nsmul, one_nsmul]
      abel
    · change 0 + (0 : ℕ) • unit - (2 : ℕ) • unit = unit
      rw [zero_nsmul, zero_add, sub_eq_iff_eq_add, add_comm, last]

theorem exactOrder (unit : G) (nonzero : unit ≠ 0) (torsion : (3 : ℕ) • unit = 0) :
    addOrderOf unit = 3 := by
  exact addOrderOf_eq_prime torsion nonzero

/-- Even an enlarged additive group cannot distinguish two positive steps
    from one negative step if the same calibrated increment is used. -/
theorem twoAlias (unit : G) (torsion : (3 : ℕ) • unit = 0) :
    unit + unit = -unit := by
  rw [eq_neg_iff_add_eq_zero, ← two_nsmul, ← succ_nsmul]
  exact torsion

/-- A balanced window of integer net changes is decoded exactly at modulus
    2e+1. Both endpoints of the interval are included. -/
theorem window (e : ℕ) (x y : ℤ) (hx : -(e : ℤ) ≤ x ∧ x ≤ e)
    (hy : -(e : ℤ) ≤ y ∧ y ≤ e) :
    (x : ZMod (2*e+1)) = (y : ZMod (2*e+1)) ↔ x = y := by
  constructor
  · intro h
    have shifted : ((x + (e : ℤ) : ℤ) : ZMod (2*e+1)) = ((y + (e : ℤ) : ℤ) : ZMod (2*e+1)) := by
      push_cast
      rw [h]
    rw [ZMod.intCast_eq_intCast_iff', Int.emod_eq_of_lt (by omega) (by omega),
      Int.emod_eq_of_lt (by omega) (by omega)] at shifted
    omega
  · rintro rfl
    rfl

theorem minimalWindow {S : Type*} [Fintype S] (e : ℕ) (encode : ℤ → S)
    (decode : S → ℤ) (valid : ∀ x : ℤ, -(e : ℤ) ≤ x → x ≤ e → decode (encode x) = x) :
    2*e+1 ≤ Fintype.card S := by
  have inj : Function.Injective (fun i : Fin (2*e+1) => encode ((i.val : ℤ) - e)) := by
    intro i j h
    have eq := congrArg decode h
    dsimp at eq
    rw [valid _ (by omega) (by omega), valid _ (by omega) (by omega)] at eq
    exact Fin.ext (by omega)
  simpa using Fintype.card_le_of_injective _ inj

theorem oneStep (x y : ℤ) (hx : -1 ≤ x ∧ x ≤ 1) (hy : -1 ≤ y ∧ y ≤ 1) :
    (x : ZMod 3) = (y : ZMod 3) ↔ x = y := by
  exact window 1 x y (by simpa using hx) (by simpa using hy)

theorem binaryAlias : (-1 : ZMod 2) = 1 := by decide

end Flux52
#print axioms Flux52.port
#print axioms Flux52.commit
#print axioms Flux52.conservation
#print axioms Flux52.fromZero
#print axioms Flux52.annihilator
#print axioms Flux52.three
#print axioms Flux52.threeIff
#print axioms Flux52.exactOrder
#print axioms Flux52.twoAlias
#print axioms Flux52.window
#print axioms Flux52.minimalWindow
#print axioms Flux52.oneStep
#print axioms Flux52.binaryAlias
