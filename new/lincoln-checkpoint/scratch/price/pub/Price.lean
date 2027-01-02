/-
Price.lean -- a count between gaps, as a price. Lean 4.15.0, core only. No `sorry`. Imports OneLine.
(Header rewritten after `AuditPrice`. The first one said that a price can be no count of comparings. That was too strong: these results are for a count between gaps, taken with a plus, and for gaps that are all free. See `Pieces.lean` and Ellis run 81 for a count that does work.)
The price is the sum over all i, j of w i j * g i * g j, for gaps g i. `count h u v`: how often u and v have been compared in the record h, both orders.
1. `never_itself`        two that mean the same are never compared. So a thing with itself counts 0.
2. `count_moves`         read from a record, the count changes as acts are done: it does not hang on the two only.
   `count_in_the_end`    if all of it is made, it comes to rest: 2 if they are other, 0 if not. It then says no more than the comparison.
3. `floor_needs_itself`  free gaps: if a price has a floor, and i with itself costs nothing, then i with any other j costs nothing together.
   `count_is_no_price`   so over free gaps the count with a plus has a floor just when no two of the readings are other; and then all costs nothing. Where something is told it can have a least (`AuditPrice.a_line_with_a_least`), and with a minus it can be the sum of squares (`AuditPrice.minus_the_count`).
4. `same_is_as_silent`   a price that goes by the outcome of comparing the two alone can not tell a thing with itself from two silent ones. (Step 51. A law that may see that two mean the same can: `AuditPrice.three_cases`.)
-/
import OneLine
namespace Price
open Audit44 Th Happen OneLine
variable {S K : Type}
/-! ## The count -/
open Classical in
noncomputable def count (h : List (Act S)) (u v : Th S) : Int := (if (u, v) ∈ h then 1 else 0) + (if (v, u) ∈ h then 1 else 0)
theorem act_other (N : Net S K) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (m : (u, v) ∈ h) : N.other (kind N u) (kind N v) = true := (lawful_right N l (two u v) m).2.2
theorem count_silent (N : Net S K) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (o : N.other (kind N u) (kind N v) = false) : count h u v = 0 := by
  have a : (u, v) ∉ h := fun m => by rw [act_other N l m] at o; cases o
  have b : (v, u) ∉ h := fun m => by have := act_other N l m; rw [N.back] at this; rw [this] at o; cases o
  unfold count; rw [if_neg a, if_neg b]; rfl
/-- **Nothing is compared with itself,** nor with what means the same. -/
theorem never_itself (N : Net S K) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (e : kind N u = kind N v) : count h u v = 0 := count_silent N l (by rw [e]; exact N.self _)
/-- **Read from a record it moves.** -/
theorem count_moves {W : World (List (Act S))} (i : W.shows []) {u v : Th S} (d : Done W (u, v)) : ∃ g h, W.shows g ∧ W.shows h ∧ count g u v ≠ count h u v := by
  obtain ⟨h, s, m⟩ := d
  refine ⟨[], h, i, s, ?_⟩
  unfold count; rw [if_neg (fun c => nomatch c), if_neg (fun c => nomatch c), if_pos m]
  split <;> decide
/-- what the two are to each other, twice -/
def rest (N : Net S K) (u v : Th S) : Int := if N.other (kind N u) (kind N v) = true then 2 else 0
/-- **If all of it is made, it comes to rest:** 2 if they are other, 0 if not. -/
theorem count_in_the_end (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (a : All N W) {u v : Th S} (ru : Right N u) (rv : Right N v) :
    ∃ h, W.shows h ∧ ∀ g, W.shows g → h <:+ g → count g u v = rest N u v := by
  cases o : N.other (kind N u) (kind N v) with
  | false => exact ⟨[], i, fun g s _ => by rw [count_silent N (l g s) o, rest, o]; rfl⟩
  | true =>
    have o' : N.other (kind N v) (kind N u) = true := by rw [N.back]; exact o
    obtain ⟨h, s, m⟩ := a (two u v) ⟨ru, rv, o⟩; obtain ⟨k, t, n⟩ := a (two v u) ⟨rv, ru, o'⟩
    have both : ∃ b, W.shows b ∧ (u, v) ∈ b ∧ (v, u) ∈ b := by
      rcases one h k s t with q | q
      · exact ⟨k, t, q.subset m, n⟩
      · exact ⟨h, s, m, q.subset n⟩
    obtain ⟨b, sb, m1, m2⟩ := both
    exact ⟨b, sb, fun g _ q => by unfold count rest; rw [if_pos (q.subset m1), if_pos (q.subset m2), if_pos o]; rfl⟩
/-! ## Any price -/
def sum {I : Type} (f : I → Int) : List I → Int | [] => 0 | a :: l => f a + sum f l
/-- so much for each two gaps -/
def cost {I : Type} (w : I → I → Int) (g : I → Int) (l : List I) : Int := sum (fun i => sum (fun j => w i j * (g i * g j)) l) l
theorem sum_none {I : Type} (f : I → Int) : ∀ l : List I, (∀ a, a ∈ l → f a = 0) → sum f l = 0
  | [], _ => rfl
  | a :: l, z => by show f a + sum f l = 0; rw [z a (List.mem_cons_self _ _), sum_none f l fun b m => z b (List.mem_cons_of_mem _ m)]; rfl
theorem sum_one {I : Type} (f : I → Int) {i : I} : ∀ l : List I, l.Nodup → i ∈ l → (∀ a, a ≠ i → f a = 0) → sum f l = f i
  | [], _, m, _ => nomatch m
  | a :: l, nd, m, z => by
    have nd' := List.nodup_cons.1 nd
    show f a + sum f l = f i
    rcases Classical.em (a = i) with e | e
    · subst e; rw [sum_none f l fun b mb => z b fun q => nd'.1 (q ▸ mb)]; exact Int.add_zero _
    · rw [z a e, sum_one f l nd'.2 ((List.mem_cons.1 m).resolve_left fun q => e q.symm) z]; exact Int.zero_add _
theorem sum_two {I : Type} (f : I → Int) {i j : I} (ne : i ≠ j) : ∀ l : List I, l.Nodup → i ∈ l → j ∈ l → (∀ a, a ≠ i → a ≠ j → f a = 0) → sum f l = f i + f j
  | [], _, m, _, _ => nomatch m
  | a :: l, nd, mi, mj, z => by
    have nd' := List.nodup_cons.1 nd
    show f a + sum f l = f i + f j
    rcases Classical.em (a = i) with e | e
    · subst e
      have := (List.mem_cons.1 mj).resolve_left fun q => ne q.symm
      rw [sum_one' f l nd'.1 nd'.2 this z]
    · rcases Classical.em (a = j) with e' | e'
      · subst e'
        have := (List.mem_cons.1 mi).resolve_left ne
        rw [sum_one' f l nd'.1 nd'.2 this fun b hb hi => z b hi hb]; exact Int.add_comm _ _
      · rw [z a e e', sum_two f ne l nd'.2 ((List.mem_cons.1 mi).resolve_left fun q => e q.symm) ((List.mem_cons.1 mj).resolve_left fun q => e' q.symm) z]; exact Int.zero_add _
where
  sum_one' {I : Type} (f : I → Int) {a j : I} : ∀ l : List I, a ∉ l → l.Nodup → j ∈ l → (∀ b, b ≠ a → b ≠ j → f b = 0) → sum f l = f j
    | [], _, _, m, _ => nomatch m
    | b :: l, na, nd, m, z => by
      have nd' := List.nodup_cons.1 nd
      have ba : b ≠ a := fun q => na (q ▸ List.mem_cons_self _ _)
      have nl : a ∉ l := fun q => na (List.mem_cons_of_mem _ q)
      show f b + sum f l = f j
      rcases Classical.em (b = j) with e | e
      · subst e; rw [sum_none f l fun c mc => z c (fun q => nl (q ▸ mc)) fun q => nd'.1 (q ▸ mc)]; exact Int.add_zero _
      · rw [z b ba e, sum_one' f l nl nd'.2 ((List.mem_cons.1 m).resolve_left fun q => e q.symm) z]; exact Int.zero_add _
/-- two gaps and no others -/
theorem cost_two {I : Type} (w : I → I → Int) (g : I → Int) {i j : I} (ne : i ≠ j) {l : List I} (nd : l.Nodup) (mi : i ∈ l) (mj : j ∈ l) (only : ∀ a, a ≠ i → a ≠ j → g a = 0) :
    cost w g l = (w i i * (g i * g i) + w i j * (g i * g j)) + (w j i * (g j * g i) + w j j * (g j * g j)) := by
  have inner : ∀ a, sum (fun b => w a b * (g a * g b)) l = w a i * (g a * g i) + w a j * (g a * g j) := fun a =>
    sum_two (fun b => w a b * (g a * g b)) ne l nd mi mj fun b h1 h2 => by show w a b * (g a * g b) = 0; rw [only b h1 h2, Int.mul_zero, Int.mul_zero]
  unfold cost
  rw [sum_two _ ne l nd mi mj fun a h1 h2 => by rw [inner, only a h1 h2]; simp, inner, inner]
open Classical in
/-- **A floor needs that a gap costs something by itself.** -/
theorem floor_needs_itself {I : Type} (w : I → I → Int) {l : List I} (nd : l.Nodup) {M : Int} (floor : ∀ g : I → Int, M ≤ cost w g l) {i j : I} (ne : i ≠ j) (mi : i ∈ l) (mj : j ∈ l) (free : w i i = 0) : w i j + w j i = 0 := by
  have key : ∀ s : Int, M ≤ (w i j + w j i) * s + w j j := fun s => by
    let g : I → Int := fun a => if a = i then s else if a = j then 1 else 0
    have gi : g i = s := if_pos rfl
    have gj : g j = 1 := (if_neg (fun q => ne q.symm)).trans (if_pos rfl)
    have f := floor g
    rw [cost_two w g ne nd mi mj fun a h1 h2 => (if_neg h1).trans (if_neg h2), gi, gj, free] at f
    rw [Int.add_mul]; simp only [Int.zero_mul, Int.mul_one, Int.one_mul, Int.zero_add] at f; omega
  generalize w i j + w j i = c at key
  generalize w j j = d at key
  have up := key (-(M.natAbs + d.natAbs + 1)); have down := key (M.natAbs + d.natAbs + 1)
  rcases Int.lt_trichotomy c 0 with h | h | h
  · have : c * (M.natAbs + d.natAbs + 1) ≤ (-1) * (M.natAbs + d.natAbs + 1) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  · exact h
  · have : 1 * (M.natAbs + d.natAbs + 1 : Int) ≤ c * (M.natAbs + d.natAbs + 1) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    rw [Int.mul_neg] at up; omega
/-- **The count is no price.** l: the readings. It has a floor just when no two of them are other; and then it is 0 for all gaps. -/
theorem count_is_no_price (N : Net S K) {l : List (Th S)} (nd : l.Nodup) :
    ((∃ M, ∀ g : Th S → Int, M ≤ cost (rest N) g l) ↔ ∀ u v, u ∈ l → v ∈ l → N.other (kind N u) (kind N v) = false) ∧
    ((∀ u v, u ∈ l → v ∈ l → N.other (kind N u) (kind N v) = false) → ∀ g : Th S → Int, cost (rest N) g l = 0) := by
  have zero : (∀ u v, u ∈ l → v ∈ l → N.other (kind N u) (kind N v) = false) → ∀ g : Th S → Int, cost (rest N) g l = 0 := fun z g =>
    sum_none _ l fun u mu => sum_none _ l fun v mv => by show rest N u v * _ = 0; unfold rest; rw [z u v mu mv]; exact Int.zero_mul _
  refine ⟨⟨fun ⟨M, f⟩ u v mu mv => ?_, fun z => ⟨0, fun g => by rw [zero z g]; exact Int.le_refl _⟩⟩, zero⟩
  cases o : N.other (kind N u) (kind N v) with
  | false => rfl
  | true =>
    have ne : u ≠ v := fun q => by rw [q, N.self] at o; cases o
    have := floor_needs_itself (rest N) nd f ne mu mv (by unfold rest; rw [N.self]; rfl)
    unfold rest at this; rw [N.back (kind N v), o] at this; exact absurd this (by decide)
/-- **By the comparison alone, a thing with itself is as two silent ones.** -/
theorem same_is_as_silent (N : Net S K) (w : Th S → Th S → Int) (f : Bool → Int) (by_it : ∀ u v, w u v = f (N.other (kind N u) (kind N v))) {a b : Th S} (o : N.other (kind N a) (kind N b) = false) (u : Th S) : w u u = w a b := by rw [by_it, by_it, N.self, o]
end Price
#print axioms Price.never_itself
#print axioms Price.count_moves
#print axioms Price.count_in_the_end
#print axioms Price.floor_needs_itself
#print axioms Price.count_is_no_price
#print axioms Price.same_is_as_silent
