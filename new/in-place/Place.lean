/-
Place.lean -- acts that write over their target: is its past in it, and when does a minus come? Lean 4.15.0, core only. No `sorry`. No imports.
Residents (I) stay as they are. One target. A hit by a resident that is other to it puts that resident into it, in its own place (F18; Origin's square). A run is the list of who hit, the newest first.
`met l a`: of those who hit, counted by odd and even, how many are other to a. `reads l a`: does the target now say "other" to a? `odd l i`: has i hit an odd number of times?
Words: start, then the residents of the first colour, then those of the second. Residents of one colour are silent to each other. `sgn`: the sign when a hit is brought into that order. q: does a resident put in twice give the minus?
(Header corrected after `AuditPlace`.) q is the same for all residents here. On the chain's charged things it is the minus (step 26c). Where Origin needs signs it mostly takes plus (Reports 62, 75). For squares that differ: `AuditPlace.lap_by_squares`, `what_the_sign_counts`.
Same counts mean the same value; the other way round only if the residents do not add up to one another.
1. `comparing_tells_odd_only`  all that comparing tells of the target's past is who has hit it an odd number of times.
2. `what_the_sign_says`        two colours, any size: the sign of any run of hits is fixed by who hit it an odd number of times and, if q, by the number of hits, by fours.
   `by_fours`                  so two runs with the same odd hitters have the same sign just when their lengths are the same by fours. `plus_squares`: without q the sign says nothing more than the value (Pusey session, step 282).
   `there_and_back`            hit twice by the same one: it may, all comparing is as before, and the sign turns if q.
   `a_closed_run`              a run that undoes itself leaves a minus just when q and its length is 2, 6, 10, ...
   `word_is`, `words_by_fours`  the same said of signed words, any at all in which letters that are other change places with the minus (`Ends`).
3. `one_actor_for_ever`        one resident can hit for ever. `goes_back`: a law that looks at the two only, by meaning, and is the same under a shared turn, lets the one that has just hit hit again. So no such law forbids the minus, if q. (A law on the two only that is not the same under a shared turn can: `AuditPlace.a_law_on_the_two`.)
4. `the_gate_goes_on`, `the_gate_has_no_minus`  Origin's gate: a, v, a, v, ... with a and v silent to each other. It goes on for ever, and its sign never says more than the value: a lap is four hits. (Known for the words: `Audit47.a_lap`, step 282.)
   `a_round_twice`             a lap of m residents silent to each other, each twice: if q, the sign turns just when m is odd. With three the lap shows.
   `a_lap_of_four_is_hidden`   any residents with one square: a run of four hits that brings each COUNT back to even, and is not just hits undone, is a, b, a, b with a and b silent, and its word is as it was. So, if the residents do not add up to one another, a lap that differs from the start takes six at least. If they do, three can be enough (`AuditPlace.three_hits_show`).
5. `a_table_in_place`          any residents, any signs: the sign says no more than the value, just when one table (a sign for each value) agrees with every hit. `one_way_over_a_link`: if q, no table agrees with a hit and with the hit back.
   `all_of_it_in_place`   so if from each value that is reached each hit that can be done is done at some time (both ways over each link), and q, the sign says more than the value. If each resident only has to hit for ever, it need not (`AuditPlace.three_for_ever`).
-/
namespace Place
/-! ## 1. Residents and one target -/
section letters
variable {I : Type} [DecidableEq I] (adj : I → I → Bool) (r col : I → Bool) (q : Bool)
def odd : List I → I → Bool | [], _ => false | a :: l, i => xor (decide (a = i)) (odd l i)
def met : List I → I → Bool | [], _ => false | b :: l, a => xor (adj b a) (met l a)
def reads (l : List I) (a : I) : Bool := xor (r a) (met adj l a)
/-- each act is a hit -/
def Hits : List I → Prop | [] => True | a :: l => Hits l ∧ reads adj r l a = true
/-- the sign: a of the first colour goes past all of the second colour that are in, and if it is in already the two make q -/
def sgn : List I → Bool | [] => false | a :: l => xor (xor (sgn l) (col a && met adj l a)) (odd l a && q)
/-- a sum by odd and even over a list -/
def sum (f : I → Bool) : List I → Bool | [] => false | i :: k => xor (f i) (sum f k)
def size (e : I → Bool) : List I → Nat | [] => 0 | i :: k => (if e i then 1 else 0) + size e k
def flip (a : I) (e : I → Bool) : I → Bool := fun i => xor (decide (a = i)) (e i)
theorem odd_cons (a : I) (l : List I) : odd (a :: l) = flip a (odd l) := rfl
theorem sum_flip_out (a : I) (e g : I → Bool) : ∀ k : List I, a ∉ k → sum (fun i => flip a e i && g i) k = sum (fun i => e i && g i) k
  | [], _ => rfl
  | i :: k, n => by
    have ne : a ≠ i := fun c => n (by rw [c]; exact List.mem_cons_self _ _)
    show xor (xor (decide (a = i)) (e i) && g i) _ = xor (e i && g i) _
    rw [sum_flip_out a e g k fun m => n (List.mem_cons_of_mem _ m), decide_eq_false ne, Bool.false_xor]
theorem sum_flip (a : I) (e g : I → Bool) : ∀ k : List I, k.Nodup → a ∈ k → sum (fun i => flip a e i && g i) k = xor (g a) (sum (fun i => e i && g i) k)
  | i :: k, n, m => by
    have nk := List.nodup_cons.1 n
    show xor (xor (decide (a = i)) (e i) && g i) (sum (fun i => flip a e i && g i) k) = xor (g a) (xor (e i && g i) (sum (fun i => e i && g i) k))
    rcases List.mem_cons.1 m with c | c
    · subst c; rw [sum_flip_out a e g k nk.1, decide_eq_true rfl]; cases e a <;> cases g a <;> cases sum (fun i => e i && g i) k <;> rfl
    · have ne : a ≠ i := fun c' => nk.1 (by rw [← c']; exact c)
      rw [sum_flip a e g k nk.2 c, decide_eq_false ne, Bool.false_xor]; cases (e i && g i) <;> cases g a <;> cases sum (fun i => e i && g i) k <;> rfl
theorem size_flip_out (a : I) (e : I → Bool) : ∀ k : List I, a ∉ k → size (flip a e) k = size e k
  | [], _ => rfl
  | i :: k, n => by
    have ne : a ≠ i := fun c => n (by rw [c]; exact List.mem_cons_self _ _)
    show (if xor (decide (a = i)) (e i) = true then 1 else 0) + _ = _
    rw [size_flip_out a e k fun m => n (List.mem_cons_of_mem _ m), decide_eq_false ne, Bool.false_xor]; rfl
theorem size_flip (a : I) (e : I → Bool) : ∀ k : List I, k.Nodup → a ∈ k → size (flip a e) k + (if e a then 1 else 0) = size e k + (if e a then 0 else 1)
  | i :: k, n, m => by
    have nk := List.nodup_cons.1 n
    show (if xor (decide (a = i)) (e i) = true then 1 else 0) + size (flip a e) k + _ = (if e i = true then 1 else 0) + size e k + _
    rcases List.mem_cons.1 m with c | c
    · subst c; rw [size_flip_out a e k nk.1, decide_eq_true rfl]; cases e a <;> simp <;> omega
    · have ne : a ≠ i := fun c' => nk.1 (by rw [← c']; exact c)
      have ih := size_flip a e k nk.2 c
      rw [decide_eq_false ne, Bool.false_xor]; omega
variable (all : List I)
theorem met_is (nd : all.Nodup) (every : ∀ i, i ∈ all) (a : I) : ∀ l : List I, met adj l a = sum (fun i => odd l i && adj i a) all
  | [] => by
    show false = sum (fun i => false && adj i a) all
    have z : ∀ k : List I, sum (fun i => false && adj i a) k = false := fun k => by induction k with | nil => rfl | cons i k ih => show xor (false && adj i a) _ = false; rw [ih]; rfl
    exact (z all).symm
  | b :: l => by rw [odd_cons, sum_flip b (odd l) (fun i => adj i a) all nd (every b), ← met_is nd every a l]; rfl
/-- **All that comparing tells of the past is who has hit an odd number of times.** -/
theorem comparing_tells_odd_only (nd : all.Nodup) (every : ∀ i, i ∈ all) {l k : List I} (same : odd l = odd k) : reads adj r l = reads adj r k := funext fun a => by
  unfold reads; rw [met_is adj all nd every a l, met_is adj all nd every a k, same]
/-- the part of the sign that who-hit-an-odd-number-of-times fixes -/
def base (e : I → Bool) : Bool := sum (fun i => e i && (col i && !r i)) all
/-- hits, less those that are still in, by fours: 2 or 0 -/
def pairs (l : List I) : Bool := decide ((l.length + 3 * size (odd l) all) % 4 = 2)
theorem pairs_ok (nd : all.Nodup) (every : ∀ i, i ∈ all) : ∀ l : List I, (l.length + 3 * size (odd l) all) % 4 = 0 ∨ (l.length + 3 * size (odd l) all) % 4 = 2
  | [] => .inl (by
      have z : ∀ k : List I, size (fun _ => false) k = 0 := fun k => by induction k with | nil => rfl | cons i k ih => show 0 + _ = 0; rw [ih]
      show (0 + 3 * size (odd []) all) % 4 = 0; rw [show odd ([] : List I) = fun _ => false from rfl, z])
  | a :: l => by
    have h := size_flip a (odd l) all nd (every a); have ih := pairs_ok nd every l
    rw [odd_cons, List.length_cons]; cases c : odd l a <;> rw [c] at h <;> simp at h <;> omega
theorem pairs_cons (nd : all.Nodup) (every : ∀ i, i ∈ all) (a : I) (l : List I) : pairs all (a :: l) = xor (pairs all l) (odd l a) := by
  have h := size_flip a (odd l) all nd (every a); have p := pairs_ok all nd every l
  unfold pairs; rw [odd_cons, List.length_cons]
  cases c : odd l a <;> rw [c] at h <;> simp at h
  · rw [Bool.xor_false]; congr 1; apply propext; omega
  · rcases p with p | p
    · rw [decide_eq_true (by omega), decide_eq_false (by omega)]; rfl
    · rw [decide_eq_false (by omega), decide_eq_true p]; rfl
/-- **What the sign says:** who has hit an odd number of times, and, if q, the number of hits by fours. Nothing else. -/
theorem what_the_sign_says (nd : all.Nodup) (every : ∀ i, i ∈ all) : ∀ l : List I, Hits adj r l → sgn adj col q l = xor (base r col all (odd l)) (q && pairs all l)
  | [], _ => by
    have z : ∀ k : List I, sum (fun i => false && (col i && !r i)) k = false := fun k => by induction k with | nil => rfl | cons i k ih => show xor (false && _) _ = false; rw [ih]; rfl
    have p : pairs all ([] : List I) = false := by
      rcases pairs_ok all nd every ([] : List I) with h | h
      · unfold pairs; rw [h]; rfl
      · have z' : ∀ k : List I, size (fun _ => false) k = 0 := fun k => by induction k with | nil => rfl | cons i k ih => show 0 + _ = 0; rw [ih]
        rw [show odd ([] : List I) = fun _ => false from rfl, z'] at h; cases h
    show false = xor (sum (fun i => false && (col i && !r i)) all) _; rw [z all, p, Bool.and_false]; rfl
  | a :: l, h => by
    show xor (xor (sgn adj col q l) (col a && met adj l a)) (odd l a && q) = _
    have m : met adj l a = !r a := by have := h.2; unfold reads at this; revert this; cases r a <;> cases met adj l a <;> simp
    rw [what_the_sign_says nd every l h.1, m, pairs_cons all nd every a l]
    have b : base r col all (odd (a :: l)) = xor (col a && !r a) (base r col all (odd l)) := by unfold base; rw [odd_cons]; exact sum_flip a (odd l) (fun i => col i && !r i) all nd (every a)
    rw [b]; cases base r col all (odd l) <;> cases (col a && !r a) <;> cases pairs all l <;> cases odd l a <;> cases q <;> rfl
/-- **The sign counts hits by fours.** -/
theorem by_fours (nd : all.Nodup) (every : ∀ i, i ∈ all) {l k : List I} (hl : Hits adj r l) (hk : Hits adj r k) (same : odd l = odd k) : sgn adj col true l = sgn adj col true k ↔ l.length % 4 = k.length % 4 := by
  rw [what_the_sign_says adj r col true all nd every l hl, what_the_sign_says adj r col true all nd every k hk, same, Bool.true_and, Bool.true_and]
  have pl := pairs_ok all nd every l; have pk := pairs_ok all nd every k; rw [same] at pl
  unfold pairs; rw [same]
  constructor
  · intro e
    have e' : decide ((l.length + 3 * size (odd k) all) % 4 = 2) = decide ((k.length + 3 * size (odd k) all) % 4 = 2) := by revert e; cases base r col all (odd k) <;> simp
    have := decide_eq_decide.1 e'; omega
  · intro e; congr 1; apply decide_eq_decide.2; omega
theorem plus_squares (nd : all.Nodup) (every : ∀ i, i ∈ all) {l k : List I} (hl : Hits adj r l) (hk : Hits adj r k) (same : odd l = odd k) : sgn adj col false l = sgn adj col false k := by
  rw [what_the_sign_says adj r col false all nd every l hl, what_the_sign_says adj r col false all nd every k hk, same]; rfl
/-- **There and back:** the same one may hit again; then all comparing is as before, and the sign has turned if q. -/
theorem there_and_back (self : ∀ a, adj a a = false) {l : List I} {a : I} (h : Hits adj r (a :: l)) : Hits adj r (a :: a :: l) ∧ odd (a :: a :: l) = odd l ∧ reads adj r (a :: a :: l) = reads adj r l ∧ sgn adj col q (a :: a :: l) = xor (sgn adj col q l) q := by
  refine ⟨⟨h, ?_⟩, funext fun i => ?_, funext fun i => ?_, ?_⟩
  · show xor (r a) (xor (adj a a) (met adj l a)) = true; rw [self, Bool.false_xor]; exact h.2
  · show xor (decide (a = i)) (xor (decide (a = i)) (odd l i)) = odd l i; cases decide (a = i) <;> cases odd l i <;> rfl
  · show xor (r i) (xor (adj a i) (xor (adj a i) (met adj l i))) = xor (r i) (met adj l i); cases adj a i <;> cases met adj l i <;> cases r i <;> rfl
  · show xor (xor (xor (xor (sgn adj col q l) (col a && met adj l a)) (odd l a && q)) (col a && xor (adj a a) (met adj l a))) (xor (decide (a = a)) (odd l a) && q) = _
    rw [self, decide_eq_true rfl]; cases sgn adj col q l <;> cases col a <;> cases met adj l a <;> cases odd l a <;> cases q <;> rfl
/-- **A run that undoes itself** leaves a minus just when q, and its length is 2 by fours. -/
theorem a_closed_run (nd : all.Nodup) (every : ∀ i, i ∈ all) {l : List I} (h : Hits adj r l) (none : odd l = fun _ => false) : sgn adj col q l = (q && decide (l.length % 4 = 2)) := by
  have a := what_the_sign_says adj r col q all nd every l h
  have b := what_the_sign_says adj r col q all nd every [] trivial
  have z : ∀ k : List I, size (fun _ => false) k = 0 := fun k => by induction k with | nil => rfl | cons i k ih => show 0 + _ = 0; rw [ih]
  have e : odd ([] : List I) = fun _ => false := rfl
  unfold pairs at a b; rw [none, z] at a; rw [e, z] at b
  have b' : base r col all (fun _ => false) = false := by revert b; show false = _ → _; simp
  rw [a, b']; simp
/-! ## 3. One resident for ever -/
omit [DecidableEq I] in
theorem one_actor_for_ever (self : ∀ a, adj a a = false) {a : I} (ra : r a = true) : ∀ n, Hits adj r (List.replicate n a) := fun n => by
  have m : ∀ n, met adj (List.replicate n a) a = false := fun n => by induction n with | zero => rfl | succ n ih => show xor (adj a a) _ = false; rw [self, ih]; rfl
  induction n with
  | zero => trivial
  | succ n ih => exact ⟨ih, by unfold reads; rw [m, ra]; rfl⟩
/-! ## 4. Origin's gate -/
/-- a, v, a, v, ...: n hits. The newest first -/
def gate (a v : I) : Nat → List I | 0 => [] | n + 1 => (if n % 2 = 0 then a else v) :: gate a v n
omit [DecidableEq I] in
theorem gate_length (a v : I) : ∀ n, (gate a v n).length = n | 0 => rfl | n + 1 => by show (gate a v n).length + 1 = n + 1; rw [gate_length a v n]
omit [DecidableEq I] in
theorem the_gate_goes_on (self : ∀ a, adj a a = false) {a v : I} (av : adj a v = false) (va : adj v a = false) (ra : r a = true) (rv : r v = true) : ∀ n, Hits adj r (gate a v n) := fun n => by
  have m : ∀ n, met adj (gate a v n) a = false ∧ met adj (gate a v n) v = false := fun n => by
    induction n with
    | zero => exact ⟨rfl, rfl⟩
    | succ n ih =>
      constructor
      · show xor (adj (if n % 2 = 0 then a else v) a) _ = false; rw [ih.1]; split <;> simp [self, va]
      · show xor (adj (if n % 2 = 0 then a else v) v) _ = false; rw [ih.2]; split <;> simp [self, av]
  induction n with
  | zero => trivial
  | succ n ih =>
    refine ⟨ih, ?_⟩; unfold reads; split
    · rw [(m n).1, ra]; rfl
    · rw [(m n).2, rv]; rfl
/-- which of the two are in, after n hits -/
theorem gate_odd {a v : I} (ne : a ≠ v) : ∀ n, odd (gate a v n) a = decide (n % 4 = 1 ∨ n % 4 = 2) ∧ odd (gate a v n) v = decide (n % 4 = 2 ∨ n % 4 = 3) := fun n => by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    have c : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by omega
    have s : (n + 1) % 4 = (n % 4 + 1) % 4 := by omega
    have p : n % 2 = n % 4 % 2 := by omega
    show xor (decide ((if n % 2 = 0 then a else v) = a)) (odd (gate a v n) a) = _ ∧ xor (decide ((if n % 2 = 0 then a else v) = v)) (odd (gate a v n) v) = _
    rw [ih.1, ih.2, s, p]
    rcases c with c | c | c | c <;> rw [c] <;> simp [ne, Ne.symm ne]
/-- **On Origin's gate the sign never says more than the value,** whatever the squares. -/
theorem the_gate_has_no_minus (nd : all.Nodup) (every : ∀ i, i ∈ all) (self : ∀ a, adj a a = false) {a v : I} (ne : a ≠ v) (av : adj a v = false) (va : adj v a = false) (ra : r a = true) (rv : r v = true) (n m : Nat) (same : odd (gate a v n) = odd (gate a v m)) : sgn adj col q (gate a v n) = sgn adj col q (gate a v m) := by
  have hn := the_gate_goes_on adj r self av va ra rv n; have hm := the_gate_goes_on adj r self av va ra rv m
  cases q with
  | false => exact plus_squares adj r col all nd every hn hm same
  | true =>
    refine (by_fours adj r col all nd every hn hm same).2 ?_
    rw [gate_length, gate_length]
    have x := congrFun same a; have y := congrFun same v
    rw [(gate_odd ne n).1, (gate_odd ne m).1] at x; rw [(gate_odd ne n).2, (gate_odd ne m).2] at y
    have x := decide_eq_decide.1 x; have y := decide_eq_decide.1 y; omega
/-! ## 4b. A lap that shows -/
theorem odd_append (k : List I) (i : I) : ∀ l : List I, odd (l ++ k) i = xor (odd l i) (odd k i)
  | [] => by show odd k i = xor false _; rw [Bool.false_xor]
  | a :: l => by show xor _ (odd (l ++ k) i) = xor (xor _ (odd l i)) _; rw [odd_append k i l, Bool.xor_assoc]
omit [DecidableEq I] in
/-- residents that are silent to each other and other to the start can hit in any order, as often as one likes -/
theorem silent_ones (c : List I) (silent : ∀ i j, i ∈ c → j ∈ c → adj i j = false) (on : ∀ i, i ∈ c → r i = true) : ∀ l : List I, (∀ i, i ∈ l → i ∈ c) → Hits adj r l
  | [], _ => trivial
  | a :: l, h => by
    have inl : ∀ i, i ∈ l → i ∈ c := fun i m => h i (List.mem_cons_of_mem _ m)
    have ca := h a (List.mem_cons_self _ _)
    refine ⟨silent_ones c silent on l inl, ?_⟩
    have m : ∀ k : List I, (∀ i, i ∈ k → i ∈ c) → met adj k a = false := fun k => by
      induction k with
      | nil => exact fun _ => rfl
      | cons b k ih => intro hk; show xor (adj b a) _ = false; rw [silent b a (hk b (List.mem_cons_self _ _)) ca, ih fun i m => hk i (List.mem_cons_of_mem _ m)]; rfl
    unfold reads; rw [m l inl, on a ca]; rfl
/-- **A round of m silent residents, twice:** a lap of 2 m hits. All comparing is as before. If q, the sign has turned just when m is odd. So with two the lap is hidden (Origin's gate), and with three it shows. -/
theorem a_round_twice (nd : all.Nodup) (every : ∀ i, i ∈ all) (c : List I) (silent : ∀ i j, i ∈ c → j ∈ c → adj i j = false) (on : ∀ i, i ∈ c → r i = true) :
    Hits adj r (c ++ c) ∧ reads adj r (c ++ c) = reads adj r [] ∧ sgn adj col q (c ++ c) = (q && decide (c.length % 2 = 1)) := by
  have h := silent_ones adj r c silent on (c ++ c) fun i m => (List.mem_append.1 m).elim id id
  have o : odd (c ++ c) = fun _ => false := funext fun i => by rw [odd_append]; cases odd c i <;> rfl
  refine ⟨h, comparing_tells_odd_only adj r all nd every o, ?_⟩
  rw [a_closed_run adj r col q all nd every h o, List.length_append]; congr 1; apply decide_eq_decide.2; omega
/-! ## 2b. The sign is that of the words -/
/-- signed words, as far as they are needed: a letter can be put to the end of a word. Two letters that are other change places with the minus; a letter put in twice gives q. -/
structure Ends (L : Type) where
  neg : L → L
  put : L → I → L
  two_neg : ∀ p, neg (neg p) = p
  put_neg : ∀ p a, put (neg p) a = neg (put p a)
  swap : ∀ p i a, put (put p i) a = if adj i a then neg (put (put p a) i) else put (put p a) i
  twice : ∀ p a, put (put p a) a = if q then neg p else p
variable {L : Type} {adj q}
def pm (C : Ends adj q L) (s : Bool) (p : L) : L := if s then C.neg p else p
omit [DecidableEq I] in
theorem pm_pm (C : Ends adj q L) (s t : Bool) (p : L) : pm C s (pm C t p) = pm C (xor s t) p := by cases s <;> cases t <;> simp [pm, C.two_neg]
omit [DecidableEq I] in
theorem put_pm (C : Ends adj q L) (s : Bool) (p : L) (a : I) : C.put (pm C s p) a = pm C s (C.put p a) := by cases s <;> simp [pm, C.put_neg]
/-- the word after a run -/
def word (C : Ends adj q L) (x : L) : List I → L | [] => x | a :: l => C.put (word C x l) a
/-- the letters that are in, put in by the order of a list -/
def line (C : Ends adj q L) (e : I → Bool) : L → List I → L | p, [] => p | p, i :: k => line C e (if e i then C.put p i else p) k
omit [DecidableEq I] in
theorem line_pm (C : Ends adj q L) (e : I → Bool) (s : Bool) : ∀ (k : List I) (p : L), line C e (pm C s p) k = pm C s (line C e p k)
  | [], _ => rfl
  | i :: k, p => by
    show line C e (if e i then C.put (pm C s p) i else pm C s p) k = pm C s (line C e (if e i then C.put p i else p) k)
    rw [← line_pm C e s k]; congr 1; cases e i <;> simp [put_pm]
omit [DecidableEq I] in
/-- a letter at the end goes past all that are in -/
theorem go_past (C : Ends adj q L) (e : I → Bool) (a : I) : ∀ (k : List I) (p : L), C.put (line C e p k) a = pm C (sum (fun i => e i && adj i a) k) (line C e (C.put p a) k)
  | [], _ => rfl
  | i :: k, p => by
    show C.put (line C e (if e i then C.put p i else p) k) a = pm C (xor (e i && adj i a) (sum (fun i => e i && adj i a) k)) (line C e (if e i then C.put (C.put p a) i else C.put p a) k)
    rw [go_past C e a k]
    cases h : e i with
    | false => simp
    | true =>
      have sw : C.put (C.put p i) a = pm C (adj i a) (C.put (C.put p a) i) := C.swap p i a
      simp only [if_true, Bool.true_and]; rw [sw, line_pm, pm_pm, Bool.xor_comm]
theorem line_out (C : Ends adj q L) (a : I) (e : I → Bool) : ∀ (k : List I) (p : L), a ∉ k → line C (flip a e) p k = line C e p k
  | [], _, _ => rfl
  | i :: k, p, n => by
    have ne : a ≠ i := fun c => n (by rw [c]; exact List.mem_cons_self _ _)
    show line C (flip a e) (if xor (decide (a = i)) (e i) then _ else _) k = line C e (if e i then _ else _) k
    rw [decide_eq_false ne, Bool.false_xor, line_out C a e k _ fun m => n (List.mem_cons_of_mem _ m)]
omit [DecidableEq I] in
theorem line_append (C : Ends adj q L) (e : I → Bool) : ∀ (k m : List I) (p : L), line C e p (k ++ m) = line C e (line C e p k) m
  | [], _, _ => rfl
  | _ :: k, m, _ => line_append C e k m _
/-- put a to the letters that are in, in order: it goes past those that stand after it, and comes in, or goes out with q -/
theorem put_in (C : Ends adj q L) (x : L) (a : I) (e : I → Bool) (k m : List I) (nk : a ∉ k) (nm : a ∉ m) :
    C.put (line C e x (k ++ a :: m)) a = pm C (xor (sum (fun i => e i && adj i a) m) (e a && q)) (line C (flip a e) x (k ++ a :: m)) := by
  rw [line_append, line_append, line_out C a e k x nk]
  show C.put (line C e (if e a then C.put (line C e x k) a else line C e x k) m) a = pm C _ (line C (flip a e) (if xor (decide (a = a)) (e a) then C.put (line C e x k) a else line C e x k) m)
  rw [go_past, line_out C a e m _ nm, decide_eq_true rfl]
  cases h : e a with
  | false => simp
  | true =>
    have tw : C.put (C.put (line C e x k) a) a = pm C q (line C e x k) := C.twice _ a
    simp only [if_true, Bool.true_xor, Bool.not_true, Bool.false_eq_true, if_false, Bool.true_and]; rw [tw, line_pm, pm_pm]
omit [DecidableEq I] in
theorem sum_none (f : I → Bool) : ∀ k : List I, (∀ i, i ∈ k → f i = false) → sum f k = false
  | [], _ => rfl
  | i :: k, h => by show xor (f i) _ = false; rw [h i (List.mem_cons_self _ _), sum_none f k fun j m => h j (List.mem_cons_of_mem _ m)]; rfl
omit [DecidableEq I] in
theorem sum_append (f : I → Bool) : ∀ k m : List I, sum f (k ++ m) = xor (sum f k) (sum f m)
  | [], m => by show _ = xor false _; rw [Bool.false_xor]; rfl
  | i :: k, m => by show xor (f i) (sum f (k ++ m)) = xor (xor (f i) (sum f k)) _; rw [sum_append f k m, Bool.xor_assoc]
/-- **`sgn` is the sign of the word.** one, two: the residents of the two colours. Those of one colour are silent to each other. -/
theorem word_is (C : Ends adj q L) (x : L) {one two : List I} (nd : (one ++ two).Nodup) (every : ∀ i, i ∈ one ++ two) (c1 : ∀ i, i ∈ one → col i = true) (c2 : ∀ i, i ∈ two → col i = false) (silent : ∀ i j, col i = col j → adj i j = false) :
    ∀ l : List I, word C x l = pm C (sgn adj col q l) (line C (odd l) x (one ++ two))
  | [] => by
    have z : ∀ (k : List I) (p : L), line C (odd ([] : List I)) p k = p := fun k => by induction k with | nil => exact fun _ => rfl | cons i k ih => exact fun p => ih p
    rw [z]; rfl
  | a :: l => by
    show C.put (word C x l) a = pm C (xor (xor (sgn adj col q l) (col a && met adj l a)) (odd l a && q)) (line C (flip a (odd l)) x (one ++ two))
    rw [word_is C x nd every c1 c2 silent l, put_pm, met_is adj (one ++ two) nd every a l]
    obtain ⟨k, m, e⟩ := List.append_of_mem (every a)
    have nd' := nd; rw [e] at nd'
    have nk : a ∉ k := fun h => (List.pairwise_append.1 nd').2.2 a h a (List.mem_cons_self _ _) rfl
    have nm : a ∉ m := (List.nodup_cons.1 (List.pairwise_append.1 nd').2.1).1
    have past : sum (fun i => odd l i && adj i a) m = (col a && sum (fun i => odd l i && adj i a) (one ++ two)) := by
      cases ca : col a with
      | false =>
        -- a is of the second colour: what stands after it is too
        rw [Bool.false_and]; refine sum_none _ m fun i mi => ?_
        have : col i = false := by
          rcases List.append_eq_append_iff.1 e with ⟨s, h1, h2⟩ | ⟨s, h1, h2⟩
          · cases s with
            | nil => exact c2 i (by rw [show two = a :: m from by simpa using h2]; exact List.mem_cons_of_mem _ mi)
            | cons y s => exact c2 i (by rw [h2]; exact List.mem_append_right _ (List.mem_cons_of_mem _ mi))
          · cases s with
            | nil => exact c2 i (by rw [show two = a :: m from by simpa using h2.symm]; exact List.mem_cons_of_mem _ mi)
            | cons y s =>
              injection h2 with h2 h3
              have : a ∈ one := by rw [h1, ← h2]; exact List.mem_append_right _ (List.mem_cons_self _ _)
              rw [c1 a this] at ca; cases ca
        rw [silent i a (this.trans ca.symm), Bool.and_false]
      | true =>
        -- what stands before it is of the first colour, and silent to it
        rw [Bool.true_and, e, sum_append]
        show _ = xor _ (xor (odd l a && adj a a) _)
        rw [silent a a rfl, Bool.and_false, Bool.false_xor, sum_none _ k fun i ki => ?_, Bool.false_xor]
        have : col i = true := by
          rcases List.append_eq_append_iff.1 e with ⟨s, h1, h2⟩ | ⟨s, h1, h2⟩
          · have : a ∈ two := by rw [h2]; exact List.mem_append_right _ (List.mem_cons_self _ _)
            rw [c2 a this] at ca; cases ca
          · exact c1 i (by rw [h1]; exact List.mem_append_left _ ki)
        rw [silent i a (this.trans ca.symm), Bool.and_false]
    rw [← past, e, put_in C x a (odd l) k m nk nm, pm_pm, Bool.xor_assoc]
/-- **Said of the words.** Two runs of hits with the same odd hitters, squares minus: the words are the same if the lengths are the same by fours, and opposite if not. -/
theorem words_by_fours (C : Ends adj true L) (x : L) {one two : List I} (nd : (one ++ two).Nodup) (every : ∀ i, i ∈ one ++ two) (c1 : ∀ i, i ∈ one → col i = true) (c2 : ∀ i, i ∈ two → col i = false) (silent : ∀ i j, col i = col j → adj i j = false)
    {l k : List I} (hl : Hits adj r l) (hk : Hits adj r k) (same : odd l = odd k) : word C x l = if l.length % 4 = k.length % 4 then word C x k else C.neg (word C x k) := by
  have f := by_fours adj r col (one ++ two) nd every hl hk same
  rw [word_is col C x nd every c1 c2 silent l, word_is col C x nd every c1 c2 silent k, same]
  split
  · rename_i h; rw [f.2 h]
  · rename_i h
    have g : sgn adj col true l = !sgn adj col true k := by
      cases a : sgn adj col true l <;> cases b : sgn adj col true k <;> first | rfl | exact absurd (f.1 (a.trans b.symm)) h
    rw [g]; cases sgn adj col true k <;> simp [pm, C.two_neg]
/-- **A lap of four is always hidden.** Any residents, in two colours or not. Four hits that bring every count back to even, and none that only undoes the one before: then it is a, b, a, b with a and b silent, and the word is as it was. -/
theorem a_lap_of_four_is_hidden (C : Ends adj q L) (x : L) (self : ∀ a, adj a a = false) {a b c d : I} (h : Hits adj r [d, c, b, a]) (back : odd [d, c, b, a] = fun _ => false) (ab : a ≠ b) (bc : b ≠ c) :
    c = a ∧ d = b ∧ adj b a = false ∧ word C x [d, c, b, a] = x := by
  have ca : c = a := by
    have h1 := congrFun back a
    have h1 : xor (decide (d = a)) (xor (decide (c = a)) (xor (decide (b = a)) (xor (decide (a = a)) false))) = false := h1
    rw [decide_eq_true (rfl : a = a), decide_eq_false (Ne.symm ab)] at h1
    by_cases e : c = a
    · exact e
    · rw [decide_eq_false e] at h1
      by_cases f : d = a
      · -- then b and c have to be one
        have h2 := congrFun back b
        have h2 : xor (decide (d = b)) (xor (decide (c = b)) (xor (decide (b = b)) (xor (decide (a = b)) false))) = false := h2
        rw [decide_eq_true (rfl : b = b), decide_eq_false ab, f, decide_eq_false ab, decide_eq_false (Ne.symm bc)] at h2; cases h2
      · rw [decide_eq_false f] at h1; cases h1
  subst ca
  have db : d = b := by
    have h2 := congrFun back b
    have h2 : xor (decide (d = b)) (xor (decide (c = b)) (xor (decide (b = b)) (xor (decide (c = b)) false))) = false := h2
    rw [decide_eq_true (rfl : b = b), decide_eq_false ab] at h2
    by_cases e : d = b
    · exact e
    · rw [decide_eq_false e] at h2; cases h2
  subst db
  have ra : xor (r c) false = true := h.1.1.1.2
  have rc : xor (r c) (xor (adj d c) (xor (adj c c) false)) = true := h.1.2
  have s : adj d c = false := by rw [self] at rc; revert ra rc; cases r c <;> cases adj d c <;> simp
  refine ⟨rfl, rfl, s, ?_⟩
  show C.put (C.put (C.put (C.put x c) d) c) d = x
  rw [C.swap (C.put x c) d c, s]; simp only [Bool.false_eq_true, if_false]
  rw [C.twice x c]; cases q
  · simp only [Bool.false_eq_true, if_false]; have := C.twice x d; simpa using this
  · simp only [if_true]; have := C.twice (C.neg x) d; simp only [if_true] at this; rw [this, C.two_neg]
end letters
/-! ## 3b. A law on the two only -/
/-- plus: what the target means after a hit. other: is it a hit? may j a: may a hit the target when it means j? If the law is the same when a turns all there is, the one that has just hit may hit again. -/
theorem goes_back {K : Type} (plus : K → K → K) (other : K → K → Bool) (self : ∀ a, other a a = false) (may : K → K → Bool)
    (shared : ∀ a j k, may (if other j a then plus j a else j) (if other k a then plus k a else k) = may j k) {j a : K} (o : other j a = true) (m : may j a = true) : may (plus j a) a = true := by
  have := shared a j a; rw [o, self a, m] at this; exact this
/-! ## 5. The table, in place -/
section table
variable {K : Type} (plus : K → K → K) (x : K) (b : K → K → Bool)
/-- what the target means after a run -/
def value : List K → K | [] => x | a :: l => plus (value l) a
/-- b j a: the sign that comes in when a is put to a word that means j -/
def sign : List K → Bool | [] => false | a :: l => xor (sign l) (b (value plus x l) a)
/-- R: which runs are there; with a run its beginnings. **The sign says no more than the value, just when one table agrees with every hit.** -/
theorem a_table_in_place (R : List K → Prop) (part : ∀ a l, R (a :: l) → R l) (start : R []) :
    (∀ l k, R l → R k → value plus x l = value plus x k → sign plus x b l = sign plus x b k) ↔ ∃ t : K → Bool, t x = false ∧ ∀ a l, R (a :: l) → t (plus (value plus x l) a) = xor (t (value plus x l)) (b (value plus x l) a) := by
  constructor
  · intro n
    have pick : ∀ k, ∃ c : Bool, ∀ l, R l → value plus x l = k → sign plus x b l = c := fun k => by
      rcases Classical.em (∃ l, R l ∧ value plus x l = k) with ⟨l, rl, vl⟩ | no
      · exact ⟨sign plus x b l, fun l' rl' vl' => n l' l rl' rl (vl'.trans vl.symm)⟩
      · exact ⟨false, fun l rl vl => absurd ⟨l, rl, vl⟩ no⟩
    obtain ⟨t, is⟩ : ∃ t : K → Bool, ∀ l, R l → sign plus x b l = t (value plus x l) := ⟨fun k => Classical.choose (pick k), fun l rl => Classical.choose_spec (pick (value plus x l)) l rl rfl⟩
    refine ⟨t, (is [] start).symm, fun a l ra => ?_⟩
    rw [← is l (part a l ra)]; exact (is (a :: l) ra).symm
  · rintro ⟨t, t0, k⟩ l m rl rm e
    have is : ∀ l, R l → sign plus x b l = t (value plus x l) := fun l => by
      induction l with
      | nil => exact fun _ => t0.symm
      | cons a l ih => intro ra; show xor (sign plus x b l) _ = t (plus _ a); rw [ih (part a l ra), k a l ra]
    rw [is l rl, is m rm, e]
/-- **One way over each link.** back: putting a in twice is nothing to the value, and gives the minus. Then no table agrees with a hit and the hit back. -/
theorem one_way_over_a_link (t : K → Bool) {j a : K} (back : plus (plus j a) a = j) (minus : xor (b j a) (b (plus j a) a) = true) : ¬ (t (plus j a) = xor (t j) (b j a) ∧ t (plus (plus j a) a) = xor (t (plus j a)) (b (plus j a) a)) := fun ⟨h, k⟩ => by
  rw [back, h] at k; revert k minus; cases t j <;> cases b j a <;> cases b (plus j a) a <;> simp
/-- **"All of it" in place.** If from each value that is reached each hit that can be done is done at some time, and anything can be done at all, then the sign says more than the value. hit j a: is a target that means j hit by a? -/
theorem all_of_it_in_place (hit : K → K → Bool) (R : List K → Prop) (part : ∀ a l, R (a :: l) → R l) (start : R [])
    (back : ∀ j a, plus (plus j a) a = j) (still : ∀ j a, hit j a = true → hit (plus j a) a = true) (minus : ∀ j a, xor (b j a) (b (plus j a) a) = true)
    (all : ∀ l a, R l → hit (value plus x l) a = true → ∃ k, R (a :: k) ∧ value plus x k = value plus x l) {a : K} (some : hit x a = true) :
    ¬ ∀ l k, R l → R k → value plus x l = value plus x k → sign plus x b l = sign plus x b k := fun n => by
  obtain ⟨t, _, ok⟩ := (a_table_in_place plus x b R part start).1 n
  obtain ⟨k, rk, vk⟩ := all [] a start some
  have h1 := ok a k rk
  have v1 : value plus x (a :: k) = plus x a := by show plus (value plus x k) a = _; rw [vk]; rfl
  obtain ⟨m, rm, vm⟩ := all (a :: k) a rk (by rw [v1]; exact still x a some)
  have h2 := ok a m rm
  have vk : value plus x k = x := vk
  rw [vk] at h1; rw [vm, v1] at h2
  exact one_way_over_a_link plus b t (back x a) (minus x a) ⟨h1, h2⟩
end table
end Place
#print axioms Place.comparing_tells_odd_only
#print axioms Place.what_the_sign_says
#print axioms Place.by_fours
#print axioms Place.plus_squares
#print axioms Place.there_and_back
#print axioms Place.a_closed_run
#print axioms Place.one_actor_for_ever
#print axioms Place.goes_back
#print axioms Place.the_gate_goes_on
#print axioms Place.the_gate_has_no_minus
#print axioms Place.a_table_in_place
#print axioms Place.one_way_over_a_link
#print axioms Place.a_round_twice
#print axioms Place.a_lap_of_four_is_hidden
#print axioms Place.word_is
#print axioms Place.words_by_fours
#print axioms Place.all_of_it_in_place
