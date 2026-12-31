import Mathlib.Data.Int.Interval
import Mathlib.Order.Interval.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Pi.Interval
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
/-! # More directions: each has its own width. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 206)
The net of straight steps in the directions D (finitely many): places are p : D → ℤ, an item joins p with the place one link on in one direction. A straight thing is a shortest walk. Here one slant is taken: it
goes up in every direction in which it goes at all (for the others turn an axis round). `Up u p q`: u is straight and goes from p to q.
1. `goes_up`, `whole_width`: then p ≤ q in each direction, and u has as many items as all its widths together. 2. `parts_lie_in_it`: a part of a straight thing is straight and lies in it, in each direction.
3. `each_can`: and any straight u that lies between c and d in each direction is a part of some straight thing from c to d. So lying in it is asked of each direction by itself.
4. `how_many`: the meanings that can stand between are the product, over the directions, of (gap at the one end + 1) x (gap at the other end + 1): one flat space-time of step 186 for each direction.
5. `forget`: take only the whole width R, all directions together. Then a middle moved by x is allowed just when the sum of |x| over the directions is at most the change of R: a diamond.
6. `two_directions`, `box_in_box`: with two directions, read as the two ways of light, straight things are the causal diamonds of one space and one time, and part in whole is diamond in diamond. 7. `stretch`. -/
open Finset
namespace OneTimeEach
set_option linter.unusedSectionVars false
variable {D : Type*} [Fintype D] [DecidableEq D]
/-- things: an item at the place p in the direction l; and made ones -/
inductive T (D : Type*) | item (p : D → ℤ) (l : D) | made (u v : T D)
open T
def size : T D → ℕ | item _ _ => 1 | made u v => size u + size v
inductive Line (u : T D) : T D → ℕ → Prop
  | here : Line u u 0
  | left {w n} (v : T D) : Line u w n → Line u (made w v) (n + 1)
  | right {w n} (v : T D) : Line u w n → Line u (made v w) (n + 1)
theorem Line.trans {u v w : T D} {m n : ℕ} (h : Line u v m) (k : Line v w n) : Line u w (m + n) := by
  induction k with
  | here => exact h
  | left x _ ih => exact ih.left x
  | right x _ ih => exact ih.right x
/-- one link in the direction l -/
def e (l : D) : D → ℤ := Pi.single l 1
inductive Up : T D → (D → ℤ) → (D → ℤ) → Prop
  | item (p : D → ℤ) (l : D) : Up (item p l) p (p + e l)
  | made {u v p r q} : Up u p r → Up v r q → Up (made u v) p q
  | made' {u v p r q} : Up u p r → Up v r q → Up (made v u) p q
theorem e_nonneg (l : D) : (0 : D → ℤ) ≤ e l := fun k => by
  show (0 : ℤ) ≤ (Pi.single l 1 : D → ℤ) k
  by_cases h : k = l
  · subst h; simp
  · simp [h]
/-- **1.** -/
theorem goes_up {u : T D} {p q} (h : Up u p q) : p ≤ q := by
  induction h with
  | item p l => exact le_add_of_nonneg_right (e_nonneg l)
  | made _ _ i j => exact i.trans j
  | made' _ _ i j => exact i.trans j
theorem whole_width {u : T D} {p q} (h : Up u p q) : (size u : ℤ) = ∑ l, (q l - p l) := by
  induction h with
  | item p l => simp [size, e, Pi.single_apply]
  | made _ _ i j => show ((size _ + size _ : ℕ) : ℤ) = _; push_cast; rw [i, j, ← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  | made' _ _ i j => show ((size _ + size _ : ℕ) : ℤ) = _; push_cast; rw [i, j, ← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
/-- **2.** -/
theorem parts_lie_in_it {u v : T D} {n : ℕ} (l : Line u v n) : ∀ {c d}, Up v c d → ∃ a b, Up u a b ∧ c ≤ a ∧ b ≤ d := by
  induction l with
  | here => exact fun {c d} h => ⟨c, d, h, le_rfl, le_rfl⟩
  | left x _ ih =>
    intro c d h; cases h with
    | made h k => obtain ⟨a, b, r, e, f⟩ := ih h; exact ⟨a, b, r, e, f.trans (goes_up k)⟩
    | made' h k => obtain ⟨a, b, r, e, f⟩ := ih k; exact ⟨a, b, r, (goes_up h).trans e, f⟩
  | right x _ ih =>
    intro c d h; cases h with
    | made h k => obtain ⟨a, b, r, e, f⟩ := ih k; exact ⟨a, b, r, (goes_up h).trans e, f⟩
    | made' h k => obtain ⟨a, b, r, e, f⟩ := ih h; exact ⟨a, b, r, e, f.trans (goes_up k)⟩
/-- further on at the one end, link by link -/
theorem onward {u : T D} {a b : D → ℤ} (hu : Up u a b) : ∀ (n : ℕ) (d : D → ℤ), b ≤ d → ∑ l, (d l - b l) = n → ∃ v m, Up v a d ∧ Line u v m
  | 0, d, h, s => by
    have : d = b := by
      funext l; have z := (sum_eq_zero_iff_of_nonneg fun l _ => sub_nonneg.2 (h l)).1 (by simpa using s) l (mem_univ _); linarith
    exact ⟨u, 0, this ▸ hu, Line.here⟩
  | n + 1, d, h, s => by
    obtain ⟨l, _, hl⟩ : ∃ l ∈ univ, 0 < d l - b l := by
      by_contra q; push_neg at q
      have := sum_nonpos fun l hl => q l hl; rw [s] at this; push_cast at this; linarith
    have h' : b ≤ d - e l := fun k => by
      by_cases x : k = l
      · subst x; simp [e]; linarith
      · have := h k; simp [e, x]; linarith
    have s' : ∑ k, ((d - e l) k - b k) = n := by
      have : ∑ k, ((d - e l) k - b k) = ∑ k, (d k - b k) - ∑ k, e l k := by rw [← sum_sub_distrib]; exact sum_congr rfl fun k _ => by simp; ring
      rw [this, s]; simp [e, Pi.single_apply]
    obtain ⟨v, m, r, t⟩ := onward hu n (d - e l) h' s'
    have := r.made (Up.item (d - e l) l); rw [sub_add_cancel] at this
    exact ⟨_, _, this, t.left _⟩
/-- and at the other -/
theorem back {u : T D} {a b : D → ℤ} (hu : Up u a b) : ∀ (n : ℕ) (c : D → ℤ), c ≤ a → ∑ l, (a l - c l) = n → ∃ v m, Up v c b ∧ Line u v m
  | 0, c, h, s => by
    have : c = a := by
      funext l; have z := (sum_eq_zero_iff_of_nonneg fun l _ => sub_nonneg.2 (h l)).1 (by simpa using s) l (mem_univ _); linarith
    exact ⟨u, 0, this ▸ hu, Line.here⟩
  | n + 1, c, h, s => by
    obtain ⟨l, _, hl⟩ : ∃ l ∈ univ, 0 < a l - c l := by
      by_contra q; push_neg at q
      have := sum_nonpos fun l hl => q l hl; rw [s] at this; push_cast at this; linarith
    have h' : c + e l ≤ a := fun k => by
      by_cases x : k = l
      · subst x; simp [e]; linarith
      · have := h k; simp [e, x]; linarith
    have s' : ∑ k, (a k - (c + e l) k) = n := by
      have : ∑ k, (a k - (c + e l) k) = ∑ k, (a k - c k) - ∑ k, e l k := by rw [← sum_sub_distrib]; exact sum_congr rfl fun k _ => by simp; ring
      rw [this, s]; simp [e, Pi.single_apply]
    obtain ⟨v, m, r, t⟩ := back hu n (c + e l) h' s'
    exact ⟨_, _, (Up.item c l).made r, t.right _⟩
theorem nat_sum {a b : D → ℤ} (h : a ≤ b) : ∃ n : ℕ, ∑ l, (b l - a l) = n := ⟨(∑ l, (b l - a l)).toNat, (Int.toNat_of_nonneg (sum_nonneg fun l _ => sub_nonneg.2 (h l))).symm⟩
/-- **3.** Every pair of ends between can stand there: a' between c and a, and b' between b and d, in each direction. -/
theorem each_can {u : T D} {a b c d a' b' : D → ℤ} (hu : Up u a b) (h1 : c ≤ a') (h2 : a' ≤ a) (h3 : b ≤ b') (h4 : b' ≤ d) : ∃ w v m n, Up w a' b' ∧ Up v c d ∧ Line u w m ∧ Line w v n := by
  have go : ∀ {u : T D} {a b c d : D → ℤ}, Up u a b → c ≤ a → b ≤ d → ∃ v m, Up v c d ∧ Line u v m := fun hu x y => by
    obtain ⟨n, hn⟩ := nat_sum y; obtain ⟨v, m, r, t⟩ := onward hu n _ y hn
    obtain ⟨n', hn'⟩ := nat_sum x; obtain ⟨v', m', r', t'⟩ := back r n' _ x hn'
    exact ⟨v', _, r', t.trans t'⟩
  obtain ⟨w, m, r, t⟩ := go hu h2 h3
  obtain ⟨v, n, r', t'⟩ := go r h1 h4
  exact ⟨w, v, m, n, r, r', t, t'⟩
/-- **4.** -/
theorem how_many (a b c d : D → ℤ) (h1 : c ≤ a) (h2 : b ≤ d) : (((Icc c a) ×ˢ (Icc b d)).card : ℤ) = ∏ l, (((a l - c l) + 1) * ((d l - b l) + 1)) := by
  rw [card_product, Pi.card_Icc, Pi.card_Icc]; push_cast; rw [← prod_mul_distrib]
  refine prod_congr rfl fun l _ => ?_
  have x : c l ≤ a l := h1 l
  have y : b l ≤ d l := h2 l
  rw [Int.card_Icc, Int.card_Icc, Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega)]; ring
/-- **5.** R is the change of the whole width; it can be shared out over the directions so that each allows its move, just when all moves together are no more than R. -/
theorem forget (x : D → ℤ) (R : ℤ) [Nonempty D] : (∃ r : D → ℤ, ∑ l, r l = R ∧ ∀ l, |x l| ≤ r l) ↔ ∑ l, |x l| ≤ R := by
  constructor
  · rintro ⟨r, s, h⟩; rw [← s]; exact sum_le_sum fun l _ => h l
  · intro h
    obtain ⟨k⟩ := ‹Nonempty D›
    refine ⟨fun l => |x l| + if l = k then R - ∑ l, |x l| else 0, ?_, fun l => ?_⟩
    · rw [sum_add_distrib, sum_ite_eq' univ k]; simp
    · show |x l| ≤ |x l| + if l = k then R - ∑ l, |x l| else 0
      split_ifs
      · linarith
      · simp
/-! ## The order by itself (the Maldacena and framework sessions' review) -/
/-- **6. Two directions are one space and one time.** Read the two directions of the net as the two ways of light: t = a + b, x = a - b. Then "further on in both directions" is "in the future of": |x| ≤ t. -/
theorem two_directions (a b : ℤ) : (0 ≤ a ∧ 0 ≤ b) ↔ |a - b| ≤ a + b := by rw [abs_le]; constructor <;> intro h <;> constructor <;> linarith [h.1, h.2]
/-- so the places between p and q, further on than p and less far than q, are those in the future of p and in the past of q; and one thing lies in another just when all places between its ends are between the
ends of the other -/
theorem box_in_box {a b c d : D → ℤ} (h : a ≤ b) : Icc a b ⊆ Icc c d ↔ c ≤ a ∧ b ≤ d := Finset.Icc_subset_Icc_iff h
/-- **7. The order knows no measure:** stretch the places of each direction as you like, so long as their order stays; which thing lies in which stays the same. -/
theorem stretch (φ : D → ℤ → ℤ) (up : ∀ l, StrictMono (φ l)) (a b c d : D → ℤ) : ((fun l => φ l (c l)) ≤ (fun l => φ l (a l)) ∧ (fun l => φ l (b l)) ≤ (fun l => φ l (d l))) ↔ (c ≤ a ∧ b ≤ d) := by
  constructor
  · rintro ⟨h, k⟩; exact ⟨fun l => (up l).le_iff_le.1 (h l), fun l => (up l).le_iff_le.1 (k l)⟩
  · rintro ⟨h, k⟩; exact ⟨fun l => (up l).le_iff_le.2 (h l), fun l => (up l).le_iff_le.2 (k l)⟩
end OneTimeEach
#print axioms OneTimeEach.goes_up
#print axioms OneTimeEach.whole_width
#print axioms OneTimeEach.parts_lie_in_it
#print axioms OneTimeEach.each_can
#print axioms OneTimeEach.how_many
#print axioms OneTimeEach.forget
#print axioms OneTimeEach.two_directions
#print axioms OneTimeEach.box_in_box
#print axioms OneTimeEach.stretch
