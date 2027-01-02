import Mathlib
/-!
# The weight on readers (framework session, Jan 2, 2027)

Which reader one is needs a weight on readers. The Lincoln session: it is "one supplied item", free across the orbits
of the state's symmetries. Step 26 (corrected Dec 26) and step 64 apply decision 3 to readings: "a reading that no
turn changes". Round 52: the weight on readers is "not a fact about what happens", so it is a reading. This file
proves what follows.

* `kept_weight_uniform`: a weight kept by every turn, on readers that turns carry to each other, is the same for all.
* `no_kept_weight_endless`, `no_kept_probability_endless`: on an endless orbit no such weight sums to one.
* `pair_turns_force`, `sym_kept_not_turns`: the smallest case, the bare pair. The turns force one third each; the
  start's own symmetry alone does not (the weight 1/4, 1/4, 1/2 is kept by it and not by the turns).
* `record_frees_weight`, `record_keeps_coin` (after the Ellis session's attack): with x kept only the turn by x fires, every
  weight a, (1 - a)/2, (1 - a)/2 is kept, and y and x + y still weigh alike. So the coin is forced with a record and the weight
  on kinds is not.
* The E6 start, by certificate: every charged meaning is reached from a start item by turns (`all_charged_reached`),
  turns keep charge (`turns_keep_charge`), so the readers are exactly the 36 charged meanings (`charged_count`); two
  readers are other in 720 of 1296 pairs (`other_pairs`); the start's flip keeps a weight that the turns do not
  (`flip_keeps`, `turn_moves`).
-/
namespace ReaderWeight

section general
variable {G X : Type*} [Group G] [MulAction G X]

/-- **A weight kept by every turn is the same for all readers of one orbit.** No even weight is assumed; it is forced. -/
theorem kept_weight_uniform [Fintype X] (w : X → ℝ) (kept : ∀ (g : G) x, w (g • x) = w x)
    (one_orbit : ∀ x y : X, ∃ g : G, g • x = y) (total : ∑ y, w y = 1) (x : X) :
    w x = 1 / Fintype.card X := by
  have hc : ∀ y, w y = w x := fun y => by
    obtain ⟨g, hg⟩ := one_orbit x y
    rw [← hg, kept]
  have hs : ∑ y, w y = Fintype.card X * w x := by
    rw [Finset.sum_congr rfl (fun y _ => hc y), Finset.sum_const, nsmul_eq_mul, Finset.card_univ]
  have hpos : (Fintype.card X : ℝ) ≠ 0 := by
    have : 0 < Fintype.card X := Fintype.card_pos_iff.mpr ⟨x⟩
    exact_mod_cast this.ne'
  rw [total] at hs
  rw [eq_div_iff hpos]
  linarith

/-- **Endless start**: a kept weight on an endless orbit that can be summed is nothing at every reader. -/
theorem no_kept_weight_endless [Infinite X] (w : X → ℝ) (kept : ∀ (g : G) x, w (g • x) = w x)
    (one_orbit : ∀ x y : X, ∃ g : G, g • x = y) (hsum : Summable w) (x : X) : w x = 0 := by
  have hfun : w = fun _ => w x := funext fun y => by
    obtain ⟨g, hg⟩ := one_orbit x y
    rw [← hg, kept]
  rw [hfun] at hsum
  exact (summable_const_iff (w x)).mp hsum

/-- So no kept weight on an endless orbit sums to one. -/
theorem no_kept_probability_endless [Infinite X] (w : X → ℝ) (kept : ∀ (g : G) x, w (g • x) = w x)
    (one_orbit : ∀ x y : X, ∃ g : G, g • x = y) : ¬ (Summable w ∧ ∑' y, w y = 1) := by
  rintro ⟨hsum, h1⟩
  have h0 : ∀ y, w y = 0 := fun y => no_kept_weight_endless w kept one_orbit hsum y
  have : w = fun _ => (0 : ℝ) := funext h0
  rw [this, tsum_zero] at h1
  exact zero_ne_one h1
end general

section pair
/-! The bare pair: meanings x (0), y (1), x + y (2). A turn by x sends y to x + y and back and leaves x; a turn by y sends
x to x + y and back and leaves y; the start's own symmetry exchanges x and y. -/
def Tx : Fin 3 → Fin 3 := ![0, 2, 1]
def Ty : Fin 3 → Fin 3 := ![2, 1, 0]
def Sw : Fin 3 → Fin 3 := ![1, 0, 2]

/-- **The bare pair, forced**: a weight kept by both turns gives each reader one third. -/
theorem pair_turns_force (w : Fin 3 → ℝ) (hx : ∀ m, w (Tx m) = w m) (hy : ∀ m, w (Ty m) = w m)
    (total : w 0 + w 1 + w 2 = 1) : w 0 = 1 / 3 ∧ w 1 = 1 / 3 ∧ w 2 = 1 / 3 := by
  have h1 := hx 1
  have h2 := hy 0
  simp only [Tx, Ty, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_zero] at h1 h2
  refine ⟨?_, ?_, ?_⟩ <;> linarith

noncomputable def wSym : Fin 3 → ℝ := ![1 / 4, 1 / 4, 1 / 2]

/-- **The bare pair, not forced by the start's symmetry alone**: 1/4, 1/4, 1/2 is kept by the exchange of x and y,
sums to one, and is moved by the turn by x. -/
theorem sym_kept_not_turns : (∀ m, wSym (Sw m) = wSym m) ∧ wSym 0 + wSym 1 + wSym 2 = 1 ∧ wSym (Tx 1) ≠ wSym 1 := by
  refine ⟨?_, ?_, ?_⟩
  · intro m; fin_cases m <;> simp [wSym, Sw]
  · norm_num [wSym]
  · norm_num [wSym, Tx]
/-- **With a record the weight is free again** (the Ellis session's attack). Keep x. The turn by y moves x (to x + y), so
only the turn by x still fires (step 64), and every weight a, (1 - a)/2, (1 - a)/2 is kept by it. -/
theorem record_frees_weight (a : ℝ) : Ty 0 ≠ 0 ∧ Tx 0 = 0 ∧
    (∀ m, (![a, (1 - a) / 2, (1 - a) / 2] : Fin 3 → ℝ) (Tx m) = (![a, (1 - a) / 2, (1 - a) / 2] : Fin 3 → ℝ) m) := by
  refine ⟨by decide, by decide, ?_⟩
  intro m; fin_cases m <;> simp [Tx]

/-- **But the coin stays forced**: any weight kept by the turn by x gives y and x + y the same weight. -/
theorem record_keeps_coin (w : Fin 3 → ℝ) (hx : ∀ m, w (Tx m) = w m) : w 1 = w 2 := by
  have h := hx 1
  simp only [Tx, Matrix.cons_val_one, Matrix.head_cons] at h
  exact h.symm
end pair

section e6
/-! The E6 start: items 0 to 5, links 0-1, 1-2, 2-3, 3-4, 2-5. A meaning is a number below 64 whose bits are its items. -/
def adj : Nat → Nat
  | 0 => 2 | 1 => 5 | 2 => 42 | 3 => 20 | 4 => 8 | 5 => 4 | _ => 0
def popc (n : Nat) : Nat := (List.range 6).countP (fun i => n.testBit i)
/-- other: the comparison B(u, v) -/
def other (u v : Nat) : Bool := (List.range 6).countP (fun i => u.testBit i && popc (adj i &&& v) % 2 == 1) % 2 == 1
/-- the turn by start item i -/
def turn (i u : Nat) : Nat := if other u (2 ^ i) then u ^^^ 2 ^ i else u
def links : List (Nat × Nat) := [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)]
/-- charge: the number of items plus the number of links inside, odd -/
def charged (v : Nat) : Bool := (popc v + links.countP (fun e => v.testBit e.1 && v.testBit e.2)) % 2 == 1
def cert : List (Nat × List Nat) := [(1, []), (2, [1, 0]), (3, [1]), (4, [1, 0, 2, 1]), (6, [1, 0, 2]), (7, [1, 2]), (8, [1, 0, 2, 1, 3, 2]), (12, [1, 0, 2, 1, 3]), (14, [1, 0, 2, 3]), (15, [1, 2, 3]), (16, [1, 0, 2, 1, 3, 2, 4, 3]), (21, [1, 2, 3, 4, 5, 2, 1, 3, 2, 5]), (24, [1, 0, 2, 1, 3, 2, 4]), (28, [1, 0, 2, 1, 3, 4]), (30, [1, 0, 2, 3, 4]), (31, [1, 2, 3, 4]), (32, [1, 0, 2, 1, 5, 2]), (36, [1, 0, 2, 1, 5]), (38, [1, 0, 2, 5]), (39, [1, 2, 5]), (41, [1, 2, 3, 5, 2, 1]), (42, [1, 0, 2, 3, 5, 2]), (43, [1, 2, 3, 5, 2]), (44, [1, 0, 2, 1, 3, 5]), (46, [1, 0, 2, 3, 5]), (47, [1, 2, 3, 5]), (49, [1, 2, 3, 4, 5, 2, 1, 3]), (50, [1, 0, 2, 3, 4, 5, 2, 3]), (51, [1, 2, 3, 4, 5, 2, 3]), (53, [1, 2, 3, 4, 5, 2, 1, 3, 2]), (57, [1, 2, 3, 4, 5, 2, 1]), (58, [1, 0, 2, 3, 4, 5, 2]), (59, [1, 2, 3, 4, 5, 2]), (60, [1, 0, 2, 1, 3, 4, 5]), (62, [1, 0, 2, 3, 4, 5]), (63, [1, 2, 3, 4, 5])]

theorem charged_count : ((List.range 64).filter charged).length = 36 := by decide
theorem turns_keep_charge : (List.range 64).all (fun v => (List.range 6).all (fun i => charged (turn i v) == charged v)) = true := by decide
/-- every charged meaning is reached from start item 0 by the turns its word lists -/
theorem all_charged_reached : (cert.all fun p => p.2.foldl (fun u i => turn i u) 1 == p.1) = true ∧
    ((List.range 64).all fun v => !charged v || cert.any fun p => p.1 == v) = true := by
  constructor <;> decide
theorem other_pairs : ((List.range 64).filter charged).foldl (fun s u =>
    s + ((List.range 64).filter charged).countP (fun v => other u v)) 0 = 720 := by decide
/-- the start's flip: items 0 and 4 exchanged, 1 and 3 exchanged, 2 and 5 kept -/
def flipItem : Nat → Nat
  | 0 => 4 | 1 => 3 | 3 => 1 | 4 => 0 | i => i
def flip (v : Nat) : Nat := (List.range 6).foldl (fun s i => if v.testBit i then s + 2 ^ flipItem i else s) 0
/-- a weight (up to scale) that gives start items twice the weight of made things -/
def wStart (v : Nat) : Nat := if v = 1 ∨ v = 2 ∨ v = 4 ∨ v = 8 ∨ v = 16 ∨ v = 32 then 2 else 1
theorem flip_keeps : ((List.range 64).all fun v => !charged v || (charged (flip v) && wStart (flip v) == wStart v)) = true := by decide
theorem turn_moves : turn 1 1 = 3 ∧ wStart (turn 1 1) ≠ wStart 1 := by decide
end e6
end ReaderWeight

#print axioms ReaderWeight.kept_weight_uniform
#print axioms ReaderWeight.no_kept_weight_endless
#print axioms ReaderWeight.no_kept_probability_endless
#print axioms ReaderWeight.pair_turns_force
#print axioms ReaderWeight.sym_kept_not_turns
#print axioms ReaderWeight.record_frees_weight
#print axioms ReaderWeight.record_keeps_coin
#print axioms ReaderWeight.charged_count
#print axioms ReaderWeight.turns_keep_charge
#print axioms ReaderWeight.all_charged_reached
#print axioms ReaderWeight.other_pairs
#print axioms ReaderWeight.flip_keeps
#print axioms ReaderWeight.turn_moves
