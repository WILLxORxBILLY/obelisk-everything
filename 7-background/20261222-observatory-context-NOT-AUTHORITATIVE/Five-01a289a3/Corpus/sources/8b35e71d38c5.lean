import Orders

/-! Permutation transport and an explicit dephasing alternative.
The general indistinguishability argument uses an arbitrary entry type.
The two-path calculation uses real rational entries and a specified analyser. -/
namespace TwistStudy.Circuit
set_option maxHeartbeats 4000000

abbrev MatrixOn (α : Type) := State → State → α
variable {α : Type}

def pull (ops : List Op) (ρ : MatrixOn α) : MatrixOn α :=
  fun u v => ρ (play ops.reverse u) (play ops.reverse v)
def erase (off : α) (ρ : MatrixOn α) : MatrixOn α :=
  fun u v => if u = v then ρ u v else off
def population (ρ : MatrixOn α) := fun s => ρ s s

theorem reversible_pull (ops : List Op) (ρ : MatrixOn α) :
    pull ops.reverse (pull ops ρ) = ρ := by
  funext u v
  simp only [pull, List.reverse_reverse, undo]

theorem commutes (off : α) (ops : List Op) (ρ : MatrixOn α) :
    erase off (pull ops ρ) = pull ops (erase off ρ) := by
  funext u v
  have e : play ops.reverse u = play ops.reverse v ↔ u = v := by
    constructor
    · intro h
      have := congrArg (play ops.reverse.reverse) h
      simpa only [undo] using this
    · intro h
      rw [h]
  simp only [erase, pull, e]

-- A policy may inspect the entire current diagonal and pick any block of
-- writes and any classical mask. A mask keeps a subnormalised outcome branch.
abbrev Policy (α : Type) := (State → α) → List Op × (State → Bool)
def advance (off : α) (dephase : Bool) (ρ : MatrixOn α) (p : Policy α) : MatrixOn α :=
  let (ops, keep) := p (population ρ)
  let σ := pull ops ρ
  let τ := if dephase then erase off σ else σ
  fun u v => if keep u && keep v then τ u v else off

theorem population_step (off : α) (ρ σ : MatrixOn α) (h : population ρ = population σ)
    (p : Policy α) (dephase₁ dephase₂ : Bool) :
    population (advance off dephase₁ ρ p) = population (advance off dephase₂ σ p) := by
  funext s
  have k : ∀ u, ρ u u = σ u u := congrFun h
  unfold advance
  rw [h]
  cases dephase₁ <;> cases dephase₂ <;> simp [population, pull, erase, k]

def logP (off : α) (dephase : Bool) (ρ : MatrixOn α) : List (Policy α) → List (State → α)
  | [] => [population ρ]
  | p :: ps => population ρ :: logP off dephase (advance off dephase ρ p) ps

theorem indistinguishable (off : α) (ρ σ : MatrixOn α) (h : population ρ = population σ)
    (ps : List (Policy α)) :
    logP off false ρ ps = logP off true σ ps := by
  induction ps generalizing ρ σ with
  | nil => simp [logP, h]
  | cons p ps ih =>
    simp only [logP, h, ih _ _ (population_step off ρ σ h p false true)]

theorem no_basis_protocol (off : α) (ρ : MatrixOn α) (ps : List (Policy α)) :
    logP off false ρ ps = logP off true (erase off ρ) ps :=
  indistinguishable off _ _ (by funext s; simp [population, erase]) ps

-- Exact two-path experiment on y,d in {0,1}, with x=0 and r=1.
-- For physical product states take symmetric trace-one positive matrices.
abbrev Bit := Fin 2
abbrev Two := Bit → Bit → Rat
def wire (i : Bit) : V := ⟨i.val, by omega⟩
def site (d y : Bit) : State := (0,1,wire d,wire y)
def productState (D Y : Two) : MatrixOn Rat := fun u v =>
  if u.1 = 0 ∧ u.2.1 = 1 ∧ u.2.2.1.val < 2 ∧ u.2.2.2.val < 2 ∧
     v.1 = 0 ∧ v.2.1 = 1 ∧ v.2.2.1.val < 2 ∧ v.2.2.2.val < 2 then
    D ⟨u.2.2.1.val%2, by omega⟩ ⟨v.2.2.1.val%2, by omega⟩ *
    Y ⟨u.2.2.2.val%2, by omega⟩ ⟨v.2.2.2.val%2, by omega⟩
  else 0

def reduced (ρ : MatrixOn Rat) (u v : Bit) : Rat :=
  ρ (site 0 u) (site 0 v) + ρ (site 1 u) (site 1 v)

-- The additional effect |+><+| on the control. This is outside logP.
def plus (ρ : MatrixOn Rat) : Rat :=
  (reduced ρ 0 0 + reduced ρ 0 1 + reduced ρ 1 0 + reduced ρ 1 1) / 2

def flip (d y : Bit) : Bit := if y = 0 then d else 1-d
theorem inverse_echo : ∀ d y : Bit,
    play echo.reverse (site d y) = site (flip d y) y := by decide +kernel

theorem on_site (D Y : Two) (d y e v : Bit) :
    productState D Y (site d y) (site e v) = D d e * Y y v := by
  have h : ∀ j : Bit, (wire j).val < 2 := by decide
  have k : ∀ j : Bit, (⟨(wire j).val % 2, by omega⟩ : Bit) = j := by decide
  simp [productState, site, h, k]

def contrast (M : Two) := M 0 1 + M 1 0
def tr (M : Two) := M 0 0 + M 1 1

theorem output (D Y : Two) (u v : Bit) :
    reduced (pull echo (productState D Y)) u v =
    (if u = v then tr D else contrast D) * Y u v := by
  simp only [reduced, pull, inverse_echo, on_site]
  have cases₂ : ∀ i : Bit, i = 0 ∨ i = 1 := by decide
  rcases cases₂ u with rfl|rfl <;> rcases cases₂ v with rfl|rfl <;>
    simp [flip, tr, contrast, show (1:Bit)-0 = 1 by decide, show (1:Bit)-1 = 0 by decide] <;> grind

theorem fringe (D Y : Two) (hd : tr D = 1) (hy : tr Y = 1) :
    plus (pull echo (productState D Y)) = (1 + contrast D * contrast Y) / 2 := by
  simp [plus, output, hd]
  unfold tr at hy
  unfold contrast
  grind

theorem visible_iff (D Y : Two) (hd : tr D = 1) (hy : tr Y = 1) :
    plus (pull echo (productState D Y)) ≠ 1/2 ↔ contrast D ≠ 0 ∧ contrast Y ≠ 0 := by
  rw [fringe D Y hd hy]
  grind

def even : Two := fun _ _ => 1/2
def odd : Two := fun i j => if i = j then 1/2 else -1/2

theorem different_orders :
    plus (productState odd even) = 1 ∧
    plus (pull echo (productState odd even)) = 0 ∧
    plus (erase 0 (pull echo (productState odd even))) = 1/2 ∧
    plus (pull echo (productState even even)) = 1 := by decide +kernel

#print axioms reversible_pull
#print axioms commutes
#print axioms no_basis_protocol
#print axioms output
#print axioms fringe
#print axioms visible_iff
#print axioms different_orders
end TwistStudy.Circuit
