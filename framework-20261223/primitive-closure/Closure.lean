import Mathlib.Algebra.BigOperators.Group.List
import Mathlib.Data.List.Sort
import Mathlib.LinearAlgebra.LinearIndependent
import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.Tactic
/-! # What a contact gives, and what it can not give. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027.
Signed things: a group G. `m g` is the meaning of g, `z` the opposite sign, `B` the comparison of meanings. Two things that are other change sign when their order is changed; two that are silent do not (chain step 96, F8, F18).
No probability, no space, no clock, no scheduler and no outside reference is used.
1. `order_bit`      the same makers in another order: the sign changes once for each pair of others whose order is changed.
2. `blind`          a program can not tell what none of its readings and acts let through. `meaning_only`: so comparisons never tell a sign.
3. `goes_on_hidden` an experiment that has ended reads the same in every world that goes on longer.
4. `closure`        one encounter of u and v. Some program tells which was first just when four things hold: u and v are other; one more act is done; the thing keeps the order of its makers; "same or opposite" is read. The reference is made from the same u and v.
   `source_hidden`  a twin with the same meaning and sign in place of the real source is never seen without a reading of receipts. `onePair`: a register in which all this is so.
5. `keeps_opposite` the reference can be used again: turns done to both keep it.
6. `usable_or_sign` after a and then v have turned a target, either a can act again on it, or a and v leave a sign. Never both, never neither. `the_gate_is_silent`, `reference_is_the_sign`, `past_two`.
   `two_colours`, `round_the_ring`, `three_ring`  residents hit a target one after the other, each only if it is other to what is there. If the residents fall in two colours, and only things of different colour are other, the same hits in any order that can happen leave the same thing, sign and all. If three residents are other to each other, they can hit one way round or the other, and the signs are opposite. Two hits never do that (the Lincoln session, `Audit47.two_orders_no_minus`). Twice round brings everything back, with the sign changed.
7. `one_law_iff`    sums of parents U, W: UW = c WU for some number c just when all cross comparisons are alike.
8. `completed_is_even`, `experienced_is_not`  if each making is there in both orders, the signs of all that is made add up to nothing; one run has one sign.
9. `d_apart`, `even_all_along`  parts that wait for their neighbours: at every moment of every order that keeps to the waiting, each part has done its even share of the acts, up to the width of the net. So what is met along a run is what is completed, with no chance and no scheduler. -/
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
open Finset
namespace PrimitiveClosure

structure Signed (G V : Type*) [Group G] where
  z : G
  two : z * z = 1
  mid : ∀ g, g * z = z * g
  m : G → V
  B : V → V → Bool
  swap : ∀ a b, a * b = if B (m a) (m b) then z * (b * a) else b * a
  sign_free : ∀ a, m (z * a) = m a
  made : ∀ a b a' b', m a = m a' → m b = m b' → m (a * b) = m (a' * b')

variable {G V : Type*} [Group G] (S : Signed G V)

theorem mid_pow (n : ℕ) (g : G) : g * S.z ^ n = S.z ^ n * g := by
  induction n with
  | zero => simp
  | succ n h => rw [pow_succ, ← mul_assoc, h, mul_assoc, S.mid, ← mul_assoc]
theorem same_meaning (a b : G) : S.m (a * b) = S.m (b * a) := by
  rw [S.swap a b]; split
  · exact S.sign_free _
  · rfl

/-! ## 1. The order bit -/
/-- how many of l come before a in number and are other to a -/
def past (val : ℕ → G) (a : ℕ) (l : List ℕ) : ℕ := l.countP fun b => decide (b < a) && S.B (S.m (val a)) (S.m (val b))
/-- how many pairs of others stand in l against the order of their numbers -/
def turned (val : ℕ → G) : List ℕ → ℕ | [] => 0 | a :: l => past S val a l + turned val l
def thing (val : ℕ → G) (l : List ℕ) : G := (l.map val).prod

theorem put_in (val : ℕ → G) (a : ℕ) : ∀ l : List ℕ, l.Sorted (· ≤ ·) → val a * thing val l = S.z ^ past S val a l * thing val (l.orderedInsert (· ≤ ·) a)
  | [], _ => by simp [thing, past]
  | b :: l, h => by
    by_cases c : a ≤ b
    · have none : past S val a (b :: l) = 0 := by
        unfold past; rw [List.countP_eq_zero]; intro d hd
        have : a ≤ d := by
          rcases List.mem_cons.1 hd with e | e
          · exact e ▸ c
          · exact c.trans (List.rel_of_sorted_cons h d e)
        simp [not_lt.2 this]
      rw [List.orderedInsert, if_pos c, none, pow_zero, one_mul]; simp [thing]
    · have ih := put_in val a l h.of_cons
      have lt : b < a := not_le.1 c
      rw [List.orderedInsert, if_neg c]
      have e1 : thing val (b :: l) = val b * thing val l := by simp [thing]
      have e2 : thing val (b :: l.orderedInsert (· ≤ ·) a) = val b * thing val (l.orderedInsert (· ≤ ·) a) := by simp [thing]
      rw [e1, e2, ← mul_assoc, S.swap (val a) (val b)]
      by_cases t : S.B (S.m (val a)) (S.m (val b)) = true
      · have n : past S val a (b :: l) = past S val a l + 1 := by simp [past, List.countP_cons, lt, t]
        rw [if_pos t, n, mul_assoc, mul_assoc, ih, pow_succ, ← mul_assoc (val b), mid_pow, S.mid (S.z ^ past S val a l)]
        simp only [mul_assoc]
      · have n : past S val a (b :: l) = past S val a l := by simp [past, List.countP_cons, lt, t]
        rw [if_neg t, n, mul_assoc, ih, ← mul_assoc (val b), mid_pow, mul_assoc]

theorem to_sorted (val : ℕ → G) : ∀ l : List ℕ, thing val l = S.z ^ turned S val l * thing val (l.insertionSort (· ≤ ·))
  | [] => by simp [thing, turned]
  | a :: l => by
    have e : thing val (a :: l) = val a * thing val l := by simp [thing]
    have p : past S val a (l.insertionSort (· ≤ ·)) = past S val a l := (List.perm_insertionSort _ l).countP_eq _
    rw [e, to_sorted val l, ← mul_assoc, mid_pow, mul_assoc, put_in S val a _ (List.sorted_insertionSort _ l), p, List.insertionSort, turned, ← mul_assoc, ← pow_add, add_comm]

/-- **The order bit.** The same makers in another order give the same thing up to sign, and the sign is changed once for each pair of others whose order is changed. Silent pairs do not count -/
theorem order_bit (val : ℕ → G) {l k : List ℕ} (h : l.Perm k) : thing val k = S.z ^ (turned S val k + turned S val l) * thing val l := by
  have e : l.insertionSort (· ≤ ·) = k.insertionSort (· ≤ ·) :=
    List.eq_of_perm_of_sorted ((List.perm_insertionSort _ l).trans (h.trans (List.perm_insertionSort _ k).symm)) (List.sorted_insertionSort _ l) (List.sorted_insertionSort _ k)
  have q : ∀ n, S.z ^ n * S.z ^ n = 1 := fun n => by rw [← pow_add, ← two_mul, pow_mul, pow_two, S.two, one_pow]
  rw [to_sorted S val k, to_sorted S val l, e, pow_add, mul_assoc, ← mul_assoc (S.z ^ turned S val l), q, one_mul]

/-! ## 2. Programs: readings with answers, and acts -/
inductive Prog (Q A R : Type*) | say (r : R) | ask (q : Q) (k : Bool → Prog Q A R) | act (a : A) (k : Prog Q A R)
open Prog
variable {Q A R σ : Type*}
/-- run p in a world that does n more acts. An act that is not done gives no answer -/
def runN (read : Q → σ → Bool) (step : A → σ → σ) : ℕ → Prog Q A R → σ → Option R
  | _, say r, _ => some r
  | n, ask q k, s => runN read step n (k (read q s)) s
  | 0, act _ _, _ => none
  | n + 1, act a k, s => runN read step n k (step a s)
def Uses (T : Set Q) : Prog Q A R → Prop | say _ => True | ask q k => q ∈ T ∧ ∀ b, Uses T (k b) | act _ k => Uses T k
/-- **What no reading and no act lets through can not be told.** f: what is let through -/
theorem blind {X : Type*} (read : Q → σ → Bool) (step : A → σ → σ) (f : σ → X) (T : Set Q) (hq : ∀ q ∈ T, ∀ s t, f s = f t → read q s = read q t) (ha : ∀ a s t, f s = f t → f (step a s) = f (step a t)) :
    ∀ (p : Prog Q A R), Uses T p → ∀ n s t, f s = f t → runN read step n p s = runN read step n p t
  | say r, _, n, s, t, _ => by cases n <;> simp [runN]
  | ask q k, u, n, s, t, h => by
    have := blind read step f T hq ha (k (read q t)) (u.2 _) n s t h
    cases n <;> simp only [runN] <;> rw [hq q u.1 s t h] <;> exact this
  | act a k, u, 0, s, t, _ => by simp [runN]
  | act a k, u, n + 1, s, t, h => by simp only [runN]; exact blind read step f T hq ha k u n _ _ (ha a s t h)
/-- **An experiment that has ended does not tell if the world goes on.** -/
theorem goes_on_hidden (read : Q → σ → Bool) (step : A → σ → σ) : ∀ (p : Prog Q A R) (n k : ℕ) (s : σ) (r : R), n ≤ k → runN read step n p s = some r → runN read step k p s = some r
  | say r', n, k, s, r, _, h => by cases n <;> cases k <;> simpa [runN] using h
  | ask q g, n, k, s, r, l, h => by
    have h' : runN read step n (g (read q s)) s = some r := by cases n <;> simpa [runN] using h
    have := goes_on_hidden read step (g (read q s)) n k s r l h'
    cases k <;> simpa [runN] using this
  | act a g, 0, k, s, r, _, h => by simp [runN] at h
  | act a g, n + 1, 0, s, r, l, _ => by omega
  | act a g, n + 1, k + 1, s, r, l, h => by simp only [runN] at h ⊢; exact goes_on_hidden read step g n k _ r (Nat.le_of_succ_le_succ l) h

/-! ## 3. The register: things in places -/
inductive Ask | other (i j : ℕ) | same (i j : ℕ)
inductive Act | make (i j d : ℕ) | turn (i j d : ℕ)
open Classical in
noncomputable def read : Ask → (ℕ → G) → Bool | .other i j, s => S.B (S.m (s i)) (S.m (s j)) | .same i j, s => decide (s i = s j)
/-- a making of two others; a silent pair makes nothing. A turn by a silent thing leaves what is there -/
def step : Act → (ℕ → G) → ℕ → G
  | .make i j d, s => Function.update s d (if S.B (S.m (s i)) (S.m (s j)) then s i * s j else 1)
  | .turn i j d, s => Function.update s d (if S.B (S.m (s i)) (S.m (s j)) then s i * s j else s j)
def comparisons : Set Ask := {q | ∃ i j, q = .other i j}
def meanings (s : ℕ → G) : ℕ → V := fun i => S.m (s i)
theorem read_meaning : ∀ q ∈ comparisons, ∀ s t : ℕ → G, meanings S s = meanings S t → read S q s = read S q t := by
  rintro q ⟨i, j, rfl⟩ s t h
  have hi := congrFun h i; have hj := congrFun h j; simp only [meanings] at hi hj; simp only [read, hi, hj]
theorem step_meaning (a : Act) (s t : ℕ → G) (h : meanings S s = meanings S t) : meanings S (step S a s) = meanings S (step S a t) := by
  have e : ∀ i, S.m (s i) = S.m (t i) := fun i => congrFun h i
  cases a with
  | make i j d => funext k; simp only [meanings, step, Function.update_apply, e i, e j]; split
                  · split
                    · exact S.made _ _ _ _ (e i) (e j)
                    · rfl
                  · exact e k
  | turn i j d => funext k; simp only [meanings, step, Function.update_apply, e i, e j]; split
                  · split
                    · exact S.made _ _ _ _ (e i) (e j)
                    · exact e j
                  · exact e k
/-- **Comparisons never tell a sign,** whatever is made or turned on the way, and however long -/
theorem meaning_only (p : Prog Ask Act R) (u : Uses comparisons p) (n : ℕ) (s t : ℕ → G) (h : ∀ i, S.m (s i) = S.m (t i)) : runN (read S) (step S) n p s = runN (read S) (step S) n p t :=
  blind (read S) (step S) (meanings S) comparisons (read_meaning S) (step_meaning S) p u n s t (funext h)

/-! ## 4. One encounter -/
/-- u and v are kept in places 0 and 1, and what they made in place 2. `keeps`: the thing keeps the order of its makers; if not, one form stands for both orders -/
def after (keeps first : Bool) (u v : G) : ℕ → G | 0 => u | 1 => v | 2 => if keeps then (if first then u * v else v * u) else u * v | _ => 1
theorem no_act (s t : ℕ → G) (h : ∀ i, S.m (s i) = S.m (t i)) (e : ∀ i j, s i = s j ↔ t i = t j) : ∀ p : Prog Ask Act R, runN (read S) (step S) 0 p s = runN (read S) (step S) 0 p t
  | say r => by simp [runN]
  | act a k => by simp [runN]
  | ask q k => by
    have : read S q s = read S q t := by
      cases q with
      | other i j => simp only [read, h]
      | same i j => simp only [read]; exact decide_eq_decide.2 (e i j)
    simp only [runN, this]; exact no_act s t h e _
/-- **The closure theorem.** n: how many more acts are done. r: "same or opposite" is read, beside comparisons -/
theorem closure (ne : S.z ≠ 1) (u v : G) (n : ℕ) (r keeps : Bool) :
    (∃ p : Prog Ask Act Bool, (r = false → Uses comparisons p) ∧ runN (read S) (step S) n p (after keeps true u v) ≠ runN (read S) (step S) n p (after keeps false u v)) ↔
      S.B (S.m u) (S.m v) = true ∧ 1 ≤ n ∧ r = true ∧ keeps = true := by
  have mean : ∀ i, S.m (after keeps true u v i) = S.m (after keeps false u v i) := by
    intro i; match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => cases keeps <;> simp [after, same_meaning S u v]
    | i + 3 => rfl
  constructor
  · rintro ⟨p, hp, told⟩
    have k : keeps = true := by
      by_contra c; rw [Bool.not_eq_true] at c; subst c
      exact told (congrArg _ (funext fun i => by match i with | 0 => rfl | 1 => rfl | 2 => rfl | i + 3 => rfl))
    subst k
    refine ⟨?_, ?_, ?_, rfl⟩
    · by_contra c
      have e : u * v = v * u := by rw [S.swap u v, if_neg c]
      exact told (congrArg _ (funext fun i => by match i with | 0 => rfl | 1 => rfl | 2 => simpa [after] using e | i + 3 => rfl))
    · by_contra c
      have n0 : n = 0 := by omega
      subst n0
      refine told (no_act S _ _ mean ?_ p)
      have a1 : u * v = 1 ↔ v * u = 1 := by
        constructor <;> intro h <;> rw [eq_inv_of_mul_eq_one_left h] <;> simp
      have a2 : u = u * v ↔ u = v * u := self_eq_mul_right.trans self_eq_mul_left.symm
      have a3 : v = u * v ↔ v = v * u := self_eq_mul_left.trans self_eq_mul_right.symm
      intro i j
      match i, j with
      | 0, 0 => simp [after]
      | 0, 1 => simp [after]
      | 0, 2 => exact a2
      | 0, j + 3 => simp [after]
      | 1, 0 => simp [after]
      | 1, 1 => simp [after]
      | 1, 2 => exact a3
      | 1, j + 3 => simp [after]
      | 2, 0 => have := a2; constructor <;> intro h <;> simp only [after, if_true, if_false] at h ⊢ <;> [exact (this.1 h.symm).symm; exact (this.2 h.symm).symm]
      | 2, 1 => have := a3; constructor <;> intro h <;> simp only [after, if_true, if_false] at h ⊢ <;> [exact (this.1 h.symm).symm; exact (this.2 h.symm).symm]
      | 2, 2 => simp [after]
      | 2, j + 3 => simpa [after] using a1
      | i + 3, 0 => simp [after]
      | i + 3, 1 => simp [after]
      | i + 3, 2 => have := a1; constructor <;> intro h <;> simp only [after, if_true, if_false] at h ⊢ <;> [exact (this.1 h.symm).symm; exact (this.2 h.symm).symm]
      | i + 3, j + 3 => simp [after]
    · by_contra c; rw [Bool.not_eq_true] at c
      exact told (meaning_only S p (hp c) n _ _ mean)
  · rintro ⟨o, h, rfl, rfl⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have uv : v * u ≠ u * v := by
      intro e; have := S.swap u v; rw [if_pos o, e] at this
      exact ne (by simpa using this.symm)
    refine ⟨.act (.make 0 1 3) (.ask (.same 2 3) .say), by simp, ?_⟩
    have o' : ∀ b, S.B (S.m (after true b u v 0)) (S.m (after true b u v 1)) = true := fun _ => o
    cases k <;> simp [runN, step, read, after, o, uv]

/-! ## 4b. Where a thing comes from -/
/-- a receipt: given, or made of two in this order -/
inductive Tree | given (n : ℕ) | two (a b : Tree)
/-- the same acts, with receipts carried along -/
def stepR (a : Act) (s : (ℕ → G) × (ℕ → Tree)) : (ℕ → G) × (ℕ → Tree) := (step S a s.1, match a with
  | .make i j d => Function.update s.2 d (.two (s.2 i) (s.2 j))
  | .turn i j d => Function.update s.2 d (if S.B (S.m (s.1 i)) (S.m (s.1 j)) then .two (s.2 i) (s.2 j) else s.2 j))
/-- **A twin with the same meaning and sign in place of the real source is not seen,** not even if "same or opposite" is read, by no program, however long. Only a reading of receipts can see it -/
theorem source_hidden (p : Prog Ask Act R) (n : ℕ) (s : ℕ → G) (c d : ℕ → Tree) : runN (fun q x => read S q x.1) (stepR S) n p (s, c) = runN (fun q x => read S q x.1) (stepR S) n p (s, d) :=
  blind _ (stepR S) Prod.fst Set.univ (fun q _ s t h => by show read S q s.1 = read S q t.1; rw [h]) (fun a s t h => by show step S a s.1 = step S a t.1; rw [h]) p (by induction p with
    | say r => trivial
    | ask q k ih => exact ⟨trivial, ih⟩
    | act a k ih => exact ih) n _ _ rfl

/-! ## 4c. There is such a register -/
/-- the eight signed words of one pair, both makers charged -/
def onePair : Signed (QuaternionGroup 2) (Bool × Bool) where
  z := .a 2
  two := by decide
  mid := by decide
  m := fun | .a i => (false, decide (i.val % 2 = 1)) | .xa i => (true, decide (i.val % 2 = 1))
  B := fun p q => xor (p.1 && q.2) (p.2 && q.1)
  swap := by decide
  sign_free := by decide
  made := by decide
theorem onePair_signed : onePair.z ≠ 1 := by decide
/-- so here one encounter and one more act tell which was first -/
theorem onePair_tells : ∃ p : Prog Ask Act Bool, runN (read onePair) (step onePair) 1 p (after true true (.a 1) (.xa 0)) ≠ runN (read onePair) (step onePair) 1 p (after true false (.a 1) (.xa 0)) :=
  let ⟨p, _, h⟩ := (closure onePair onePair_signed (.a 1) (.xa 0) 1 true true).2 ⟨by decide, le_refl _, rfl, rfl⟩; ⟨p, h⟩

/-! ## 5. The reference can be used again -/
def turnBy (c x : G) : G := if S.B (S.m c) (S.m x) then c * x else x
/-- **Turns done to both keep "opposite".** -/
theorem keeps_opposite (cs : List G) (x : G) : cs.foldl (fun y c => turnBy S c y) (S.z * x) = S.z * cs.foldl (fun y c => turnBy S c y) x := by
  induction cs generalizing x with
  | nil => rfl
  | cons c cs ih =>
    have e : turnBy S c (S.z * x) = S.z * turnBy S c x := by
      unfold turnBy; rw [S.sign_free]; split
      · rw [← mul_assoc, S.mid, mul_assoc]
      · rfl
    rw [List.foldl_cons, List.foldl_cons, e, ih]

/-! ## 6. Use again, or leave a sign -/
section Handoff
variable {W : Type*} [AddCommGroup W] (C : W →+ W →+ ZMod 2)
/-- **Either a can act again, or a and v leave a sign.** a was able to act on y; then v turns y to y + v -/
theorem usable_or_sign (a v y : W) (h : C a y = 1) : C a (y + v) = 1 + C a v := by rw [map_add, h]
theorem usable_iff_silent (a v y : W) (h : C a y = 1) : C a (y + v) = 1 ↔ C a v = 0 := by rw [usable_or_sign C a v y h]; exact add_right_eq_self
/-- **The gate that keeps the loop going lets through only what is silent to the last one.** x before, y now, so the last act was x + y -/
theorem the_gate_is_silent (v x y : W) (hx : C v x = 1) (hy : C v y = 1) : C v (x + y) = 0 := by rw [map_add, hx, hy]; decide
/-- **"The reference sees that it has left" is the sign of the reference with the two acts.** -/
theorem reference_is_the_sign (t a v y : W) : C t ((y + v) + (y + a)) = C t a + C t v := by
  simp only [map_add]; generalize C t y = p; generalize C t v = q; generalize C t a = o; revert p q o; decide
theorem other_to_just_one (t a v : W) : C t a + C t v = 1 ↔ C t a ≠ C t v := by generalize C t a = p; generalize C t v = q; revert p q; decide
end Handoff
/-- a thing that is other to just one of two goes past both with a change of sign -/
theorem past_two (t a v : G) (one : S.B (S.m t) (S.m a) ≠ S.B (S.m t) (S.m v)) : t * (a * v) = S.z * ((a * v) * t) := by
  have h1 := S.swap t a; have h2 := S.swap t v
  by_cases p : S.B (S.m t) (S.m a) = true
  · have q : ¬S.B (S.m t) (S.m v) = true := fun q => one (p.trans q.symm)
    rw [if_pos p] at h1; rw [if_neg q] at h2
    rw [← mul_assoc, h1, mul_assoc, mul_assoc, h2, mul_assoc]
  · have q : S.B (S.m t) (S.m v) = true := by
      by_contra q; rw [Bool.not_eq_true] at p q; exact one (p.trans q.symm)
    rw [if_neg p] at h1; rw [if_pos q] at h2
    rw [← mul_assoc, h1, mul_assoc, h2, ← mul_assoc, S.mid, mul_assoc, mul_assoc]

/-! ## 6b. When can the order of real hits leave a sign? -/
section Hits
variable (val : ℕ → G)
def adj (a b : ℕ) : Bool := S.B (S.m (val a)) (S.m (val b))
/-- the newest act stands first. r a: what a reads at the start, 1 for other. Each act is a hit: a is other to what is there when it acts -/
def Hits (r : ℕ → ℕ) : List ℕ → Prop | [] => True | a :: l => Hits r l ∧ (r a + l.countP (adj S val a)) % 2 = 1
theorem pow_parity {n k : ℕ} (h : n % 2 = k % 2) : S.z ^ n = S.z ^ k := by
  have e : ∀ n, S.z ^ n = S.z ^ (n % 2) := fun n => by
    conv_lhs => rw [← Nat.div_add_mod n 2, pow_add, pow_mul, pow_two, S.two, one_pow, one_mul]
  rw [e n, e k, h]
theorem go_past (a : ℕ) : ∀ l : List ℕ, val a * thing val l = S.z ^ l.countP (adj S val a) * (thing val l * val a)
  | [] => by simp [thing]
  | b :: l => by
    have e : thing val (b :: l) = val b * thing val l := by simp [thing]
    rw [e, ← mul_assoc, S.swap (val a) (val b)]
    by_cases t : adj S val a b = true
    · rw [if_pos (by exact t), List.countP_cons_of_pos _ _ t, mul_assoc, mul_assoc, go_past a l, ← mul_assoc (val b), mid_pow, pow_succ, S.mid (S.z ^ _)]; simp only [mul_assoc]
    · rw [if_neg (by exact t), List.countP_cons_of_neg _ _ t, mul_assoc, go_past a l, ← mul_assoc (val b), mid_pow]; simp only [mul_assoc]
variable (black : ℕ → Bool)
/-- the sign that the hits leave, when the black ones are put before the white ones: it asks only which white ones hit, not when -/
theorem by_colour (r : ℕ → ℕ) (apart : ∀ a b, black a = black b → adj S val a b = false) : ∀ l : List ℕ, Hits S val r l →
    thing val l = S.z ^ ((l.filter fun a => !black a).map fun a => 1 + r a).sum * (thing val (l.filter black) * thing val (l.filter fun a => !black a))
  | [], _ => by simp [thing]
  | a :: l, h => by
    have ih := by_colour r apart l h.1
    have e : thing val (a :: l) = val a * thing val l := by simp [thing]
    rw [e, ih, ← mul_assoc, mid_pow]
    cases c : black a
    · have f1 : (a :: l).filter black = l.filter black := by simp [List.filter_cons, c]
      have f2 : ((a :: l).filter fun a => !black a) = a :: l.filter fun a => !black a := by simp [List.filter_cons, c]
      have count : (l.filter black).countP (adj S val a) = l.countP (adj S val a) := by
        rw [List.countP_filter]; refine List.countP_congr fun b _ => ?_
        cases d : black b
        · simp [apart a b (c.trans d.symm)]
        · simp
      have par : S.z ^ (l.filter black).countP (adj S val a) = S.z ^ (1 + r a) := pow_parity S (by rw [count]; have := h.2; omega)
      have e2 : thing val (a :: l.filter fun a => !black a) = val a * thing val (l.filter fun a => !black a) := by simp [thing]
      rw [f1, f2, e2, mul_assoc, ← mul_assoc (val a), go_past S val a, par, List.map_cons, List.sum_cons, Nat.add_comm (1 + r a), pow_add S.z _ (1 + r a)]; simp only [mul_assoc]
    · have f1 : (a :: l).filter black = a :: l.filter black := by simp [List.filter_cons, c]
      have f2 : ((a :: l).filter fun a => !black a) = l.filter fun a => !black a := by simp [List.filter_cons, c]
      have e2 : thing val (a :: l.filter black) = val a * thing val (l.filter black) := by simp [thing]
      rw [f1, f2, e2]; simp only [mul_assoc]
theorem none_turned (l : List ℕ) (h : ∀ a ∈ l, ∀ b ∈ l, adj S val a b = false) : turned S val l = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have p : past S val a l = 0 := by
      unfold past; rw [List.countP_eq_zero]; intro b hb
      have := h a (List.mem_cons_self _ _) b (List.mem_cons_of_mem _ hb); unfold adj at this; simp [this]
    rw [turned, p, ih fun x hx y hy => h x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy)]
/-- **Two colours: the order of real hits never leaves a sign.** Same start, same hits, any two orders in which each act is a hit: the same thing with the same sign -/
theorem two_colours (r : ℕ → ℕ) (apart : ∀ a b, black a = black b → adj S val a b = false) {l k : List ℕ} (h : l.Perm k) (hl : Hits S val r l) (hk : Hits S val r k) : thing val l = thing val k := by
  have q : ∀ (p : ℕ → Bool), (∀ a b, p a = true → p b = true → adj S val a b = false) → thing val (k.filter p) = thing val (l.filter p) := fun p hp => by
    have n : ∀ m : List ℕ, turned S val (m.filter p) = 0 := fun m => none_turned S val _ fun a ha b hb => hp a b (List.mem_filter.1 ha).2 (List.mem_filter.1 hb).2
    rw [order_bit S val (h.filter p), n, n, pow_zero, one_mul]
  rw [by_colour S val black r apart l hl, by_colour S val black r apart k hk, q black fun a b ha hb => apart a b (ha.trans hb.symm),
    q (fun a => !black a) fun a b ha hb => apart a b (by simp only [Bool.not_eq_true'] at ha hb; exact ha.trans hb.symm), ((h.filter _).map _).sum_eq]
theorem not_self (ne : S.z ≠ 1) (a : ℕ) : adj S val a a = false := by
  by_contra c; rw [Bool.not_eq_false] at c; have := S.swap (val a) (val a); rw [if_pos (by exact c)] at this; exact ne (by simpa using this.symm)
theorem both_ways (ne : S.z ≠ 1) (a b : ℕ) (h : adj S val a b = true) : adj S val b a = true := by
  by_contra c; have p := S.swap (val a) (val b); have q := S.swap (val b) (val a); rw [if_pos (by exact h)] at p; rw [if_neg (by exact c)] at q; rw [q] at p; exact ne (by simpa using p.symm)
/-- **One way round or the other.** Three that are other to each other, and a start that 0 and 2 hit and 1 does not: 0 1 2 and 2 1 0 are both hits at each act, and they leave opposite signs -/
theorem round_the_ring (ne : S.z ≠ 1) (h01 : adj S val 0 1 = true) (h12 : adj S val 1 2 = true) (h02 : adj S val 0 2 = true) (r : ℕ → ℕ) (r0 : r 0 = 1) (r1 : r 1 = 0) (r2 : r 2 = 1) :
    Hits S val r [2, 1, 0] ∧ Hits S val r [0, 1, 2] ∧ thing val [2, 1, 0] = S.z * thing val [0, 1, 2] := by
  have h10 := both_ways S val ne _ _ h01; have h21 := both_ways S val ne _ _ h12; have h20 := both_ways S val ne _ _ h02
  have s0 := not_self S val ne 0; have s1 := not_self S val ne 1; have s2 := not_self S val ne 2
  refine ⟨by simp [Hits, List.countP_cons, *], by simp [Hits, List.countP_cons, *], ?_⟩
  have p : ([0, 1, 2] : List ℕ).Perm [2, 1, 0] := by decide
  rw [order_bit S val p]
  have e : (turned S val [2, 1, 0] + turned S val [0, 1, 2]) % 2 = 1 % 2 := by
    unfold adj at h01 h12 h02 h10 h21 h20 s0 s1 s2
    simp [turned, past, List.countP_cons, *]
  rw [pow_parity S e, pow_one]
/-- **Three that are other to each other, twice round.** From a start that 0 and 2 hit and 1 does not, the hits 0 1 2 0 1 2 and the hits 0 1 1 0 2 2 are the same acts. Both bring every comparison back, and they leave opposite signs -/
theorem three_ring (ne : S.z ≠ 1) (h01 : adj S val 0 1 = true) (h12 : adj S val 1 2 = true) (h02 : adj S val 0 2 = true) (r : ℕ → ℕ) (r0 : r 0 = 1) (r1 : r 1 = 0) (r2 : r 2 = 1) :
    Hits S val r [2, 1, 0, 2, 1, 0] ∧ Hits S val r [2, 2, 0, 1, 1, 0] ∧ thing val [2, 1, 0, 2, 1, 0] = S.z * thing val [2, 2, 0, 1, 1, 0] ∧ ∀ a, ([2, 1, 0, 2, 1, 0].countP (adj S val a)) % 2 = 0 := by
  have h10 := both_ways S val ne _ _ h01; have h21 := both_ways S val ne _ _ h12; have h20 := both_ways S val ne _ _ h02
  have s0 := not_self S val ne 0; have s1 := not_self S val ne 1; have s2 := not_self S val ne 2
  refine ⟨by simp [Hits, List.countP_cons, *], by simp [Hits, List.countP_cons, *], ?_, fun a => ?_⟩
  · have p : ([2, 2, 0, 1, 1, 0] : List ℕ).Perm [2, 1, 0, 2, 1, 0] := by decide
    rw [order_bit S val p]
    have e : (turned S val [2, 1, 0, 2, 1, 0] + turned S val [2, 2, 0, 1, 1, 0]) % 2 = 1 % 2 := by
      unfold adj at h01 h12 h02 h10 h21 h20 s0 s1 s2
      simp [turned, past, List.countP_cons, *]
    rw [pow_parity S e, pow_one]
  · simp only [List.countP_cons, List.countP_nil]; cases adj S val a 0 <;> cases adj S val a 1 <;> cases adj S val a 2 <;> rfl
end Hits

/-! ## 7. Sums of parents -/
/-- **One number for both orders just when all cross comparisons are alike.** p, q: the parents on the two sides; M: the cross comparisons -/
theorem one_law_iff {K Al ι κ : Type*} [Field K] [Ring Al] [Algebra K Al] [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ] [DecidableEq ι] [DecidableEq κ] (two : (1 : K) ≠ -1)
    (p : ι → Al) (q : κ → Al) (M : ι → κ → Bool) (rel : ∀ i j, q j * p i = (if M i j then (-1 : K) else 1) • (p i * q j)) (ind : LinearIndependent K fun e : ι × κ => p e.1 * q e.2)
    (a : ι → K) (b : κ → K) (ha : ∀ i, a i ≠ 0) (hb : ∀ j, b j ≠ 0) :
    (∃ c : K, (∑ i, a i • p i) * (∑ j, b j • q j) = c • ((∑ j, b j • q j) * ∑ i, a i • p i)) ↔ ∀ i j i' j', M i j = M i' j' := by
  have l : (∑ i, a i • p i) * (∑ j, b j • q j) = ∑ e : ι × κ, (a e.1 * b e.2) • (p e.1 * q e.2) := by
    rw [sum_mul_sum, ← sum_product']; exact sum_congr rfl fun e _ => by rw [smul_mul_smul_comm]
  have r : (∑ j, b j • q j) * (∑ i, a i • p i) = ∑ e : ι × κ, (a e.1 * b e.2 * (if M e.1 e.2 then (-1 : K) else 1)) • (p e.1 * q e.2) := by
    rw [sum_mul_sum, sum_comm, ← sum_product']; exact sum_congr rfl fun e _ => by rw [smul_mul_smul_comm, rel, smul_smul, mul_comm (b e.2)]
  rw [l, r]
  constructor
  · rintro ⟨c, h⟩
    have h0 : ∑ e : ι × κ, (a e.1 * b e.2 - c * (a e.1 * b e.2 * (if M e.1 e.2 then (-1 : K) else 1))) • (p e.1 * q e.2) = 0 := by
      simp only [sub_smul, sum_sub_distrib, h, smul_sum, smul_smul, sub_self]
    have each := Fintype.linearIndependent_iff.1 ind _ h0
    have val : ∀ i j, c * (if M i j then (-1 : K) else 1) = 1 := fun i j => by
      have e := each (i, j); simp only at e
      have n : a i * b j ≠ 0 := mul_ne_zero (ha i) (hb j)
      have : a i * b j * (1 - c * (if M i j then (-1 : K) else 1)) = 0 := by rw [← e]; ring
      exact (sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left n)).symm
    intro i j i' j'
    have e := (val i j).trans (val i' j').symm
    have c0 : c ≠ 0 := fun z => by have := val i j; rw [z, zero_mul] at this; exact zero_ne_one this
    have e' := mul_left_cancel₀ c0 e
    cases x : M i j <;> cases y : M i' j' <;> rw [x, y] at e' <;> try rfl
    · exact absurd (by simpa using e') two
    · exact absurd (by simpa using e'.symm) two
  · intro h
    obtain ⟨i⟩ := ‹Nonempty ι›; obtain ⟨j⟩ := ‹Nonempty κ›
    refine ⟨if M i j then -1 else 1, ?_⟩
    rw [smul_sum]; refine sum_congr rfl fun e _ => ?_
    rw [h e.1 e.2 i j, smul_smul]; congr 1; split <;> ring

/-! ## 8. All that is made, and one run -/
/-- **If each making is there in both orders, the signs add up to nothing.** sg: any way to call one of two opposites plus -/
theorem completed_is_even (ne : S.z ≠ 1) (sg : G → ℤ) (opp : ∀ g, sg (S.z * g) = -sg g) (D : Finset (G × G)) (other : ∀ e ∈ D, S.B (S.m e.1) (S.m e.2) = true) (both : ∀ e ∈ D, (e.2, e.1) ∈ D) : ∑ e ∈ D, sg (e.1 * e.2) = 0 := by
  have flip : ∀ e ∈ D, sg (e.1 * e.2) = -sg (e.2 * e.1) := fun e h => by rw [S.swap e.1 e.2, if_pos (other e h), opp]
  have h : ∑ e ∈ D, sg (e.1 * e.2) = ∑ e ∈ D, sg (e.2 * e.1) := sum_nbij' (fun e => (e.2, e.1)) (fun e => (e.2, e.1)) both both (fun _ _ => rfl) (fun _ _ => rfl) fun _ _ => rfl
  have g : ∑ e ∈ D, sg (e.1 * e.2) = -∑ e ∈ D, sg (e.2 * e.1) := by rw [← sum_neg_distrib]; exact sum_congr rfl flip
  omega
/-- One run has one sign, and it is not the mean of all that is made -/
theorem experienced_is_not (sg : G → ℤ) (one : ∀ g, sg g = 1 ∨ sg g = -1) (g : G) : sg g ≠ 0 := by rcases one g with h | h <;> rw [h] <;> decide

/-! ## 9. Waiting: what is met along a run is what is completed, at every moment -/
section Waiting
variable {I : Type*} [DecidableEq I] (touch first : I → I → Prop)
/-- n i: how many acts part i has done. i is ready when no part it touches has done fewer, and at a tie it is the one that goes first (chain steps 238, 274, 278) -/
def Ready (n : I → ℕ) (i : I) : Prop := ∀ j, touch i j → n i < n j ∨ (n i = n j ∧ first i j)
/-- all counts that can come about from a level start, one act at a time, in any order -/
inductive Comes : (I → ℕ) → Prop
  | level (k : ℕ) : Comes fun _ => k
  | next {n : I → ℕ} (i : I) : Comes n → Ready touch first n i → Comes (Function.update n i (n i + 1))
/-- a way of length d from i to j -/
inductive Way : ℕ → I → I → Prop
  | here (i : I) : Way 0 i i
  | step {d : ℕ} {i j k : I} : Way d i j → touch j k → Way (d + 1) i k
theorem one_apart (both : ∀ i j, touch i j → touch j i) (self : ∀ i, ¬touch i i) {n : I → ℕ} (h : Comes touch first n) : ∀ i j, touch i j → n i ≤ n j + 1 := by
  induction h with
  | level k => intro _ _ _; exact Nat.le_succ k
  | @next n a _ r ih =>
    intro i j t
    by_cases ia : i = a
    · subst ia
      have ji : j ≠ i := fun e => self i (e ▸ t)
      rw [Function.update_self, Function.update_of_ne ji]; rcases r j t with h | h <;> omega
    · rw [Function.update_of_ne ia]; have := ih i j t
      by_cases ja : j = a
      · subst ja; rw [Function.update_self]; omega
      · rw [Function.update_of_ne ja]; exact this
/-- **In any order that keeps to the waiting, at every moment, two parts d links apart have done numbers of acts that differ by d at most** -/
theorem d_apart (both : ∀ i j, touch i j → touch j i) (self : ∀ i, ¬touch i i) {n : I → ℕ} (h : Comes touch first n) {d : ℕ} {i j : I} (w : Way touch d i j) : n i ≤ n j + d := by
  induction w with
  | here => omega
  | step _ t ih => have := one_apart touch first both self h _ _ t; omega
/-- **So the share of each part along the run is the even one, up to D in the total.** N parts, none more than D links apart, T acts so far: N times what i has done is T, up to N D. No order is chosen, no chance is used -/
theorem even_all_along [Fintype I] (both : ∀ i j, touch i j → touch j i) (self : ∀ i, ¬touch i i) {n : I → ℕ} (h : Comes touch first n) (D : ℕ) (near : ∀ i j, ∃ d ≤ D, Way touch d i j) (i : I) :
    |(Fintype.card I : ℤ) * n i - ∑ j, (n j : ℤ)| ≤ Fintype.card I * D := by
  have e : (Fintype.card I : ℤ) * n i - ∑ j, (n j : ℤ) = ∑ j, ((n i : ℤ) - n j) := by rw [sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul]
  rw [e]; refine (abs_sum_le_sum_abs _ _).trans ?_
  have : ∀ j ∈ (univ : Finset I), |(n i : ℤ) - n j| ≤ D := fun j _ => by
    obtain ⟨d, hd, w⟩ := near i j; obtain ⟨k, hk, v⟩ := near j i
    have a := d_apart touch first both self h w; have b := d_apart touch first both self h v
    rw [abs_le]; constructor <;> omega
  calc ∑ j, |(n i : ℤ) - n j| ≤ ∑ _j : I, (D : ℤ) := sum_le_sum this
    _ = _ := by rw [sum_const, card_univ, nsmul_eq_mul]
end Waiting
end PrimitiveClosure
open PrimitiveClosure
#print axioms order_bit
#print axioms blind
#print axioms goes_on_hidden
#print axioms meaning_only
#print axioms PrimitiveClosure.closure
#print axioms source_hidden
#print axioms onePair_signed
#print axioms onePair_tells
#print axioms keeps_opposite
#print axioms usable_or_sign
#print axioms usable_iff_silent
#print axioms the_gate_is_silent
#print axioms reference_is_the_sign
#print axioms other_to_just_one
#print axioms past_two
#print axioms two_colours
#print axioms round_the_ring
#print axioms three_ring
#print axioms one_law_iff
#print axioms completed_is_even
#print axioms experienced_is_not
#print axioms one_apart
#print axioms d_apart
#print axioms even_all_along
