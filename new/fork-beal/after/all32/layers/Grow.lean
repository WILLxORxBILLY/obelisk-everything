import Std

namespace Fan
local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩

-- A single Plücker coordinate, on basis positions 12,13,23,14,24,34.
structure B where
  p : Bool
  q : Bool
  r : Bool
  s : Bool
  t : Bool
  u : Bool

def plus (x y : B) : B :=
  ⟨x.p ^^ y.p, x.q ^^ y.q, x.r ^^ y.r, x.s ^^ y.s, x.t ^^ y.t, x.u ^^ y.u⟩

def square (x : B) : Bool := (x.p && x.u) ^^ (x.q && x.t) ^^ (x.r && x.s)

def cross (x y : B) : Bool :=
  (x.p && y.u) ^^ (x.u && y.p) ^^ (x.q && y.t) ^^ (x.t && y.q) ^^
  (x.r && y.s) ^^ (x.s && y.r)

theorem component (a b c d e f : Bool) :
    ((a && b) ^^ ((a ^^ c) && (b ^^ d)) ^^ ((a ^^ e) && (b ^^ f)) ^^
     ((a ^^ c ^^ e) && (b ^^ d ^^ f))) = ((c && f) ^^ (d && e)) := by decide +revert

theorem vanish (x y z : B)
    (h₁ : square x = false) (h₂ : square (plus x y) = false)
    (h₃ : square (plus x z) = false) (h₄ : square (plus (plus x y) z) = false) :
    cross y z = false := by
  suffices cross y z = (square x ^^ square (plus x y) ^^ square (plus x z) ^^
                      square (plus (plus x y) z)) by
    rw [this, h₁, h₂, h₃, h₄]
    rfl
  calc
    _ = (((y.p && z.u) ^^ (y.u && z.p)) ^^ ((y.q && z.t) ^^ (y.t && z.q)) ^^
              ((y.r && z.s) ^^ (y.s && z.r))) := by unfold cross; ac_rfl
    _ = _ := by
      rw [← component x.p x.u y.p y.u z.p z.u, ← component x.q x.t y.q y.t z.q z.t,
          ← component x.r x.s y.r y.s z.r z.s]
      unfold square plus
      simp only
      ac_rfl

-- The common-factor alternative in the written proof, once the geometric
-- dimension bounds are supplied. This also covers t=4 where the second
-- bound on its own gives equality.
theorem two_bounds (t D : Nat) (ht : 4 ≤ t) (hstar : 6 ≤ t - 1)
    (hneed : D + 10 = 4*t) (hcap : D + 6 ≤ 3*t) : False := by omega

theorem strict (r t n : Nat) (h : r+t+1 ≤ n) : r+t < n := by omega

#print axioms vanish
#print axioms two_bounds
#print axioms strict
end Fan
