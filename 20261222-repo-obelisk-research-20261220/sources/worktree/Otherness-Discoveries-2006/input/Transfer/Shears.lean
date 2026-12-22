import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.Ring

/-!
Two reversible operations on pairs of orbit indices. Composition acts
right to left. Integer parameters describe repeated steps. The central
translations arise as commutators of the two operations.
-/
namespace Obelisk.Transfer.Shears

def V (p : ℤ × ℤ) := (p.1 + 1, p.2)
def U (p : ℤ × ℤ) := (p.1, p.2 + p.1)
def Vinv (p : ℤ × ℤ) := (p.1 - 1, p.2)
def Uinv (p : ℤ × ℤ) := (p.1, p.2 - p.1)

theorem undo (p : ℤ × ℤ) :
    Uinv (U p) = p ∧ U (Uinv p) = p ∧ Vinv (V p) = p ∧ V (Vinv p) = p := by
  simp [U, V, Uinv, Vinv]

def S (a b c : ℤ) (p : ℤ × ℤ) : ℤ × ℤ := (p.1 + b, p.2 + a * p.1 + c)

theorem U_eq : U = S 1 0 0 := by funext p; simp [S, U]
theorem V_eq : V = S 0 1 0 := by funext p; simp [S, V]
theorem Uinv_eq : Uinv = S (-1) 0 0 := by funext p; simp [S, Uinv, sub_eq_add_neg]
theorem Vinv_eq : Vinv = S 0 (-1) 0 := by funext p; simp [S, Vinv, sub_eq_add_neg]

structure Form where
  a : ℤ
  b : ℤ
  c : ℤ

private def compose (x y : Form) : Form :=
  ⟨x.a + y.a, x.b + y.b, x.c + y.c + x.a * y.b⟩

private def reverse (x : Form) : Form := ⟨-x.a, -x.b, x.a * x.b - x.c⟩

instance : Group Form where
  one := ⟨0, 0, 0⟩
  mul := compose
  inv := reverse
  one_mul x := by
    change compose ⟨0, 0, 0⟩ x = x
    simp [compose]
  mul_one x := by
    change compose x ⟨0, 0, 0⟩ = x
    simp [compose]
  mul_assoc x y z := by
    change compose (compose x y) z = compose x (compose y z)
    simp [compose, add_assoc]
    ring
  inv_mul_cancel x := by
    change compose (reverse x) x = ⟨0, 0, 0⟩
    simp [reverse, compose]

theorem mul_def (x y : Form) :
    x * y = ⟨x.a + y.a, x.b + y.b, x.c + y.c + x.a * y.b⟩ := rfl

theorem inv_def (x : Form) : x⁻¹ = ⟨-x.a, -x.b, x.a * x.b - x.c⟩ := rfl

def act (x : Form) := S x.a x.b x.c

theorem act_one : act 1 = id := by
  change S 0 0 0 = id
  funext p
  simp [S]

theorem act_mul (x y : Form) : act (x * y) = act x ∘ act y := by
  funext p
  simp [mul_def, act, S]
  constructor <;> ring

theorem act_inverse (x : Form) :
    act x⁻¹ ∘ act x = id ∧ act x ∘ act x⁻¹ = id := by
  rw [← act_mul, ← act_mul, inv_mul_cancel, mul_inv_cancel, act_one]
  exact ⟨rfl, rfl⟩

/-- The answers at two indices recover every coefficient. -/
theorem faithful : Function.Injective act := by
  rintro ⟨a,b,c⟩ ⟨d,e,f⟩ eq
  have h := congrFun eq (0, 0)
  have k := congrFun eq (1, 0)
  simp [act, S] at h
  simp [act, S, h.1, h.2] at k
  simp [h.1, h.2, k]

def u : Form := ⟨1, 0, 0⟩
def v : Form := ⟨0, 1, 0⟩
def central (c : ℤ) : Form := ⟨0, 0, c⟩

theorem act_u : act u = U := U_eq.symm
theorem act_v : act v = V := V_eq.symm
theorem act_u_inv : act u⁻¹ = Uinv := by simp [inv_def, u, act, Uinv_eq]
theorem act_v_inv : act v⁻¹ = Vinv := by simp [inv_def, v, act, Vinv_eq]

theorem translates (c : ℤ) (p : ℤ × ℤ) : act (central c) p = (p.1, p.2 + c) := by
  simp [act, central, S]

theorem commutes (c : ℤ) (x : Form) : central c * x = x * central c := by
  simp [mul_def, central, add_comm]

def K (x y : Form) := x * y * x⁻¹ * y⁻¹

theorem commutator (x y : Form) : K x y = central (x.a * y.b - y.a * x.b) := by
  simp [K, mul_def, inv_def, central]
  ring

theorem split_left (x y z : Form) : K (x * y) z = K x z * K y z := by
  rw [commutator, commutator, commutator]
  simp [mul_def, central]
  ring

theorem split_right (x y z : Form) : K x (y * z) = K x y * K x z := by
  rw [commutator, commutator, commutator]
  simp [mul_def, central]
  ring

theorem hits (c : ℤ) : K ⟨c, 0, 0⟩ v = central c := by simp [commutator, v]

/-- The image at one fixed probe is exactly the center. -/
theorem center_iff (x : Form) : (∀ y, x * y = y * x) ↔ ∃ z, K z v = x := by
  constructor
  · intro h
    have a := congrArg Form.c (h v)
    have b := congrArg Form.c (h u)
    simp [mul_def, v] at a
    simp [mul_def, u] at b
    refine ⟨⟨x.c, 0, 0⟩, ?_⟩
    rw [hits]
    cases x
    simp_all [central]
  · rintro ⟨z, rfl⟩ y
    rw [commutator, commutes]

theorem steps (n : ℤ) : u ^ n = ⟨n, 0, 0⟩ ∧ v ^ n = ⟨0, n, 0⟩ := by
  induction n using Int.induction_on with
  | zero =>
    rw [zpow_zero, zpow_zero]
    exact ⟨rfl, rfl⟩
  | succ n ih =>
    rw [zpow_add, zpow_add, zpow_one, zpow_one, ih.1, ih.2]
    simp [mul_def, u, v]
  | pred n ih =>
    rw [zpow_sub, zpow_sub, zpow_one, zpow_one, ih.1, ih.2]
    simp [mul_def, inv_def, u, v, sub_eq_add_neg]

/-- An explicit word for every form. No central generator is needed. -/
theorem generated (x : Form) : x = v ^ x.b * u ^ x.a * K (u ^ x.c) v := by
  rw [(steps x.b).2, (steps x.a).1, (steps x.c).1, hits]
  simp [mul_def, central]

/-- Any family containing the two steps and closed under composition
and reversal contains every form. -/
theorem closure (P : Form → Prop) (hu : P u) (hv : P v)
    (mul : ∀ x y, P x → P y → P (x * y)) (inv : ∀ x, P x → P x⁻¹)
    (x : Form) : P x := by
  have powers (g : Form) (hg : P g) (n : ℤ) : P (g ^ n) := by
    induction n using Int.induction_on with
    | zero => simpa using mul g g⁻¹ hg (inv g hg)
    | succ n ih =>
      rw [zpow_add, zpow_one]
      exact mul _ _ ih hg
    | pred n ih =>
      rw [zpow_sub, zpow_one]
      exact mul _ _ ih (inv g hg)
  rw [generated x]
  have hc := powers u hu x.c
  exact mul _ _ (mul _ _ (powers v hv x.b) (powers u hu x.a))
    (mul _ _ (mul _ _ (mul _ _ hc hv) (inv _ hc)) (inv _ hv))

end Obelisk.Transfer.Shears
#print axioms Obelisk.Transfer.Shears.faithful
#print axioms Obelisk.Transfer.Shears.act_mul
#print axioms Obelisk.Transfer.Shears.act_inverse
#print axioms Obelisk.Transfer.Shears.commutator
#print axioms Obelisk.Transfer.Shears.split_left
#print axioms Obelisk.Transfer.Shears.split_right
#print axioms Obelisk.Transfer.Shears.center_iff
#print axioms Obelisk.Transfer.Shears.generated
#print axioms Obelisk.Transfer.Shears.closure
