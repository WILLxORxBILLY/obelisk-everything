/-
AuditPieces.lean -- audit of Pieces.lean. Lean 4.15.0, core only. No `sorry`. Imports Pieces, OnlyThoseTwo.
n links, link i has N i pieces (any numbers, one at least). T i j: what a piece of link i is to a piece of link j, by the ways they go. Inside one link: other just if they go different ways (`own`). All with all, both orders (`cnt`). `sq`: the sum of squared gaps.
For a table t: k1 t = t(+,+) + t(+,-) - t(-,+) - t(-,-), and k3 t = t(+,+) - t(+,-) - t(-,+) + t(-,-).
1. `exactly`         for any number of links and pieces these four say the same:
                     (A) and (B): k3 = 0 for each two links, and for each link the sum over the others of k1 * (THEIR number of pieces) is 0;
                     4 * count + 2 * squares is fixed;
                     ways with equal squares have equal counts;
                     to turn one link around by itself (each piece the other way) never changes the count.
   `two_links`       for two links, with any given numbers of pieces, that is: link to link as a whole.
2. `alike_links`     where the TOTAL of the gaps is told, (A) and (B) are not needed. Let all links have as many pieces, and be alike to each other (one table t for each two, the same both ways). Then 4 * count + (2 + k3 t) * squares is fixed.
   `one_pair_alone_fails`  so for each such table but one the most are just where the squares are least. The one is "all of one pair".
3. `its_own_sign`    two links are to each other as a whole just if no comparing between them changes when one of them is turned around by itself. So then no comparing ties the + of one link to the + of another.
4. `both_ways_together`, `the_join_can_be_taken_away`  in a frame: if two links are other as a whole, the made thing u + v of the one is silent to both start things of the other; and u' + (u + v), v' + (u + v) are a pair again, silent to u and to v. So the same frame holds both, links that are other and links that are silent: it hangs on which things are called the pieces.
-/
import Pieces
import OnlyThoseTwo
namespace AuditPieces
open Pieces
/-! ## Sums -/
def S : Nat → (Nat → Int) → Int | 0, _ => 0 | n + 1, f => S n f + f n
theorem S_congr {f g : Nat → Int} : ∀ n, (∀ i, i < n → f i = g i) → S n f = S n g
  | 0, _ => rfl
  | n + 1, h => by show S n f + f n = S n g + g n; rw [S_congr n fun i l => h i (Nat.lt_succ_of_lt l), h n (Nat.lt_succ_self n)]
theorem S_add (f g : Nat → Int) : ∀ n, S n (fun i => f i + g i) = S n f + S n g
  | 0 => rfl
  | n + 1 => by show S n (fun i => f i + g i) + (f n + g n) = S n f + f n + (S n g + g n); rw [S_add f g n]; omega
theorem S_mul (c : Int) (f : Nat → Int) : ∀ n, S n (fun i => c * f i) = c * S n f
  | 0 => (Int.mul_zero c).symm
  | n + 1 => by show S n (fun i => c * f i) + c * f n = c * (S n f + f n); rw [S_mul c f n, Int.mul_add]
theorem S_zero : ∀ n, S n (fun _ => 0) = 0 | 0 => rfl | n + 1 => by show S n (fun _ => 0) + 0 = 0; rw [S_zero n]; rfl
theorem S_comm (f : Nat → Nat → Int) (m : Nat) : ∀ n, S n (fun i => S m (f i)) = S m (fun j => S n (fun i => f i j))
  | 0 => (S_zero m).symm
  | n + 1 => by show S n (fun i => S m (f i)) + S m (f n) = S m (fun j => S n (fun i => f i j) + f n j); rw [S_comm f m n, S_add]
theorem S_one (x : Nat → Int) {k : Nat} : ∀ n, k < n → S n (fun j => if j = k then x j else 0) = x k
  | 0, l => absurd l (Nat.not_lt_zero _)
  | n + 1, l => by
    show S n (fun j => if j = k then x j else 0) + (if n = k then x n else 0) = x k
    by_cases e : n = k
    · rw [if_pos e, S_congr (g := fun _ => 0) n (fun i h => if_neg (by omega)), S_zero, e, Int.zero_add]
    · rw [if_neg e, S_one x n (by omega), Int.add_zero]
/-! ## One table -/
def v (b : Bool) : Int := if b then 1 else 0
def k0 (t : Bool → Bool → Bool) : Int := v (t true true) + v (t true false) + v (t false true) + v (t false false)
def k1 (t : Bool → Bool → Bool) : Int := v (t true true) + v (t true false) - v (t false true) - v (t false false)
def k2 (t : Bool → Bool → Bool) : Int := v (t true true) - v (t true false) + v (t false true) - v (t false false)
def k3 (t : Bool → Bool → Bool) : Int := v (t true true) - v (t true false) - v (t false true) + v (t false false)
theorem meets_any (t : Bool → Bool → Bool) (b : Bool) : ∀ l, 2 * meets t b l = (v (t b true) + v (t b false)) * len l + (v (t b true) - v (t b false)) * gap l
  | [] => by simp [meets, len, gap]
  | c :: l => by
    have h := meets_any t b l
    show 2 * ((if t b c then 1 else 0) + meets t b l) = _ * (1 + len l) + _ * (sgn c + gap l)
    rw [Int.mul_add, h, Int.mul_add, Int.mul_add]; cases c <;> simp only [sgn, v] <;> cases t b true <;> cases t b false <;> simp <;> omega
/-- all of a with all of b, for any table -/
theorem cross_any (t : Bool → Bool → Bool) : ∀ a b, 4 * cross t a b = k0 t * (len a * len b) + k1 t * (gap a * len b) + k2 t * (len a * gap b) + k3 t * (gap a * gap b)
  | [], b => by simp [cross, len, gap]
  | c :: a, b => by
    have h := cross_any t a b; have m := meets_any t c b
    show 4 * (meets t c b + cross t a b) = k0 t * ((1 + len a) * len b) + k1 t * ((sgn c + gap a) * len b) + k2 t * ((1 + len a) * gap b) + k3 t * ((sgn c + gap a) * gap b)
    have e : 4 * meets t c b = k0 t * len b + k1 t * (sgn c * len b) + k2 t * gap b + k3 t * (sgn c * gap b) := by
      have : 4 * meets t c b = 2 * (2 * meets t c b) := by omega
      rw [this, m]; unfold k0 k1 k2 k3 v
      cases c <;> cases t true true <;> cases t true false <;> cases t false true <;> cases t false false <;> simp [sgn] <;> omega
    rw [Int.mul_add, e, h]; simp only [Int.add_mul, Int.mul_add, Int.one_mul]; omega
/-! ## n links -/
def cnt (T : Nat → Nat → Bool → Bool → Bool) (n : Nat) (w : Nat → List Bool) : Int := S n fun i => S n fun j => cross (T i j) (w i) (w j)
def sq (n : Nat) (w : Nat → List Bool) : Int := S n fun i => gap (w i) * gap (w i)
/-- each piece of link i the other way, the rest as it was -/
def turned (i : Nat) (w : Nat → List Bool) : Nat → List Bool := fun j => if j = i then (w j).map not else w j
theorem gap_not : ∀ l, gap (l.map not) = - gap l | [] => rfl | b :: l => by show sgn (!b) + gap (l.map not) = -(sgn b + gap l); rw [gap_not l]; cases b <;> simp [sgn] <;> omega
theorem len_not : ∀ l, len (l.map not) = len l | [] => rfl | b :: l => by show 1 + len (l.map not) = 1 + len l; rw [len_not l]
variable (T : Nat → Nat → Bool → Bool → Bool) (n : Nat) (N : Nat → Nat)
def L (i : Nat) : Int := S n fun j => k1 (T i j) * (N j : Int)
def D (f g : Nat → Int) : Int := S n fun i => S n fun j => k3 (T i j) * (f i * g j)
def fix : Int := S n fun i => S n fun j => k0 (T i j) * ((N i : Int) * (N j : Int))
variable {T n N}
theorem k2_k1 (sym : ∀ i j s r, T i j s r = T j i r s) (i j : Nat) : k2 (T i j) = k1 (T j i) := by unfold k1 k2; rw [sym i j true true, sym i j true false, sym i j false true, sym i j false false]; omega
theorem k3_sym (sym : ∀ i j s r, T i j s r = T j i r s) (i j : Nat) : k3 (T i j) = k3 (T j i) := by unfold k3; rw [sym i j true true, sym i j true false, sym i j false true, sym i j false false]; omega
/-- **The count:** a fixed part, a part in each gap, a part in each two gaps. -/
theorem the_count (sym : ∀ i j s r, T i j s r = T j i r s) {w : Nat → List Bool} (z : ∀ i, i < n → len (w i) = N i) :
    4 * cnt T n w = fix T n N + 2 * S n (fun i => gap (w i) * L T n N i) + D T n (fun i => gap (w i)) (fun i => gap (w i)) := by
  have a : 4 * cnt T n w = S n fun i => S n fun j => k0 (T i j) * ((N i : Int) * N j) + k1 (T i j) * (gap (w i) * N j) + k2 (T i j) * (N i * gap (w j)) + k3 (T i j) * (gap (w i) * gap (w j)) := by
    unfold cnt; rw [← S_mul]; refine S_congr n fun i hi => ?_
    rw [← S_mul]; refine S_congr n fun j hj => ?_
    rw [cross_any, z i hi, z j hj]
  have b : (S n fun i => S n fun j => k1 (T i j) * (gap (w i) * N j)) = S n fun i => gap (w i) * L T n N i := S_congr n fun i _ => by
    unfold L; rw [← S_mul]; exact S_congr n fun j _ => by rw [Int.mul_left_comm]
  have c : (S n fun i => S n fun j => k2 (T i j) * ((N i : Int) * gap (w j))) = S n fun i => gap (w i) * L T n N i := by
    rw [S_comm, ← b]; exact S_congr n fun i _ => S_congr n fun j _ => by rw [k2_k1 sym, Int.mul_comm (N j : Int)]
  rw [a, S_congr n fun i _ => by rw [S_add, S_add, S_add], S_add, S_add, S_add, b, c]; unfold fix D; dsimp only; omega
theorem D_add_left (f f' g : Nat → Int) : D T n (fun i => f i + f' i) g = D T n f g + D T n f' g := by
  unfold D; rw [← S_add]; exact S_congr n fun i _ => by rw [← S_add]; exact S_congr n fun j _ => by rw [Int.add_mul, Int.mul_add]
theorem D_add_right (f g g' : Nat → Int) : D T n f (fun i => g i + g' i) = D T n f g + D T n f g' := by
  unfold D; rw [← S_add]; exact S_congr n fun i _ => by rw [← S_add]; exact S_congr n fun j _ => by rw [Int.mul_add, Int.mul_add]
theorem D_one (x : Int) {i : Nat} (hi : i < n) (g : Nat → Int) : D T n (fun a => if a = i then x else 0) g = x * S n fun b => k3 (T i b) * g b := by
  unfold D
  rw [S_congr (g := fun a => if a = i then x * S n (fun b => k3 (T a b) * g b) else 0) n fun a _ => ?_, S_one (fun a => x * S n fun b => k3 (T a b) * g b) n hi]
  by_cases e : a = i
  · simp only [if_pos e]; rw [← S_mul]; exact S_congr n fun j _ => Int.mul_left_comm _ _ _
  · simp only [if_neg e]; rw [S_congr (g := fun _ => 0) n fun j _ => by rw [Int.zero_mul, Int.mul_zero], S_zero]
theorem D_symm (sym : ∀ i j s r, T i j s r = T j i r s) (f g : Nat → Int) : D T n f g = D T n g f := by
  unfold D; rw [S_comm]; exact S_congr n fun i _ => S_congr n fun j _ => by rw [k3_sym sym, Int.mul_comm (f j)]
/-- the gaps without link i -/
def less (i : Nat) (g : Nat → Int) : Nat → Int := fun a => if a = i then 0 else g a
/-- what one link turned around does to the count -/
theorem turn_one (sym : ∀ i j s r, T i j s r = T j i r s) {w : Nat → List Bool} (z : ∀ i, i < n → len (w i) = N i) {i : Nat} (hi : i < n) :
    4 * cnt T n w - 4 * cnt T n (turned i w) = 4 * (gap (w i) * (L T n N i + S n fun b => k3 (T i b) * less i (fun a => gap (w a)) b)) := by
  have z' : ∀ j, j < n → len (turned i w j) = N j := fun j hj => by 
    unfold turned; by_cases e : j = i
    · simp only [if_pos e]; rw [len_not]; exact z j hj
    · simp only [if_neg e]; exact z j hj
  have p : (fun a => gap (w a)) = fun a => less i (fun a => gap (w a)) a + (if a = i then gap (w i) else 0) := funext fun a => by
    unfold less; by_cases e : a = i <;> simp [e]
  have q : (fun a => gap (turned i w a)) = fun a => less i (fun a => gap (w a)) a + (if a = i then - gap (w i) else 0) := funext fun a => by
    unfold less turned; by_cases e : a = i <;> simp [e, gap_not]
  have lin : ∀ (g : Nat → Int) (x : Int), S n (fun a => (g a + if a = i then x else 0) * L T n N a) = S n (fun a => g a * L T n N a) + x * L T n N i := fun g x => by
    rw [S_congr n fun a _ => Int.add_mul _ _ _, S_add]; congr 1
    rw [S_congr (g := fun a => if a = i then x * L T n N a else 0) n fun a _ => by by_cases e : a = i <;> simp [e], S_one (fun a => x * L T n N a) n hi]
  have quad : ∀ (g : Nat → Int) (x : Int), D T n (fun a => g a + if a = i then x else 0) (fun a => g a + if a = i then x else 0) = D T n g g + 2 * (x * S n fun b => k3 (T i b) * g b) + x * (x * k3 (T i i)) := fun g x => by
    rw [D_add_left, D_add_right, D_add_right, D_symm sym g (fun a => if a = i then x else 0), D_one x hi, D_one x hi]
    have : (S n fun b => k3 (T i b) * if b = i then x else 0) = x * k3 (T i i) := by
      rw [S_congr (g := fun b => if b = i then x * k3 (T i b) else 0) n fun b _ => by by_cases e : b = i <;> simp [e, Int.mul_comm], S_one (fun b => x * k3 (T i b)) n hi]
    rw [this]; omega
  have a := the_count sym z; have b := the_count (w := turned i w) sym z'
  have e1 : ∀ f : Nat → Int, S n (fun a => gap (w a) * f a) = S n (fun a => (fun a => gap (w a)) a * f a) := fun _ => rfl
  rw [show S n (fun a => gap (w a) * L T n N a) = S n (fun a => (less i (fun a => gap (w a)) a + if a = i then gap (w i) else 0) * L T n N a) from S_congr n fun a _ => by rw [show gap (w a) = _ from congrFun p a], lin] at a
  rw [show S n (fun a => gap (turned i w a) * L T n N a) = S n (fun a => (less i (fun a => gap (w a)) a + if a = i then - gap (w i) else 0) * L T n N a) from S_congr n fun a _ => by rw [show gap (turned i w a) = _ from congrFun q a], lin] at b
  rw [show D T n (fun a => gap (w a)) (fun a => gap (w a)) = _ from by rw [p], quad] at a
  rw [q, quad] at b
  have e := Int.mul_add (gap (w i)) (L T n N i) (S n fun b => k3 (T i b) * less i (fun a => gap (w a)) b)
  rw [a, b, e]; simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]; omega
/-! ## The four say the same -/
/-- (A): no part in any two gaps. (B): no part in any one gap. T i i is `ways`, and k1 of it is 0, so the sum in (B) is over the other links. -/
def AB (T : Nat → Nat → Bool → Bool → Bool) (n : Nat) (N : Nat → Nat) : Prop := (∀ i j, i < n → j < n → i ≠ j → k3 (T i j) = 0) ∧ ∀ i, i < n → L T n N i = 0
def Sizes (n : Nat) (N : Nat → Nat) (w : Nat → List Bool) : Prop := ∀ i, i < n → len (w i) = N i
theorem D_own (own : ∀ i, T i i = ways) (A : ∀ i j, i < n → j < n → i ≠ j → k3 (T i j) = 0) (g : Nat → Int) : D T n g g = -2 * S n fun i => g i * g i := by
  unfold D; rw [← S_mul]; refine S_congr n fun i hi => ?_
  rw [S_congr (g := fun j => if j = i then -2 * (g i * g j) else 0) n fun j hj => ?_, S_one (fun j => -2 * (g i * g j)) n hi]
  by_cases e : j = i
  · simp only [if_pos e]; rw [e, own]; rfl
  · simp only [if_neg e]; rw [A i j hi hj (Ne.symm e), Int.zero_mul]
theorem fixed (own : ∀ i, T i i = ways) (sym : ∀ i j s r, T i j s r = T j i r s) (ab : AB T n N) {w : Nat → List Bool} (z : Sizes n N w) : 4 * cnt T n w + 2 * sq n w = fix T n N := by
  rw [the_count sym z, D_own own ab.1, S_congr (g := fun _ => 0) n fun i hi => by rw [ab.2 i hi, Int.mul_zero], S_zero]; unfold sq; omega
theorem sq_turned (i : Nat) (w : Nat → List Bool) : sq n (turned i w) = sq n w := S_congr n fun j _ => by
  unfold turned; by_cases e : j = i
  · simp only [if_pos e]; rw [gap_not, Int.neg_mul_neg]
  · simp only [if_neg e]
theorem sizes_turned (i : Nat) {w : Nat → List Bool} (z : Sizes n N w) : Sizes n N (turned i w) := fun j hj => by
  unfold turned; by_cases e : j = i
  · simp only [if_pos e]; rw [len_not]; exact z j hj
  · simp only [if_neg e]; exact z j hj
/-- all pieces one way -/
def ones : Nat → List Bool | 0 => [] | n + 1 => true :: ones n
theorem ones_len : ∀ m : Nat, len (ones m) = m | 0 => rfl | m + 1 => by show 1 + len (ones m) = _; rw [ones_len m]; omega
theorem ones_gap : ∀ m : Nat, gap (ones m) = m | 0 => rfl | m + 1 => by show 1 + gap (ones m) = _; rw [ones_gap m]; omega
theorem turn_gives_AB (sym : ∀ i j s r, T i j s r = T j i r s) (one : ∀ i, i < n → 0 < N i)
    (same : ∀ w, Sizes n N w → ∀ i, i < n → cnt T n (turned i w) = cnt T n w) : AB T n N := by
  have R : ∀ w, Sizes n N w → ∀ i, i < n → gap (w i) ≠ 0 → L T n N i + S n (fun b => k3 (T i b) * less i (fun a => gap (w a)) b) = 0 := fun w z i hi nz => by
    have h := turn_one sym z hi; rw [same w z i hi, Int.sub_self] at h
    have h' : gap (w i) * (L T n N i + S n fun b => k3 (T i b) * less i (fun a => gap (w a)) b) = 0 := by omega
    exact (Int.mul_eq_zero.1 h').resolve_left nz
  let w0 : Nat → List Bool := fun j => ones (N j)
  have z0 : Sizes n N w0 := fun j _ => ones_len _
  have g0 : ∀ j, gap (w0 j) = N j := fun j => ones_gap _
  have A : ∀ i j, i < n → j < n → i ≠ j → k3 (T i j) = 0 := fun i k hi hk ne => by
    have a := R w0 z0 i hi (by rw [g0]; have := one i hi; omega)
    have b := R (turned k w0) (sizes_turned k z0) i hi (by unfold turned; simp only [if_neg ne]; rw [g0]; have := one i hi; omega)
    have d : S n (fun b => k3 (T i b) * less i (fun a => gap (w0 a)) b) = S n (fun b => k3 (T i b) * less i (fun a => gap (turned k w0 a)) b) + 2 * (k3 (T i k) * N k) := by
      rw [← S_one (fun b => 2 * (k3 (T i b) * N b)) n hk, ← S_add]
      refine S_congr n fun b _ => ?_
      unfold less turned; by_cases e : b = k
      · subst e; simp only [if_neg (Ne.symm ne), if_true]; rw [gap_not, g0, Int.mul_neg]; omega
      · simp only [if_neg e, Int.add_zero]
    have x : k3 (T i k) * (N k : Int) = 0 := by omega
    exact (Int.mul_eq_zero.1 x).resolve_right (by have := one k hk; omega)
  refine ⟨A, fun i hi => ?_⟩
  have a := R w0 z0 i hi (by rw [g0]; have := one i hi; omega)
  rw [S_congr (g := fun _ => 0) n fun b hb => ?_, S_zero, Int.add_zero] at a
  · exact a
  · unfold less; by_cases e : b = i
    · simp only [if_pos e, Int.mul_zero]
    · simp only [if_neg e]; rw [A i b hi hb (Ne.symm e), Int.zero_mul]
/-- **Any number of links, any numbers of pieces:** the four say the same. -/
theorem exactly (own : ∀ i, T i i = ways) (sym : ∀ i j s r, T i j s r = T j i r s) (one : ∀ i, i < n → 0 < N i) :
    (AB T n N ↔ ∀ w w', Sizes n N w → Sizes n N w' → 4 * cnt T n w + 2 * sq n w = 4 * cnt T n w' + 2 * sq n w')
    ∧ (AB T n N ↔ ∀ w w', Sizes n N w → Sizes n N w' → sq n w = sq n w' → cnt T n w = cnt T n w')
    ∧ (AB T n N ↔ ∀ w, Sizes n N w → ∀ i, i < n → cnt T n (turned i w) = cnt T n w) := by
  have a : AB T n N → ∀ w w', Sizes n N w → Sizes n N w' → 4 * cnt T n w + 2 * sq n w = 4 * cnt T n w' + 2 * sq n w' := fun ab w w' z z' => by rw [fixed own sym ab z, fixed own sym ab z']
  have b : (∀ w w', Sizes n N w → Sizes n N w' → 4 * cnt T n w + 2 * sq n w = 4 * cnt T n w' + 2 * sq n w') → ∀ w w', Sizes n N w → Sizes n N w' → sq n w = sq n w' → cnt T n w = cnt T n w' := fun h w w' z z' e => by have := h w w' z z'; rw [e] at this; omega
  have c : (∀ w w', Sizes n N w → Sizes n N w' → sq n w = sq n w' → cnt T n w = cnt T n w') → ∀ w, Sizes n N w → ∀ i, i < n → cnt T n (turned i w) = cnt T n w := fun h w z i _ => h _ _ (sizes_turned i z) z (sq_turned i w)
  have d := turn_gives_AB (T := T) (n := n) (N := N) sym one
  exact ⟨⟨a, fun h => d (c (b h))⟩, ⟨fun h => b (a h), fun h => d (c h)⟩, ⟨fun h => c (b (a h)), d⟩⟩
/-- a table with none of the three parts is the same whatever the ways -/
theorem no_parts (t : Bool → Bool → Bool) (a : k1 t = 0) (b : k2 t = 0) (c : k3 t = 0) : ∀ s r s' r', t s r = t s' r' := by
  unfold k1 k2 k3 v at *
  intro s r s' r'
  cases e1 : t true true <;> cases e2 : t true false <;> cases e3 : t false true <;> cases e4 : t false false <;> simp only [e1, e2, e3, e4] at a b c <;> first | (exact absurd a (by decide)) | (exact absurd b (by decide)) | (exact absurd c (by decide)) | (cases s <;> cases r <;> cases s' <;> cases r' <;> simp only [e1, e2, e3, e4])
/-- **Two links, any given numbers of pieces:** (A) and (B) say that they are to each other as a whole. -/
theorem two_links (sym : ∀ i j s r, T i j s r = T j i r s) (own : ∀ i, T i i = ways) (one : ∀ i, i < 2 → 0 < N i) (ab : AB T 2 N) : ∀ s r s' r', T 0 1 s r = T 0 1 s' r' := by
  have h0 := ab.2 0 (by omega); have h1 := ab.2 1 (by omega)
  have e0 : L T 2 N 0 = k1 (T 0 1) * N 1 := by show 0 + k1 (T 0 0) * (N 0 : Int) + k1 (T 0 1) * N 1 = _; rw [own]; show 0 + 0 * (N 0 : Int) + _ = _; omega
  have e1 : L T 2 N 1 = k1 (T 1 0) * N 0 := by show 0 + k1 (T 1 0) * (N 0 : Int) + k1 (T 1 1) * N 1 = _; rw [own]; show 0 + _ + 0 * (N 1 : Int) = _; omega
  have p0 := one 0 (by omega); have p1 := one 1 (by omega)
  rw [e0] at h0; rw [e1, ← k2_k1 sym] at h1
  exact no_parts _ ((Int.mul_eq_zero.1 h0).resolve_right (by omega)) ((Int.mul_eq_zero.1 h1).resolve_right (by omega)) (ab.1 0 1 (by omega) (by omega) (by decide))
/-! ## 2. Where the total is told -/
def sumgap (n : Nat) (w : Nat → List Bool) : Int := S n fun i => gap (w i)
/-- the same table t between each two links; inside one link, one pair -/
def alike (t : Bool → Bool → Bool) : Nat → Nat → Bool → Bool → Bool := fun i j => if i = j then ways else t
theorem k1_ways : k1 ways = 0 := rfl
theorem k3_ways : k3 ways = -2 := rfl
/-- **The total told, links all alike: no need of (A) and (B).** -/
theorem alike_links (t : Bool → Bool → Bool) (ts : t true false = t false true) (m : Nat) {w w' : Nat → List Bool} (z : Sizes n (fun _ => m) w) (z' : Sizes n (fun _ => m) w') (told : sumgap n w = sumgap n w') :
    4 * cnt (alike t) n w + (2 + k3 t) * sq n w = 4 * cnt (alike t) n w' + (2 + k3 t) * sq n w' := by
  have sym : ∀ i j s r, alike t i j s r = alike t j i r s := fun i j s r => by
    unfold alike; by_cases e : i = j
    · simp only [if_pos e, if_pos e.symm]; cases s <;> cases r <;> rfl
    · simp only [if_neg e, if_neg (Ne.symm e)]; cases s <;> cases r <;> first | rfl | exact ts | exact ts.symm
  have l : ∀ i, i < n → L (alike t) n (fun _ => m) i = S n (fun _ => k1 t * m) - k1 t * m := fun i hi => by
    have h : S n (fun _ => k1 t * (m : Int)) = L (alike t) n (fun _ => m) i + k1 t * m := by
      have c : S n (fun _ => k1 t * (m : Int)) = S n (fun j => k1 (alike t i j) * (m : Int) + if j = i then k1 t * (m : Int) else 0) := S_congr n fun j _ => by
        unfold alike; by_cases e : j = i
        · simp only [if_pos e, if_pos e.symm, k1_ways]; omega
        · simp only [if_neg e, if_neg (Ne.symm e)]; omega
      rw [c, S_add, S_one (fun _ => k1 t * (m : Int)) n hi]; rfl
    omega
  have f : ∀ x : Nat → List Bool, Sizes n (fun _ => m) x → 4 * cnt (alike t) n x + (2 + k3 t) * sq n x = fix (alike t) n (fun _ => m) + 2 * ((S n (fun _ => k1 t * (m : Int)) - k1 t * m) * sumgap n x) + k3 t * (sumgap n x * sumgap n x) := fun x zx => by
    have one : S n (fun i => gap (x i) * L (alike t) n (fun _ => m) i) = (S n (fun _ => k1 t * (m : Int)) - k1 t * m) * sumgap n x := by
      unfold sumgap; rw [← S_mul]; exact S_congr n fun i hi => by rw [l i hi, Int.mul_comm]
    have two : D (alike t) n (fun i => gap (x i)) (fun i => gap (x i)) + (2 + k3 t) * sq n x = k3 t * (sumgap n x * sumgap n x) := by
      have r : ∀ i, i < n → S n (fun j => k3 (alike t i j) * (gap (x i) * gap (x j))) = k3 t * sumgap n x * gap (x i) + -(2 + k3 t) * (gap (x i) * gap (x i)) := fun i hi => by
        have c : S n (fun j => k3 (alike t i j) * (gap (x i) * gap (x j))) = S n (fun j => k3 t * gap (x i) * gap (x j) + if j = i then -(2 + k3 t) * (gap (x i) * gap (x j)) else 0) := S_congr n fun j _ => by
          unfold alike; by_cases e : j = i
          · simp only [if_pos e, if_pos e.symm, k3_ways]; rw [Int.mul_assoc, ← Int.add_mul]; congr 1; omega
          · simp only [if_neg e, if_neg (Ne.symm e)]; rw [Int.mul_assoc, Int.add_zero]
        rw [c, S_add, S_mul, S_one (fun j => -(2 + k3 t) * (gap (x i) * gap (x j))) n hi]; unfold sumgap; simp only [Int.mul_assoc, Int.mul_comm (gap (x i))]
      unfold D; rw [S_congr n r, S_add, S_mul, S_mul]; unfold sq; rw [Int.neg_mul, show S n (fun i => gap (x i)) = sumgap n x from rfl, Int.mul_assoc]; omega
    rw [the_count sym zx, one]; omega
  rw [f w z, f w' z', told]
/-- among such tables "all of one pair" is the only one that fails -/
theorem one_pair_alone_fails (t : Bool → Bool → Bool) : (2 + k3 t = 0 ↔ ∀ s r, t s r = ways s r) ∧ 0 ≤ 2 + k3 t := by
  unfold k3 v
  constructor
  · constructor
    · intro h s r; cases s <;> cases r <;> cases a : t true true <;> cases b : t true false <;> cases c : t false true <;> cases d : t false false <;> simp [a, b, c, d] at h ⊢ <;> first | rfl | omega
    · intro h; rw [h, h, h, h]; rfl
  · cases t true true <;> cases t true false <;> cases t false true <;> cases t false false <;> decide
/-- **With the total told: for every such table but that one, the most are just where the squares are least.** -/
theorem most_is_least_if_told (t : Bool → Bool → Bool) (ts : t true false = t false true) (not_one_pair : ¬ ∀ s r, t s r = ways s r) (m : Nat) {w w' : Nat → List Bool}
    (z : Sizes n (fun _ => m) w) (z' : Sizes n (fun _ => m) w') (told : sumgap n w = sumgap n w') : sq n w < sq n w' ↔ cnt (alike t) n w' < cnt (alike t) n w := by
  have h := alike_links t ts m z z' told
  have o := one_pair_alone_fails t
  have p : 0 < 2 + k3 t := by have := mt o.1.1 not_one_pair; have := o.2; omega
  constructor
  · intro l; have := Int.mul_lt_mul_of_pos_left l p; omega
  · intro l; exact Int.lt_of_mul_lt_mul_left (a := 2 + k3 t) (by omega) (Int.le_of_lt p)
/-! ## 3. The sign of a link -/
theorem its_own_sign (t : Bool → Bool → Bool) : ((∀ s r, t (!s) r = t s r) ∧ ∀ s r, t s (!r) = t s r) ↔ ∀ s r s' r', t s r = t s' r' := by
  constructor
  · intro ⟨a, b⟩
    have e : ∀ s r, t s r = t true true := fun s r => by
      have c : ∀ r, t true r = t true true := fun r => by cases r; exact b true true; rfl
      cases s; exact (a true r).trans (c r); exact c r
    intro s r s' r'; rw [e s r, e s' r']
  · intro h; exact ⟨fun _ _ => h _ _ _ _, fun _ _ => h _ _ _ _⟩
/-! ## 4. In a frame -/
open OnlyThoseTwo in
/-- both ways of a link together: silent to a link that is other as a whole, and to one that is silent as a whole -/
theorem both_ways_together {M : Type} (F : Frame M) {u v x : M} (whole : F.B x u = F.B x v) : F.B x (F.add u v) = false := by rw [F.B_add, whole]; cases F.B x v <;> rfl
open OnlyThoseTwo in
/-- **The same frame holds silent links too:** take u' + (u + v) and v' + (u + v) as the pieces of the second link. -/
theorem the_join_can_be_taken_away {M : Type} (F : Frame M) {u v u' v' : M} (one : F.B u v = true) (two : F.B u' v' = true) (a : F.B u u' = true) (b : F.B u v' = true) (c : F.B v u' = true) (d : F.B v v' = true) :
    let p := F.add u' (F.add u v); let q := F.add v' (F.add u v)
    F.B p q = true ∧ F.B u p = false ∧ F.B u q = false ∧ F.B v p = false ∧ F.B v q = false := by
  have e : ∀ x y z, F.B (F.add x y) z = (F.B x z != F.B y z) := B_add' F
  have a' := F.symm u' u; have b' := F.symm v' u; have c' := F.symm u' v; have d' := F.symm v' v; have o' := F.symm v u
  intro p q
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [p, q, F.B_add, e, F.self, one, two, a, b, c, d, a', b', c', d', o'] <;> decide
end AuditPieces
#print axioms AuditPieces.exactly
#print axioms AuditPieces.two_links
#print axioms AuditPieces.alike_links
#print axioms AuditPieces.one_pair_alone_fails
#print axioms AuditPieces.most_is_least_if_told
#print axioms AuditPieces.its_own_sign
#print axioms AuditPieces.both_ways_together
#print axioms AuditPieces.the_join_can_be_taken_away
