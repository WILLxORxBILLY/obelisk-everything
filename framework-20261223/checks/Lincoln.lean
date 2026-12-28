/-
Lincoln.lean -- small checks for the Lincoln / Obelisk report.
Lean 4.15.0 core only. No Mathlib, no `sorry`, no `native_decide`.
Every theorem is a finite check done by the kernel (`decide`) or linear arithmetic (`omega`).
Words of five letters are numbers 0..31. Bits 0,1,2 = "colour" letters, bits 3,4 = "weak" letters.
The split 3 + 2 and the charge rule are INPUTS, taken from the textbook SU(5)/Spin(10) scheme.
Written by the nested Lincoln research session (`related/LINCOLN.md`), rechecked by the framework session.
-/
set_option maxRecDepth 100000

namespace Lincoln

def bit (w i : Nat) : Nat := (w >>> i) % 2
def ones (w : Nat) : Nat := bit w 0 + bit w 1 + bit w 2 + bit w 3 + bit w 4

/-- Row `i` of the comparison table of five mutually other items: 0 at `i`, 1 elsewhere. -/
def row (i : Nat) : Nat := 31 ^^^ (1 <<< i)

/-- XOR of the rows picked by the bits of `c`. -/
def comb (c : Nat) : Nat :=
  (bit c 0 * row 0) ^^^ (bit c 1 * row 1) ^^^ (bit c 2 * row 2) ^^^
  (bit c 3 * row 3) ^^^ (bit c 4 * row 4)

/-- `w` can be built from the five rows by free XOR. -/
def derivable (w : Nat) : Bool := (List.range 32).any (fun c => comb c == w)

/-- 1. What five mutually other items can derive with free XOR = the even words. -/
theorem span_is_even : ∀ w : Fin 32,
    derivable w.val = (ones w.val % 2 == 0) := by decide

/-- 2. The constant (all ones) is not among them. This is step 2 at n = 5. -/
theorem constant_absent : ∀ c : Fin 32, comb c.val ≠ 31 := by decide

/-- 3. The opposite (complement) of a derivable word is never derivable. -/
theorem no_mirror : ∀ c d : Fin 32, comb c.val ^^^ 31 ≠ comb d.val := by decide

/-- The sixteen even words. -/
def gen : List Nat := (List.range 32).filter (fun w => ones w % 2 == 0)
theorem sixteen : gen.length = 16 := by decide

def N (w : Nat) : Int := bit w 0 + bit w 1 + bit w 2          -- colour letters
/-- three times the electric charge -/
def Q3 (w : Nat) : Int := 3 * (bit w 3 : Int) - N w
/-- twice the weak charge T3 -/
def T2 (w : Nat) : Int := (bit w 3 : Int) - (bit w 4 : Int)
/-- six times the hypercharge Y = Q - T3 -/
def Y6 (w : Nat) : Int := 2 * Q3 w - 3 * T2 w

def count (n q t : Int) : Nat :=
  (gen.filter (fun w => N w == n && Q3 w == q && T2 w * T2 w == t)).length

/-- 4. The sixteen words carry exactly the charges of one generation, listed as
left-handed fields: u, d (3 colours each); anti-u, anti-d (3 each); e, nu; anti-e, anti-nu. -/
theorem one_generation :
    count 1 2 1 = 3 ∧ count 1 (-1) 1 = 3 ∧ count 2 (-2) 0 = 3 ∧ count 2 1 0 = 3 ∧
    count 3 (-3) 1 = 1 ∧ count 3 0 1 = 1 ∧ count 0 3 0 = 1 ∧ count 0 0 0 = 1 := by decide

/-- 4b. Adding the constant (XOR with 11111) reverses every charge. -/
theorem opposite_flips_charge : ∀ w : Fin 32,
    Q3 (w.val ^^^ 31) = - Q3 w.val ∧ T2 (w.val ^^^ 31) = - T2 w.val := by decide

def sum (f : Nat → Int) : Int := (gen.map f).foldl (· + ·) 0

/-- 5. The four consistency sums vanish inside ONE generation, so they cannot fix how many. -/
theorem anomalies_vanish :
    sum Y6 = 0 ∧ sum (fun w => Y6 w * Y6 w * Y6 w) = 0 ∧
    sum (fun w => if T2 w = 0 then 0 else Y6 w) = 0 ∧
    sum (fun w => if N w = 1 ∨ N w = 2 then Y6 w else 0) = 0 := by decide

/-- 6. sum T3^2 / sum Q^2 = 3/8, written without fractions
(T3 = T2/2, Q = Q3/3, so 8 * 9 * sum T2^2 = 3 * 4 * sum Q3^2). -/
theorem three_eighths :
    72 * sum (fun w => T2 w * T2 w) = 12 * sum (fun w => Q3 w * Q3 w) ∧
    sum (fun w => Q3 w * Q3 w) = 48 := by decide

/-- 7. The Harari-Shupe preon table is the three-letter colour part: letters 0,1,2,3
occur 1,3,3,1 times, and each three-letter word has exactly two even completions. -/
theorem preon_counts :
    ((List.range 8).filter (fun p => N p == 0)).length = 1 ∧
    ((List.range 8).filter (fun p => N p == 1)).length = 3 ∧
    ((List.range 8).filter (fun p => N p == 2)).length = 3 ∧
    ((List.range 8).filter (fun p => N p == 3)).length = 1 ∧
    ∀ p : Fin 8, (gen.filter (fun w => w % 8 == p.val)).length = 2 := by decide

/-- 7b. A word that flips letters, `f ≠ 0`, turns the letterless word into one with letters.
So no single flipping word keeps the letter count: colour needs SUMS of words. -/
theorem no_single_word_keeps_count : ∀ f : Fin 8, f.val ≠ 0 → N (0 ^^^ f.val) ≠ N 0 := by decide

/-! One cell: profiles 1 = X, 2 = Z, 3 = both; `B` is the comparison, `turn` is Obelisk's turn. -/
def B (x y : Nat) : Nat := (bit x 0 * bit y 1 + bit x 1 * bit y 0) % 2
def turn (a x : Nat) : Nat := x ^^^ (B x a * a)

/-- 8. On one cell, each turn swaps the two other nonzero profiles and fixes its own. -/
theorem turns_swap :
    turn 1 1 = 1 ∧ turn 1 2 = 3 ∧ turn 1 3 = 2 ∧
    turn 2 2 = 2 ∧ turn 2 1 = 3 ∧ turn 2 3 = 1 ∧
    turn 3 3 = 3 ∧ turn 3 1 = 2 ∧ turn 3 2 = 1 := by decide

def s12 : Fin 3 → Fin 3 | 0 => 1 | 1 => 0 | 2 => 2
def s23 : Fin 3 → Fin 3 | 0 => 0 | 1 => 2 | 2 => 1

/-- 9. A 3 x 3 table unchanged by the two swaps (so by all six reorderings) has one value on
the diagonal and one value off it. -/
theorem symmetric_table (M : Fin 3 → Fin 3 → Int)
    (h1 : ∀ i j, M (s12 i) (s12 j) = M i j) (h2 : ∀ i j, M (s23 i) (s23 j) = M i j) :
    M 1 1 = M 0 0 ∧ M 2 2 = M 0 0 ∧
    M 1 0 = M 0 1 ∧ M 0 2 = M 0 1 ∧ M 1 2 = M 0 1 ∧ M 2 0 = M 0 1 ∧ M 2 1 = M 0 1 := by
  have a1 : M 1 1 = M 0 0 := h1 0 0
  have a2 : M 2 2 = M 1 1 := h2 1 1
  have a3 : M 1 0 = M 0 1 := h1 0 1
  have a4 : M 0 2 = M 0 1 := h2 0 1
  have a5 : M 1 2 = M 0 2 := h1 0 2
  have a6 : M 2 0 = M 1 0 := h2 1 0
  have a7 : M 2 1 = M 2 0 := h1 2 0
  omega

/-- 10. Such a table a, b sends (1,-1,0) and (0,1,-1) to a - b times themselves:
two of the three masses are equal. -/
theorem two_equal_masses (a b : Int) :
    (a * 1 + b * (-1) + b * 0 = (a - b) * 1 ∧ b * 1 + a * (-1) + b * 0 = (a - b) * (-1) ∧
     b * 1 + b * (-1) + a * 0 = (a - b) * 0) ∧
    (a * 0 + b * 1 + b * (-1) = (a - b) * 0 ∧ b * 0 + a * 1 + b * (-1) = (a - b) * 1 ∧
     b * 0 + b * 1 + a * (-1) = (a - b) * (-1)) := by omega

#print axioms span_is_even
#print axioms constant_absent
#print axioms no_mirror
#print axioms one_generation
#print axioms anomalies_vanish
#print axioms opposite_flips_charge
#print axioms three_eighths
#print axioms no_single_word_keeps_count
#print axioms preon_counts
#print axioms turns_swap
#print axioms symmetric_table
#print axioms two_equal_masses

end Lincoln
