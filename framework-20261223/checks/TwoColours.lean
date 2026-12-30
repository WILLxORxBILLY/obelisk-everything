import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors
import Mathlib.Algebra.Group.UniqueProds.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # Turning in two colours. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 174)
The start is any net of items: a and b are other when they are linked. A meaning m says of each item whether it is in it an odd (1) or an even (0) number of times. m is other to a when an odd number of
the neighbours of a are in it. The register's turn (F18) puts a in, or takes it out, just when m and a are other.
1. `turn_at`: so the turn by a changes m at a only: it adds up what is at the neighbours of a.
2. `order_free`: two items that are not linked may turn in either order. So on a net in two colours, with no link inside a colour, all items of a colour can turn at one beat.
3. `law`: let the colours take turns. Then what an item holds next is the sum of its neighbours now and what it held before: H (t + 2) a = sum of H (t + 1) b + H t a. That is the law of a wave, by odd
   and even, on every such net.
4. `same_law_doubled`: on a net that is alike in every place the same law holds for 2^k beats and links 2^k times as long, for every k. The law has no scale of its own.
5. `nothing_travels`: on the square net let W n be what the colour holds that has turned at beat n, as a sum of places. If after j beats a finite thing were itself again, moved by d or not moved, it would be
   nothing. So no finite thing travels whole there, and none comes back. The proof presses the plane onto a row in three ways, and uses that finite sums of moves have no divisors of nothing (Mathlib).
6. `no_thing_travels`: the same, said of the register's own turn on the square net in its two colours (`layer_law`, `Wd_is` are the link). -/
open Finset
namespace TwoColours
set_option linter.unusedSectionVars false
variable {V : Type*} [DecidableEq V] (N : V → Finset V)
/-- is m other to a? 1 for yes -/
def B (m : V → ZMod 2) (a : V) : ZMod 2 := ∑ b ∈ N a, m b
/-- the register's turn -/
def turn (a : V) (m : V → ZMod 2) : V → ZMod 2 := if B N m a = 1 then m + Pi.single a 1 else m
theorem turn_at (a : V) (m : V → ZMod 2) (x : V) : turn N a m x = if x = a then m a + ∑ b ∈ N a, m b else m x := by
  have two : ∀ z : ZMod 2, z = 0 ∨ z = 1 := by decide
  unfold turn
  rcases two (B N m a) with h | h
  · rw [if_neg (by rw [h]; decide)]; split_ifs with e
    · subst e; unfold B at h; rw [h, add_zero]
    · rfl
  · rw [if_pos h]; split_ifs with e
    · subst e; unfold B at h; rw [h]; simp
    · simp [Pi.single_apply, e]
/-- **2.** two items that are not linked -/
theorem order_free {a b : V} (ne : a ≠ b) (h1 : a ∉ N b) (h2 : b ∉ N a) (m : V → ZMod 2) : turn N a (turn N b m) = turn N b (turn N a m) := by
  funext x
  have s1 : ∑ c ∈ N a, turn N b m c = ∑ c ∈ N a, m c := sum_congr rfl fun c hc => by rw [turn_at, if_neg (show c ≠ b from fun e => h2 (by rw [← e]; exact hc))]
  have s2 : ∑ c ∈ N b, turn N a m c = ∑ c ∈ N b, m c := sum_congr rfl fun c hc => by rw [turn_at, if_neg (show c ≠ a from fun e => h1 (by rw [← e]; exact hc))]
  rw [turn_at, turn_at N b (turn N a m), s1, s2, turn_at, turn_at N a m x, turn_at N b m x, turn_at N a m b]
  by_cases e1 : x = a <;> by_cases e2 : x = b
  · exact absurd (e1.symm.trans e2) ne
  · subst e1; simp [ne]
  · subst e2; simp [Ne.symm ne]
  · simp [e1, e2]
/-- all items of one colour turn -/
def beat (col : V → ZMod 2) (c : ZMod 2) (m : V → ZMod 2) : V → ZMod 2 := fun a => if col a = c then m a + ∑ b ∈ N a, m b else m a
/-- beat t turns the colour of t -/
def H (col : V → ZMod 2) (m : V → ZMod 2) : ℕ → V → ZMod 2
  | 0 => m
  | t + 1 => beat N col t (H col m t)
/-- **3. The law.** For an item whose colour turns at beat t + 1 -/
theorem law (col : V → ZMod 2) (m : V → ZMod 2) (t : ℕ) (a : V) (h : col a = (t : ZMod 2) + 1) : H N col m (t + 2) a = ∑ b ∈ N a, H N col m (t + 1) b + H N col m t a := by
  have rest : H N col m (t + 1) a = H N col m t a := by
    show beat N col t (H N col m t) a = _
    unfold beat; rw [if_neg (by rw [h]; intro e; exact absurd (add_right_eq_self.1 e) one_ne_zero)]
  show beat N col ((t + 1 : ℕ) : ZMod 2) (H N col m (t + 1)) a = _
  unfold beat; rw [if_pos (by rw [h]; push_cast; rfl), rest, add_comm]
/-! ## 4. No scale -/
/-- in any ring where 1 + 1 = 0: a law W (n + 2) = X W (n + 1) + W n gives the same law for twice, four times, eight times as many steps, with X squared each time -/
theorem doubled {R : Type*} [CommRing R] [CharP R 2] (X : R) (W : ℕ → R) (h : ∀ n, W (n + 2) = X * W (n + 1) + W n) (k : ℕ) : ∀ n, W (n + 2 * 2 ^ k) = X ^ 2 ^ k * W (n + 2 ^ k) + W n := by
  induction k with
  | zero => intro n; simpa using h n
  | succ k ih =>
    intro n
    have a := ih n; have b := ih (n + 2 ^ k); have c := ih (n + 2 * 2 ^ k)
    have e1 : n + 2 ^ k + 2 * 2 ^ k = n + 2 * 2 ^ k + 2 ^ k := by ring
    have e2 : n + 2 ^ k + 2 ^ k = n + 2 * 2 ^ k := by ring
    rw [e1, e2] at b
    have e3 : n + 2 * 2 ^ (k + 1) = n + 2 * 2 ^ k + 2 * 2 ^ k := by ring
    have e4 : n + 2 ^ (k + 1) = n + 2 * 2 ^ k := by ring
    have two : (2 : R) = 0 := CharTwo.two_eq_zero
    have p : X ^ 2 ^ (k + 1) = X ^ 2 ^ k * X ^ 2 ^ k := by rw [← pow_add]; congr 1; ring
    rw [e3, e4, p, c, b]
    linear_combination a + (X ^ 2 ^ k * W (n + 2 ^ k)) * two
/-- **4. The same law at every doubled scale.** On a net that is alike in every place, let x i move everything by one link in the direction i. Then x i ^ 2^k moves it by 2^k links that way. What there is
2^k beats later and what there was 2^k beats before make together, by odd and even, one copy of what is there now in each direction, 2^k links away. -/
theorem same_law_doubled {R ι : Type*} [CommRing R] [CharP R 2] (dirs : Finset ι) (x : ι → R) (W : ℕ → R) (h : ∀ n, W (n + 2) = (∑ i ∈ dirs, x i) * W (n + 1) + W n) (k n : ℕ) :
    W (n + 2 * 2 ^ k) + W n = ∑ i ∈ dirs, x i ^ 2 ^ k * W (n + 2 ^ k) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  rw [doubled _ W h k n, sum_pow_char_pow 2 k, sum_mul, add_assoc, CharTwo.add_self_eq_zero, add_zero]
/-! ## 5. On the square net nothing finite travels whole, and nothing comes back -/
section Plane
/-- the sums that go with j beats: W (n + 2 j) + W n = D j · W (n + j) -/
def Dk {R : Type*} [CommRing R] (X : R) : ℕ → R
  | 0 => 0
  | 1 => X
  | j + 2 => X * Dk X (j + 1) + Dk X j
theorem after {R : Type*} [CommRing R] [CharP R 2] (X : R) (W : ℕ → R) (h : ∀ n, W (n + 2) = X * W (n + 1) + W n) : ∀ j n, W (n + 2 * j) + W n = Dk X j * W (n + j)
  | 0, n => by simp [Dk, CharTwo.add_self_eq_zero]
  | 1, n => by
    show W (n + 2) + W n = X * W (n + 1); rw [h, add_assoc, CharTwo.add_self_eq_zero, add_zero]
  | j + 2, n => by
    have two : (2 : R) = 0 := CharTwo.two_eq_zero
    have a := after X W h (j + 1) (n + 1); have b := after X W h j (n + 2)
    have c := h (n + 2 * j + 2); have d := h n
    rw [show n + 1 + 2 * (j + 1) = n + 2 * j + 2 + 1 by ring, show n + 1 + (j + 1) = n + (j + 2) by ring] at a
    rw [show n + 2 + 2 * j = n + 2 * j + 2 by ring, show n + 2 + j = n + (j + 2) by ring] at b
    rw [show n + 2 * (j + 2) = n + 2 * j + 2 + 2 by ring, show Dk X (j + 2) = X * Dk X (j + 1) + Dk X j from rfl]
    linear_combination c + X * a + b - d + (-(X * W (n + 1))) * two
abbrev P2 := AddMonoidAlgebra (ZMod 2) (ℤ × ℤ)
abbrev P1 := AddMonoidAlgebra (ZMod 2) ℤ
/-- everything moved by d; on the plane and on the row -/
noncomputable def mv (d : ℤ × ℤ) : P2 := Finsupp.single d 1
noncomputable def mv1 (a : ℤ) : P1 := Finsupp.single a 1
theorem mv_mul (d e : ℤ × ℤ) : mv d * mv e = mv (d + e) := by unfold mv; rw [AddMonoidAlgebra.single_mul_single, one_mul]
theorem mv1_mul (a b : ℤ) : mv1 a * mv1 b = mv1 (a + b) := by unfold mv1; rw [AddMonoidAlgebra.single_mul_single, one_mul]
theorem mv1_zero : mv1 0 = 1 := rfl
theorem mv_zero : mv 0 = 1 := rfl
instance : CharP P1 2 := charP_of_injective_algebraMap (R := ZMod 2) (algebraMap (ZMod 2) P1).injective 2
instance : CharP P2 2 := charP_of_injective_algebraMap (R := ZMod 2) (algebraMap (ZMod 2) P2).injective 2
/-- the four neighbours -/
noncomputable def X4 : P2 := mv (1, 0) + mv (-1, 0) + mv (0, 1) + mv (0, -1)
/-- press the plane onto a row -/
noncomputable def press (f : ℤ × ℤ →+ ℤ) : P2 →+* P1 := AddMonoidAlgebra.mapDomainRingHom (ZMod 2) f
theorem press_mv (f : ℤ × ℤ →+ ℤ) (d : ℤ × ℤ) : press f (mv d) = mv1 (f d) := Finsupp.mapDomain_single
theorem press_Dk {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (X : R) : ∀ j, f (Dk X j) = Dk (f X) j
  | 0 => map_zero f
  | 1 => rfl
  | j + 2 => by show f (X * Dk X (j + 1) + Dk X j) = f X * Dk (f X) (j + 1) + Dk (f X) j; rw [map_add, map_mul, press_Dk f X (j + 1), press_Dk f X j]
/-- on a row the sums for j beats are one move by j each way -/
theorem row_Dk : ∀ j : ℕ, Dk (mv1 1 + mv1 (-1)) j = mv1 j + mv1 (-j)
  | 0 => by show (0 : P1) = _; simp [CharTwo.add_self_eq_zero]
  | 1 => by show mv1 1 + mv1 (-1) = _; simp
  | j + 2 => by
    show (mv1 1 + mv1 (-1)) * Dk _ (j + 1) + Dk _ j = _
    rw [row_Dk (j + 1), row_Dk j]
    have two : (2 : P1) = 0 := CharTwo.two_eq_zero
    simp only [add_mul, mul_add, mv1_mul]; push_cast
    rw [show (1 : ℤ) + (j + 1) = j + 2 by ring, show (1 : ℤ) + -(j + 1) = -j by ring, show (-1 : ℤ) + (j + 1) = j by ring, show (-1 : ℤ) + -(j + 1) = -(j + 2) by ring]
    linear_combination (mv1 j + mv1 (-j)) * two
theorem Dk_zero {R : Type*} [CommRing R] : ∀ j, Dk (0 : R) j = 0
  | 0 => rfl
  | 1 => rfl
  | j + 2 => by show 0 * Dk (0 : R) (j + 1) + Dk (0 : R) j = 0; rw [Dk_zero j]; ring
/-- what a thing on the row holds at the place x -/
def ev (x : ℤ) (v : P1) : ZMod 2 := Finsupp.toFun v x
theorem ev_add (x : ℤ) (u v : P1) : ev x (u + v) = ev x u + ev x v := Finsupp.add_apply u v x
theorem ev_mv (x a : ℤ) : ev x (mv1 a) = if a = x then 1 else 0 := Finsupp.single_apply
/-- a move by a and one by −a are the same as a move by b and one by −b only if a = ± b -/
theorem two_moves {a b : ℤ} (h : mv1 a + mv1 (-a) = mv1 b + mv1 (-b)) : a = b ∨ a = -b := by
  by_contra q; push_neg at q
  have e := congrArg (ev a) h
  rw [ev_add, ev_add, ev_mv, ev_mv, ev_mv, ev_mv, if_pos rfl, if_neg (Ne.symm q.1), if_neg (Ne.symm q.2)] at e
  by_cases z : -a = a
  · have a0 : a = 0 := by omega
    have e2 := congrArg (ev b) h
    rw [ev_add, ev_add, ev_mv, ev_mv, ev_mv, ev_mv, if_pos rfl, if_neg q.1, if_neg (show ¬ -a = b by have := q.1; omega), if_neg (show ¬ -b = b by have := q.1; omega)] at e2
    simp at e2
  · rw [if_neg z] at e; simp at e
/-- **5. Nothing finite travels whole on the square net, and nothing comes back.** Let W be what a finite thing turns into, by the law of four neighbours. If after some j beats, from then on and before,
it were itself moved by d (or itself again, d = 0), it would be nothing. -/
theorem nothing_travels (W : ℕ → P2) (h : ∀ n, W (n + 2) = X4 * W (n + 1) + W n) {j : ℕ} (hj : 0 < j) (d : ℤ × ℤ) (whole : ∀ n, W (n + j) = mv d * W n) : W 0 = 0 := by
  have a := after X4 W h j 0
  rw [zero_add, zero_add, two_mul, whole, show W j = mv d * W 0 by simpa using whole 0] at a
  have b : (mv d * mv d + 1 + Dk X4 j * mv d) * W 0 = 0 := by
    have two : (2 : P2) = 0 := CharTwo.two_eq_zero
    linear_combination a + (Dk X4 j * mv d * W 0) * two
  rcases mul_eq_zero.1 b with c | c
  · exfalso
    -- so the sums for j beats are a move by d and one by −d
    have e : Dk X4 j = mv d + mv (-d) := by
      have i : mv d * mv (-d) = 1 := by rw [mv_mul, add_neg_cancel]; rfl
      have two : (2 : P2) = 0 := CharTwo.two_eq_zero
      linear_combination mv (-d) * c + (-Dk X4 j - mv d) * i + (-mv d - mv (-d)) * two
    have pr : ∀ f : ℤ × ℤ →+ ℤ, Dk (press f X4) j = mv1 (f d) + mv1 (-f d) := fun f => by rw [← press_Dk, e, map_add, press_mv, press_mv, map_neg]
    -- pressed along the second axis
    have p1 := pr (AddMonoidHom.fst ℤ ℤ)
    have x1 : press (AddMonoidHom.fst ℤ ℤ) X4 = mv1 1 + mv1 (-1) := by
      unfold X4; simp only [map_add, press_mv, AddMonoidHom.coe_fst]; rw [add_assoc, CharTwo.add_self_eq_zero, add_zero]
    rw [x1, row_Dk] at p1
    -- pressed along the two slants all neighbours cancel
    have p2 := pr (AddMonoidHom.fst ℤ ℤ + AddMonoidHom.snd ℤ ℤ)
    have x2 : press (AddMonoidHom.fst ℤ ℤ + AddMonoidHom.snd ℤ ℤ) X4 = 0 := by
      have two : (2 : P1) = 0 := CharTwo.two_eq_zero
      unfold X4; simp only [map_add, press_mv, AddMonoidHom.add_apply, AddMonoidHom.coe_fst, AddMonoidHom.coe_snd]; norm_num; linear_combination (mv1 1 + mv1 (-1)) * two
    have p3 := pr (AddMonoidHom.fst ℤ ℤ - AddMonoidHom.snd ℤ ℤ)
    have x3 : press (AddMonoidHom.fst ℤ ℤ - AddMonoidHom.snd ℤ ℤ) X4 = 0 := by
      have two : (2 : P1) = 0 := CharTwo.two_eq_zero
      unfold X4; simp only [map_add, press_mv, AddMonoidHom.sub_apply, AddMonoidHom.coe_fst, AddMonoidHom.coe_snd]; norm_num; linear_combination (mv1 1 + mv1 (-1)) * two
    have none : ∀ u : ℤ, (0 : P1) = mv1 u + mv1 (-u) → u = 0 := fun u hu => by
      have z : mv1 u + mv1 (-u) = mv1 0 + mv1 (-0) := by rw [← hu, neg_zero, CharTwo.add_self_eq_zero]
      rcases two_moves z with q | q <;> simpa using q
    rw [x2, Dk_zero] at p2; rw [x3, Dk_zero] at p3
    have q2 := none _ p2; have q3 := none _ p3
    simp only [AddMonoidHom.add_apply, AddMonoidHom.sub_apply, AddMonoidHom.coe_fst, AddMonoidHom.coe_snd] at q2 q3
    have d1 : d.1 = 0 := by omega
    rcases two_moves p1 with q | q <;> simp only [AddMonoidHom.coe_fst, d1] at q <;> omega
  · exact c
/-! ### The link to the register's turn -/
/-- the four neighbours of a place, and its colour -/
def nb4 (p : ℤ × ℤ) : Finset (ℤ × ℤ) := {p + (1, 0), p + (-1, 0), p + (0, 1), p + (0, -1)}
def col4 (p : ℤ × ℤ) : ZMod 2 := ((p.1 + p.2 : ℤ) : ZMod 2)
theorem sum_nb4 (p : ℤ × ℤ) (f : ℤ × ℤ → ZMod 2) : ∑ b ∈ nb4 p, f b = f (p + (1, 0)) + f (p + (-1, 0)) + f (p + (0, 1)) + f (p + (0, -1)) := by
  obtain ⟨x, y⟩ := p
  unfold nb4
  rw [sum_insert (by simp), sum_insert (by simp), sum_insert (by simp), sum_singleton]; ring
/-- what a thing on the plane holds at p -/
def at2 (p : ℤ × ℤ) (v : P2) : ZMod 2 := Finsupp.toFun v p
theorem at2_add (p : ℤ × ℤ) (u v : P2) : at2 p (u + v) = at2 p u + at2 p v := Finsupp.add_apply u v p
theorem at2_mv (d p : ℤ × ℤ) (v : P2) : at2 p (mv d * v) = at2 (p - d) v := by
  have h := AddMonoidAlgebra.single_mul_apply (1 : ZMod 2) d v p
  rw [one_mul, neg_add_eq_sub] at h; exact h
theorem at2_X4 (p : ℤ × ℤ) (v : P2) : at2 p (X4 * v) = ∑ b ∈ nb4 p, at2 b v := by
  rw [sum_nb4]; unfold X4
  rw [add_mul, add_mul, add_mul, at2_add, at2_add, at2_add, at2_mv, at2_mv, at2_mv, at2_mv]
  have e1 : p - (1, 0) = p + (-1, 0) := by ext <;> simp [sub_eq_add_neg]
  have e2 : p - (-1, 0) = p + (1, 0) := by ext <;> simp
  have e3 : p - (0, 1) = p + (0, -1) := by ext <;> simp [sub_eq_add_neg]
  have e4 : p - (0, -1) = p + (0, 1) := by ext <;> simp
  rw [e1, e2, e3, e4]; ring
theorem col_nb {p b : ℤ × ℤ} (h : b ∈ nb4 p) : col4 b = col4 p + 1 := by
  have m1 : (-1 : ZMod 2) = 1 := by decide
  unfold nb4 at h; simp only [mem_insert, mem_singleton] at h
  rcases h with rfl | rfl | rfl | rfl <;> simp only [col4, Prod.fst_add, Prod.snd_add] <;> push_cast <;> (try rw [m1]) <;> ring
/-- what the colour holds that has just turned, after t beats of the register's turn; 0 elsewhere -/
def layer (m : ℤ × ℤ → ZMod 2) (t : ℕ) (p : ℤ × ℤ) : ZMod 2 := if col4 p = t + 1 then H nb4 col4 m t p else 0
theorem layer_law (m : ℤ × ℤ → ZMod 2) (t : ℕ) (p : ℤ × ℤ) : layer m (t + 2) p = ∑ b ∈ nb4 p, layer m (t + 1) b + layer m t p := by
  have two : (2 : ZMod 2) = 0 := by decide
  have up : ((t + 2 : ℕ) : ZMod 2) + 1 = t + 1 := by push_cast; rw [two, add_zero]
  by_cases h : col4 p = t + 1
  · have s : ∑ b ∈ nb4 p, layer m (t + 1) b = ∑ b ∈ nb4 p, H nb4 col4 m (t + 1) b := sum_congr rfl fun b hb => by
      unfold layer; rw [if_pos (by rw [col_nb hb, h]; push_cast; ring)]
    rw [s]; unfold layer; rw [if_pos (h.trans up.symm), if_pos h]; exact law nb4 col4 m t p h
  · have s : ∑ b ∈ nb4 p, layer m (t + 1) b = 0 := sum_eq_zero fun b hb => by
      unfold layer; rw [if_neg]; intro e; apply h; rw [col_nb hb] at e; push_cast at e; exact add_right_cancel e
    rw [s]; unfold layer; rw [if_neg (by rw [up]; exact h), if_neg h, add_zero]
/-- the sums of places that go with the layers -/
noncomputable def Wd (u v : P2) : ℕ → P2
  | 0 => u
  | 1 => v
  | n + 2 => X4 * Wd u v (n + 1) + Wd u v n
theorem Wd_is (m : ℤ × ℤ → ZMod 2) (u v : P2) (h0 : ∀ p, at2 p u = layer m 0 p) (h1 : ∀ p, at2 p v = layer m 1 p) : ∀ n p, at2 p (Wd u v n) = layer m n p
  | 0, p => h0 p
  | 1, p => h1 p
  | n + 2, p => by
    show at2 p (X4 * Wd u v (n + 1) + Wd u v n) = _
    rw [at2_add, at2_X4, layer_law, Wd_is m u v h0 h1 n p, sum_congr rfl fun b _ => Wd_is m u v h0 h1 (n + 1) b]
/-- a table with finitely many ones is a sum of places -/
theorem lift (f : ℤ × ℤ → ZMod 2) (S : Finset (ℤ × ℤ)) (h : ∀ p, p ∉ S → f p = 0) : ∃ u : P2, ∀ p, at2 p u = f p :=
  ⟨Finsupp.onFinset S f fun p hp => by by_contra q; exact hp (h p q), fun _ => rfl⟩
/-- **6. With the register's own turn.** A finite thing m on the square net; the two colours take turns. If after some j beats, and so at every beat, all is as it was, moved by d, then m is nothing. -/
theorem no_thing_travels (m : ℤ × ℤ → ZMod 2) (S : Finset (ℤ × ℤ)) (fin : ∀ p, p ∉ S → m p = 0) {j : ℕ} (hj : 0 < j) (d : ℤ × ℤ) (whole : ∀ n p, H nb4 col4 m (n + j) (p + d) = H nb4 col4 m n p) : m = 0 := by
  -- the first two layers are finite
  obtain ⟨u, hu⟩ := lift (layer m 0) S fun p hp => by unfold layer; split_ifs; exact fin p hp; rfl
  obtain ⟨v, hv⟩ := lift (layer m 1) (S ∪ S.biUnion nb4) fun p hp => by
    rw [mem_union, not_or, mem_biUnion] at hp
    have z : ∑ b ∈ nb4 p, m b = 0 := sum_eq_zero fun b hb => by
      apply fin; intro hS; apply hp.2; refine ⟨b, hS, ?_⟩
      obtain ⟨x, y⟩ := p
      unfold nb4 at hb ⊢; simp only [mem_insert, mem_singleton] at hb ⊢
      rcases hb with rfl | rfl | rfl | rfl <;> simp
    unfold layer; split_ifs
    · show beat nb4 col4 ((0 : ℕ) : ZMod 2) m p = 0; unfold beat; rw [z, fin p hp.1]; simp
    · rfl
  -- two times j beats move everything by d + d, and keep the colours
  have dd : ∀ n p, layer m (n + (j + j)) (p + (d + d)) = layer m n p := fun n p => by
    have two : ∀ z : ZMod 2, z + z = 0 := by decide
    have c1 : col4 (p + (d + d)) = col4 p := by
      unfold col4; simp only [Prod.fst_add, Prod.snd_add]; push_cast
      have := two ((d.1 : ZMod 2) + d.2); linear_combination this
    have c2 : ((n + (j + j) : ℕ) : ZMod 2) = n := by push_cast; rw [two, add_zero]
    unfold layer; rw [c1, c2, ← add_assoc, ← add_assoc, whole, whole]
  have w : ∀ n, Wd u v (n + (j + j)) = mv (d + d) * Wd u v n := fun n => Finsupp.ext fun p => by
    show at2 p _ = at2 p _
    rw [at2_mv, Wd_is m u v hu hv, Wd_is m u v hu hv, ← dd n (p - (d + d)), sub_add_cancel]
  have z0 : u = 0 := nothing_travels (Wd u v) (fun _ => rfl) (show 0 < j + j by omega) (d + d) w
  have z1 : v = 0 := nothing_travels (fun n => Wd u v (n + 1)) (fun _ => rfl) (show 0 < j + j by omega) (d + d) fun n => by
    show Wd u v (n + (j + j) + 1) = _; rw [show n + (j + j) + 1 = n + 1 + (j + j) by ring]; exact w (n + 1)
  have l0 : ∀ p, layer m 0 p = 0 := fun p => by rw [← hu p, z0]; rfl
  have l1 : ∀ p, layer m 1 p = 0 := fun p => by rw [← hv p, z1]; rfl
  have one : ∀ p, col4 p = 1 → m p = 0 := fun p hp => by have := l0 p; unfold layer at this; rwa [if_pos (by rw [hp]; simp)] at this
  funext p
  have cs : ∀ z : ZMod 2, z = 1 ∨ z = 0 := by decide
  rcases cs (col4 p) with h | h
  · exact one p h
  · have := l1 p; unfold layer at this
    rw [if_pos (by rw [h]; decide)] at this
    change beat nb4 col4 ((0 : ℕ) : ZMod 2) m p = 0 at this
    unfold beat at this
    rw [if_pos (by rw [h]; rfl), sum_eq_zero fun b hb => one b (by rw [col_nb hb, h, zero_add]), add_zero] at this
    exact this
end Plane
end TwoColours
#print axioms TwoColours.turn_at
#print axioms TwoColours.order_free
#print axioms TwoColours.law
#print axioms TwoColours.same_law_doubled
#print axioms TwoColours.after
#print axioms TwoColours.nothing_travels
#print axioms TwoColours.no_thing_travels
