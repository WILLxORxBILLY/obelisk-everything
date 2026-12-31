import Mathlib.Tactic.Ring
import Mathlib.Data.Rat.Defs

namespace PairStation
set_option autoImplicit false
set_option maxHeartbeats 3000000

-- These are scaled differences on the ten square basis vectors, lexicographic.
-- A measured row at tick t has already been multiplied by 4^t.
theorem schedule (a b c d : Bool) :
    let o := (!a) && d
    let i := (!b) && c
    let arm := (xor a o) && (xor b i)
    arm = ((a || d) && (b || c)) ∧
    (arm = true → ((a && o) = false ∧ (b && i) = false ∧
      (o = true → d = true) ∧ (i = true → c = true))) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem guard {X Y : Type} {obs : X → Y} {target : X → Bool}
    {x x' : X} (equal : obs x = obs x') (split : target x ≠ target x') :
    ¬ ∃ f : Y → Bool, ∀ w : X, f (obs w) = target w := by
  rintro ⟨f,h⟩
  exact split ((h x).symm.trans ((congrArg f equal).trans (h x')))

#print axioms schedule
#print axioms guard

theorem panel12 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : ℚ) :
    let y0 := (1) * x0
    let y1 := (1) * x0 + (1) * x4
    let y2 := (1) * x1
    let y3 := (2) * x1 + (1) * x5
    let y4 := (5) * x0 + (1) * x2 + (3) * x4
    let y5 := (8) * x0 + (3) * x2 + (9) * x4 + (1) * x6 + (3) * x7
    let y6 := (9) * x1 + (1) * x3 + (4) * x5
    let y7 := (20) * x1 + (4) * x3 + (16) * x5 + (4) * x8
    let y8 := (35) * x0 + (14) * x2 + (35) * x4 + (5) * x6 + (10) * x7
    let y9 := (70) * x0 + (40) * x2 + (94) * x4 + (24) * x6 + (50) * x7 + (10) * x9
    (100) * y0 = 100 * x0 ∧
    (100) * y2 = 100 * x1 ∧
    (-200) * y0 + (-300) * y1 + (100) * y4 = 100 * x2 ∧
    (-100) * y2 + (-400) * y3 + (100) * y6 = 100 * x3 ∧
    (-100) * y0 + (100) * y1 = 100 * x4 ∧
    (-200) * y2 + (100) * y3 = 100 * x5 ∧
    (280) * y0 + (420) * y1 + (-240) * y4 + (-200) * y5 + (60) * y8 = 100 * x6 ∧
    (140) * y0 + (-140) * y1 + (-20) * y4 + (100) * y5 + (-20) * y8 = 100 * x7 ∧
    (400) * y2 + (-100) * y6 + (25) * y7 = 100 * x8 ∧
    (-332) * y0 + (-48) * y1 + (276) * y4 + (-20) * y5 + (-44) * y8 + (10) * y9 = 100 * x9 := by
  dsimp only
  repeat' apply And.intro
  all_goals ring
#print axioms panel12

theorem panel14 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : ℚ) :
    let y0 := (1) * x0
    let y1 := (1) * x7 + (1) * x9
    let y2 := (1) * x1
    let y3 := (1) * x5 + (2) * x8
    let y4 := (5) * x0 + (1) * x2 + (3) * x4
    let y5 := (1) * x2 + (3) * x4 + (3) * x6 + (9) * x7 + (8) * x9
    let y6 := (9) * x1 + (1) * x3 + (4) * x5
    let y7 := (4) * x1 + (4) * x3 + (16) * x5 + (20) * x8
    let y8 := (35) * x0 + (14) * x2 + (35) * x4 + (5) * x6 + (10) * x7
    let y9 := (10) * x0 + (24) * x2 + (50) * x4 + (40) * x6 + (94) * x7 + (70) * x9
    (3260) * y0 = 3260 * x0 ∧
    (3260) * y2 = 3260 * x1 ∧
    (-9400) * y0 + (14700) * y1 + (7100) * y4 + (-8400) * y5 + (-960) * y8 + (750) * y9 = 3260 * x2 ∧
    (12388) * y2 + (-13040) * y3 + (-1956) * y6 + (1304) * y7 = 3260 * x3 ∧
    (-2300) * y0 + (-4900) * y1 + (-1280) * y4 + (2800) * y5 + (320) * y8 + (-250) * y9 = 3260 * x4 ∧
    (-10432) * y2 + (3260) * y3 + (1304) * y6 + (-326) * y7 = 3260 * x5 ∧
    (2600) * y0 + (-9060) * y1 + (880) * y4 + (520) * y5 + (-220) * y8 + (70) * y9 = 3260 * x6 ∧
    (8500) * y0 + (1100) * y1 + (-5900) * y4 + (1700) * y5 + (660) * y8 + (-210) * y9 = 3260 * x7 ∧
    (5216) * y2 + (-652) * y6 + (163) * y7 = 3260 * x8 ∧
    (-8500) * y0 + (2160) * y1 + (5900) * y4 + (-1700) * y5 + (-660) * y8 + (210) * y9 = 3260 * x9 := by
  dsimp only
  repeat' apply And.intro
  all_goals ring
#print axioms panel14

theorem panel52 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : ℚ) :
    let y0 := (1) * x9
    let y1 := (1) * x0 + (1) * x4
    let y2 := (1) * x8
    let y3 := (2) * x1 + (1) * x5
    let y4 := (1) * x6 + (3) * x7 + (5) * x9
    let y5 := (8) * x0 + (3) * x2 + (9) * x4 + (1) * x6 + (3) * x7
    let y6 := (1) * x3 + (4) * x5 + (9) * x8
    let y7 := (20) * x1 + (4) * x3 + (16) * x5 + (4) * x8
    let y8 := (5) * x2 + (10) * x4 + (14) * x6 + (35) * x7 + (35) * x9
    let y9 := (70) * x0 + (40) * x2 + (94) * x4 + (24) * x6 + (50) * x7 + (10) * x9
    (-8500) * y0 + (2160) * y1 + (5900) * y4 + (-1700) * y5 + (-660) * y8 + (210) * y9 = 3260 * x0 ∧
    (5216) * y2 + (-652) * y6 + (163) * y7 = 3260 * x1 ∧
    (2600) * y0 + (-9060) * y1 + (880) * y4 + (520) * y5 + (-220) * y8 + (70) * y9 = 3260 * x2 ∧
    (12388) * y2 + (-13040) * y3 + (-1956) * y6 + (1304) * y7 = 3260 * x3 ∧
    (8500) * y0 + (1100) * y1 + (-5900) * y4 + (1700) * y5 + (660) * y8 + (-210) * y9 = 3260 * x4 ∧
    (-10432) * y2 + (3260) * y3 + (1304) * y6 + (-326) * y7 = 3260 * x5 ∧
    (-9400) * y0 + (14700) * y1 + (7100) * y4 + (-8400) * y5 + (-960) * y8 + (750) * y9 = 3260 * x6 ∧
    (-2300) * y0 + (-4900) * y1 + (-1280) * y4 + (2800) * y5 + (320) * y8 + (-250) * y9 = 3260 * x7 ∧
    (3260) * y2 = 3260 * x8 ∧
    (3260) * y0 = 3260 * x9 := by
  dsimp only
  repeat' apply And.intro
  all_goals ring
#print axioms panel52

theorem panel54 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : ℚ) :
    let y0 := (1) * x9
    let y1 := (1) * x7 + (1) * x9
    let y2 := (1) * x8
    let y3 := (1) * x5 + (2) * x8
    let y4 := (1) * x6 + (3) * x7 + (5) * x9
    let y5 := (1) * x2 + (3) * x4 + (3) * x6 + (9) * x7 + (8) * x9
    let y6 := (1) * x3 + (4) * x5 + (9) * x8
    let y7 := (4) * x1 + (4) * x3 + (16) * x5 + (20) * x8
    let y8 := (5) * x2 + (10) * x4 + (14) * x6 + (35) * x7 + (35) * x9
    let y9 := (10) * x0 + (24) * x2 + (50) * x4 + (40) * x6 + (94) * x7 + (70) * x9
    (-332) * y0 + (-48) * y1 + (276) * y4 + (-20) * y5 + (-44) * y8 + (10) * y9 = 100 * x0 ∧
    (400) * y2 + (-100) * y6 + (25) * y7 = 100 * x1 ∧
    (280) * y0 + (420) * y1 + (-240) * y4 + (-200) * y5 + (60) * y8 = 100 * x2 ∧
    (-100) * y2 + (-400) * y3 + (100) * y6 = 100 * x3 ∧
    (140) * y0 + (-140) * y1 + (-20) * y4 + (100) * y5 + (-20) * y8 = 100 * x4 ∧
    (-200) * y2 + (100) * y3 = 100 * x5 ∧
    (-200) * y0 + (-300) * y1 + (100) * y4 = 100 * x6 ∧
    (-100) * y0 + (100) * y1 = 100 * x7 ∧
    (100) * y2 = 100 * x8 ∧
    (100) * y0 = 100 * x9 := by
  dsimp only
  repeat' apply And.intro
  all_goals ring
#print axioms panel54
end PairStation
