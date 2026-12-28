namespace Imbalance
-- Signed occupation differences, measured on even minus odd positions.
-- n counts pairs of positions, not matched cups.
structure Window where
  n : ℕ
  even : ℤ
  odd : ℤ
  xeven : ℤ
  xodd : ℤ
  ok : 0 ≤ xeven ∧ xeven ≤ even ∧ even ≤ n ∧
       0 ≤ xodd ∧ xodd ≤ odd ∧ odd ≤ n
def d (a : Window) := a.even - a.odd
def q (a : Window) := a.xeven - a.xodd
def admissible (a : Window) := (a.even + a.odd) % 2 = 0
def physical (a : Window) (g : Bool) := if g then a.xeven + a.xodd else (0:ℤ)
def updated (a : Window) (g : Bool) := if g then d a - q a else q a
def localBit (a : Window) (g : Bool) := if g then d a / 2 else (0:ℤ)

theorem local_charge (a : Window) (g : Bool) (h : admissible a) :
    (2 * physical a g - (updated a g - q a) - 2 * localBit a g) % 4 = 0 := by
  unfold admissible at h
  cases g <;> simp [physical,updated,localBit,d,q]; omega

theorem threshold (a b : Window) (g : Bool) (h : admissible a) (bal : d a + d b = 0)
    (diff : localBit a g % 2 ≠ 0) : 2 ≤ a.n ∧ 2 ≤ b.n := by
  have ha := a.ok
  have hb := b.ok
  unfold admissible at h
  cases g <;> simp [localBit,d] at diff bal; omega

theorem exceptional (a b : Window) (g : Bool) (h : admissible a)
    (bal : d a + d b = 0) (width : a.n + b.n = 4) :
    localBit a g % 2 ≠ 0 ↔ g = true ∧ a.n = 2 ∧ b.n = 2 ∧
      ((a.even = 2 ∧ a.odd = 0 ∧ b.even = 0 ∧ b.odd = 2) ∨
       (a.even = 0 ∧ a.odd = 2 ∧ b.even = 2 ∧ b.odd = 0)) := by
  have ha := a.ok
  have hb := b.ok
  unfold admissible at h
  cases g <;> simp [localBit,d] at bal ⊢; omega

-- Charge at the seam is (alternating e, alternating eX).
abbrev State := ℤ × ℤ
def join (a b : Window) : State := (d a + d b, q a + q b)

-- A matched insertion changes both occupancies by identical amounts.
theorem matched (x y u v e z : ℤ) :
    ((x+e)-(y+e),(u+z)-(v+z)) = (x-y,u-v) := by simp
inductive Trace (allowed : Window → Window → Prop) : State → State → ℤ → ℤ → Prop
 | strip (s : State) : Trace allowed s s 0 0
 | draw (a b : Window) (g : Bool) (ok : admissible a) (menu : allowed a b) :
    Trace allowed (join a b) (d a + d b, updated a g + q b) (physical a g) (localBit a g)
 | seq {x y z : State} {p r u v : ℤ} :
    Trace allowed x y p r → Trace allowed y z u v → Trace allowed x z (p+u) (r+v)

variable {A : Window → Window → Prop} {s t : State} {p r : ℤ}
theorem telescope (h : Trace A s t p r) :
    s.1 = t.1 ∧ (2*p - (t.2 - s.2) - 2*r) % 4 = 0 := by
  induction h with
  | strip => simp
  | draw a b g ok _ =>
    have h := local_charge a g ok
    simp only [join]
    exact ⟨trivial,by omega⟩
  | seq _ _ i j => constructor <;> omega
theorem vacuum (h : Trace A (0,0) (0,0) p r) : p % 2 = r % 2 := by
  have z := (telescope h).2
  simp only at z
  omega

def thin (a b : Window) : Prop := a.n < 2 ∨ b.n < 2
theorem thin_zero (h : Trace thin s t p r) (bal : s.1 = 0) : r % 2 = 0 := by
  induction h with
  | strip => rfl
  | draw a b g ok menu =>
    by_contra hn
    have z := threshold a b g ok bal hn
    unfold thin at menu
    omega
  | seq h₁ _ i j =>
    have l := i bal
    have m := j ((telescope h₁).1.symm.trans bal)
    omega
theorem all_depth (h : Trace thin (0,0) (0,0) p r) : p % 2 = 0 :=
  (vacuum h).trans (thin_zero h rfl)
open BareContinuation
theorem sharp : (∀ p r : ℤ, Trace thin (0,0) (0,0) p r → p % 2 = 0) ∧
    click false ≠ click true :=
  ⟨fun _ _ h => all_depth h, by norm_num [normalizedRates.1,normalizedRates.2.1]⟩
end Imbalance
