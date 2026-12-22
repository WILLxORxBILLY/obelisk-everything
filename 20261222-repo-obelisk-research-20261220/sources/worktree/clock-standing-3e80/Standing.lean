import Obelisk.Recovery
import Mathlib.Algebra.Group.Basic
namespace Standing
-- At a leaf, the firing bit is unchanged by the other two leaves.
-- The central firing changes every leaf bit by the same bit.
def mid (a b c f : Bool) := (((f ^^ a) ^^ b) ^^ c)
def fired (a b c f : Bool) :=
  let m := mid a b c f
  [a,b,c,m,c ^^ m,b ^^ m,a ^^ m]
theorem star : ∀ a b c f : Bool,
    let m := mid a b c f
    (a ^^ (a ^^ m)) = m ∧ (b ^^ (b ^^ m)) = m ∧ (c ^^ (c ^^ m)) = m ∧
    ((fired a b c f).foldl Bool.xor false = false) ∧
    (m = true → (fired a b c f).count true = 4) := by decide
-- Coefficients on a,b for chronological [b,a] and [a,a+b].
theorem crossing : ∀ u v : Bool,
    let k := (u ^^ v) ^^ u
    (u ^^ v, v) = (u ^^ k, k) ∧
    ((v ^^ (u ^^ v)) ^^ (u ^^ v)) = v := by decide
theorem incompatible {S : Type} (clock : S → Bool) (a b c : S → S) (x : S)
    (b1 : clock (b x) = !clock x) (a1 : clock (a (b x)) = !clock (b x))
    (a0 : clock (a x) = clock x) (c1 : clock (c (a x)) = !clock (a x))
    (law : a (b x) = c (a x)) : False := by
  rw [law,c1,a0,b1] at a1
  cases h : clock x <;> simp [h] at a1
variable {V : Type}
abbrev State (V : Type) := V × Bool
def shear (f : V → Bool) (p : State V) : State V := (p.1,p.2 ^^ f p.1)
def action (g : V → V) (f : V → Bool) (p : State V) : State V :=
  (g p.1,p.2 ^^ f p.1)
theorem compose (g h : V → V) (f k : V → Bool) :
    action h k ∘ action g f = action (h ∘ g) (fun x => f x ^^ k (g x)) := by
  funext p
  simp [action]
theorem cancel : ∀ t u v : Bool, (((t ^^ u) ^^ v) ^^ u) = (t ^^ v) := by decide
theorem transport (g h : V → V) (f k q : V → Bool)
    (inv : ∀ x, h (g x) = x) (rev : ∀ x, k (g x) = f x) :
    action h k ∘ shear q ∘ action g f = shear (q ∘ g) := by
  funext p
  simp only [Function.comp_apply,action,shear,inv,rev]
  exact congrArg (Prod.mk p.1) (cancel p.2 (f p.1) (q (g p.1)))
theorem seed (T : V → V) (q : V → Bool) (i : ∀ x, T (T x) = x) :
    action T (fun _ => false) ∘ action T q = shear q := by
  funext p
  simp [action,shear,i]
-- A single mismatched macro yields the whole family, using only old words.
theorem allCorrections (A : (State V → State V) → Prop)
    (mul : ∀ g h, A g → A h → A (g ∘ h))
    (T : V → V) (i : ∀ x, T (T x) = x) (q : V → Bool)
    (fast : A (action T q)) (slow : A (action T (fun _ => false)))
    (b : V → Bool) (g h : V → V) (f k : V → Bool)
    (fw : A (action g f)) (bw : A (action h k))
    (inv : ∀ x, h (g x) = x) (rev : ∀ x, k (g x) = f x)
    (orbit : q ∘ g = b) : A (shear b) := by
  have s := mul _ _ slow fast
  rw [seed T q i] at s
  have z := mul _ _ bw (mul _ _ s fw)
  rw [transport g h f k q inv rev,orbit] at z
  exact z
theorem repair {Y : Type} (q : V → V → Bool)
    (sep : Function.Injective q) (f : V → Y) :
    (∃ d : {y // ∃ x, f x = y} → (V → Bool), ∀ x, d ⟨f x,x,rfl⟩ = q x) ↔
      Function.Injective f := by
  rw [Obelisk.recovery_iff_constant_on_fibres f q]
  exact ⟨fun h _ _ e => sep (h _ _ e), fun h _ _ e => congrArg q (h e)⟩
#print axioms star
#print axioms crossing
#print axioms incompatible
#print axioms compose
#print axioms transport
#print axioms seed
#print axioms allCorrections
#print axioms repair
end Standing
namespace Standing
theorem weighted : ∀ a b c : Bool,
    (∀ u v : Bool, ((b && v) ^^ (a && (u ^^ v))) =
        ((a && u) ^^ (c && ((u ^^ v) ^^ u)))) ↔ c = (a ^^ b) := by decide
theorem tick : ∀ a b c f : Bool,
    ((fired a b c f).foldl Bool.xor false) = false ∧
    (mid a b c f = true → (fired a b c f).foldl Bool.xor false ≠ mid a b c f) := by decide
#print axioms weighted
#print axioms tick
end Standing
namespace Standing
-- The two firing patterns and the reversed crossing, with ordered products.
theorem exponent {G : Type} [Group G] (a b c : G)
    (x : b * a = c) (y : b = a * c) (z : a * b = c) :
    a * b = b * a ∧ a * a = 1 := by
  constructor
  · exact z.trans x.symm
  · apply mul_right_cancel (b := b)
    rw [mul_assoc,z,← y,one_mul]
#print axioms exponent
end Standing
