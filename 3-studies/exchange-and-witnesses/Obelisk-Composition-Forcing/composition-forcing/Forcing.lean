import Std

namespace Boundary
structure Space (W : Type) where
  B : W → W → Bool
  add : W → W → W
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  law : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  sep : ∀ x y, (∀ t, B t x = B t y) → x = y

variable {W : Type} (S : Space W)

def flip (c x : W) := if S.B x c then S.add x c else x

theorem left (x y z : W) :
    S.B (S.add x y) z = xor (S.B x z) (S.B y z) := by
  rw [S.sym, S.law, S.sym z x, S.sym z y]

theorem rigid (c : W) (G : W → W)
    (support : ∀ x, G x = x ↔ S.B x c = false)
    (fixed : ∀ t, G t = t → ∀ x, S.B t (G x) = S.B t x) :
    G = flip S c := by
  funext x
  cases hx : S.B x c with
  | false => simpa [flip,hx] using (support x).mpr hx
  | true =>
    have transfer : ∀ t, S.B t c = true →
        xor (S.B t (G x)) (S.B x (G x)) = S.B t x := by
      intro t ht
      have h := fixed (S.add t x) ((support _).mpr (by rw [left,hx,ht]; rfl)) x
      simpa [left,S.alt] using h
    have active : S.B x (G x) = true := by
      cases h : S.B x (G x) with
      | true => rfl
      | false =>
        have eq : G x = x := by
          apply S.sep
          intro t
          cases ht : S.B t c with
          | false => exact fixed t ((support t).mpr ht) x
          | true => simpa [h] using transfer t ht
        have bad := (support x).mp eq
        simp [hx] at bad
    simp only [flip,hx, ↓reduceIte]
    apply S.sep
    intro t
    rw [S.law]
    cases ht : S.B t c with
    | false => simpa using fixed t ((support t).mpr ht) x
    | true =>
      have h := transfer t ht
      rw [active] at h
      rw [← h]
      cases S.B t (G x) <;> rfl

-- The preceding Space and rigid theorem are copied from reuse-boundary.
-- Commuting with an active flip forces its direction fixed.
theorem fix_control (G : W → W)
    (lin : ∀ x y, G (S.add x y) = S.add (G x) (G y))
    (pres : ∀ x y, S.B (G x) (G y) = S.B x y)
    (z : W) (active : ∃ x, S.B x z = true)
    (comm : ∀ x, G (flip S z x) = flip S z (G x)) : G z = z := by
  obtain ⟨x,hx⟩ := active
  have eq := comm x
  simp only [flip,hx, ↓reduceIte,lin] at eq
  cases h : S.B (G x) z with
  | false =>
    simp [h] at eq
    have p := congrArg (S.B (G x)) eq
    simp [S.law,S.alt,pres,hx] at p
  | true =>
    simp [h] at eq
    apply S.sep
    intro t
    have p := congrArg (S.B t) eq
    rw [S.law,S.law] at p
    cases ht : S.B t (G x) <;> simp [ht] at p <;> exact p

inductive Span (D : W → Prop) : W → Prop
  | atom (x) : D x → Span D x
  | sum {x y} : Span D x → Span D y → Span D (S.add x y)

theorem forced (G : W → W) (D : W → Prop) (c : W)
    (lin : ∀ x y, G (S.add x y) = S.add (G x) (G y))
    (pres : ∀ x y, S.B (G x) (G y) = S.B x y)
    (sig : ∀ x, S.B x (G x) = S.B x c)
    (controls : ∀ z, D z → ∃ x, S.B x z = true)
    (comm : ∀ z, D z → ∀ x, G (flip S z x) = flip S z (G x))
    (spans : ∀ x, S.B x c = false → Span S D x) :
    G = flip S c := by
  apply rigid S c G
  · intro x
    constructor
    · intro hx
      rw [← sig,hx,S.alt]
    · intro hx
      have hs := spans x hx
      clear hx
      induction hs with
      | atom z hz => exact fix_control S G lin pres z (controls z hz) (comm z hz)
      | sum _ _ ih ij => rw [lin,ih,ij]
  · intro t ht x
    simpa only [ht] using pres t x
end Boundary
