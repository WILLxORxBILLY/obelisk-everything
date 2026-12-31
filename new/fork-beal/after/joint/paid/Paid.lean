import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/- Report 19: a product is one new bit-function, plus XOR closure. -/
set_option autoImplicit false
namespace Paid
variable {X : Type}

abbrev Wire (X : Type) := X → Bool
abbrev Menu (X : Type) := Wire X → Prop
def add (a b : Wire X) : Wire X := fun x => a x ^^ b x
def mul (a b : Wire X) : Wire X := fun x => a x && b x
def Closed (V : Menu X) : Prop := ∀ {a b}, V a → V b → V (add a b)
def extend (V : Menu X) (g : Wire X) : Menu X :=
  fun f => V f ∨ ∃ h, V h ∧ f = add h g

theorem extend_closed {V : Menu X} (h : Closed V) (g : Wire X) :
    Closed (extend V g) := by
  intro a b ha hb
  rcases ha with ha|⟨c,hc,rfl⟩ <;> rcases hb with hb|⟨d,hd,rfl⟩
  · exact .inl (h ha hb)
  · refine .inr ⟨_, h ha hd, ?_⟩
    funext x
    simp [add]
  · refine .inr ⟨_, h hc hb, ?_⟩
    funext x
    simp only [add]
    cases c x <;> cases b x <;> cases g x <;> rfl
  · left
    convert h hc hd using 1
    funext x
    simp only [add]
    cases c x <;> cases d x <;> cases g x <;> rfl

inductive Run (V : Menu X) : Nat → Menu X → Prop
  | start : Run V 0 V
  | step {k : Nat} {W : Menu X} (r : Run V k W) {a b : Wire X} (ha : W a) (hb : W b) :
      Run V (k+1) (extend W (mul a b))

theorem closed {V W : Menu X} {k : Nat} (c : Closed V) (r : Run V k W) : Closed W := by
  induction r with
  | start => exact c
  | step _ _ _ ih => exact extend_closed ih _

def sign (v : Bool) : Int := if v then -1 else 1
def bias (S : Finset X) (a : Wire X) := ∑ x ∈ S, sign (a x)

theorem local_rule (a b c : Bool) :
    2 * sign (c ^^ (a && b)) =
    sign c + sign (c ^^ a) + sign (c ^^ b) - sign (c ^^ (a ^^ b)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem product_rule (S : Finset X) (a b c : Wire X) :
    2 * bias S (add c (mul a b)) =
    bias S c + bias S (add c a) + bias S (add c b) - bias S (add c (add a b)) := by
  unfold bias
  rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun i _ => local_rule (a i) (b i) (c i)

/-- A divisibility lower bound valid on any finite domain satisfying the
    indicated initial character divisibility. -/
theorem divides {V W : Menu X} {n : Int} {k : Nat} (S : Finset X)
    (base : ∀ f, V f → n ∣ bias S f) (c : Closed V) (r : Run V k W) :
    ∀ f, W f → n ∣ 2^k * bias S f := by
  induction r with
  | start => simpa using base
  | @step k W r a b ha hb ih =>
    have cl : Closed W := closed c r
    intro f hf
    rcases hf with hf|⟨h,hh,rfl⟩
    · rw [pow_succ', mul_assoc]
      exact dvd_mul_of_dvd_right (ih f hf) _
    rw [pow_succ, mul_assoc, product_rule, mul_sub, mul_add, mul_add]
    exact dvd_sub (dvd_add (dvd_add (ih h hh) (ih _ (cl hh ha))) (ih _ (cl hh hb)))
      (ih _ (cl hh (cl ha hb)))

/-- Bits from V available without refining the declared public relation. -/
def Public (V : Menu X) (R : X → X → Prop) (f : Wire X) : Prop :=
  V f ∧ ∀ x y, R x y → f x = f y
def Separates (V : Menu X) (R : X → X → Prop) : Prop :=
  ∀ x y, ¬ R x y → ∃ f, Public V R f ∧ f x ≠ f y

/-- Arbitrary injective labelling, with no nonlinear operation hidden in encoding. -/
theorem quotient_iff (V : Menu X) (R : X → X → Prop) :
    Separates V R ↔ ∃ P : Menu X, (∀ f, P f → V f) ∧
      ∀ x y, R x y ↔ ∀ f, P f → f x = f y := by
  classical
  constructor
  · intro h
    refine ⟨Public V R, fun _ hf => hf.1, fun x y => ⟨?_, ?_⟩⟩
    · exact fun r _ hf => hf.2 x y r
    intro eq
    by_contra n
    obtain ⟨f,hf,ne⟩ := h x y n
    exact ne (eq f hf)
  · rintro ⟨P,v,s⟩ x y n
    by_contra h
    apply n
    apply (s x y).2
    intro f hf
    by_contra ne
    exact h ⟨f, ⟨v f hf, fun a b r => (s a b).1 r f hf⟩, ne⟩

/-- The product-closed region inside an ambient demand span contains
    every run which stays in that span. -/
theorem trapped {V W U A : Menu X} {k : Nat}
    (start : ∀ f, V f → A f)
    (cl : Closed A)
    (step : ∀ a b, A a → A b → U (mul a b) → A (mul a b))
    (run : Run V k W) (inside : ∀ f, W f → U f)
    (zero : V (fun _ => false)) : ∀ f, W f → A f := by
  suffices g : W (fun _ => false) ∧ (∀ f, W f → A f) from g.2
  induction run with
  | start => exact ⟨zero,start⟩
  | @step k W r a b ha hb ih =>
    obtain ⟨z,m⟩ := ih (fun x hx => inside x (.inl hx))
    have mem : U (mul a b) := by
      apply inside
      refine Or.inr ⟨_, z, ?_⟩
      funext x
      simp [add]
    refine ⟨Or.inl z,?_⟩
    intro f hf
    rcases hf with hf|⟨h,hh,rfl⟩
    · exact m f hf
    · exact cl (m h hh) (step a b (m a ha) (m b hb) mem)

#print axioms extend_closed
#print axioms closed
#print axioms local_rule
#print axioms product_rule
#print axioms divides
#print axioms quotient_iff
#print axioms trapped
end Paid
