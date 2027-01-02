import Std

namespace Profile
variable {W : Type}

structure Space (W : Type) where
  B : W → W → Bool
  add : W → W → W
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  law : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  sep : ∀ x y, (∀ t, B t x = B t y) → x = y

variable (S : Space W)

def flip (a x : W) := if S.B x a then S.add x a else x

theorem response (x y a : W) :
    S.B x (flip S a y) = xor (S.B x y) (S.B y a && S.B x a) := by
  cases h : S.B y a <;> simp [flip,h,S.law]

theorem composite (a b x : W) :
    S.B x (flip S b (flip S a x)) =
      xor (xor (S.B x a) (S.B x b)) (S.B a b && S.B x a && S.B x b) := by
  rw [response, response, S.alt, S.sym (flip S a x) b, response, S.sym b x, S.sym b a]
  cases S.B x a <;> cases S.B x b <;> cases S.B a b <;> decide

theorem unique (a b : W) (h : S.B a b = false) (c : W) :
    (∀ x, S.B x (flip S b (flip S a x)) = S.B x c) ↔ c = S.add a b := by
  constructor
  · intro hc
    apply S.sep
    intro x
    rw [← hc x, composite, S.law, h]
    simp
  · intro hc x
    simp [hc, composite, S.law, h]

theorem impossible (a b : W) (h : S.B a b = true) (c : W)
    (hc : ∀ x, S.B x (flip S b (flip S a x)) = S.B x c) : False := by
  have ha := hc a
  have hb := hc b
  have hab := hc (S.add a b)
  rw [composite, S.sym (S.add a b) a, S.sym (S.add a b) b,
      S.sym (S.add a b) c, S.law, S.law, S.law, S.sym c a, S.sym c b] at hab
  have h' := S.sym b a
  simp [composite, S.alt, h', h] at ha hb hab
  simp_all

inductive Built (D : W → Prop) : W → Prop
  | input (x) : D x → Built D x
  | combine {x y} : Built D x → Built D y → Built D (flip S y x)

theorem barrier (D : W → Prop) (Q : W → Bool)
    (law : ∀ x y, Q (S.add x y) = xor (xor (Q x) (Q y)) (S.B x y))
    (base : ∀ x, D x → Q x = true) {z : W} (hz : Built S D z) :
    Q z = true := by
  induction hz with
  | input x hx => exact base x hx
  | @combine x y _ _ ih ij =>
    cases h : S.B x y <;> simp [flip,h,law,ih,ij]
end Profile
