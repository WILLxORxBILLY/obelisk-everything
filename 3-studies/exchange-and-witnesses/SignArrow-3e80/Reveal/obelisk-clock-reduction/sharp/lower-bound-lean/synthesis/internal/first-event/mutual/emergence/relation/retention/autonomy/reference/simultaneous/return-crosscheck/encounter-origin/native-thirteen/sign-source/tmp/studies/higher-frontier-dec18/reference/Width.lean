import Obelisk

namespace Surgery
-- Elements are a + b X + c Y + d XY. Unit denominator and writhe sign stripped.
abbrev Four := Int × Int × Int × Int
def step (anti : Bool) (v : Four) (y : Bool) : Four :=
  let (a,b,c,d) := v
  let k : Int := if anti then -1 else 1
  if y then (a-c,b-d,c+a,d+b) else (a-b,b+a,c-k*d,d+k*c)
def scalar (anti : Bool) (w : List Bool) :=
  (w.foldl (step anti) ((1,0,0,0) : Four)).1
def agree (w : List Bool) :=
  decide ((scalar true w)^2 = (scalar false w)^2)
def loop := [false,false,true,true,false,false,true,true]

theorem shorter : agree [] = true ∧
    (∀ a, agree [a] = true) ∧ (∀ a b, agree [a,b] = true) ∧
    (∀ a b c, agree [a,b,c] = true) := by decide +kernel
theorem contiguous :
    ((List.range 8).all fun start =>
       (List.range 9).all fun len => agree (((loop ++ loop).drop start).take len)) = true := by
  decide +kernel
theorem separates : scalar true loop = -16 ∧ scalar false loop = 16 ∧
    scalar true [false,true,false,true] = -2 ∧ scalar false [false,true,false,true] = 0 := by
  decide +kernel

def bit (x : Bool) : Int := if x then -1 else 1
def block (a b k : Bool) := 1 + bit a + bit b + bit a * bit b * bit k

theorem recoverPolar : ∀ a b k : Bool, (block a b k)^2 = 4 ↔ k = true := by
  decide +kernel
theorem eliminate : ∀ a b : Bool, block a b true = 2 * bit (a && b) := by
  decide +kernel

def old (k : Bool) := ((List.range 8).map fun start =>
  (List.range 9).map fun len => (scalar k (((loop ++ loop).drop start).take len))^2)
theorem lower :
    ¬ (∃ d : {y // ∃ x, old x = y} → Int,
        ∀ x, d ⟨old x,x,rfl⟩ = scalar x loop) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e := h true false (by decide +kernel)
  rw [separates.1,separates.2.1] at e
  contradiction
end Surgery

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Surgery.shorter
#print axioms Surgery.contiguous
#print axioms Surgery.separates
#print axioms Surgery.recoverPolar
#print axioms Surgery.eliminate
#print axioms Surgery.lower
