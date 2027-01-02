/-
AuditPlace.lean -- audit of Place.lean (acts that write over their target). Lean 4.15.0, core only. No `sorry`. Imports Place.
1. Squares that differ: `lap_by_squares`   Origin's lap a, v, a, v leaves the product of the two squares. So it is hidden only if a and v have the same square. `both_squares`: such words are there.
   `what_the_sign_counts`                  two colours: the sign counts the hits undone by residents whose square is minus, by odd and even. Hits by fours only if all have the minus.
2. Residents that add up: `three_hits_show`  a lap of three hits by three different residents that brings the word back to minus itself.
3. `a_law_on_the_two`, `each_link_one_way` a law on the target's value and the actor alone, and no minus; and over each link just one way is left.
4. `three_for_ever`                        three residents hit for ever, in turn, squares minus, and each value has one sign.
5. `six_is_hits_undone`                    the lap of six has the same sign as the same hits undone in pairs.
-/
import Place
namespace AuditPlace
open Place
/-! ## 1. Squares that differ from resident to resident -/
/-- `Place.Ends`, with a square for each resident -/
structure EndsBy {I : Type} (adj : I → I → Bool) (q : I → Bool) (L : Type) where
  neg : L → L
  put : L → I → L
  two_neg : ∀ p, neg (neg p) = p
  put_neg : ∀ p a, put (neg p) a = neg (put p a)
  swap : ∀ p i a, put (put p i) a = if adj i a then neg (put (put p a) i) else put (put p a) i
  twice : ∀ p a, put (put p a) a = if q a then neg p else p
/-- **Origin's lap leaves the product of the two squares.** -/
theorem lap_by_squares {I L : Type} {adj : I → I → Bool} {q : I → Bool} (C : EndsBy adj q L) (x : L) {a v : I} (silent : adj v a = false) : C.put (C.put (C.put (C.put x a) v) a) v = if xor (q a) (q v) then C.neg x else x := by
  have s := C.swap (C.put x a) v a; rw [silent, if_neg Bool.false_ne_true] at s
  rw [s, C.twice x a]
  cases h : q a <;> cases k : q v
  · rw [if_neg Bool.false_ne_true, C.twice x v, k]; rfl
  · rw [if_neg Bool.false_ne_true, C.twice x v, k]; rfl
  · rw [if_pos rfl, C.twice (C.neg x) v, k]; rfl
  · rw [if_pos rfl, C.twice (C.neg x) v, k]; exact C.two_neg x
/-- two residents silent to each other, with any squares -/
def both_squares (q : Bool → Bool) : EndsBy (fun _ _ => false) q (Bool × Bool × Bool) where
  neg := fun p => (!p.1, p.2)
  put := fun p a => if a then (xor p.1 (p.2.2 && q true), p.2.1, !p.2.2) else (xor p.1 (p.2.1 && q false), !p.2.1, p.2.2)
  two_neg := fun ⟨s, _, _⟩ => by cases s <;> rfl
  put_neg := fun ⟨s, u, w⟩ a => by cases s <;> cases u <;> cases w <;> cases a <;> cases h : q true <;> cases k : q false <;> simp [h, k]
  swap := fun ⟨s, u, w⟩ i a => by cases s <;> cases u <;> cases w <;> cases i <;> cases a <;> cases h : q true <;> cases k : q false <;> simp [h, k]
  twice := fun ⟨s, u, w⟩ a => by cases s <;> cases u <;> cases w <;> cases a <;> cases h : q true <;> cases k : q false <;> simp [h, k]
/-- so with one square minus and one plus the lap of four shows -/
theorem a_lap_of_four_that_shows : ∃ (q : Bool → Bool) (C : EndsBy (fun _ _ => false) q (Bool × Bool × Bool)) (x : Bool × Bool × Bool), C.put (C.put (C.put (C.put x true) false) true) false = C.neg x ∧ C.neg x ≠ x :=
  ⟨fun a => a, both_squares _, (false, false, false), by decide, by decide⟩
section count
variable {I : Type} [DecidableEq I] (adj : I → I → Bool) (r col : I → Bool) (q : I → Bool) (all : List I)
/-- has i undone an odd number of its own hits? -/
def undone : List I → I → Bool | [], _ => false | a :: l, i => xor (undone l i) (decide (a = i) && odd l a)
def sgnBy : List I → Bool | [] => false | a :: l => xor (xor (sgnBy l) (col a && met adj l a)) (odd l a && q a)
theorem sum_add (a : I) (c : Bool) (e : I → Bool) : ∀ k : List I, k.Nodup → a ∈ k → sum (fun i => q i && xor (e i) (decide (a = i) && c)) k = xor (sum (fun i => q i && e i) k) (c && q a) := by
  have out : ∀ k : List I, a ∉ k → sum (fun i => q i && xor (e i) (decide (a = i) && c)) k = sum (fun i => q i && e i) k := fun k => by
    induction k with
    | nil => exact fun _ => rfl
    | cons i k ih =>
      intro n; have ne : a ≠ i := fun h => n (by rw [h]; exact List.mem_cons_self _ _)
      show xor (q i && xor (e i) (decide (a = i) && c)) _ = xor _ _
      rw [ih fun m => n (List.mem_cons_of_mem _ m), decide_eq_false ne, Bool.false_and, Bool.xor_false]
  intro k; induction k with
  | nil => intro _ m; cases m
  | cons i k ih =>
    intro n m; have nk := List.nodup_cons.1 n
    show xor (q i && xor (e i) (decide (a = i) && c)) (sum (fun i => q i && xor (e i) (decide (a = i) && c)) k) = xor (xor (q i && e i) (sum (fun i => q i && e i) k)) (c && q a)
    rcases List.mem_cons.1 m with h | h
    · subst h; rw [out k nk.1, decide_eq_true rfl]; cases q a <;> cases e a <;> cases c <;> cases sum (fun i => q i && e i) k <;> rfl
    · have ne : a ≠ i := fun h' => nk.1 (by rw [← h']; exact h)
      rw [ih nk.2 h, decide_eq_false ne, Bool.false_and, Bool.xor_false, Bool.xor_assoc]
/-- **What the sign says, for any squares** (two colours): who has hit an odd number of times, and how many hits were undone by residents whose square is minus, by odd and even. -/
theorem what_the_sign_counts (nd : all.Nodup) (every : ∀ i, i ∈ all) : ∀ l : List I, Hits adj r l → sgnBy adj col q l = xor (base r col all (odd l)) (sum (fun i => q i && undone l i) all)
  | [], _ => by
    have z : ∀ f : I → Bool, (∀ i, f i = false) → ∀ k : List I, sum f k = false := fun f h k => by induction k with | nil => rfl | cons i k ih => show xor (f i) _ = false; rw [h, ih]; rfl
    show false = xor (sum (fun i => false && (col i && !r i)) all) (sum (fun i => q i && false) all)
    rw [z _ fun i => by rw [Bool.false_and], z _ fun i => by rw [Bool.and_false]]; rfl
  | a :: l, h => by
    show xor (xor (sgnBy adj col q l) (col a && met adj l a)) (odd l a && q a) = _
    have m : met adj l a = !r a := by have := h.2; unfold reads at this; revert this; cases r a <;> cases met adj l a <;> simp
    have b : base r col all (odd (a :: l)) = xor (col a && !r a) (base r col all (odd l)) := by unfold base; rw [odd_cons]; exact sum_flip a (odd l) (fun i => col i && !r i) all nd (every a)
    rw [what_the_sign_counts nd every l h.1, m, b, show sum (fun i => q i && undone (a :: l) i) all = _ from sum_add q a (odd l a) (undone l) all nd (every a)]
    cases base r col all (odd l) <;> cases (col a && !r a) <;> cases sum (fun i => q i && undone l i) all <;> cases odd l a <;> cases q a <;> rfl
end count
/-! ## 2. Residents that add up to one another -/
/-- i, j, k: three residents, each the product of the other two up to sign; k = i j; all squares minus -/
def quat (p : Bool × Fin 4) (a : Fin 3) : Bool × Fin 4 :=
  (xor p.1 (if p.2 = a.succ then true else decide ((p.2 = 2 ∧ a = 0) ∨ (p.2 = 3 ∧ a = 1) ∨ (p.2 = 1 ∧ a = 2))), if p.2 = 0 then a.succ else if p.2 = a.succ then 0 else if p.2 ≠ 1 ∧ a ≠ 0 then 1 else if p.2 ≠ 2 ∧ a ≠ 1 then 2 else 3)
def threeEnds : Ends (fun i a : Fin 3 => decide (i ≠ a)) true (Bool × Fin 4) where
  neg := fun p => (!p.1, p.2)
  put := quat
  two_neg := fun p => Prod.ext (Bool.not_not _) rfl
  put_neg := fun ⟨s, k⟩ a => by revert k a; cases s <;> decide
  swap := fun ⟨s, k⟩ i a => by revert k i a; cases s <;> decide
  twice := fun ⟨s, k⟩ a => by revert k a; cases s <;> decide
/-- **Three hits that show.** Start: i. The residents k, i, j hit in this order, each once, each a hit. The target is back, with the minus. So "six at least" needs residents that do not add up to one another. -/
theorem three_hits_show : Hits (fun i a : Fin 3 => decide (i ≠ a)) (fun i => decide (i ≠ 0)) [1, 0, 2] ∧ word threeEnds (false, 1) [1, 0, 2] = threeEnds.neg (false, 1) ∧ threeEnds.neg (false, 1) ≠ (false, 1) := by
  refine ⟨⟨⟨⟨trivial, by decide⟩, by decide⟩, by decide⟩, by decide, by decide⟩
/-! ## 3. A law on the two only -/
section table
variable {K : Type} (plus : K → K → K) (x : K) (b : K → K → Bool)
/-- may a hit the target when it means j? By a table: a sign for each value -/
def may (t : K → Bool) (j a : K) : Bool := t (plus j a) == xor (t j) (b j a)
def Kept (t : K → Bool) : List K → Prop | [] => True | a :: l => Kept t l ∧ may plus b t (value plus x l) a = true
/-- **This law looks at what the two mean and at nothing else, and no minus ever comes.** What it lacks is being the same under a shared turn (`Place.goes_back`). -/
theorem a_law_on_the_two {t : K → Bool} (t0 : t x = false) : ∀ l k, Kept plus x b t l → Kept plus x b t k → value plus x l = value plus x k → sign plus x b l = sign plus x b k :=
  (a_table_in_place plus x b (Kept plus x b t) (fun _ _ h => h.1) trivial).2 ⟨t, t0, fun _ _ h => eq_of_beq h.2⟩
/-- **Over each link just one of the two ways is left.** So if each link has to be crossed once, and not both ways, no minus need come. -/
theorem each_link_one_way (t : K → Bool) {j a : K} (back : plus (plus j a) a = j) (minus : xor (b j a) (b (plus j a) a) = true) : may plus b t j a = !may plus b t (plus j a) a := by
  unfold may; rw [back]; revert minus; cases t j <;> cases t (plus j a) <;> cases b j a <;> cases b (plus j a) a <;> simp
end table
/-! ## 4. All hit for ever, and no minus -/
section ever
variable {I : Type} [DecidableEq I] (adj : I → I → Bool) (r col : I → Bool)
/-- c, a, c, a, b, a, b, a, and again: a lap with c and a, then a lap with b and a -/
def who (a b c : I) (n : Nat) : I := if n % 2 = 1 then a else if n % 8 < 4 then c else b
def run (a b c : I) : Nat → List I | 0 => [] | n + 1 => who a b c n :: run a b c n
theorem run_odd {a b c : I} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) : ∀ n, odd (run a b c n) a = decide (n % 4 = 2 ∨ n % 4 = 3) ∧ odd (run a b c n) c = decide (n % 8 = 1 ∨ n % 8 = 2) ∧ odd (run a b c n) b = decide (n % 8 = 5 ∨ n % 8 = 6)
  | 0 => ⟨rfl, rfl, rfl⟩
  | n + 1 => by
    obtain ⟨h1, h2, h3⟩ := run_odd ab ac bc n
    have k : n % 8 = 0 ∨ n % 8 = 1 ∨ n % 8 = 2 ∨ n % 8 = 3 ∨ n % 8 = 4 ∨ n % 8 = 5 ∨ n % 8 = 6 ∨ n % 8 = 7 := by omega
    have s : (n + 1) % 8 = (n % 8 + 1) % 8 := by omega
    have s4 : (n + 1) % 4 = (n % 8 + 1) % 4 := by omega
    have p : n % 2 = n % 8 % 2 := by omega
    have f : n % 4 = n % 8 % 4 := by omega
    show xor (decide (who a b c n = a)) _ = _ ∧ xor (decide (who a b c n = c)) _ = _ ∧ xor (decide (who a b c n = b)) _ = _
    unfold who; rw [h1, h2, h3, s, s4, p, f]
    rcases k with k | k | k | k | k | k | k | k <;> rw [k] <;> simp [ab, ac, bc, Ne.symm ab, Ne.symm ac, Ne.symm bc]
omit [DecidableEq I] in
theorem run_length (a b c : I) : ∀ n, (run a b c n).length = n | 0 => rfl | n + 1 => by show (run a b c n).length + 1 = n + 1; rw [run_length a b c n]
omit [DecidableEq I] in
theorem run_who (a b c : I) : ∀ n, ∀ i, i ∈ run a b c n → i ∈ [a, b, c]
  | 0, _, m => nomatch m
  | n + 1, i, m => by
    rcases List.mem_cons.1 m with h | h
    · rw [h]; unfold who; split
      · exact List.mem_cons_self _ _
      · split
        · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self _ _))
        · exact List.mem_cons_of_mem _ (List.mem_cons_self _ _)
    · exact run_who a b c n i h
/-- **Three residents silent to each other hit for ever, each of them again and again; squares minus; and no value ever comes with two signs.** So that every resident hits for ever does not bring the minus. -/
theorem three_for_ever (all : List I) (nd : all.Nodup) (every : ∀ i, i ∈ all) {a b c : I} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (silent : ∀ i j, i ∈ [a, b, c] → j ∈ [a, b, c] → adj i j = false) (on : ∀ i, i ∈ [a, b, c] → r i = true) :
    (∀ n, Hits adj r (run a b c n)) ∧ (∀ n m, odd (run a b c n) = odd (run a b c m) → sgn adj col true (run a b c n) = sgn adj col true (run a b c m)) ∧ ∀ n, who a b c (8 * n) = c ∧ who a b c (8 * n + 1) = a ∧ who a b c (8 * n + 4) = b := by
  have h : ∀ n, Hits adj r (run a b c n) := fun n => silent_ones adj r [a, b, c] silent on _ (run_who a b c n)
  refine ⟨h, fun n m same => (by_fours adj r col all nd every (h n) (h m) same).2 ?_, fun n => ?_⟩
  · rw [run_length, run_length]
    obtain ⟨n1, n2, n3⟩ := run_odd ab ac bc n; obtain ⟨m1, m2, m3⟩ := run_odd ab ac bc m
    have e1 := congrFun same a; have e2 := congrFun same c; have e3 := congrFun same b
    rw [n1, m1] at e1; rw [n2, m2] at e2; rw [n3, m3] at e3
    have e1 := decide_eq_decide.1 e1; have e2 := decide_eq_decide.1 e2; have e3 := decide_eq_decide.1 e3
    omega
  · unfold who; refine ⟨?_, ?_, ?_⟩
    · rw [if_neg (by omega), if_pos (by omega)]
    · rw [if_pos (by omega)]
    · rw [if_neg (by omega), if_neg (by omega)]
/-- **The lap of six has the sign of the same hits undone in pairs:** a, b, c, a, b, c and a, a, b, b, c, c. -/
theorem six_is_hits_undone (q : Bool) (all : List I) (nd : all.Nodup) (every : ∀ i, i ∈ all) {a b c : I} (silent : ∀ i j, i ∈ [a, b, c] → j ∈ [a, b, c] → adj i j = false) (on : ∀ i, i ∈ [a, b, c] → r i = true) :
    Hits adj r [c, b, a, c, b, a] ∧ Hits adj r [c, c, b, b, a, a] ∧ sgn adj col q [c, b, a, c, b, a] = sgn adj col q [c, c, b, b, a, a] := by
  have h1 : Hits adj r [c, b, a, c, b, a] := silent_ones adj r [a, b, c] silent on _ (by intro i m; simp only [List.mem_cons, List.not_mem_nil, or_false] at m ⊢; rcases m with m | m | m | m | m | m <;> rw [m] <;> simp)
  have h2 : Hits adj r [c, c, b, b, a, a] := silent_ones adj r [a, b, c] silent on _ (by intro i m; simp only [List.mem_cons, List.not_mem_nil, or_false] at m ⊢; rcases m with m | m | m | m | m | m <;> rw [m] <;> simp)
  have o : odd [c, b, a, c, b, a] = odd [c, c, b, b, a, a] := funext fun i => by
    show xor _ (xor _ (xor _ (xor _ (xor _ (xor _ false))))) = xor _ (xor _ (xor _ (xor _ (xor _ (xor _ false)))))
    cases decide (a = i) <;> cases decide (b = i) <;> cases decide (c = i) <;> rfl
  refine ⟨h1, h2, ?_⟩
  cases q with
  | false => exact plus_squares adj r col all nd every h1 h2 o
  | true => exact (by_fours adj r col all nd every h1 h2 o).2 rfl
end ever
end AuditPlace
#print axioms AuditPlace.lap_by_squares
#print axioms AuditPlace.a_lap_of_four_that_shows
#print axioms AuditPlace.what_the_sign_counts
#print axioms AuditPlace.three_hits_show
#print axioms AuditPlace.a_law_on_the_two
#print axioms AuditPlace.each_link_one_way
#print axioms AuditPlace.three_for_ever
#print axioms AuditPlace.six_is_hits_undone
