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

theorem append_probe (F : W → W) (x z : W) :
    S.B x (flip S z (F x)) =
    xor (S.B x (F x)) (S.B (F x) z && S.B x z) := by
  cases h : S.B (F x) z <;> simp [flip,h,S.law]
end Boundary
