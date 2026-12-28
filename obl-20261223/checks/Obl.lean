/-
Own proofs of the core of .obl, written from the definitions in OBL.md.
Nothing is imported from the collection. Only Lean's own library is used.
Check it with:  lean Obl.lean
-/
namespace Obl
set_option linter.unusedSimpArgs false

/-! ## 1. Queries: input, other, change -/

inductive Query (I : Type) where
  | input  : I → Query I
  | other  : Query I → Query I → Query I
  | change : Query I → Query I → Query I

namespace Query
variable {I : Type}

def eval (v : I → Bool) : Query I → Bool
  | input i => v i
  | other p q => eval v p ^^ eval v q
  | change p q => eval v p && eval v q

def uses : Query I → I → Prop
  | input i, j => i = j
  | other p q, j => uses p j ∨ uses q j
  | change p q, j => uses p j ∨ uses q j

/-- Same inputs, same answer, at any depth. -/
theorem deterministic (q : Query I) (v w : I → Bool)
    (h : ∀ i, q.uses i → v i = w i) : q.eval v = q.eval w := by
  induction q with
  | input i => exact h i rfl
  | other p q hp hq =>
    simp only [eval]; rw [hp fun i a => h i (.inl a), hq fun i a => h i (.inr a)]
  | change p q hp hq =>
    simp only [eval]; rw [hp fun i a => h i (.inl a), hq fun i a => h i (.inr a)]
end Query

/-! ## 2. The test: what a record keeps, and force -/

/-- A record answers a question exactly when equal records give equal answers. -/
theorem recover_iff {X R T : Type} [Nonempty T] (r : X → R) (q : X → T) :
    (∃ d : R → T, ∀ x, d (r x) = q x) ↔ ∀ x y, r x = r y → q x = q y := by
  constructor
  · rintro ⟨d, h⟩ x y e; rw [← h x, ← h y, e]
  · intro h
    classical
    refine ⟨fun a => if k : ∃ x, r x = a then q k.choose else Classical.choice ‹_›, fun x => ?_⟩
    have k : ∃ y, r y = r x := ⟨x, rfl⟩
    simp only [dite_eq_left k]
    exact h _ _ k.choose_spec

inductive Answer where | is | isnt | both | neither
  deriving DecidableEq

def Holds {X R : Type} (r : X → R) (q : X → Bool) (a : R) : Answer → Prop
  | .is => (∃ x, r x = a ∧ q x = true) ∧ ¬ ∃ x, r x = a ∧ q x = false
  | .isnt => (¬ ∃ x, r x = a ∧ q x = true) ∧ ∃ x, r x = a ∧ q x = false
  | .both => (∃ x, r x = a ∧ q x = true) ∧ ∃ x, r x = a ∧ q x = false
  | .neither => (¬ ∃ x, r x = a ∧ q x = true) ∧ ¬ ∃ x, r x = a ∧ q x = false

/-- Force always has one answer, and only one. -/
theorem force_unique {X R : Type} (r : X → R) (q : X → Bool) (a : R) :
    ∃ s, Holds r q a s ∧ ∀ t, Holds r q a t → t = s := by
  by_cases p : ∃ x, r x = a ∧ q x = true <;> by_cases n : ∃ x, r x = a ∧ q x = false
  · exact ⟨.both, ⟨p, n⟩, fun t h => by
      cases t
      · exact absurd n h.2
      · exact absurd p h.1
      · rfl
      · exact absurd p h.1⟩
  · exact ⟨.is, ⟨p, n⟩, fun t h => by
      cases t
      · rfl
      · exact absurd p h.1
      · exact absurd h.2 n
      · exact absurd p h.1⟩
  · exact ⟨.isnt, ⟨p, n⟩, fun t h => by
      cases t
      · exact absurd h.1 p
      · rfl
      · exact absurd h.1 p
      · exact absurd n h.2⟩
  · exact ⟨.neither, ⟨p, n⟩, fun t h => by
      cases t
      · exact absurd h.1 p
      · exact absurd h.2 n
      · exact absurd h.1 p
      · rfl⟩

/-! ## 3. Comparison, fusion and the turn, in any size -/

structure Space where
  V : Type
  add : V → V → V
  zero : V
  B : V → V → Bool
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_zero : ∀ x, add x zero = x
  add_self : ∀ x, add x x = zero
  symm : ∀ x y, B x y = B y x
  silent : ∀ x, B x x = false
  linear : ∀ x y z, B (add x y) z = (B x z ^^ B y z)

namespace Space
variable (S : Space)

theorem linear' (x y z : S.V) : S.B z (S.add x y) = (S.B z x ^^ S.B z y) := by
  rw [S.symm, S.linear, S.symm x, S.symm y]

theorem B_zero (x : S.V) : S.B x S.zero = false := by
  rw [← S.add_self x, S.linear']; simp

theorem cancel (x a : S.V) : S.add (S.add x a) a = x := by
  rw [S.assoc, S.add_self, S.add_zero]

/-- `turn a x`: a acts on x. -/
def turn (a x : S.V) : S.V := if S.B a x then S.add x a else x

theorem B_turn (a x z : S.V) : S.B (S.turn a x) z = (S.B x z ^^ (S.B a x && S.B a z)) := by
  unfold turn; cases h : S.B a x <;> simp [S.linear]

/-- The turn undoes itself. -/
theorem turn_turn (a x : S.V) : S.turn a (S.turn a x) = x := by
  cases h : S.B a x
  · simp [turn, h]
  · have k : S.B a (S.add x a) = true := by rw [S.linear', S.silent, h]; rfl
    simp [turn, h, k, S.cancel]

/-- The turn keeps every comparison. -/
theorem turn_keeps (a x y : S.V) : S.B (S.turn a x) (S.turn a y) = S.B x y := by
  rw [S.B_turn, S.symm x, S.symm a (S.turn a y), S.B_turn, S.B_turn, S.silent, S.symm y a, S.symm y x]
  cases S.B x y <;> cases S.B a x <;> cases S.B a y <;> rfl

/-- If two things are other, the result does not depend on who acts. -/
theorem same_result (a x : S.V) (h : S.B a x = true) : S.turn a x = S.turn x a := by
  simp [turn, h, S.symm x a, S.comm]

/-- F19: a turn passes through a turn. -/
theorem crossing (a b x : S.V) :
    S.turn a (S.turn b x) = S.turn (S.turn a b) (S.turn a x) := by
  have add_turn : ∀ p q, S.turn a (S.add p q) = S.add (S.turn a p) (S.turn a q) := by
    intro p q
    have sh : ∀ u v w : S.V, S.add (S.add u w) v = S.add (S.add u v) w := fun u v w => by
      rw [S.assoc, S.comm w v, ← S.assoc]
    cases i : S.B a p <;> cases j : S.B a q <;> simp only [turn, S.linear', i, j] <;> simp
    · rw [S.assoc]
    · rw [sh]
    · rw [← S.assoc, sh p q a, S.cancel]
  have k := S.turn_keeps a b x
  cases h : S.B b x
  · rw [h] at k
    have e1 : S.turn b x = x := by simp [turn, h]
    have e2 : S.turn (S.turn a b) (S.turn a x) = S.turn a x := by
      generalize S.turn a b = u at k ⊢
      generalize S.turn a x = v at k ⊢
      simp [turn, k]
    rw [e1, e2]
  · rw [h] at k
    have e1 : S.turn b x = S.add x b := by simp [turn, h]
    have e2 : S.turn (S.turn a b) (S.turn a x) = S.add (S.turn a x) (S.turn a b) := by
      generalize S.turn a b = u at k ⊢
      generalize S.turn a x = v at k ⊢
      simp [turn, k]
    rw [e1, e2, add_turn]

/-! ## 4. What a pair of marks can single out -/

/-- **Who acts.** Take two things that are other. Suppose `q` is picked from the pair alone, so
that every turn that keeps the pair also keeps `q`. Then `q` is silent to everything, or `q`
answers every question exactly as the fusion of the two. -/
theorem who_acts (P H q : S.V) (h : S.B P H = true)
    (keep : ∀ u, S.turn u P = P → S.turn u H = H → S.turn u q = q)
    (swap : S.turn (S.add P H) q = q) :
    (∀ t, S.B q t = false) ∨ (∀ t, S.B q t = S.B (S.add P H) t) := by
  have fixed : ∀ u, S.turn u q = q → S.B q u = false := by
    intro u e
    cases k : S.B u q
    · rw [S.symm, k]
    · have e' : S.add q u = q := by simpa [turn, k] using e
      have z : S.B q u = S.B S.zero u := by
        have : S.add (S.add q u) q = S.add q q := by rw [e']
        rw [S.add_self, S.comm q u, S.assoc, S.add_self, S.add_zero] at this
        rw [this, S.B_zero, S.symm, S.B_zero]
      rw [z, S.symm, S.B_zero]
  have sil : ∀ u, S.B u P = false → S.B u H = false → S.B q u = false := fun u a b =>
    fixed u (keep u (by simp [turn, a]) (by simp [turn, b]))
  have c := fixed _ swap
  rw [S.linear'] at c
  have key : ∀ t, S.B q t = (S.B q P && (S.B P t ^^ S.B H t)) := by
    intro t
    have hp : S.B H P = true := by rw [S.symm, h]
    cases a : S.B P t <;> cases b : S.B H t
    · have := sil t (by rw [S.symm, a]) (by rw [S.symm, b]); simp [this]
    · have := sil (S.add t P) (by rw [S.linear, S.symm t, a, S.silent]; rfl)
        (by rw [S.linear, S.symm t, b, h]; rfl)
      rw [S.linear'] at this; revert this; cases S.B q t <;> cases S.B q P <;> simp
    · have := sil (S.add t H) (by rw [S.linear, S.symm t, a, hp]; rfl)
        (by rw [S.linear, S.symm t, b, S.silent]; rfl)
      rw [S.linear'] at this; revert this c
      cases S.B q t <;> cases S.B q P <;> cases S.B q H <;> simp
    · have := sil (S.add (S.add t P) H) (by rw [S.linear, S.linear, S.symm t, a, S.silent, hp]; rfl)
        (by rw [S.linear, S.linear, S.symm t, b, h, S.silent]; rfl)
      rw [S.linear', S.linear'] at this; revert this c
      cases S.B q t <;> cases S.B q P <;> cases S.B q H <;> simp
  cases d : S.B q P
  · exact .inl fun t => by rw [key, d]; rfl
  · exact .inr fun t => by rw [key, d, S.linear]; rfl

/-- So neither of the two can be picked as the actor from the pair alone. -/
theorem no_member_acts (P H : S.V) (h : S.B P H = true) :
    ¬ (∀ t, S.B P t = S.B (S.add P H) t) ∧ ¬ (∀ t, S.B H t = S.B (S.add P H) t) := by
  have hp : S.B H P = true := by rw [S.symm, h]
  constructor
  · intro e; have := e P; rw [S.silent, S.linear, S.silent, hp] at this; cases this
  · intro e; have := e H; rw [S.silent, S.linear, S.silent, h] at this; cases this

/-- **What it does.** The fusion of the pair, acting, exchanges the two. -/
theorem fusion_swaps (P H : S.V) (h : S.B P H = true) :
    S.turn (S.add P H) P = H ∧ S.turn (S.add P H) H = P := by
  have hp : S.B H P = true := by rw [S.symm, h]
  constructor
  · simp [turn, S.linear, S.silent, hp, ← S.assoc, S.add_self]; rw [S.comm, S.add_zero]
  · simp [turn, S.linear, S.silent, h]; rw [S.comm P H, ← S.assoc, S.add_self, S.comm, S.add_zero]

/-- A comparison table is static. Doing nothing keeps every comparison, undoes itself, adds no witness and uses no
name. This is about the table of marks, not about an expression. An expression is what runs. -/
theorem idle_allowed :
    let idle : S.V → S.V → S.V := fun _ x => x
    (∀ a x y, S.B (idle a x) (idle a y) = S.B x y) ∧ (∀ a x, idle a (idle a x) = x) ∧
    (∀ a x z, S.B z a = false → S.B z x = false → S.B z (idle a x) = false) ∧
    (∀ g : S.V → S.V, ∀ a x, idle (g a) (g x) = g (idle a x)) :=
  ⟨fun _ _ _ => rfl, fun _ _ => rfl, fun _ _ _ _ h => h, fun _ _ _ => rfl⟩
end Space

/-! ## 5. The four charges: one change anywhere forces every turn -/

abbrev C := Bool × Bool
def B (u v : C) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def plus (u v : C) : C := (u.1 ^^ v.1, u.2 ^^ v.2)
def T (a x : C) : C := if B a x then plus x a else x
def n1 : C := (true, false)
def n2 : C := (false, true)
def n3 : C := (true, true)

def tab (a b c : C) (x : C) : C := if x = n1 then a else if x = n2 then b else if x = n3 then c else (false, false)
def all : List C := [(false,false), n1, n2, n3]
def live : List C := [n1, n2, n3]
/-- no new witness, and what is other stays other -/
def good (q : C) (f : C → C) : Bool :=
  live.all fun x => (all.all fun a => B a q || B a x || !(B a (f x))) &&
    live.all fun y => !(B x y) || B (f x) (f y)

/-- For each actor only two rules pass: idle and the turn. -/
theorem idle_or_turn : ∀ q ∈ live, ∀ a ∈ all, ∀ b ∈ all, ∀ c ∈ all,
    good q (tab a b c) = true →
      (∀ x ∈ live, tab a b c x = x) ∨ (∀ x ∈ live, tab a b c x = T q x) := by decide

/-- If the rule also ignores names, the choice is the same for every actor. `e q` says that q acts. -/
theorem one_change (e : C → Bool)
    (names : ∀ a ∈ live, ∀ q ∈ live, e (T a q) = e q) :
    (∀ q ∈ live, e q = false) ∨ (∀ q ∈ live, e q = true) := by
  have h12 := names n3 (by decide) n1 (by decide)
  have h13 := names n2 (by decide) n1 (by decide)
  have a1 : T n3 n1 = n2 := by decide
  have a2 : T n2 n1 = n3 := by decide
  rw [a1] at h12; rw [a2] at h13
  cases h : e n1
  · left; intro q hq; simp only [live, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl <;> simp_all
  · right; intro q hq; simp only [live, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl <;> simp_all

/-! ## 6. The sign, and superposition with whole numbers -/

/-- A question about one bit, as its two replies. -/
def swap (r : Bool × Bool) := (r.2, r.1)
def compare (r : Bool × Bool) := (r.1, !r.2)     -- each reply against its own input
def flip (r : Bool × Bool) := (!r.1, !r.2)
theorem sign_from_truth_tables : ∀ r, swap (compare r) = flip (compare (swap r)) := by
  rintro ⟨_ | _, _ | _⟩ <;> rfl

structure M where (a b c d : Int)
  deriving DecidableEq
@[ext] theorem M.ext' {p q : M} (h1 : p.a = q.a) (h2 : p.b = q.b) (h3 : p.c = q.c) (h4 : p.d = q.d) : p = q := by
  cases p; cases q; simp_all
def mul (p q : M) : M := ⟨p.a*q.a+p.b*q.c, p.a*q.b+p.b*q.d, p.c*q.a+p.d*q.c, p.c*q.b+p.d*q.d⟩
def sum (s : Int) (p : M) (t : Int) (q : M) : M := ⟨s*p.a+t*q.a, s*p.b+t*q.b, s*p.c+t*q.c, s*p.d+t*q.d⟩
def one : M := ⟨1,0,0,1⟩
def X : M := ⟨0,1,1,0⟩
def Z : M := ⟨1,0,0,-1⟩
def E : M := mul X Z

theorem orders_differ_by_sign : mul X Z = sum (-1) (mul Z X) 0 one := by decide
theorem square_is_minus : mul E E = sum (-1) one 0 one := by decide

/-- A sum of the two questions, asked twice, is a plain number: x² + z². -/
theorem superposed_question (x z : Int) :
    mul (sum x X z Z) (sum x X z Z) = sum (x*x+z*z) one 0 one := by
  ext <;> simp [mul, sum, X, Z, one] <;> grind

/-- Two sums are other exactly when their weights are at right angles. -/
theorem right_angles (x z u w : Int) :
    (mul (sum x X z Z) (sum u X w Z) = sum (-1) (mul (sum u X w Z) (sum x X z Z)) 0 one) ↔
      x*u + z*w = 0 := by
  constructor
  · intro h; have := congrArg M.a h; simp [mul, sum, X, Z, one] at this; grind
  · intro h; ext <;> simp [mul, sum, X, Z, one] <;> grind

/-- Weigh "nothing" by p and "E" by q, and pass the question Z through. -/
def pass (p q : Int) (v : M) : M := mul (mul (sum p one q E) v) (sum p one (-q) E)

theorem pass_Z (p q : Int) : pass p q Z = sum (p*p - q*q) Z (2*p*q) X := by
  ext <;> simp [pass, mul, sum, X, Z, one, E] <;> grind

/-- **The weights are forced.** The outcome is one of the named questions, and not a mix, only when
one weight is zero or the two weights are equal in size. -/
theorem balanced (p q : Int) :
    (p*p - q*q = 0 ∨ 2*p*q = 0) ↔ (p = 0 ∨ q = 0 ∨ p = q ∨ p = -q) := by
  constructor
  · rintro (h | h)
    · have : (p - q) * (p + q) = 0 := by grind
      rcases Int.mul_eq_zero.mp this with k | k
      · right; right; left; omega
      · right; right; right; omega
    · rcases Int.mul_eq_zero.mp h with k | k
      · rcases Int.mul_eq_zero.mp k with k | k
        · omega
        · exact .inl k
      · exact .inr (.inl k)
  · rintro (h | h | h | h) <;> subst h
    · right; simp
    · right; simp
    · left; omega
    · left; grind

/-- Balanced, once: Z becomes X. That is the turn. Balanced, twice: Z returns with its sign turned. -/
theorem balanced_is_turn : pass 1 1 Z = sum 2 X 0 one ∧ pass 1 1 (pass 1 1 Z) = sum (-4) Z 0 one := by decide

/-! ## 7. Markovian -/

/-- An expression, seen from outside: a private state, what it puts on the port, and how a reply
changes it. -/
structure Expr (Out In : Type) where
  S : Type
  put : S → Out
  take : S → In → S

namespace Expr
variable {Out In : Type}

def after (e : Expr Out In) : e.S → List In → e.S
  | s, [] => s
  | s, r :: rs => after e (e.take s r) rs

/-- What it would put on the port after any replies to come. -/
def future (e : Expr Out In) (s : e.S) (rs : List In) : Out := e.put (e.after s rs)

theorem after_append (e : Expr Out In) (s : e.S) (xs ys : List In) :
    e.after s (xs ++ ys) = e.after (e.after s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons r rs ih => exact ih (e.take s r)

/-- **Markovian.** Two pasts that leave the same state have the same whole future. -/
theorem present_is_enough (e : Expr Out In) (s : e.S) (h h' : List In)
    (same : e.after s h = e.after s h') : ∀ t, e.future s (h ++ t) = e.future s (h' ++ t) := by
  intro t; simp only [future, after_append, same]

/-- States with the same futures stay so after any reply. So "same futures" is itself a state. -/
theorem same_futures_step (e : Expr Out In) (a b : e.S) (h : ∀ t, e.future a t = e.future b t)
    (r : In) : ∀ t, e.future (e.take a r) t = e.future (e.take b r) t :=
  fun t => h (r :: t)

/-- It is the least state: any record that is enough for the future keeps those classes apart. -/
theorem least_state {M : Type} (e : Expr Out In) (keep : e.S → M) (read : M → List In → Out)
    (enough : ∀ s t, read (keep s) t = e.future s t) (a b : e.S) (h : keep a = keep b) :
    ∀ t, e.future a t = e.future b t := by
  intro t; rw [← enough, ← enough, h]

/-- One meeting: each takes what the other put on the port, and each changes itself. -/
def meet (e : Expr Out In) (f : Expr In Out) (p : e.S × f.S) : e.S × f.S :=
  (e.take p.1 (f.put p.2), f.take p.2 (e.put p.1))

def meets (e : Expr Out In) (f : Expr In Out) : Nat → e.S × f.S → e.S × f.S
  | 0, p => p
  | n + 1, p => meets e f n (meet e f p)

/-- **Sovereign.** Replace one side by any other expression with the same futures at the port, however
different inside. The other side goes through exactly the same states, for any number of meetings. -/
theorem inside_stays_inside (e e' : Expr Out In) (f : Expr In Out) :
    ∀ n (a : e.S) (a' : e'.S) (b : f.S), (∀ t, e.future a t = e'.future a' t) →
      (meets e f n (a, b)).2 = (meets e' f n (a', b)).2 := by
  intro n
  induction n with
  | zero => intros; rfl
  | succ n ih =>
    intro a a' b h
    have p : e.put a = e'.put a' := h []
    simp only [meets, meet, p]
    exact ih _ _ _ fun t => h (f.put b :: t)
end Expr

/-- Balanced, seen only as odds: every entry of (1+E) has size 1, so both starts look alike. -/
theorem odds_look_alike : let u := sum 1 one 1 E; u.a*u.a = u.b*u.b ∧ u.c*u.c = u.d*u.d := by decide

/-- Twice gives E, up to scale, and E tells the two starts apart. -/
theorem difference_returns : mul (sum 1 one 1 E) (sum 1 one 1 E) = sum 2 E 0 one ∧ E.a*E.a ≠ E.b*E.b := by decide

/-- **The odds are not the state.** No rule that works on the odds alone can bring the difference
back: from alike columns it always gives alike columns. The sign belongs to the present state. -/
theorem odds_are_not_the_state (k : M) (o : M) (h1 : o.a = o.b) (h2 : o.c = o.d) :
    (mul k o).a = (mul k o).b ∧ (mul k o).c = (mul k o).d := by
  simp [mul, h1, h2]

/-! ## 8. The start: one pair that is other -/

/-- Comparing two yes-or-no answers: mutual, silent on itself, and not always silent.
Only one rule does this, and it is `other`. -/
theorem other_is_forced (f : Bool → Bool → Bool) (both_ways : ∀ a b, f a b = f b a)
    (silent : ∀ a, f a a = false) (some_other : ∃ a b, f a b = true) :
    ∀ a b, f a b = (a ^^ b) := by
  have k : f true false = true := by
    obtain ⟨a, b, h⟩ := some_other
    cases a <;> cases b
    · rw [silent] at h; cases h
    · rw [both_ways]; exact h
    · exact h
    · rw [silent] at h; cases h
  intro a b
  cases a <;> cases b <;> simp [silent, k, both_ways false true]

/-- One pair that is other fixes the comparison of all four charges. -/
theorem comparison_is_forced (f : C → C → Bool) (both_ways : ∀ u v, f u v = f v u)
    (silent : ∀ u, f u u = false) (adds : ∀ u v w, f (plus u v) w = (f u w ^^ f v w))
    (pair : f n1 n2 = true) : ∀ u v, f u v = B u v := by
  have z : ∀ w, f (false, false) w = false := by
    intro w
    have := adds n1 n1 w
    rw [show plus n1 n1 = (false, false) from rfl] at this
    rw [this]; cases f n1 w <;> rfl
  have z' : ∀ w, f w (false, false) = false := fun w => by rw [both_ways, z]
  have h21 : f n2 n1 = true := by rw [both_ways, pair]
  have h31 : f n3 n1 = true := by
    rw [show n3 = plus n1 n2 from rfl, adds, silent, h21]; rfl
  have h32 : f n3 n2 = true := by
    rw [show n3 = plus n1 n2 from rfl, adds, silent, pair]; rfl
  have h13 : f n1 n3 = true := by rw [both_ways, h31]
  have h23 : f n2 n3 = true := by rw [both_ways, h32]
  simp only [n1, n2, n3] at *
  rintro ⟨_ | _, _ | _⟩ ⟨_ | _, _ | _⟩ <;> simp [B, z, z', silent, pair, h21, h31, h32, h13, h23]

/-- What order leaves behind. Move the mark of `u` past the swap of `v`: the price is one `change`. -/
def left (u v : C) : Bool := u.2 && v.1
/-- The two orders differ exactly when the two are other. -/
theorem order_is_otherness : ∀ u v, (left u v ^^ left v u) = B u v := by
  rintro ⟨_ | _, _ | _⟩ ⟨_ | _, _ | _⟩ <;> rfl

/-- A signed step: a charge and one sign bit. Joining two adds the charges and pays one `change`. -/
def join (u v : C × Bool) : C × Bool := (plus u.1 v.1, u.2 ^^ v.2 ^^ left u.1 v.1)
/-- In either order the charge is the same. The sign differs exactly when the two are other. -/
theorem orders_differ_by_one_sign (u v : C × Bool) :
    (join u v).1 = (join v u).1 ∧ ((join u v).2 ^^ (join v u).2) = B u.1 v.1 := by
  obtain ⟨⟨a, b⟩, s⟩ := u; obtain ⟨⟨c, d⟩, t⟩ := v
  constructor
  · simp [join, plus, Bool.xor_comm]
  · cases a <;> cases b <;> cases c <;> cases d <;> cases s <;> cases t <;> rfl

/-! ## 9. Force and the sign are one measure -/

/-- At one record value let m cases say yes and n say no. The return through the record fails by
(m+n)² - (m-n)², which is 4mn. -/
theorem failure (m n : Int) : (m + n) * (m + n) - (m - n) * (m - n) = 4 * (m * n) := by grind
/-- No failure exactly when the answer is forced. -/
theorem forced_iff (m n : Int) : (m + n) * (m + n) - (m - n) * (m - n) = 0 ↔ m = 0 ∨ n = 0 := by
  rw [failure]; constructor
  · intro h; exact Int.mul_eq_zero.mp (by omega)
  · rintro (h | h) <;> subst h <;> simp
/-- Full failure exactly when yes and no are balanced. -/
theorem balanced_iff (m n : Int) :
    (m + n) * (m + n) - (m - n) * (m - n) = (m + n) * (m + n) ↔ m = n := by
  constructor
  · intro h
    have k : (m - n) * (m - n) = 0 := by omega
    rcases Int.mul_eq_zero.mp k with h | h <;> omega
  · intro h; subst h; simp

/-! ## 10. The next step of an expression -/

/-- What an expression holds: the cases still open to it. A reply `b` to the question `q` closes
the cases that answer otherwise. -/
def ask {X : Type} (U : X → Prop) (q : X → Bool) (b : Bool) : X → Prop := fun x => U x ∧ q x = b

/-- **A question is a step exactly when it is free.** If the present state already forces the answer,
the reply changes nothing. If it does not, the reply always changes the state. -/
theorem step_iff_free {X : Type} (U : X → Prop) (q : X → Bool) (x0 : X) :
    (∃ x, U x ∧ ¬ ask U q (q x0) x) ↔ ∃ x, U x ∧ q x ≠ q x0 := by
  constructor
  · rintro ⟨x, u, h⟩; exact ⟨x, u, fun e => h ⟨u, e⟩⟩
  · rintro ⟨x, u, h⟩; exact ⟨x, u, fun a => h a.2⟩

/-- **Order of questions does not matter.** Both orders leave the same state. -/
theorem questions_commute {X : Type} (U : X → Prop) (p q : X → Bool) (a b : Bool) :
    ask (ask U p a) q b = ask (ask U q b) p a := by
  funext x; simp only [ask]; exact propext ⟨fun ⟨⟨u, h⟩, k⟩ => ⟨⟨u, k⟩, h⟩, fun ⟨⟨u, h⟩, k⟩ => ⟨⟨u, k⟩, h⟩⟩

/-- Asking again changes nothing. -/
theorem question_once {X : Type} (U : X → Prop) (q : X → Bool) (b : Bool) :
    ask (ask U q b) q b = ask U q b := by
  funext x; simp only [ask]; exact propext ⟨fun h => h.1, fun h => ⟨h, h.2⟩⟩

namespace Space
variable (S : Space)

/-- Two turns that are silent to each other can come in either order. -/
theorem silent_turns_commute (a b x : S.V) (h : S.B a b = false) :
    S.turn a (S.turn b x) = S.turn b (S.turn a x) := by
  rw [S.crossing a b x]
  have : S.turn a b = b := by simp [turn, h]
  rw [this]

/-- Two turns that are other cannot: the two orders send `a` to different places. -/
theorem other_turns_differ (a b : S.V) (h : S.B a b = true) :
    S.turn a (S.turn b a) ≠ S.turn b (S.turn a a) := by
  have hb : S.B b a = true := by rw [S.symm, h]
  have e1 : S.turn a (S.turn b a) = b := by
    have k : S.B a (S.add a b) = true := by rw [S.linear', S.silent, h]; rfl
    simp only [turn, hb, ite_true, k]
    rw [S.comm a b, S.cancel]
  have e2 : S.turn b (S.turn a a) = S.add a b := by simp [turn, S.silent, hb]
  rw [e1, e2]
  intro e
  have := congrArg (S.B b) e
  rw [S.linear', S.silent, hb] at this; cases this

/-- **Order matters exactly when the two steps are other.** -/
theorem order_matters_iff (a b : S.V) :
    (∀ x, S.turn a (S.turn b x) = S.turn b (S.turn a x)) ↔ S.B a b = false := by
  constructor
  · intro h; cases k : S.B a b
    · rfl
    · exact absurd (h a) (S.other_turns_differ a b k)
  · intro h x; exact S.silent_turns_commute a b x h
end Space

/-! ## 11. The cone -/

/-- A state in amounts: `t` is the whole, `x` and `z` are how far it leans on the questions X and Z. -/
structure St where (t x z : Int)
/-- What is left open. -/
def St.gap (s : St) : Int := s.t*s.t - s.x*s.x - s.z*s.z
/-- The weight the state gives to the direction (u,v). -/
def St.weight (s : St) (u v : Int) : Int := (s.t+s.z)*(u*u) + 2*s.x*(u*v) + (s.t-s.z)*(v*v)

/-- m cases yes and n cases no. The gap is the failure of the return. -/
def cases (m n : Int) : St := ⟨m+n, 0, m-n⟩
theorem gap_is_failure (m n : Int) : (cases m n).gap = 4*(m*n) := by simp [cases, St.gap]; grind

theorem sq_nonneg (a : Int) : 0 ≤ a*a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

theorem sq_lt (a b : Int) (h : 0 ≤ a) (k : a < b) : a*a < b*b := by
  have := Int.mul_pos (show 0 < b - a by omega) (show 0 < b + a by omega)
  have e : (b-a)*(b+a) = b*b - a*a := by grind
  omega

/-- **The cone is forced.** No direction gets a negative weight exactly when the state is in the cone. -/
theorem cone (s : St) : (∀ u v, 0 ≤ s.weight u v) ↔ 0 ≤ s.t ∧ 0 ≤ s.gap := by
  constructor
  · intro h
    have a : 0 ≤ s.t + s.z := by have := h 1 0; simpa [St.weight] using this
    have b : 0 ≤ s.t - s.z := by have := h 0 1; simpa [St.weight] using this
    refine ⟨by omega, ?_⟩
    have c := h (-s.x) (s.t+s.z)
    have e : s.weight (-s.x) (s.t+s.z) = (s.t+s.z) * s.gap := by simp [St.weight, St.gap]; grind
    rw [e] at c
    rcases Int.lt_or_eq_of_le a with p | p
    · exact Int.nonneg_of_mul_nonneg_right c p
    · have d1 := h 1 (-s.x); have d2 := h 1 (s.x)
      have k : s.t = -s.z := by omega
      have w := h s.t (-s.x)
      by_cases x0 : s.x = 0
      · simp only [St.gap, x0, k, Int.neg_mul_neg]; omega
      · exfalso
        have f := h (-(s.x*(s.t-s.z+1))) (1*(s.x*s.x))
        have g : s.weight (-(s.x*(s.t-s.z+1))) (1*(s.x*s.x)) =
            -((s.x*s.x)*(s.x*s.x))*(s.t-s.z+2) := by
          simp only [St.weight, ← p]; grind
        rw [g] at f
        have x2 : 0 < s.x*s.x := by
          rcases Int.lt_or_gt_of_ne x0 with q | q
          · exact Int.mul_pos_of_neg_of_neg q q
          · exact Int.mul_pos q q
        have x4 := Int.mul_pos x2 x2
        have := Int.mul_pos x4 (show 0 < s.t-s.z+2 by omega)
        rw [Int.neg_mul] at f; omega
  · rintro ⟨ht, hg⟩ u v
    have a : 0 ≤ s.t + s.z := by
      apply Classical.byContradiction; intro n
      have p : s.t < -s.z := by omega
      have : s.t*s.t < s.z*s.z := by
        have := sq_lt s.t (-s.z) ht p; rwa [Int.neg_mul_neg] at this
      have := sq_nonneg s.x; simp only [St.gap] at hg; omega
    have b : 0 ≤ s.t - s.z := by
      apply Classical.byContradiction; intro n
      have p : s.t < s.z := by omega
      have := sq_lt s.t s.z ht p
      have := sq_nonneg s.x; simp only [St.gap] at hg; omega
    rcases Int.lt_or_eq_of_le a with p | p
    · have e : (s.t+s.z) * s.weight u v = ((s.t+s.z)*u+s.x*v)*((s.t+s.z)*u+s.x*v) + s.gap*(v*v) := by
        simp [St.weight, St.gap]; grind
      have : 0 ≤ (s.t+s.z) * s.weight u v := by
        rw [e]; exact Int.add_nonneg (sq_nonneg _) (Int.mul_nonneg hg (sq_nonneg v))
      exact Int.nonneg_of_mul_nonneg_right this p
    · have x0 : s.x = 0 := by
        have k : s.t = -s.z := by omega
        have : s.x*s.x = 0 := by
          have := sq_nonneg s.x; simp only [St.gap, k] at hg
          have : (-s.z) * (-s.z) = s.z*s.z := by grind
          omega
        rcases Int.mul_eq_zero.mp this with h | h <;> exact h
      simp only [St.weight, ← p, x0]
      have := Int.mul_nonneg b (sq_nonneg v); simpa using this

/-- A single direction, as a state. It lies on the cone itself. -/
def ray (u v : Int) : St := ⟨u*u+v*v, 2*(u*v), u*u-v*v⟩
theorem ray_on_cone (u v : Int) : (ray u v).gap = 0 := by simp [ray, St.gap]; grind
/-- **The reading rule.** The weight that one direction gives to another is the square of their overlap. -/
theorem overlap_squared (a b u v : Int) : (ray a b).weight u v = 2*((a*u+b*v)*(a*u+b*v)) := by
  simp [ray, St.weight]; grind

/-! ## 12. Right angles -/

/-- **Two questions that are other cannot both be forced.** If the state fully leans on Z, it is
exactly balanced on X. -/
theorem forced_then_balanced (s : St) (h : 0 ≤ s.gap) (f : s.z = s.t ∨ s.z = -s.t) : s.x = 0 := by
  have : s.z*s.z = s.t*s.t := by rcases f with f | f <;> rw [f] <;> grind
  have := sq_nonneg s.x
  have : s.x*s.x = 0 := by simp only [St.gap] at h; omega
  rcases Int.mul_eq_zero.mp this with h | h <;> exact h

/-- Turning: the step `p + qE` turns the leaning and keeps the cone. -/
def turned (p q : Int) (s : St) : St :=
  ⟨(p*p+q*q)*s.t, (p*p-q*q)*s.x + 2*(p*q)*s.z, (p*p-q*q)*s.z - 2*(p*q)*s.x⟩
theorem turning_keeps (p q : Int) (s : St) :
    (turned p q s).gap = (p*p+q*q)*(p*p+q*q)*s.gap := by simp [turned, St.gap]; grind
/-- The balanced step is a quarter turn of the disk. Four of them come home. -/
theorem quarter (s : St) : turned 1 1 s = ⟨2*s.t, 2*s.z, -(2*s.x)⟩ := by simp [turned]

/-! ## 13. Two ways to join, and entropy -/

/-- Take two independent states and compare them with `other`. Yes when they differ. -/
def differ (m n m' n' : Int) : Int × Int := (m*m' + n*n', m*n' + n*m')
/-- The leanings multiply. So comparing again and again wears any leaning away at a fixed rate. -/
theorem leaning_multiplies (m n m' n' : Int) :
    (differ m n m' n').1 - (differ m n m' n').2 = (m-n)*(m'-n') ∧
    (differ m n m' n').1 + (differ m n m' n').2 = (m+n)*(m'+n') := by
  simp [differ]; constructor <;> grind
/-- **Entropy is otherness of a state with its own copy.** Twice the number of pairs that differ is
the gap. -/
theorem gap_is_self_otherness (m n : Int) : 2*(differ m n m n).2 = (cases m n).gap := by
  simp [differ, cases, St.gap]; grind

/-- Join two independent replies to the same question. Cases must fit both, so counts multiply. -/
def agree (s s' : St) : St := ⟨s.t*s'.t + s.z*s'.z, 0, s.t*s'.z + s.z*s'.t⟩
theorem evidence (m n m' n' : Int) :
    agree (cases m n) (cases m' n') = ⟨2*(m*m' + n*n'), 0, 2*(m*m' - n*n')⟩ := by
  simp [agree, cases]; grind
/-- **Evidence keeps the cone too.** -/
theorem evidence_keeps (s : St) (a b : Int) :
    (St.mk (s.t*a + s.z*b) 0 (s.t*b + s.z*a)).gap = (a*a - b*b) * (s.t*s.t - s.z*s.z) := by
  simp [St.gap]; grind
/-- With leaning on X as well: the push along Z by weights a² and b² keeps the whole form. -/
def pushed (a b : Int) (s : St) : St :=
  ⟨(a*a+b*b)*s.t + (a*a-b*b)*s.z, 2*(a*b)*s.x, (a*a-b*b)*s.t + (a*a+b*b)*s.z⟩
theorem push_keeps (a b : Int) (s : St) : (pushed a b s).gap = 4*((a*b)*(a*b))*s.gap := by
  simp [pushed, St.gap]; grind

/-- **Only forgetting opens the gap.** Dropping the lean on X adds exactly x². -/
theorem forgetting (s : St) : (St.mk s.t 0 s.z).gap = s.gap + s.x*s.x := by simp [St.gap]; grind

/-! ## 14. The cone and the cylinder of a record -/

/-- A record with two values: m, n cases at the first and m', n' at the second. `N` and `N'` are the
sizes, `s` and `s'` the leanings. The hidden part of the answer is 4mn and 4m'n' put together. -/
theorem hidden_part (m n m' n' : Int) :
    (m+n)*(m'+n')*((m+n)+(m'+n')) - ((m-n)*(m-n)*(m'+n') + (m'-n')*(m'-n')*(m+n))
      = 4*(m*n)*(m'+n') + 4*(m'*n')*(m+n) := by grind
/-- The part that the record tells is a square. It is zero exactly when both values lean alike. -/
theorem told_part (N s N' s' : Int) :
    (N+N')*(s*s*N' + s'*s'*N) - (s+s')*(s+s')*(N*N') = (s*N'-s'*N)*(s*N'-s'*N) := by grind

/-! ## 15. Two pairs at once -/

/-- Signed whole-number amounts on two bits, one bit for each side of a meeting. -/
abbrev Two := Bool → Bool → Int
def X1 (f : Two) : Two := fun a b => f (!a) b
def X2 (f : Two) : Two := fun a b => f a (!b)
def Z1 (f : Two) : Two := fun a b => if a then -(f a b) else f a b
def Z2 (f : Two) : Two := fun a b => if b then -(f a b) else f a b
/-- "Both", on one side. -/
def E1 (f : Two) : Two := X1 (Z1 f)
def E2 (f : Two) : Two := X2 (Z2 f)
def neg (f : Two) : Two := fun a b => -(f a b)

/-- On one side, the swap and the mark are other. -/
theorem one_side_other (f : Two) : X1 (Z1 f) = neg (Z1 (X1 f)) := by
  funext a b; cases a <;> cases b <;> simp [X1, Z1, neg]
/-- Asked jointly, they are silent to each other. -/
theorem joint_silent (f : Two) : X1 (X2 (Z1 (Z2 f))) = Z1 (Z2 (X1 (X2 f))) := by
  funext a b; cases a <;> cases b <;> simp [X1, X2, Z1, Z2]
/-- "Both" on one side squares to -1, so it is not a yes-or-no question there. -/
theorem both_alone (f : Two) : E1 (E1 f) = neg f := by
  funext a b; cases a <;> cases b <;> simp [E1, X1, Z1, neg]
/-- "Both" on the two sides together squares to +1. It is a question only at the meeting. -/
theorem both_together (f : Two) : E1 (E2 (E1 (E2 f))) = f := by
  funext a b; cases a <;> cases b <;> simp [E1, E2, X1, X2, Z1, Z2]

/-- The state in which the two bits agree, with equal amounts. -/
def shared : Two := fun a b => if a == b then 1 else 0
/-- Both joint questions are forced on it. -/
theorem shared_forced : X1 (X2 shared) = shared ∧ Z1 (Z2 shared) = shared := by
  constructor <;> funext a b <;> cases a <;> cases b <;> rfl
def lean_on (q : Two → Two) (f : Two) : Int :=
  f false false * q f false false + f false true * q f false true +
  f true false * q f true false + f true true * q f true true
/-- Each side alone is exactly balanced, on every one of its questions. -/
theorem each_side_balanced : lean_on X1 shared = 0 ∧ lean_on Z1 shared = 0 ∧ lean_on X2 shared = 0 ∧
    lean_on Z2 shared = 0 := by decide

/-- Joining the joint questions two ways gives "both together" with opposite signs. -/
theorem two_ways (f : Two) : X1 (X2 (Z1 (Z2 f))) = E1 (E2 f) ∧
    X1 (Z2 (Z1 (X2 f))) = neg (E1 (E2 f)) := by
  constructor <;> funext a b <;> cases a <;> cases b <;> simp [E1, E2, X1, X2, Z1, Z2, neg]
/-- **No list of answers written down beforehand can do this.** Answers are ±1, and joint answers are
products of the answers they are joined from. -/
theorem no_list (x1 x2 z1 z2 e : Int) (hx1 : x1*x1 = 1) (hx2 : x2*x2 = 1) (hz1 : z1*z1 = 1)
    (hz2 : z2*z2 = 1) (one_way : (x1*x2)*(z1*z2) = e) (other_way : (x1*z2)*(z1*x2) = -e) : False := by
  have h : (x1*x2)*(z1*z2) = (x1*z2)*(z1*x2) := by grind
  have e0 : e = 0 := by omega
  have : ((x1*x2)*(z1*z2))*((x1*x2)*(z1*z2)) = 1 := by
    have : ((x1*x2)*(z1*z2))*((x1*x2)*(z1*z2)) = (x1*x1)*(x2*x2)*((z1*z1)*(z2*z2)) := by grind
    rw [this, hx1, hx2, hz1, hz2]; rfl
  rw [one_way, e0] at this; simp at this

/-! ## 16. Sovereignty and the joint state -/

/-- What side 2 can find out alone: its own numbers. `own2 f b b` are the weights of its two answers,
and `own2 f false true` is half its lean on X. -/
def own2 (f : Two) (b b' : Bool) : Int := f false b * f false b' + f true b * f true b'
def own1 (f : Two) (a a' : Bool) : Int := f a false * f a' false + f a true * f a' true

/-- Anything side 1 does alone, as a table of amounts. -/
def act1 (p q r s : Int) (f : Two) : Two := fun a b =>
  if a then r * f false b + s * f true b else p * f false b + q * f true b

/-- **Sovereign.** Side 1 may do any step that can be undone. Nothing that side 2 can find out alone
changes. (N is the common size, which drops out of every share.) -/
theorem alone_changes_nothing_there (p q r s N : Int) (h1 : p*p + r*r = N) (h2 : q*q + s*s = N)
    (h3 : p*q + r*s = 0) (f : Two) (b b' : Bool) :
    own2 (act1 p q r s f) b b' = N * own2 f b b' := by
  simp only [own2, act1, Bool.false_eq_true, ite_false, ite_true]; grind

/-- Side 1 may also ask itself and keep the reply. Until the reply crosses, side 2 is as before:
its numbers are the sum over both replies. -/
def reply1 (r : Bool) (f : Two) : Two := fun a b => if a = r then f a b else 0
theorem asking_there_shows_nothing_here (f : Two) (b b' : Bool) :
    own2 (reply1 false f) b b' + own2 (reply1 true f) b b' = own2 f b b' := by
  simp [own2, reply1]

/-- What the two hold together. -/
def link (f : Two) : Int := f false false * f true true - f false true * f true false

/-- **One number, seen from both sides.** The gap of side 1 and the gap of side 2 are the same: the
square of the link. -/
theorem same_gap (f : Two) :
    own1 f false false * own1 f true true - own1 f false true * own1 f false true = link f * link f ∧
    own2 f false false * own2 f true true - own2 f false true * own2 f false true = link f * link f := by
  constructor <;> simp only [own1, own2, link] <;> grind

/-- No link exactly when the joint state is the two states side by side. -/
def beside (u v : Bool → Int) : Two := fun a b => u a * v b
theorem beside_no_link (u v : Bool → Int) : link (beside u v) = 0 := by simp only [link, beside]; grind
theorem no_link_beside (f : Two) (h : link f = 0) :
    ∃ (k : Int) (u v : Bool → Int), k ≠ 0 ∧ ∀ a b, k * f a b = u a * v b := by
  simp only [link] at h
  by_cases z : ∃ a b, f a b ≠ 0
  · obtain ⟨a0, b0, n⟩ := z
    refine ⟨f a0 b0, fun a => f a b0, fun b => f a0 b, n, ?_⟩
    intro a b; cases a0 <;> cases b0 <;> cases a <;> cases b <;> grind
  · refine ⟨1, fun _ => 0, fun _ => 0, by decide, fun a b => ?_⟩
    have : f a b = 0 := Classical.byContradiction fun n => z ⟨a, b, n⟩
    simp [this]

/-- Neither side can make or break the link alone: it only takes the size of the step. -/
theorem alone_keeps_link (p q r s : Int) (f : Two) :
    link (act1 p q r s f) = (p*s - q*r) * link f := by
  simp only [link, act1, Bool.false_eq_true, ite_false, ite_true]; grind

/-- Asking breaks it: once side 1 keeps a reply, there is no link left. -/
theorem asking_breaks_link (r : Bool) (f : Two) : link (reply1 r f) = 0 := by
  cases r <;> simp [link, reply1]

/-- **The meeting.** `other`, done across the port: side 2 becomes other(side 1, side 2). -/
def across (f : Two) : Two := fun a b => f a (a ^^ b)
theorem across_twice (f : Two) : across (across f) = f := by
  funext a b; cases a <;> cases b <;> rfl

/-- What a meeting of two separate sides links. -/
theorem meeting_links (u v : Bool → Int) :
    link (across (beside u v)) = (u false * u true) * (v false * v false - v true * v true) := by
  simp [link, across, beside]; grind
/-- **A forced answer crosses as a message, and leaves no link.** -/
theorem message (r : Bool) (v : Bool → Int) (c : Int) :
    across (beside (fun a => if a = r then c else 0) v) =
      beside (fun a => if a = r then c else 0) (fun b => v (r ^^ b)) := by
  funext a b; cases a <;> cases r <;> simp [across, beside]
/-- **It also acts back.** If side 2 is forced on X, side 2 stays, and side 1 takes the sign. -/
theorem acts_back (u : Bool → Int) (c : Int) :
    across (beside u (fun b => if b then -c else c)) =
      beside (fun a => if a then -(u a) else u a) (fun b => if b then -c else c) := by
  funext a b; cases a <;> cases b <;> simp [across, beside, Int.mul_neg, Int.neg_mul]

/-- **Direction is a matter of the question.** The one step carries X from side 1 to side 2, and Z from
side 2 to side 1. -/
theorem both_directions (f : Two) :
    across (X1 (across f)) = X1 (X2 f) ∧ across (Z2 (across f)) = Z1 (Z2 f) ∧
    across (Z1 (across f)) = Z1 f ∧ across (X2 (across f)) = X2 f := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> funext a b <;> cases a <;> cases b <;> simp [across, X1, X2, Z1, Z2]

/-- A balanced side 1 and a forced side 2 meet. The result is the shared state. -/
theorem shared_is_made : across (beside (fun _ => 1) (fun b => if b then 0 else 1)) = shared := by
  funext a b; cases a <;> cases b <;> rfl

/-! ### The four charges are what two sides hold together -/

/-- Side 1 alone puts a charge on the shared state: a swap, a mark, both or neither. -/
def held (x z : Bool) : Two :=
  let f := if z then Z1 shared else shared
  if x then X1 f else f
/-- The charge is read by the two joint questions, and by those alone. -/
theorem read_together : ∀ x z,
    Z1 (Z2 (held x z)) = (if x then neg (held x z) else held x z) ∧
    X1 (X2 (held x z)) = (if z then neg (held x z) else held x z) := by
  intro x z; cases x <;> cases z <;> constructor <;> funext a b <;> cases a <;> cases b <;> rfl
/-- Each side alone finds the same numbers for all four: exactly balanced. -/
theorem seen_by_neither : ∀ x z b b',
    own1 (held x z) b b' = own1 shared b b' ∧ own2 (held x z) b b' = own2 shared b b' := by decide
/-- The four are fully apart from each other. -/
def meetIn (f g : Two) : Int := f false false * g false false + f false true * g false true +
  f true false * g true false + f true true * g true true
theorem four_apart : ∀ x z x' z', (meetIn (held x z) (held x' z') = 0) ↔ ¬ (x = x' ∧ z = z') := by decide

/-- **A full link is exclusive.** If the two joint questions are both forced, then whatever any third
party holds stands beside the pair, and is not linked to it. -/
theorem full_link_is_exclusive (f : Bool → Bool → Bool → Int)
    (hx : ∀ a b c, f (!a) (!b) c = f a b c) (hz : ∀ a b c, a ≠ b → f a b c = 0) :
    ∃ w : Bool → Int, ∀ a b c, f a b c = shared a b * w c := by
  refine ⟨fun c => f false false c, fun a b c => ?_⟩
  cases a <;> cases b
  · simp [shared]
  · simp [shared, hz false true c (by decide)]
  · simp [shared, hz true false c (by decide)]
  · have := hx false false c; simp [shared]; simpa using this

/-! ## 17. One side against any number of others -/

/-- One side has two answers. `L` lists, for every case of all the others together, the amount with
answer 0 and the amount with answer 1. -/
def S00 : List (Int × Int) → Int | [] => 0 | (a, _) :: L => a*a + S00 L
def S11 : List (Int × Int) → Int | [] => 0 | (_, b) :: L => b*b + S11 L
def S01 : List (Int × Int) → Int | [] => 0 | (a, b) :: L => a*b + S01 L
/-- The square of the link of one case with each later case. -/
def row (a b : Int) : List (Int × Int) → Int | [] => 0 | (c, d) :: L => (a*d-b*c)*(a*d-b*c) + row a b L
def links : List (Int × Int) → Int | [] => 0 | (a, b) :: L => row a b L + links L

theorem row_sum (a b : Int) : ∀ L, row a b L = a*a*S11 L - 2*(a*b)*S01 L + b*b*S00 L
  | [] => by simp [row, S00, S11, S01]
  | (c, d) :: L => by simp only [row, S00, S11, S01, row_sum a b L]; grind
/-- **The gap of one side is the sum of its squared links with all the rest,** for any number of others. -/
theorem gap_is_links : ∀ L, S00 L * S11 L - S01 L * S01 L = links L
  | [] => by simp [links, S00, S11, S01]
  | (a, b) :: L => by
    have ih := gap_is_links L
    simp only [links, S00, S11, S01, row_sum]; grind
theorem row_nonneg (a b : Int) : ∀ L, 0 ≤ row a b L
  | [] => by simp [row]
  | (c, d) :: L => by have := sq_nonneg (a*d-b*c); have := row_nonneg a b L; simp only [row]; omega
theorem links_nonneg : ∀ L, 0 ≤ links L
  | [] => by simp [links]
  | (a, b) :: L => by have := row_nonneg a b L; have := links_nonneg L; simp only [links]; omega
theorem row_zero (a b : Int) : ∀ L, row a b L = 0 → ∀ p ∈ L, a*p.2 - b*p.1 = 0
  | [], _ => by simp
  | (c, d) :: L, h => by
    have h1 := sq_nonneg (a*d-b*c); have h2 := row_nonneg a b L
    simp only [row] at h
    have e : (a*d-b*c)*(a*d-b*c) = 0 := by omega
    have e2 : row a b L = 0 := by omega
    intro p hp
    rcases List.mem_cons.mp hp with rfl | hp
    · rcases Int.mul_eq_zero.mp e with k | k <;> exact k
    · exact row_zero a b L e2 p hp
/-- **No gap, no link with anyone.** -/
theorem closed_is_unlinked : ∀ L, S00 L * S11 L - S01 L * S01 L = 0 →
    ∀ p ∈ L, ∀ q ∈ L, p.1*q.2 - p.2*q.1 = 0 := by
  intro L h; rw [gap_is_links] at h
  induction L with
  | nil => intro p hp; cases hp
  | cons x L ih =>
    obtain ⟨a, b⟩ := x
    have h1 := row_nonneg a b L; have h2 := links_nonneg L
    simp only [links] at h
    have r0 := row_zero a b L (by omega)
    have l0 := ih (by omega)
    intro p hp q hq
    rcases List.mem_cons.mp hp with rfl | hp <;> rcases List.mem_cons.mp hq with rfl | hq
    · simp only []; grind
    · exact r0 q hq
    · have := r0 p hp; grind
    · exact l0 p hp q hq

/-! ## 18. Three sides -/

abbrev Three := Bool → Bool → Bool → Int
/-- What is left of the other two when one side is at a given answer. -/
def cut1 (f : Three) (a : Bool) : Two := fun b c => f a b c
def cut2 (f : Three) (b : Bool) : Two := fun a c => f a b c
def cut3 (f : Three) (c : Bool) : Two := fun a b => f a b c
/-- The part of the link that needs both answers. -/
def mix (g h : Two) : Int := g false false * h true true + h false false * g true true
  - g false true * h true false - h false true * g true false
def three (g h : Two) : Int := mix g h * mix g h - 4 * (link g * link h)
def gapOf (g h : Two) : Int :=
  let o := fun (x y : Two) => x false false * y false false + x false true * y false true
    + x true false * y true false + x true true * y true true
  o g g * o h h - o g h * o g h

/-- **There is one three-way number.** It is the same from every side. -/
theorem three_way (f : Three) :
    three (cut1 f false) (cut1 f true) = three (cut2 f false) (cut2 f true) ∧
    three (cut2 f false) (cut2 f true) = three (cut3 f false) (cut3 f true) := by
  constructor <;> simp only [three, mix, link, cut1, cut2, cut3] <;> grind

/-- How far two sides lean, together, on "both together": the link summed over the third side. -/
def pair (g h : Two) : Int := link g + link h
theorem pair_is_lean (g : Two) : lean_on (fun f => E1 (E2 f)) g = 2 * link g := by
  simp [lean_on, E1, E2, X1, X2, Z1, Z2, link]; grind

/-- **What one side has open is shared out exactly:** with the second, with the third, and with both
at once. Nothing is left over. -/
theorem shared_out (f : Three) :
    gapOf (cut1 f false) (cut1 f true) =
      pair (cut3 f false) (cut3 f true) * pair (cut3 f false) (cut3 f true) +
      pair (cut2 f false) (cut2 f true) * pair (cut2 f false) (cut2 f true) +
      three (cut1 f false) (cut1 f true) := by
  simp only [gapOf, pair, three, mix, link, cut1, cut2, cut3]; grind

/-- No side is more open than the other two together. -/
theorem two_plus_two (f : Three) :
    gapOf (cut3 f false) (cut3 f true) ≤ gapOf (cut1 f false) (cut1 f true) + gapOf (cut2 f false) (cut2 f true) := by
  have e : gapOf (cut1 f false) (cut1 f true) + gapOf (cut2 f false) (cut2 f true) -
      gapOf (cut3 f false) (cut3 f true) =
      2*(link (cut3 f false) * link (cut3 f false)) + 2*(link (cut3 f true) * link (cut3 f true)) +
      mix (cut3 f false) (cut3 f true) * mix (cut3 f false) (cut3 f true) := by
    simp only [gapOf, mix, link, cut1, cut2, cut3]; grind
  have := sq_nonneg (link (cut3 f false)); have := sq_nonneg (link (cut3 f true))
  have := sq_nonneg (mix (cut3 f false) (cut3 f true)); omega

/-- One side asks along the direction (u,v). This is what is left of the other two. -/
def asked (u v : Int) (g h : Two) : Two := fun a b => u * g a b + v * h a b
/-- **The third side's question decides the link of the other two.** -/
theorem link_after_asking (u v : Int) (g h : Two) :
    link (asked u v g h) = u*u*link g + u*v*mix g h + v*v*link h := by
  simp only [link, mix, asked]; grind
theorem mix_after (p q r s : Int) (g h : Two) :
    mix (asked p q g h) (asked r s g h) = 2*(p*r)*link g + (p*s+q*r)*mix g h + 2*(q*s)*link h := by
  simp only [link, mix, asked]; grind
/-- No side can change the three-way number alone, by a step that can be undone. -/
theorem alone_keeps_three (p q r s : Int) (g h : Two) :
    three (asked p q g h) (asked r s g h) = (p*s-q*r)*(p*s-q*r) * three g h := by
  simp only [three, mix_after, link_after_asking]
  generalize link g = x; generalize link h = y; generalize mix g h = m; grind
/-- If the three-way number is below zero, no question of the third side unlinks the other two. -/
theorem cannot_unlink (u v : Int) (g h : Two) (neg : three g h < 0) (z : link (asked u v g h) = 0) :
    u = 0 ∧ v = 0 := by
  rw [link_after_asking] at z; simp only [three] at neg
  generalize link g = x at *; generalize link h = y at *; generalize mix g h = m at *
  have e : (2*x*u+m*v)*(2*x*u+m*v) = (m*m-4*(x*y))*(v*v) := by grind
  have v0 : v = 0 := by
    apply Classical.byContradiction; intro n
    have p : 0 < v*v := by
      rcases Int.lt_or_gt_of_ne n with k | k
      · exact Int.mul_pos_of_neg_of_neg k k
      · exact Int.mul_pos k k
    have := Int.mul_neg_of_neg_of_pos neg p
    have := sq_nonneg (2*x*u+m*v); omega
  subst v0
  have x0 : x ≠ 0 := by intro h; subst h; have := sq_nonneg m; simp at neg; omega
  have : x*(u*u) = 0 := by grind
  rcases Int.mul_eq_zero.mp this with h | h
  · exact absurd h x0
  · rcases Int.mul_eq_zero.mp h with h | h <;> exact ⟨h, rfl⟩

/-- When two others meet, the third keeps all its own numbers. -/
theorem others_meet (f : Three) :
    gapOf (across (cut1 f false)) (across (cut1 f true)) = gapOf (cut1 f false) (cut1 f true) := by
  simp [gapOf, across]; grind

/-! ## 19. A port with any number of wires -/

/-- All the wires at one port carry the same free answer, in equal amounts. -/
def port (x : List Bool) : Int :=
  (if x.all (fun b => !b) then 1 else 0) + (if x.all (fun b => b) then 1 else 0)
/-- One more wire joins by one more `other`: a blank wire takes the answer of one that is there. -/
theorem wire_joins (a y : Bool) (x : List Bool) :
    port (a :: y :: x) = if y = a then port (a :: x) else 0 := by
  cases a <;> cases y <;> simp [port]
/-- One wire asks X. The rest stay one port. -/
theorem ask_X_keeps_port (x : List Bool) : port (false :: x) + port (true :: x) = port x := by
  simp [port]
/-- One wire asks Z. The rest are each forced, side by side: all no, or all yes. -/
theorem ask_Z_ends_port (x : List Bool) :
    port (false :: x) = (if x.all (fun b => !b) then 1 else 0) ∧
    port (true :: x) = (if x.all (fun b => b) then 1 else 0) := by simp [port]
/-- At a three-wire port no two are linked by themselves. All of it is three-way. -/
def port3 : Three := fun a b c => port [a, b, c]
theorem port3_is_three_way : pair (cut3 port3 false) (cut3 port3 true) = 0 ∧
    pair (cut2 port3 false) (cut2 port3 true) = 0 ∧ pair (cut1 port3 false) (cut1 port3 true) = 0 ∧
    three (cut1 port3 false) (cut1 port3 true) = 1 := by decide
/-- The other extreme: exactly one of three is yes. All of it is in pairs, and none is three-way. -/
def one3 : Three := fun a b c => if (a && !b && !c) || (!a && b && !c) || (!a && !b && c) then 1 else 0
theorem one3_is_in_pairs : three (cut1 one3 false) (cut1 one3 true) = 0 ∧
    pair (cut3 one3 false) (cut3 one3 true) = -1 ∧ pair (cut2 one3 false) (cut2 one3 true) = -1 ∧
    gapOf (cut1 one3 false) (cut1 one3 true) = 2 := by decide

/-! ## 20. How links compose -/

/-- **Links compose by `other`.** A is linked to B with charge (x,z). B is linked to C with charge
(x',z'). B asks its own two wires together and finds the charge (y,w). Then A and C are linked, and
the charge is the `other` of the three. A and C never met. -/
theorem links_compose : ∀ x z x' z' y w : Bool,
    let l := fun a d => held x z a false * held y w false false * held x' z' false d
      + held x z a false * held y w false true * held x' z' true d
      + held x z a true * held y w true false * held x' z' false d
      + held x z a true * held y w true true * held x' z' true d
    (∀ a d, l a d = held (x ^^ x' ^^ y) (z ^^ z' ^^ w) a d) ∨
    (∀ a d, l a d = - held (x ^^ x' ^^ y) (z ^^ z' ^^ w) a d) := by decide

/-- A question carried through a charge. -/
def carry (x z : Bool) (q : Bool → Int) : Bool → Int := fun b =>
  q false * held x z false b + q true * held x z true b
theorem carry_table (q : Bool → Int) : carry false false q = q ∧
    carry true false q = (fun b => q (!b)) ∧ carry false true q = (fun b => if b then -(q b) else q b) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext b <;> cases b <;> simp [carry, held, shared, X1, Z1]
/-- The same charge again brings it back, up to one common sign. -/
theorem carry_back (x z : Bool) (q : Bool → Int) :
    carry x z (carry x z q) = q ∨ carry x z (carry x z q) = fun b => -(q b) := by
  cases x <;> cases z
  · left; funext b; cases b <;> simp [carry, held, shared, X1, Z1]
  · left; funext b; cases b <;> simp [carry, held, shared, X1, Z1]
  · left; funext b; cases b <;> simp [carry, held, shared, X1, Z1]
  · right; funext b; cases b <;> simp [carry, held, shared, X1, Z1]
/-- **A free question crosses whole.** Side 1 holds any q and one end of a link (x,z). It asks the two
together and finds (y,w). Side 2 then holds q, carried by the `other` of the two charges. -/
theorem crosses_whole (x z y w : Bool) (q : Bool → Int) :
    carry x z (carry y w q) = carry (x ^^ y) (z ^^ w) q ∨
    carry x z (carry y w q) = fun b => -(carry (x ^^ y) (z ^^ w) q b) := by
  have key : (∀ a d, held y w a false * held x z false d + held y w a true * held x z true d
        = held (x ^^ y) (z ^^ w) a d) ∨
      (∀ a d, held y w a false * held x z false d + held y w a true * held x z true d
        = -held (x ^^ y) (z ^^ w) a d) := by
    revert x z y w; decide
  rcases key with k | k
  · left; funext b; have k0 := k false b; have k1 := k true b; simp only [carry]; grind
  · right; funext b; have k0 := k false b; have k1 := k true b; simp only [carry]; grind
/-- **A free answer cannot be copied.** If `other` onto a blank gave two copies side by side, one of
the two amounts would be zero, and the answer would be forced. -/
theorem no_copy (q : Bool → Int)
    (h : ∀ a b, across (beside q (fun b => if b then 0 else 1)) a b = q a * q b) :
    q false = 0 ∨ q true = 0 := by
  have k := h false true
  have z : across (beside q (fun b => if b then 0 else 1)) false true = 0 := by simp [across, beside]
  rw [z] at k
  exact Int.mul_eq_zero.mp k.symm

/-! ## 21. The triangle, and a state made of `change` -/

/-- The three gaps are the squared sides of a triangle with no angle past a right angle. The angle at
side 3 is a right angle exactly when, whatever side 3 asks, sides 1 and 2 are left unlinked. -/
theorem right_angle_iff (f : Three) :
    gapOf (cut3 f false) (cut3 f true) = gapOf (cut1 f false) (cut1 f true) + gapOf (cut2 f false) (cut2 f true)
      ↔ ∀ u v, link (asked u v (cut3 f false) (cut3 f true)) = 0 := by
  have e : gapOf (cut1 f false) (cut1 f true) + gapOf (cut2 f false) (cut2 f true) -
      gapOf (cut3 f false) (cut3 f true) =
      2*(link (cut3 f false) * link (cut3 f false)) + 2*(link (cut3 f true) * link (cut3 f true)) +
      mix (cut3 f false) (cut3 f true) * mix (cut3 f false) (cut3 f true) := by
    simp only [gapOf, mix, link, cut1, cut2, cut3]; grind
  simp only [link_after_asking]
  generalize link (cut3 f false) = x at *; generalize link (cut3 f true) = y at *
  generalize mix (cut3 f false) (cut3 f true) = m at *
  constructor
  · intro h u v
    have := sq_nonneg x; have := sq_nonneg y; have := sq_nonneg m
    have x0 : x*x = 0 := by omega
    have y0 : y*y = 0 := by omega
    have m0 : m*m = 0 := by omega
    have x1 : x = 0 := by rcases Int.mul_eq_zero.mp x0 with h | h <;> exact h
    have y1 : y = 0 := by rcases Int.mul_eq_zero.mp y0 with h | h <;> exact h
    have m1 : m = 0 := by rcases Int.mul_eq_zero.mp m0 with h | h <;> exact h
    simp [x1, y1, m1]
  · intro h
    have a := h 1 0; have b := h 0 1; have c := h 1 1
    have x1 : x = 0 := by omega
    have y1 : y = 0 := by omega
    have m1 : m = 0 := by omega
    subst x1; subst y1; subst m1; omega

/-- Equal amounts, with the sign that `change` pays on every pair. -/
def paid : Three := fun a b c => if ((a && b) ^^ (b && c) ^^ (a && c)) then -1 else 1
def E1' (f : Three) : Three := fun a b c => if a then f (!a) b c else -(f (!a) b c)
def E2' (f : Three) : Three := fun a b c => if b then f a (!b) c else -(f a (!b) c)
def E3' (f : Three) : Three := fun a b c => if c then f a b (!c) else -(f a b (!c))
/-- "Both together" is forced on all three pairs at once. The three-way number is below zero. -/
theorem both_on_every_pair : E1' (E2' paid) = (fun a b c => -(paid a b c)) ∧
    E2' (E3' paid) = (fun a b c => -(paid a b c)) ∧ E1' (E3' paid) = (fun a b c => -(paid a b c)) ∧
    three (cut1 paid false) (cut1 paid true) = -16 ∧
    pair (cut3 paid false) (cut3 paid true) = -4 ∧ gapOf (cut1 paid false) (cut1 paid true) = 16 := by
  refine ⟨?_, ?_, ?_, by decide, by decide, by decide⟩ <;>
    funext a b c <;> cases a <;> cases b <;> cases c <;> rfl

/-- Until B's finding crosses, A and C see nothing: over the four findings together, each of their four
joint cases has the same weight, and there is no signed relation between cases. -/
theorem no_link_without_the_message : ∀ x z a d a' d' : Bool,
    let s := fun y w => held (x ^^ y) (z ^^ w) a d * held (x ^^ y) (z ^^ w) a' d'
    s false false + s false true + s true false + s true true =
      if a = a' ∧ d = d' then 2 else 0 := by decide

/-! ## 22. The other reply, and what the asker learns -/

/-- One wire asks X and gets the other reply. The rest are one port with a mark on one wire. -/
theorem ask_X_other_reply (a : Bool) (x : List Bool) :
    port (false :: a :: x) - port (true :: a :: x) =
      if a then -(port (a :: x)) else port (a :: x) := by
  cases a <;> simp [port]
/-- **Side 1 learns nothing about q.** All four findings (y,w) carry the same weight, whatever q is. -/
theorem finding_tells_nothing (x z y w : Bool) (q : Bool → Int) :
    carry x z (carry y w q) false * carry x z (carry y w q) false +
    carry x z (carry y w q) true * carry x z (carry y w q) true = q false * q false + q true * q true := by
  cases x <;> cases z <;> cases y <;> cases w <;> simp [carry, held, shared, X1, Z1] <;> grind

/-! ## 23. The third axis -/

/-- The sign of a square is the `change` of a charge with itself. "Both" pays one; the rest pay none. -/
theorem square_is_own_change : mul one one = one ∧ mul X X = one ∧ mul Z Z = one ∧
    mul E E = sum (-1) one 0 one ∧
    left (false, false) (false, false) = false ∧ left n1 n1 = false ∧ left n2 n2 = false ∧ left n3 n3 = true := by
  decide

/-- **One side alone has no unit.** What commutes with X and with Z is a plain amount. -/
theorem no_unit_alone (m : M) (hx : mul m X = mul X m) (hz : mul m Z = mul Z m) :
    m = sum m.a one 0 one := by
  obtain ⟨a, b, c, d⟩ := m
  simp only [mul, X, Z, sum, one, M.mk.injEq] at *; omega
/-- **One side alone has no third axis.** What is other to X and to Z is an amount of "both", and its
square is never above zero. -/
theorem no_third_alone (m : M) (hx : mul m X = sum (-1) (mul X m) 0 one)
    (hz : mul m Z = sum (-1) (mul Z m) 0 one) :
    ∃ k, m = sum k E 0 one ∧ mul m m = sum (-(k*k)) one 0 one := by
  obtain ⟨a, b, c, d⟩ := m
  simp only [mul, X, Z, sum, one, M.mk.injEq] at hx hz
  refine ⟨c, ?_, ?_⟩
  · simp only [E, mul, X, Z, sum, one, M.mk.injEq]; omega
  · have a0 : a = 0 := by omega
    have d0 : d = 0 := by omega
    have b0 : b = -c := by omega
    subst a0; subst d0; subst b0
    simp only [mul, sum, one, M.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

/-- **The other side's "both" is the unit.** It commutes with everything side 1 has, and squares to -1. -/
theorem the_unit (f : Two) : E2 (X1 f) = X1 (E2 f) ∧ E2 (Z1 f) = Z1 (E2 f) ∧ E2 (E2 f) = neg f := by
  refine ⟨?_, ?_, ?_⟩ <;> funext a b <;> cases a <;> cases b <;> simp [E2, X2, Z2, X1, Z1, neg]
/-- The third axis: "both together". -/
def Y (f : Two) : Two := E1 (E2 f)
/-- It is a yes-or-no question, and it is other to X and to Z. -/
theorem third_axis (f : Two) : Y (Y f) = f ∧ Y (X1 f) = neg (X1 (Y f)) ∧ Y (Z1 f) = neg (Z1 (Y f)) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext a b <;> cases a <;> cases b <;> simp [Y, E1, E2, X2, Z2, X1, Z1, neg]

/-- Any step on one side and one partner wire, as a table of amounts. -/
abbrev Step := Bool → Bool → Bool → Bool → Int
def run (m : Step) (f : Two) : Two := fun a b =>
  m a b false false * f false false + m a b false true * f false true +
  m a b true false * f true false + m a b true true * f true true
def sgn (b : Bool) : Int := if b then -1 else 1
/-- **There is only one third axis.** Take any step that is other to X and to Z, and commutes with the
unit. Then it is `(k + h·unit)` times "both", so if its square is a plain amount it is one of the two
alone: `k` "both", whose square is not above zero, or `h` "both together". -/
theorem third_axis_unique (m : Step)
    (hx : ∀ a b c d, m (!a) b c d = -(m a b (!c) d))
    (hz : ∀ a b c d, sgn a * m a b c d = -(sgn c * m a b c d))
    (hj : ∀ a b c d, sgn b * m a (!b) c d = -(sgn d * m a b c (!d))) :
    ∃ k h : Int, ∀ f, run m f = fun a b => k * E1 f a b + h * Y f a b := by
  have zero : ∀ a b d, m a b a d = 0 := by
    intro a b d; have := hz a b a d; cases a <;> simp [sgn] at this <;> omega
  refine ⟨m true false false false, -(m true false false true), fun f => ?_⟩
  have h1 := hx true false true false; have h2 := hx true false true true
  have h3 := hx true true true false; have h4 := hx true true true true
  have j1 := hj true false false false; have j2 := hj true false false true
  simp only [Bool.not_true, Bool.not_false, sgn, Bool.false_eq_true, ite_false, ite_true] at h1 h2 h3 h4 j1 j2
  have e1 : m true true false false = -(m true false false true) := by omega
  have e2 : m true true false true = m true false false false := by omega
  funext a b
  cases a <;> cases b <;> simp [run, zero, Y, E1, E2, X1, Z1, X2, Z2, h1, h2, h3, h4, e1, e2] <;> grind

/-! ### The sphere -/
def size (f : Two) : Int := f false false * f false false + f false true * f false true +
  f true false * f true false + f true true * f true true
/-- **The whole is always on the sphere.** -/
theorem sphere (f : Two) : size f * size f =
    lean_on X1 f * lean_on X1 f + lean_on Y f * lean_on Y f + lean_on Z1 f * lean_on Z1 f := by
  simp [size, lean_on, Y, E1, E2, X1, X2, Z1, Z2]; grind
/-- **The gap of a side is the square of its third lean,** and the third lean is twice the link. -/
theorem gap_is_third (f : Two) :
    (St.mk (size f) (lean_on X1 f) (lean_on Z1 f)).gap = lean_on Y f * lean_on Y f ∧
    lean_on Y f = 2 * link f := by
  constructor <;> simp [St.gap, size, lean_on, Y, E1, E2, X1, X2, Z1, Z2, link] <;> grind
/-- A side alone sees the size of the third lean, and never its sign. -/
theorem hand_is_hidden (f : Two) (a a' : Bool) :
    own1 (Z2 f) a a' = own1 f a a' ∧ lean_on Y (Z2 f) = - lean_on Y f := by
  constructor
  · cases a <;> cases a' <;> simp [own1, Z2] <;> grind
  · simp [lean_on, Y, E1, E2, X1, X2, Z1, Z2]; grind

/-! ### Three turns -/
def turnY (p q : Int) (f : Two) : Two := fun a b => p * f a b + q * E1 f a b
def turnZ (p q : Int) (f : Two) : Two := fun a b => p * f a b + q * Z1 (E2 f) a b
def turnX (p q : Int) (f : Two) : Two := fun a b => p * f a b + q * X1 (E2 f) a b
/-- Its own turn goes around the third axis: the third lean stays. -/
theorem own_turn (p q : Int) (f : Two) :
    lean_on Y (turnY p q f) = (p*p+q*q) * lean_on Y f ∧
    lean_on X1 (turnY p q f) = (p*p-q*q) * lean_on X1 f + 2*(p*q) * lean_on Z1 f ∧
    lean_on Z1 (turnY p q f) = (p*p-q*q) * lean_on Z1 f - 2*(p*q) * lean_on X1 f := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [turnY, lean_on, Y, E1, E2, X1, X2, Z1, Z2] <;> grind
/-- The other two turns need the other side. They trade an own lean for the third. -/
theorem meeting_turns (p q : Int) (f : Two) :
    lean_on Z1 (turnZ p q f) = (p*p+q*q) * lean_on Z1 f ∧
    lean_on Y (turnZ p q f) = (p*p-q*q) * lean_on Y f - 2*(p*q) * lean_on X1 f ∧
    lean_on X1 (turnX p q f) = (p*p+q*q) * lean_on X1 f ∧
    lean_on Y (turnX p q f) = (p*p-q*q) * lean_on Y f + 2*(p*q) * lean_on Z1 f := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [turnZ, turnX, lean_on, Y, E1, E2, X1, X2, Z1, Z2] <;> grind

/-! ### No one holds the unit for all -/
/-- The sign that `change` pays on every pair, when k of the sides say yes. -/
def paidSign : Nat → Int
  | 0 => 1
  | k+1 => (if k % 2 = 0 then 1 else -1) * paidSign k
theorem paid_two (k : Nat) : paidSign (k+2) = - paidSign k := by
  simp only [paidSign]
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · have : (k+1) % 2 = 1 := by omega
    simp [h, this]
  · have : (k+1) % 2 = 0 := by omega
    simp [h, this]
def yes (b : Bool) : Nat := if b then 1 else 0
/-- **Any number of sides can agree on one unit by `change` alone.** Look at any two of them, with m yes
among the rest. "Both together" is forced on the two, with the same sign for every two. -/
theorem agreed_unit (m : Nat) :
    let f : Two := fun a b => paidSign (m + yes a + yes b)
    E1 (E2 f) = neg f := by
  intro f; funext a b
  have h := paid_two m
  cases a <;> cases b <;> simp [f, E1, E2, X1, X2, Z1, Z2, neg, yes, Nat.add_assoc] <;> omega

/-! ### The three-way number, settled -/
/-- Side 3 asks along its third axis, `(1, ±unit)`. What is left between 1 and 2 has a plain part
`link₀ - link₁` and a unit part `±mix`. Its squared size is `pair² + T`. -/
theorem after_third_question (g h : Two) :
    (link g - link h) * (link g - link h) + mix g h * mix g h = pair g h * pair g h + three g h := by
  simp only [pair, three]; generalize link g = x; generalize link h = y; generalize mix g h = m; grind
/-- So `T` is never less than `-pair²`. -/
theorem three_floor (g h : Two) : 0 ≤ pair g h * pair g h + three g h := by
  rw [← after_third_question]; have := sq_nonneg (link g - link h); have := sq_nonneg (mix g h); omega
/-- **With the third axis, nothing overlaps.** When T is below zero, the shares are these three, and
none of them is below zero. -/
theorem shares_settled (f : Three) (neg : three (cut1 f false) (cut1 f true) < 0) :
    let T := three (cut1 f false) (cut1 f true)
    let p2 := pair (cut3 f false) (cut3 f true) * pair (cut3 f false) (cut3 f true) + T
    let p3 := pair (cut2 f false) (cut2 f true) * pair (cut2 f false) (cut2 f true) + T
    gapOf (cut1 f false) (cut1 f true) = p2 + p3 + (-T) ∧ 0 ≤ p2 ∧ 0 ≤ p3 ∧ 0 < -T := by
  have w := three_way f
  have a := three_floor (cut3 f false) (cut3 f true); have b := three_floor (cut2 f false) (cut2 f true)
  have c := shared_out f
  simp only []
  refine ⟨by omega, ?_, by omega, by omega⟩
  rw [w.1, w.2]; exact a
/-- The state made of `change` has no pair link left at all. -/
theorem paid_has_no_pair : pair (cut3 paid false) (cut3 paid true) * pair (cut3 paid false) (cut3 paid true)
    + three (cut1 paid false) (cut1 paid true) = 0 := by decide

/-! ### More partner wires, more axes -/
/-- Side 1 with two partner wires: five questions, each other to the rest, and an exact sphere. -/
def sum3 (q : Three → Three) (f : Three) : Int :=
  let g := q f
  f false false false * g false false false + f false false true * g false false true +
  f false true false * g false true false + f false true true * g false true true +
  f true false false * g true false false + f true false true * g true false true +
  f true true false * g true true false + f true true true * g true true true
def A1 (f : Three) : Three := fun a b c => f (!a) b c
def A2 (f : Three) : Three := fun a b c => if a then -(f a b c) else f a b c
def A3 (f : Three) : Three := E1' (E3' f)
def A4 (f : Three) : Three := E1' (E2' (fun a b c => f a b (!c)))
def A5 (f : Three) : Three := E1' (E2' (fun a b c => if c then -(f a b c) else f a b c))
theorem five_axes (f : Three) : sum3 id f * sum3 id f = sum3 A1 f * sum3 A1 f + sum3 A2 f * sum3 A2 f +
    sum3 A3 f * sum3 A3 f + sum3 A4 f * sum3 A4 f + sum3 A5 f * sum3 A5 f := by
  simp only [sum3, id, A1, A2, A3, A4, A5, E1', E2', E3', Bool.not_true, Bool.not_false,
    Bool.false_eq_true, ite_false, ite_true]
  grind

/-! ## 24. Where the sphere stops -/

/-- A charge on many wires: a swap and a mark on each. -/
abbrev Many := Nat → C
def padd (u v : Many) : Many := fun i => plus (u i) (v i)
/-- `change` of a charge with itself, over n wires. False: it squares to +1, so it is a question. -/
def own : Nat → Many → Bool
  | 0, _ => false
  | n+1, u => own n u ^^ left (u n) (u n)
def BB : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => BB n u v ^^ B (u n) (v n)

/-- The `change` of a sum is the two changes, and one more exactly when the two are other. -/
theorem own_add : ∀ n u v, own n (padd u v) = (own n u ^^ own n v ^^ BB n u v)
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [own, BB, own_add n u v, padd]
    generalize own n u = a; generalize own n v = b; generalize BB n u v = c
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n
    revert a b c p q r t; decide
theorem BB_add : ∀ n u v w, BB n (padd u v) w = (BB n u w ^^ BB n v w)
  | 0, _, _, _ => rfl
  | n+1, u, v, w => by
    simp only [BB, BB_add n u v w, padd]
    generalize BB n u w = a; generalize BB n v w = b
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; obtain ⟨x, y⟩ := w n
    revert a b p q r t x y; decide
/-- Marks alone pay no `change`. -/
theorem marks_pay_nothing : ∀ n u, (∀ i, i < n → (u i).1 = false) → own n u = false
  | 0, _, _ => rfl
  | n+1, u, h => by
    simp only [own, marks_pay_nothing n u (fun i k => h i (by omega)), left, h n (by omega)]
    simp

/-- **Six cannot.** On any number of wires, six questions that are all other to each other cannot have
swaps that add up to nothing. The six pay one `change` for each of their 15 pairs. 15 is odd, and marks
alone pay none. -/
theorem six_cannot (n : Nat) (a b c d e f : Many)
    (qa : own n a = false) (qb : own n b = false) (qc : own n c = false)
    (qd : own n d = false) (qe : own n e = false) (qf : own n f = false)
    (ab : BB n a b = true) (ac : BB n a c = true) (ad : BB n a d = true) (ae : BB n a e = true)
    (af : BB n a f = true) (bc : BB n b c = true) (bd : BB n b d = true) (be : BB n b e = true)
    (bf : BB n b f = true) (cd : BB n c d = true) (ce : BB n c e = true) (cf : BB n c f = true)
    (de : BB n d e = true) (df : BB n d f = true) (ef : BB n e f = true)
    (none : ∀ i, i < n → (padd (padd (padd (padd (padd a b) c) d) e) f i).1 = false) : False := by
  have h := marks_pay_nothing n _ none
  simp [own_add, BB_add, qa, qb, qc, qd, qe, qf, ab, ac, ad, ae, af, bc, bd, be, bf, cd, ce, cf, de, df, ef] at h

/-- `a` and `b` are the amounts of side 1's two answers. The quarter turn in their plane sends `b` to
`(b·b)a - (a·b)b`, up to size. This is the lean on it. -/
def overAll (p q : Int) : List (Int × Int) → Int | [] => 0 | (a, b) :: L => a*(p*a - q*b) + overAll p q L
/-- **For one state, one third axis is always enough,** with any number of others: the lean on it is the
whole gap. -/
theorem one_axis_per_state (L : List (Int × Int)) :
    overAll (S11 L) (S01 L) L = S00 L * S11 L - S01 L * S01 L := by
  have key : ∀ p q L, overAll p q L = p * S00 L - q * S01 L := by
    intro p q L
    induction L with
    | nil => simp [overAll, S00, S01]
    | cons x L ih => obtain ⟨a, b⟩ := x; simp only [overAll, S00, S01, ih]; grind
  rw [key]; grind
/-! ## 25. Which question -/

/-- **A state is the question it forces.** Add X, Y and Z in the amounts of the state's own leans. That
question answers yes on the state, with certainty. -/
theorem state_is_its_question (f : Two) (a b : Bool) :
    lean_on X1 f * X1 f a b + lean_on Y f * Y f a b + lean_on Z1 f * Z1 f a b = size f * f a b := by
  cases a <;> cases b <;> simp [size, lean_on, Y, E1, E2, X1, X2, Z1, Z2] <;> grind

/-- **What is open to one is closed to the other.** The openness of the side's best own question is y².
The openness of the meeting question is x² + z². Together they are always the whole. -/
theorem open_trade (f : Two) :
    let own := size f * size f - (lean_on X1 f * lean_on X1 f + lean_on Z1 f * lean_on Z1 f)
    let meeting := size f * size f - lean_on Y f * lean_on Y f
    own = lean_on Y f * lean_on Y f ∧ own + meeting = size f * size f := by
  have := sphere f; simp only []; constructor <;> omega

/-- Ask the meeting question, and keep the reply `s` (+1 or -1). -/
def askY (s : Int) (f : Two) : Two := fun a b => f a b + s * Y f a b
/-- **The meeting question always leaves a full link,** whatever the state was and whatever the reply. -/
theorem meeting_question_links (s : Int) (hs : s*s = 1) (f : Two) :
    lean_on X1 (askY s f) = 0 ∧ lean_on Z1 (askY s f) = 0 ∧
    lean_on Y (askY s f) = s * size (askY s f) ∧
    size (askY s f) = 2 * (size f + s * lean_on Y f) := by
  have h : s = 1 ∨ s = -1 := by
    have : (s-1)*(s+1) = 0 := by grind
    rcases Int.mul_eq_zero.mp this with h | h <;> omega
  rcases h with h | h <;> subst h <;>
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [size, lean_on, askY, Y, E1, E2, X1, X2, Z1, Z2] <;> grind

/-- Side 1 asks itself along (u,v), and keeps the yes. (The no is the same along (-v,u).) -/
def askOwn (u v : Int) (f : Two) : Two := fun a b => (if a then v else u) * (u * f false b + v * f true b)
/-- **An own question always leaves no link,** whatever the state was. -/
theorem own_question_unlinks (u v : Int) (f : Two) : link (askOwn u v f) = 0 ∧
    lean_on Y (askOwn u v f) = 0 := by
  constructor <;> simp [link, lean_on, askOwn, Y, E1, E2, X1, X2, Z1, Z2] <;> grind
/-- If there is no link, the meeting question is exactly balanced. If the link is full, every own
question is exactly balanced. -/
theorem each_opens_the_other (f : Two) :
    (link f = 0 → lean_on Y f = 0) ∧
    (lean_on Y f * lean_on Y f = size f * size f → lean_on X1 f = 0 ∧ lean_on Z1 f = 0) := by
  constructor
  · intro h; rw [(gap_is_third f).2, h]; rfl
  · intro h
    have s := sphere f
    have a := sq_nonneg (lean_on X1 f); have b := sq_nonneg (lean_on Z1 f)
    have a0 : lean_on X1 f * lean_on X1 f = 0 := by omega
    have b0 : lean_on Z1 f * lean_on Z1 f = 0 := by omega
    constructor
    · rcases Int.mul_eq_zero.mp a0 with h | h <;> exact h
    · rcases Int.mul_eq_zero.mp b0 with h | h <;> exact h

/-- **The choice is private.** Whatever direction (u,v) side 1 asks along, side 2's numbers, over both
replies, are as before. -/
theorem choice_is_private (u v : Int) (f : Two) (b b' : Bool) :
    (u * f false b + v * f true b) * (u * f false b' + v * f true b') +
    (-v * f false b + u * f true b) * (-v * f false b' + u * f true b') = (u*u+v*v) * own2 f b b' := by
  simp only [own2]; grind
/-- On the shared state, side 2 is left along the same direction. -/
theorem same_direction_there (u v : Int) (b : Bool) :
    u * shared false b + v * shared true b = if b then v else u := by cases b <;> simp [shared]

/-- **Only one own question leaves the side's own numbers as they are: the one along its lean.** Ask
along (u,v), and let the reply go. The gap grows by the square of the lean at right angles. -/
theorem along_the_lean (u v : Int) (s : St) :
    let c := u*u - v*v; let d := 2*(u*v)
    let k := s.z*c + s.x*d
    (u*u+v*v)*(u*u+v*v)*(s.t*s.t) - k*k =
      (u*u+v*v)*(u*u+v*v)*s.gap + (s.x*c - s.z*d)*(s.x*c - s.z*d) := by
  simp only [St.gap]; grind

/-- **A third joins.** Sides 1 and 3 share a full link, and side 2 stands alone with amounts v. Sides 1
and 2 ask the meeting question. Then no two have a pair link of their own, and all of it is three-way. -/
def joined (s : Int) (v : Bool → Int) : Three :=
  let g : Three := fun a b c => shared a c * v b
  fun a b c => g a b c + s * E1' (E2' g) a b c
theorem a_third_joins (s : Int) (hs : s*s = 1) (v : Bool → Int) :
    let f := joined s v
    let T := three (cut1 f false) (cut1 f true)
    pair (cut3 f false) (cut3 f true) * pair (cut3 f false) (cut3 f true) + T = 0 ∧
    pair (cut2 f false) (cut2 f true) * pair (cut2 f false) (cut2 f true) + T = 0 ∧
    pair (cut1 f false) (cut1 f true) * pair (cut1 f false) (cut1 f true) + T = 0 ∧
    gapOf (cut1 f false) (cut1 f true) = -T := by
  have h : s = 1 ∨ s = -1 := by
    have : (s-1)*(s+1) = 0 := by grind
    rcases Int.mul_eq_zero.mp this with h | h <;> omega
  rcases h with h | h <;> subst h <;>
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [joined, shared, E1', E2', three, pair, mix, link, gapOf, cut1, cut2, cut3] <;> grind
/-- **One leaves.** From the state made of `change`, side 3 asks itself along any direction. The other two
are left with a full link, whatever the direction. -/
theorem one_leaves (u v : Int) :
    let g := asked u v (cut3 paid false) (cut3 paid true)
    2 * link g = -(size g) ∧ size g = 4*(u*u+v*v) := by
  constructor <;> simp [asked, cut3, paid, link, size] <;> grind

/-! ## 26. Many partners at once -/

/-- A group's number `p + qE`, with E² = -1. -/
abbrev Num := Int × Int
def nmul (z w : Num) : Num := (z.1*w.1 - z.2*w.2, z.1*w.2 + z.2*w.1)
def nbar (z : Num) : Num := (z.1, -z.2)
def nsize (z : Num) : Int := z.1*z.1 + z.2*z.2
/-- The amount of a case in which the group's count is k. The count adds the hand (+1 or -1) of every
member that says yes. Each count turns the number by one quarter. -/
def amt (z : Num) (k : Int) : Int :=
  if k % 4 = 0 then z.1 else if k % 4 = 1 then z.2 else if k % 4 = 2 then -z.1 else -z.2

theorem amt_two (z : Num) (k : Int) : amt z (k+2) = - amt z k := by
  have h : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases h with h | h | h | h
  · simp [amt, h, show (k+2) % 4 = 2 by omega]
  · simp [amt, h, show (k+2) % 4 = 3 by omega]
  · simp [amt, h, show (k+2) % 4 = 0 by omega]
  · simp [amt, h, show (k+2) % 4 = 1 by omega]
theorem amt_back (z : Num) (k : Int) : amt z (k-1) = - amt z (k+1) := by
  have := amt_two z (k-1); rw [show k-1+2 = k+1 by omega] at this; omega

theorem amt_mul (z w : Num) (k l : Int) :
    amt z k * amt w l - amt z (k+1) * amt w (l+1) = amt (nmul z w) (k+l) := by
  have hk : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  have hl : l % 4 = 0 ∨ l % 4 = 1 ∨ l % 4 = 2 ∨ l % 4 = 3 := by omega
  rcases hk with h | h | h | h <;> rcases hl with g | g | g | g <;>
    simp [amt, nmul, h, g, Int.add_emod] <;> grind
theorem amt_bar (z w : Num) (k l : Int) :
    amt z k * amt w l + amt z (k+1) * amt w (l+1) = amt (nmul z (nbar w)) (k-l) := by
  have hk : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  have hl : l % 4 = 0 ∨ l % 4 = 1 ∨ l % 4 = 2 ∨ l % 4 = 3 := by omega
  rcases hk with h | h | h | h <;> rcases hl with g | g | g | g <;>
    simp [amt, nmul, nbar, h, g, Int.add_emod, Int.sub_emod] <;> grind

def bit (b : Bool) : Int := if b then 1 else 0
/-- **Inside a group the meeting question is forced.** Two members with hands g, h; k counts the rest. -/
theorem forced_inside (z : Num) (k g h : Int) (hg : g = 1 ∨ g = -1) (hh : h = 1 ∨ h = -1) :
    let f : Two := fun a b => amt z (k + g * bit a + h * bit b)
    Y f = fun a b => -(g*h) * f a b := by
  intro f; funext a b
  have p := amt_two z k; have m := amt_back z k
  have m2 := amt_two z (k-2); rw [show k-2+2 = k by omega] at m2
  have e1 : amt z (k + -1 + -1) = amt z (k-2) := by congr 1; omega
  have e2 : amt z (k + -1) = amt z (k-1) := by congr 1
  have e3 : amt z (k + 1 + 1) = amt z (k+2) := by congr 1; omega
  have e4 : amt z (k + -1 + 1) = amt z k := by congr 1; omega
  have e5 : amt z (k + 1 + -1) = amt z k := by congr 1; omega
  rcases hg with r | r <;> rcases hh with t | t <;> subst r <;> subst t <;>
    cases a <;> cases b <;>
    simp only [f, Y, E1, E2, X1, X2, Z1, Z2, bit, Bool.not_true, Bool.not_false, Bool.false_eq_true,
      ite_false, ite_true, Int.mul_one, Int.mul_zero, Int.add_zero, Int.neg_mul, Int.one_mul,
      Int.neg_neg, Int.neg_zero, e1, e2, e3, e4, e5] <;> omega

/-- **Two groups meet, and become one group.** One member of each asks the meeting question. k and l count
the other members, so the groups can have any size. One reply gives one hand, and the numbers multiply. -/
theorem groups_join (z w : Num) (k l : Int) (a b : Bool) :
    askY (-1) (fun a b => amt z (k + bit a) * amt w (l + bit b)) a b =
      amt (nmul z w) ((k + bit a) + (l + bit b)) := by
  rw [← amt_mul]
  have p := amt_back z (k+1); have q := amt_back w (l+1)
  rw [show k+1-1 = k by omega] at p; rw [show l+1-1 = l by omega] at q
  cases a <;> cases b <;> simp [askY, Y, E1, E2, X1, X2, Z1, Z2, bit, p, q] <;> grind
/-- The other reply: the second group comes in with its hands turned over. -/
theorem groups_join_over (z w : Num) (k l : Int) (a b : Bool) :
    askY 1 (fun a b => amt z (k + bit a) * amt w (l + bit b)) a b =
      amt (nmul z (nbar w)) ((k + bit a) - (l + bit b)) := by
  rw [← amt_bar]
  have p := amt_back z (k+1); have q := amt_back w (l+1)
  rw [show k+1-1 = k by omega] at p; rw [show l+1-1 = l by omega] at q
  cases a <;> cases b <;> simp [askY, Y, E1, E2, X1, X2, Z1, Z2, bit, p, q] <;> grind

/-- **A member leaves.** It asks itself along w, and the rest stay one group. The number divides. -/
theorem member_leaves (z w : Num) (k : Int) :
    w.1 * amt z k + w.2 * amt z (k+1) = amt (nmul z (nbar w)) k := by
  have hk : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases hk with h | h | h | h <;> simp [amt, nmul, nbar, h, Int.add_emod] <;> grind
/-- **Nothing is lost.** Put what left and what stayed together again, and it is the same number. -/
theorem number_kept (z w : Num) : nmul (nmul z (nbar w)) w = (nsize w * z.1, nsize w * z.2) := by
  simp [nmul, nbar, nsize]; constructor <;> grind
/-- The two replies of a joining have the same weight, and so do the two replies of a leaving. -/
theorem always_balanced (z w : Num) : nsize (nmul z w) = nsize z * nsize w ∧
    nsize (nmul z (nbar w)) = nsize z * nsize w ∧
    nsize (nmul z (nbar (-w.2, w.1))) = nsize (nmul z (nbar w)) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [nmul, nbar, nsize] <;> grind
/-- The order in which groups join does not matter. -/
theorem joining_order (z w v : Num) : nmul z w = nmul w z ∧ nmul (nmul z w) v = nmul z (nmul w v) := by
  constructor <;> simp [nmul] <;> constructor <;> grind
/-- **Any member's turn is the whole group's turn.** -/
theorem one_turn (z : Num) (k : Int) (a : Bool) :
    (if a then amt z k else -(amt z (k+1))) = -(amt z (k + bit a + 1)) := by
  cases a
  · simp [bit]
  · have := amt_two z k; simp [bit, show k+1+1 = k+2 by omega, this]

/-- **Order is local.** Meeting questions never disturb each other, even at a shared side. A side's own
question disturbs only the meetings of that side. -/
theorem order_is_local (f : Three) :
    E1' (E2' (E2' (E3' f))) = E2' (E3' (E1' (E2' f))) ∧
    A1 (E2' (E3' f)) = E2' (E3' (A1 f)) ∧ A2 (E2' (E3' f)) = E2' (E3' (A2 f)) ∧
    A1 (E1' (E2' f)) = (fun a b c => -(E1' (E2' (A1 f)) a b c)) ∧
    A2 (E1' (E2' f)) = (fun a b c => -(E1' (E2' (A2 f)) a b c)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> funext a b c <;> cases a <;> cases b <;> cases c <;>
    simp [A1, A2, E1', E2', E3']
/-- A side alone is a group of one: its two amounts are the two parts of its number. -/
theorem alone_is_a_group (z : Num) (a : Bool) : amt z (bit a) = if a then z.2 else z.1 := by
  cases a <;> simp [amt, bit]

/-! ## 27. The meeting, from the shared port -/

/-- A charge as the ports it is on. Ports are named by numbers below n. -/
abbrev Ports := Nat → Bool
def fuse (s t : Ports) : Ports := fun i => s i ^^ t i
def pline (p q : Nat) : Ports := fun i => (i == p) ^^ (i == q)
/-- Shared ports, counted by two. -/
def common : Nat → Ports → Ports → Bool
  | 0, _, _ => false
  | n+1, s, t => common n s t ^^ (s n && t n)

theorem common_symm : ∀ n s t, common n s t = common n t s
  | 0, _, _ => rfl
  | n+1, s, t => by simp only [common, common_symm n s t, Bool.and_comm]
theorem common_fuse : ∀ n s t u, common n (fuse s t) u = (common n s u ^^ common n t u)
  | 0, _, _, _ => rfl
  | n+1, s, t, u => by
    simp only [common, common_fuse n s t u, fuse]
    generalize common n s u = a; generalize common n t u = b
    cases a <;> cases b <;> cases s n <;> cases t n <;> cases u n <;> rfl
theorem common_one : ∀ n p (s : Ports), common n (fun i => i == p) s = (decide (p < n) && s p)
  | 0, p, s => by simp [common]
  | n+1, p, s => by
    simp only [common, common_one n p s]
    by_cases h : n = p
    · subst h; simp
    · have e : (n == p) = false := by simp [h]
      rw [e]
      by_cases k : p < n
      · simp [k, Nat.lt_succ_of_lt k]
      · have : ¬ p < n+1 := by omega
        simp [k, this]
/-- A line meets a charge by its two ports. -/
theorem common_line (n p q : Nat) (hp : p < n) (hq : q < n) (s : Ports) :
    common n (pline p q) s = (s p ^^ s q) := by
  have : pline p q = fuse (fun i => i == p) (fun i => i == q) := rfl
  rw [this, common_fuse, common_one, common_one]; simp [hp, hq]

theorem ne_beq {a b : Nat} (h : a ≠ b) : (a == b) = false := beq_eq_false_iff_ne.mpr h

/-- **Two lines are other exactly when they share one port,** and fusion cancels the shared port. -/
theorem shared_port_is_other (n p q r : Nat) (hp : p < n) (hq : q < n) (pq : p ≠ q) (qr : q ≠ r) (pr : p ≠ r) :
    common n (pline p q) (pline q r) = true ∧ fuse (pline p q) (pline q r) = pline p r := by
  constructor
  · rw [common_line n p q hp hq]; simp [pline, ne_beq pq, ne_beq qr, ne_beq pr]
  · funext i; simp only [fuse, pline]
    cases (i == p) <;> cases (i == q) <;> cases (i == r) <;> rfl
theorem no_shared_port_is_silent (n p q : Nat) (hp : p < n) (hq : q < n) (s : Ports)
    (h1 : s p = false) (h2 : s q = false) : common n (pline p q) s = false := by
  rw [common_line n p q hp hq, h1, h2]; rfl

/-- **The turn by a line exchanges its two ports,** in every charge. So a line stays a line. -/
def exch (p q i : Nat) : Nat := if i = p then q else if i = q then p else i
theorem turn_exchanges (n p q : Nat) (hp : p < n) (hq : q < n) (s : Ports) :
    (if common n (pline p q) s then fuse s (pline p q) else s) = fun i => s (exch p q i) := by
  rw [common_line n p q hp hq]
  funext i
  by_cases a : i = p <;> by_cases b : i = q
  · subst a; subst b; simp [exch]
  · subst a; cases h : s i <;> cases k : s q <;> simp [exch, fuse, pline, b, h, k]
  · subst b; cases h : s i <;> cases k : s p <;> simp [exch, fuse, pline, a, h, k]
  · cases h : s p <;> cases k : s q <;> simp [exch, fuse, pline, a, b, ne_beq a, ne_beq b]

/-- Fusing any number of lines, each held by side 1 or by side 2. -/
inductive Made (S1 S2 : Ports) : Ports → Prop
  | none : Made S1 S2 (fun _ => false)
  | one (p q : Nat) (s : Ports) : Made S1 S2 s → S1 p = true → S1 q = true → Made S1 S2 (fuse (pline p q) s)
  | two (p q : Nat) (s : Ports) : Made S1 S2 s → S2 p = true → S2 q = true → Made S1 S2 (fuse (pline p q) s)
/-- **With no shared port, no fusion of their lines ever crosses.** -/
theorem no_port_no_crossing (n : Nat) (S1 S2 : Ports) (hn1 : ∀ i, S1 i = true → i < n)
    (hn2 : ∀ i, S2 i = true → i < n) (apart : ∀ i, S1 i = true → S2 i = false)
    (p q : Nat) (hp : S1 p = true) (hq : S2 q = true) : ¬ Made S1 S2 (pline p q) := by
  have none1 : ∀ i, S2 i = true → S1 i = false := by
    intro i h; cases k : S1 i
    · rfl
    · rw [apart i k] at h; cases h
  have even : ∀ s, Made S1 S2 s → common n s S1 = false := by
    intro s h
    induction h with
    | none =>
      have : ∀ m, common m (fun _ => false) S1 = false := by
        intro m; induction m with
        | zero => rfl
        | succ m ih => simp [common, ih]
      exact this n
    | one a b s _ ha hb ih => rw [common_fuse, common_line n a b (hn1 a ha) (hn1 b hb), ih, ha, hb]; rfl
    | two a b s _ ha hb ih =>
      rw [common_fuse, common_line n a b (hn2 a ha) (hn2 b hb), ih, none1 a ha, none1 b hb]; rfl
  intro h
  have := even _ h
  rw [common_line n p q (hn1 p hp) (hn2 q hq), hp, none1 q hq] at this; cases this
/-- **With one shared port c, every line across is made:** the line of 1 to c, and the line of 2 from c. -/
theorem port_makes_crossing (S1 S2 : Ports) (c p q : Nat) (c1 : S1 c = true) (c2 : S2 c = true)
    (hp : S1 p = true) (hq : S2 q = true) : Made S1 S2 (pline p q) := by
  have h := Made.one p c _ (Made.two c q _ (Made.none (S1 := S1) (S2 := S2)) c2 hq) hp c1
  have e : fuse (pline p c) (fuse (pline c q) (fun _ => false)) = pline p q := by
    funext i; simp only [fuse, pline]
    cases (i == p) <;> cases (i == q) <;> cases (i == c) <;> rfl
  rw [e] at h; exact h

/-! ### The state is a pairing of ports -/
/-- What stays forced when a question is asked: what was forced and is silent to it. Lines pr and qs are
forced, and pq is asked. Each of the two is other to pq. Their fusion is silent to pq, so it stays. With
pq itself it gives the line rs. -/
theorem rewiring (n p q r s : Nat) (hp : p < n) (hq : q < n)
    (pq : p ≠ q) (pr : p ≠ r) (ps : p ≠ s) (qr : q ≠ r) (qs : q ≠ s) :
    common n (pline p q) (pline p r) = true ∧ common n (pline p q) (pline q s) = true ∧
    common n (pline p q) (fuse (pline p r) (pline q s)) = false ∧
    fuse (pline p q) (fuse (pline p r) (pline q s)) = pline r s := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [common_line n p q hp hq]; simp [pline, ne_beq pq.symm, ne_beq pr, ne_beq qr]
  · rw [common_line n p q hp hq]; simp [pline, ne_beq pq, ne_beq ps, ne_beq qs]
  · rw [common_line n p q hp hq]; simp [fuse, pline, ne_beq pq, ne_beq pq.symm, ne_beq pr, ne_beq ps, ne_beq qr, ne_beq qs]
  · funext i; simp only [fuse, pline]
    cases (i == p) <;> cases (i == q) <;> cases (i == r) <;> cases (i == s) <;> rfl
theorem silent_stays {A : Type} (Q P : (A → Int) → A → Int) (f : A → Int)
    (adds : ∀ g h, Q (fun x => g x + h x) = fun x => Q g x + Q h x)
    (silent : Q (P f) = P (Q f)) (forced : Q f = f) :
    Q (fun x => f x + P f x) = fun x => f x + P f x := by rw [adds, silent, forced]

/-- `m` gives each port its partner. Ask the line pq: p and q become partners, and so do the two they had. -/
def rewire (m : Nat → Nat) (p q i : Nat) : Nat :=
  if i = p then q else if i = q then p else if i = m p then m q else if i = m q then m p else m i
/-- A pairing stays a pairing. So every port is always in exactly one line. -/
theorem stays_a_pairing (m : Nat → Nat) (two : ∀ i, m (m i) = i) (no : ∀ i, m i ≠ i) (p q : Nat)
    (pq : p ≠ q) (new : m p ≠ q) : (∀ i, rewire m p q (rewire m p q i) = i) ∧ ∀ i, rewire m p q i ≠ i := by
  have a := two p; have b := two q; have c := no p; have d := no q
  have e : m q ≠ p := fun h => new (by rw [← h, two])
  have inj : ∀ x y, m x = m y → x = y := fun x y h => by rw [← two x, ← two y, h]
  constructor
  · intro i
    have t := two i; have u := inj i p; have v := inj i q; have w := inj p q
    simp only [rewire]; grind
  · intro i
    have t := two i; have u := inj i p; have v := inj i q; have w := inj p q; have x := no i
    simp only [rewire]; grind
/-- A question joins unlike ports. If every pair is unlike, every pair stays unlike. -/
theorem stays_unlike (k : Nat → Bool) (m : Nat → Nat) (two : ∀ i, m (m i) = i) (h : ∀ i, k (m i) = !(k i))
    (p q : Nat) (pq : k q = !(k p)) : ∀ i, k (rewire m p q i) = !(k i) := by
  intro i; have a := h p; have b := h q; have c := h i
  simp only [rewire]; grind
/-- **No port shared, no line across, ever.** If 1's ports are paired among themselves, and 1 or 2 asks a
line on its own ports, they still are. -/
theorem stays_apart (S1 : Ports) (m : Nat → Nat) (two : ∀ i, m (m i) = i) (h : ∀ i, S1 (m i) = S1 i)
    (p q : Nat) (same : S1 p = S1 q) : ∀ i, S1 (rewire m p q i) = S1 i := by
  intro i; have a := h p; have b := h q; have c := h i
  simp only [rewire]; grind
/-- **One port, two takes, one line across.** 1 holds c: p is paired with c. 2 has q paired with s. Then 2
takes c. Now q holds c, and p, inside 1, is paired with s, inside 2. -/
theorem two_takes (m : Nat → Nat) (c p q s : Nat) (h1 : m c = p) (h2 : m q = s)
    (cp : c ≠ p) (pq : p ≠ q) (cs : c ≠ s) (ps : p ≠ s) (qs : q ≠ s) :
    rewire m c q c = q ∧ rewire m c q p = s ∧ rewire m c q s = p := by
  simp only [rewire]; grind
/-- What neither touches does not move. -/
theorem rest_stands_still (m : Nat → Nat) (p q i : Nat) (a : i ≠ p) (b : i ≠ q) (c : i ≠ m p) (d : i ≠ m q) :
    rewire m p q i = m i := by simp [rewire, a, b, c, d]

/-! ## 28. The two fields and the boundary -/

/-- Everything one pair can make besides a plain amount: x of X, z of Z, e of E. -/
def el (x z e : Int) : M := ⟨z, x - e, x + e, -z⟩
theorem el_is_sum (x z e : Int) : el x z e = sum 1 (sum x X z Z) e E := by
  simp [el, sum, X, Z, E, mul]; omega
/-- The field number. Above zero: the exterior field. Zero: the boundary. Below zero: the interior field. -/
def fieldOf (x z e : Int) : Int := x*x + z*z - e*e
/-- **The field number is the square.** -/
theorem square_is_field (x z e : Int) : mul (el x z e) (el x z e) = sum (fieldOf x z e) one 0 one := by
  simp [el, mul, sum, one, fieldOf]; refine ⟨?_, ?_, ?_⟩ <;> grind

/-- A direction, and the bracket of two: zero with itself, and turned over when the two change places. -/
abbrev Dir := Int × Int
def br (p q : Dir) : Int := p.1*q.2 - p.2*q.1
def on (m : M) (w : Dir) : Dir := (m.a*w.1 + m.b*w.2, m.c*w.1 + m.d*w.2)
theorem bracket_rules (p q : Dir) : br p p = 0 ∧ br q p = -(br p q) := by
  constructor <;> simp [br] <;> grind
/-- `other` on charges is the bracket, counted by two. -/
theorem other_is_bracket (u v : C) :
    B u v = decide ((br (bit u.1, bit u.2) (bit v.1, bit v.2)) % 2 ≠ 0) := by
  obtain ⟨a, b⟩ := u; obtain ⟨c, d⟩ := v; revert a b c d; decide
/-- A port of m is a direction that m keeps. -/
def IsPort (m : M) (w : Dir) : Prop := w ≠ (0, 0) ∧ br w (on m w) = 0

/-- **The interior field has no port.** -/
theorem interior_no_port (x z e : Int) (h : fieldOf x z e < 0) (w : Dir) : ¬ IsPort (el x z e) w := by
  obtain ⟨u, v⟩ := w
  rintro ⟨n, k⟩
  have f : (x+e)*(u*u) - 2*(z*(u*v)) - (x-e)*(v*v) = 0 := by
    have : br (u, v) (on (el x z e) (u, v)) = (x+e)*(u*u) - 2*(z*(u*v)) - (x-e)*(v*v) := by
      simp [br, on, el]; grind
    rw [← this]; exact k
  have g : ((x+e)*u - z*v)*((x+e)*u - z*v) = fieldOf x z e * (v*v) := by simp only [fieldOf]; grind
  have v0 : v = 0 := by
    apply Classical.byContradiction; intro nv
    have p : 0 < v*v := by
      rcases Int.lt_or_gt_of_ne nv with k | k
      · exact Int.mul_pos_of_neg_of_neg k k
      · exact Int.mul_pos k k
    have := Int.mul_neg_of_neg_of_pos h p
    have := sq_nonneg ((x+e)*u - z*v); omega
  subst v0
  have a0 : x + e ≠ 0 := by
    intro a; have : e = -x := by omega
    subst this; have := sq_nonneg z; simp only [fieldOf, Int.neg_mul_neg] at h; omega
  have : (x+e)*(u*u) = 0 := by simpa using f
  rcases Int.mul_eq_zero.mp this with q | q
  · exact a0 q
  · apply n; rcases Int.mul_eq_zero.mp q with q | q <;> simp [q]

/-- The question with the two ports p and q. No right angle is asked for. -/
def quest (p q : Dir) : M := ⟨-(p.1*q.2 + p.2*q.1), 2*(p.1*q.1), -(2*(p.2*q.2)), p.1*q.2 + p.2*q.1⟩
/-- It keeps p and q, one with each sign: yes and no. Its square is the bracket squared. -/
theorem two_ports (p q : Dir) :
    on (quest p q) p = (-(br p q) * p.1, -(br p q) * p.2) ∧
    on (quest p q) q = (br p q * q.1, br p q * q.2) ∧
    mul (quest p q) (quest p q) = sum (br p q * br p q) one 0 one := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [on, quest, br, mul, sum, one] <;> grind
/-- **Two ports are in the exterior field when they differ, and on the boundary when they are one.** Never
in the interior. -/
theorem ports_and_fields (p q : Dir) : 0 ≤ br p q * br p q ∧ (br p q * br p q = 0 ↔ br p q = 0) := by
  refine ⟨sq_nonneg _, fun h => ?_, fun h => by rw [h]; rfl⟩
  rcases Int.mul_eq_zero.mp h with h | h <;> exact h

/-- **The boundary is one part of each field, in equal amounts.** X is exterior and E is interior. -/
theorem boundary_is_equal_amounts (a c : Int) :
    mul (sum a X c E) (sum a X c E) = sum (a*a - c*c) one 0 one := by
  simp [mul, sum, X, E, Z, one]; grind
/-- **The line between the two fields is a question, and its two ports are the two equal mixes.** X with E
is Z. `X - E` gives only the direction is, and `X + E` gives only isn't. X with Z, both exterior, is E,
which has no port. -/
theorem line_across_the_fields : mul X E = Z ∧ mul X Z = E ∧
    (∀ w, on (sum 1 X (-1) E) w = (2*w.2, 0)) ∧ (∀ w, on (sum 1 X 1 E) w = (0, 2*w.1)) ∧
    (∀ u, on Z (u, 0) = (u, 0)) ∧ (∀ v, on Z (0, v) = (0, -v)) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_, ?_⟩ <;> intro w <;> simp [on, sum, X, E, Z, mul] <;> omega

/-- **Open states are interior, and forced states are on the boundary.** Take a state, and put E after it. -/
theorem state_in_field (s : St) :
    mul (sum s.t one 1 (sum s.x X s.z Z)) E = el (-s.z) s.x s.t ∧ fieldOf (-s.z) s.x s.t = -s.gap := by
  constructor
  · simp [mul, sum, one, X, Z, E, el]; omega
  · simp [fieldOf, St.gap]; grind

/-- If the line PQ is forced on f, then Q and P do the same to f. So their difference, one end from each
field, gives nothing: the state is where the two fields are joined. -/
theorem forced_line_joins {A : Type} (P Q : (A → Int) → A → Int) (f : A → Int) (hP : ∀ g, P (P g) = g) :
    P (Q f) = f ↔ Q f = P f := by
  constructor
  · intro h; have := congrArg P h; rwa [hP] at this
  · intro h; rw [h, hP]

/-! ### Two questions, and the field of their meeting -/
def cross (m k : M) : M := sum 1 (mul m k) (-1) (mul k m)
/-- The field number of the meeting of two questions, from the brackets of their ports. -/
theorem meeting_field (p q r s : Dir) :
    mul (cross (quest p q) (quest r s)) (cross (quest p q) (quest r s)) =
      sum (16 * ((br p r * br p s) * (br q r * br q s))) one 0 one := by
  obtain ⟨p1, p2⟩ := p; obtain ⟨q1, q2⟩ := q; obtain ⟨r1, r2⟩ := r; obtain ⟨s1, s2⟩ := s
  simp only [mul, cross, quest, sum, one, br, M.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> grind
/-- **The meeting is on the boundary exactly when the two share a port.** -/
theorem shared_iff_boundary (p q r s : Dir) :
    16 * ((br p r * br p s) * (br q r * br q s)) = 0 ↔
      br p r = 0 ∨ br p s = 0 ∨ br q r = 0 ∨ br q s = 0 := by
  constructor
  · intro h
    have h := (Int.mul_eq_zero.mp h).resolve_left (by decide)
    rcases Int.mul_eq_zero.mp h with h | h <;> rcases Int.mul_eq_zero.mp h with h | h <;> simp [h]
  · rintro (h | h | h | h) <;> simp [h]
/-- X and Z have four different ports, and their meeting is interior: a turn. -/
theorem linked_pair : cross X Z = sum 2 E 0 one ∧ quest (1,0) (0,1) = sum (-1) Z 0 one ∧
    quest (1,1) (1,-1) = sum 2 X 0 one ∧
    (br (1,0) (1,1) * br (1,0) (1,-1)) * (br (0,1) (1,1) * br (0,1) (1,-1)) = -1 := by decide

/-! ### Meeting at a port -/
/-- Every question that has the port (1,0), with the other port at (a,1). -/
def at_port (a : Int) : M := ⟨1, -(2*a), 0, -1⟩
theorem at_port_ports (a : Int) : mul (at_port a) (at_port a) = one ∧ on (at_port a) (1,0) = (1,0) ∧
    on (at_port a) (a,1) = (-a, -1) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [at_port, mul, one, on] <;> omega
/-- What one meeting leaves: a shift along the boundary at that port. -/
def shift (d : Int) : M := ⟨1, 2*d, 0, 1⟩
/-- **Only the difference crosses.** -/
theorem only_the_difference (a b : Int) : mul (at_port a) (at_port b) = shift (a - b) := by
  simp [at_port, mul, shift]; omega
/-- So what both hold in common never shows. -/
theorem common_part_is_private (a b k : Int) :
    mul (at_port (a+k)) (at_port (b+k)) = mul (at_port a) (at_port b) := by
  rw [only_the_difference, only_the_difference]; congr 1; omega
/-- Meetings at one port add up, and do not depend on who was between. -/
theorem meetings_add (a b c d e : Int) : mul (shift d) (shift e) = shift (d + e) ∧
    mul (mul (at_port a) (at_port b)) (mul (at_port b) (at_port c)) = mul (at_port a) (at_port c) := by
  have k : ∀ d e, mul (shift d) (shift e) = shift (d+e) := by intro d e; simp [shift, mul]; omega
  refine ⟨k d e, ?_⟩
  rw [only_the_difference, only_the_difference, only_the_difference, k]; congr 1; omega
/-- **It never comes back.** Repeat the same meeting n times: the shift is n times as big. -/
def again (m : M) : Nat → M | 0 => one | n+1 => mul (again m n) m
theorem never_returns (d : Int) (hd : d ≠ 0) (n : Nat) : again (shift d) n = shift (n*d) ∧
    (again (shift d) n = one → n = 0) := by
  have k : ∀ n : Nat, again (shift d) n = shift (n*d) := by
    intro n; induction n with
    | zero => simp [again, shift, one]
    | succ n ih => rw [again, ih, (meetings_add 0 0 0 (n*d) d).1]; congr 1; push_cast; grind
  refine ⟨k n, fun h => ?_⟩
  rw [k n] at h
  have e : 2*((n:Int)*d) = 0 := congrArg M.b h
  have e : (n:Int)*d = 0 := by omega
  rcases Int.mul_eq_zero.mp e with h | h
  · omega
  · exact absurd h hd
/-- A meeting in the interior does come back: four quarter turns are nothing. -/
theorem interior_returns : again (mul X Z) 4 = one := by decide
/-- At a port, the only direction a real meeting keeps is the port itself. -/
theorem only_the_port_stays (d : Int) (hd : d ≠ 0) (w : Dir) : br w (on (shift d) w) = 0 ↔ w.2 = 0 := by
  obtain ⟨u, v⟩ := w
  have : br (u, v) (on (shift d) (u, v)) = -(2*d)*(v*v) := by simp [br, on, shift]; grind
  rw [this]; constructor
  · intro h; rcases Int.mul_eq_zero.mp h with h | h
    · omega
    · rcases Int.mul_eq_zero.mp h with h | h <;> exact h
  · intro h; simp only at h; subst h; simp
/-- Counted by two, the difference is `other`. -/
theorem difference_is_other (a b : Bool) : decide ((bit a - bit b) % 2 ≠ 0) = (a ^^ b) := by
  cases a <;> cases b <;> decide

/-! ## 29. One law -/

namespace Space
variable (S : Space)
/-- A full state: the forced charges are exactly those that are silent to all forced charges. -/
def Full (F : S.V → Prop) : Prop := ∀ v, F v ↔ ∀ s, F s → S.B v s = false
/-- Ask c. Keep what was forced and is silent to c, and add c. -/
def asked (F : S.V → Prop) (c : S.V) : S.V → Prop := fun v => S.B v c = false ∧ (F v ∨ F (S.add v c))
theorem full_adds {F : S.V → Prop} (h : S.Full F) {a b : S.V} (ha : F a) (hb : F b) : F (S.add a b) := by
  rw [h]; intro s hs; rw [S.linear, (h a).mp ha s hs, (h b).mp hb s hs]; rfl

/-- **The law keeps a state full.** -/
theorem law_keeps_full (F : S.V → Prop) (h : S.Full F) (c : S.V) : S.Full (S.asked F c) := by
  intro v; constructor
  · rintro ⟨vc, hv⟩ s ⟨sc, hs⟩
    have cs : S.B c s = false := by rw [S.symm]; exact sc
    rcases hv with hv | hv <;> rcases hs with hs | hs
    · exact (h v).mp hv s hs
    · have := (h v).mp hv _ hs; rw [S.linear', vc] at this; simpa using this
    · have := (h _).mp hv s hs; rw [S.linear, cs] at this; simpa using this
    · have := (h _).mp hv _ hs
      rw [S.linear, S.linear', S.linear', vc, cs, S.silent] at this; simpa using this
  · intro H
    have vc : S.B v c = false := H c ⟨S.silent c, by
      right; rw [S.add_self, h]; intro s _; rw [S.symm]; exact S.B_zero s⟩
    refine ⟨vc, ?_⟩
    by_cases all : ∀ s, F s → S.B c s = false
    · left; rw [h]; intro s hs
      exact H s ⟨by rw [S.symm]; exact all s hs, .inl hs⟩
    · obtain ⟨s0, n⟩ := Classical.not_forall.mp all
      obtain ⟨h0, n⟩ := Classical.not_imp.mp n
      have n : S.B c s0 = true := by cases k : S.B c s0 <;> simp_all
      have key : ∀ s, F s → S.B v s = (S.B c s && S.B v s0) := by
        intro s hs
        cases k : S.B c s
        · simpa using H s ⟨by rw [S.symm]; exact k, .inl hs⟩
        · have a := S.full_adds h hs h0
          have b : S.B (S.add s s0) c = false := by rw [S.linear, S.symm s, S.symm s0, k, n]; rfl
          have := H _ ⟨b, .inl a⟩
          rw [S.linear'] at this
          cases x : S.B v s <;> cases y : S.B v s0 <;> simp_all
      cases k : S.B v s0
      · left; rw [h]; intro s hs; rw [key s hs, k]; simp
      · right; rw [h]; intro s hs; rw [S.linear, key s hs, k]; simp
/-- **The law is forced.** Any full state that has c in it, and that keeps every forced charge silent to c,
is this one. -/
theorem law_is_forced (F G : S.V → Prop) (h : S.Full F) (hG : S.Full G) (c : S.V) (gc : G c)
    (keeps : ∀ s, F s → S.B s c = false → G s) : ∀ v, G v ↔ S.asked F c v := by
  have A := S.law_keeps_full F h c
  have sub : ∀ v, S.asked F c v → G v := by
    rintro v ⟨vc, hv | hv⟩
    · exact keeps v hv vc
    · have k : S.B (S.add v c) c = false := by rw [S.linear, vc, S.silent]; rfl
      have := S.full_adds hG (keeps _ hv k) gc
      rwa [S.cancel] at this
  intro v; constructor
  · intro gv; rw [A]; intro s hs; exact (hG v).mp gv s (sub s hs)
  · exact sub v
/-- A question is a step exactly when it is not already forced. -/
theorem law_step (F : S.V → Prop) (h : S.Full F) (c : S.V) :
    (∀ v, S.asked F c v ↔ F v) ↔ F c := by
  constructor
  · intro H; rw [← H]
    refine ⟨S.silent c, .inr ?_⟩
    rw [S.add_self, h]; intro s _; rw [S.symm]; exact S.B_zero s
  · intro fc v; constructor
    · rintro ⟨_, hv | hv⟩
      · exact hv
      · have := S.full_adds h hv fc; rwa [S.cancel] at this
    · intro hv; exact ⟨(h v).mp hv c fc, .inl hv⟩
/-- Partners change, as one case of the law: c and d are forced and both other to q, and q is asked. Then
q is forced, and so is the fusion of all three. -/
theorem partners_from_law (F : S.V → Prop) (h : S.Full F) (c d q : S.V) (fc : F c) (fd : F d)
    (a : S.B c q = true) (b : S.B d q = true) :
    S.asked F q q ∧ S.asked F q (S.add (S.add c d) q) ∧ ¬ S.asked F q c := by
  refine ⟨((S.law_step (S.asked F q) (S.law_keeps_full F h q) q).mp ?_), ⟨?_, .inr ?_⟩, ?_⟩
  · intro v; constructor
    · rintro ⟨vc, hv | hv⟩
      · exact hv
      · exact ⟨vc, by have := hv.2; rw [S.cancel] at this; exact this.symm⟩
    · intro hv; exact ⟨hv.1, .inl hv⟩
  · rw [S.linear, S.linear, a, b, S.silent]; rfl
  · rw [S.cancel]; exact S.full_adds h fc fd
  · rintro ⟨k, _⟩; rw [a] at k; cases k
end Space

/-! ### With amounts, on any number of ends -/
/-- A mix of ends, in amounts. `g i` is +1 for an exterior end and -1 for an interior end. -/
abbrev Mix := Nat → Int
def fm (g : Mix) : Nat → Mix → Mix → Int
  | 0, _, _ => 0
  | n+1, u, v => fm g n u v + g n * (u n * v n)
theorem fm_symm (g : Mix) : ∀ n u v, fm g n u v = fm g n v u
  | 0, _, _ => rfl
  | n+1, u, v => by simp only [fm, fm_symm g n u v, Int.mul_comm (u n)]
theorem fm_lin (g : Mix) (a b c : Int) (x y z u : Mix) : ∀ n,
    fm g n (fun i => a * x i + b * y i + c * z i) u = a * fm g n x u + b * fm g n y u + c * fm g n z u
  | 0 => by simp [fm]
  | n+1 => by simp only [fm, fm_lin g a b c x y z u n]; grind
/-- The question with ports v and p (their bracket is 1), acting on a mix. -/
def flip2 (g : Mix) (n : Nat) (v p w : Mix) : Mix := fun i =>
  (-1) * w i + (2 * fm g n w p) * v i + (2 * fm g n w v) * p i
/-- What a meeting at the port v does, when the difference is m. -/
def move (g : Mix) (n : Nat) (v m : Mix) (w : Mix) : Mix := fun i =>
  1 * w i + (-(2 * fm g n w m) - 2 * (fm g n w v * fm g n m m)) * v i + (2 * fm g n w v) * m i
/-- **Only the difference crosses, on any number of ends.** Two questions share the port v. Their other
ports are p and q. One after the other, they do what `p - q` does, and nothing else of p or q shows. -/
theorem only_the_difference_many (g : Mix) (n : Nat) (v p q w : Mix) (vv : fm g n v v = 0)
    (pp : fm g n p p = 0) (qq : fm g n q q = 0) (pv : fm g n p v = 1) (qv : fm g n q v = 1) :
    flip2 g n v p (flip2 g n v q w) = move g n v (fun i => 1 * p i + (-1) * q i + 0 * v i) w := by
  have vp : fm g n v p = 1 := by rw [fm_symm, pv]
  have vq : fm g n v q = 1 := by rw [fm_symm, qv]
  have qp : fm g n q p = fm g n p q := fm_symm g n q p
  have a : ∀ u, fm g n (flip2 g n v q w) u =
      (-1) * fm g n w u + (2 * fm g n w q) * fm g n v u + (2 * fm g n w v) * fm g n q u := by
    intro u; exact fm_lin g _ _ _ w v q u n
  have b : ∀ u, fm g n u (fun i => 1 * p i + (-1) * q i + 0 * v i) = fm g n u p - fm g n u q := by
    intro u; rw [fm_symm, fm_lin, fm_symm g n p u, fm_symm g n q u]; grind
  have c : fm g n (fun i => 1 * p i + (-1) * q i + 0 * v i) (fun i => 1 * p i + (-1) * q i + 0 * v i) =
      -(2 * fm g n p q) := by rw [b, fm_lin, fm_lin, pp, qq, qp, vp, vq]; grind
  rw [b] at c
  funext i
  show (-1) * flip2 g n v q w i + (2 * fm g n (flip2 g n v q w) p) * v i +
    (2 * fm g n (flip2 g n v q w) v) * p i = _
  rw [a, a]; simp only [move, b, vv, qv, vp, qp]; simp only [flip2]; grind
/-- Meetings at one port add their differences. -/
theorem moves_add (g : Mix) (n : Nat) (v m k w : Mix) (vv : fm g n v v = 0) (mv : fm g n m v = 0)
    (kv : fm g n k v = 0) :
    move g n v m (move g n v k w) = move g n v (fun i => 1 * m i + 1 * k i + 0 * v i) w := by
  have vm : fm g n v m = 0 := by rw [fm_symm, mv]
  have vk : fm g n v k = 0 := by rw [fm_symm, kv]
  have km : fm g n k m = fm g n m k := fm_symm g n k m
  have a : ∀ u, fm g n (move g n v k w) u = 1 * fm g n w u +
      (-(2 * fm g n w k) - 2 * (fm g n w v * fm g n k k)) * fm g n v u + (2 * fm g n w v) * fm g n k u := by
    intro u; exact fm_lin g _ _ _ w v k u n
  have b : ∀ u, fm g n u (fun i => 1 * m i + 1 * k i + 0 * v i) = fm g n u m + fm g n u k := by
    intro u; rw [fm_symm, fm_lin, fm_symm g n m u, fm_symm g n k u]; grind
  have c : fm g n (fun i => 1 * m i + 1 * k i + 0 * v i) (fun i => 1 * m i + 1 * k i + 0 * v i) =
      fm g n m m + 2 * fm g n m k + fm g n k k := by rw [b, fm_lin, fm_lin, vm, vk, km]; grind
  rw [b] at c
  funext i
  show 1 * move g n v k w i + (-(2 * fm g n (move g n v k w) m) -
    2 * (fm g n (move g n v k w) v * fm g n m m)) * v i + (2 * fm g n (move g n v k w) v) * m i = _
  rw [a, a]; simp only [vv, kv, vm, km]; simp only [move, b]; grind

/-- The mirror in m, times its size. -/
def mirror (g : Mix) (n : Nat) (m w : Mix) : Mix := fun i =>
  fm g n m m * w i + (-(2 * fm g n w m)) * m i + 0 * w i
/-- **The state after asking is again a state.** Its parts are v, and the mirror in m of everything that was
silent to v. They are all silent to each other. What was silent to m too is kept as it was. -/
theorem asked_is_silent (g : Mix) (n : Nat) (v m w u : Mix) (wv : fm g n w v = 0) (mv : fm g n m v = 0)
    (wu : fm g n w u = 0) :
    fm g n (mirror g n m w) v = 0 ∧ fm g n (mirror g n m w) (mirror g n m u) = 0 ∧
    (fm g n w m = 0 → ∀ i, mirror g n m w i = fm g n m m * w i) := by
  have a0 : ∀ x y, fm g n (mirror g n m x) y =
      fm g n m m * fm g n x y + (-(2 * fm g n x m)) * fm g n m y + 0 * fm g n x y := by
    intro x y; exact fm_lin g _ _ _ x m x y n
  refine ⟨?_, ?_, ?_⟩
  · rw [a0, wv, mv]; simp
  · have a : ∀ x y, fm g n (mirror g n m x) y =
        fm g n m m * fm g n x y + (-(2 * fm g n x m)) * fm g n m y + 0 * fm g n x y := by
      intro x y; exact fm_lin g _ _ _ x m x y n
    rw [a, fm_symm g n w (mirror g n m u), fm_symm g n m (mirror g n m u), a, a, fm_symm g n u w, wu,
      fm_symm g n m w]
    grind
  · intro h i; simp [mirror, h]
/-- **Asking is meeting, again and again.** Let the state hold w, silent to v, and s, with bracket 1 to v.
Meet at v with difference m, k times over. Then:
the second line says that s goes to v, at the rate k²;
the third says that w, freed of the part along s, goes to its mirror in m (and v), at the rate k. -/
theorem asking_is_meeting (g : Mix) (n : Nat) (v m w s : Mix) (k : Int) (wv : fm g n w v = 0)
    (sv : fm g n s v = 1) :
    let km : Mix := fun i => k * m i + 0 * m i + 0 * m i
    let M := fm g n m m
    (∀ i, move g n v km s i = -(2*k*k*M) * v i + k * (2 * m i - 2 * fm g n s m * v i) + s i) ∧
    (∀ i, k * M * move g n v km w i - fm g n w m * move g n v km s i =
      k * (mirror g n m w i + 2 * (fm g n w m * fm g n s m) * v i) - fm g n w m * s i) := by
  intro km M
  have e : ∀ x, fm g n x km = k * fm g n x m := by
    intro x; rw [fm_symm]; simp only [km, fm_lin, fm_symm g n m x]; grind
  have e2 : fm g n km m = k * M := by rw [fm_symm, e]
  constructor <;> intro i <;> simp only [move, mirror, e, e2, wv, sv] <;> simp only [km, M] <;> grind

/-! ## 30. Where the ports come from -/

/-- In one pair, each of the three is the fusion of the other two. So the three are three ends, and also the
three lines between them. Nothing is added. -/
theorem ends_are_lines : plus n1 n2 = n3 ∧ plus n2 n3 = n1 ∧ plus n3 n1 = n2 ∧
    B n1 n2 = true ∧ B n2 n3 = true ∧ B n3 n1 = true := by decide

namespace Space
variable (S : Space)

/-! ### A port is a free question -/
/-- **A free question is other to something in the state. A forced question is other to nothing in it.** -/
theorem port_iff_free (F : S.V → Prop) (h : S.Full F) (c : S.V) :
    (∃ s, F s ∧ S.B c s = true) ↔ ¬ F c := by
  constructor
  · rintro ⟨s, hs, k⟩ fc; rw [(h c).mp fc s hs] at k; cases k
  · intro n; rw [h] at n
    obtain ⟨s, k⟩ := Classical.not_forall.mp n
    obtain ⟨hs, k⟩ := Classical.not_imp.mp k
    exact ⟨s, hs, by cases x : S.B c s <;> simp_all⟩

/-! ### Ends from pairs -/
def fus : List S.V → S.V | [] => S.zero | a :: l => S.add a (fus l)
def odd : List S.V → Bool | [] => false | _ :: l => !(odd l)
/-- What is other to all of a list is other to its fusion exactly when the list has an odd number. -/
theorem other_to_all (x : S.V) : ∀ l, (∀ e ∈ l, S.B x e = true) → S.B x (S.fus l) = S.odd l
  | [], _ => S.B_zero x
  | a :: l, h => by
    rw [fus, S.linear', h a (by simp), other_to_all x l (fun e he => h e (by simp [he]))]; simp [odd]
def AllOther (l : List S.V) : Prop := l.Pairwise (fun a b => S.B a b = true)
theorem member_and_fusion : ∀ l, S.AllOther l → ∀ e ∈ l, S.B e (S.fus l) = !(S.odd l)
  | [], _, e, he => by cases he
  | a :: l, h, e, he => by
    obtain ⟨ha, hl⟩ := List.pairwise_cons.mp h
    rcases List.mem_cons.mp he with r | r
    · subst r; rw [fus, S.linear', S.silent, S.other_to_all e l ha]; simp [odd]
    · rw [fus, S.linear', S.symm e a, ha e r, member_and_fusion l hl e r]; simp [odd]
/-- **Every new pair that is other gives two new ends.** l is a set of ends, all other to each other, an even
number. a and b are other, and silent to all of l. Then there are two more ends, other to all. -/
theorem ends_grow (l : List S.V) (h : S.AllOther l) (even : S.odd l = false) (a b : S.V)
    (ab : S.B a b = true) (sa : ∀ e ∈ l, S.B e a = false) (sb : ∀ e ∈ l, S.B e b = false) :
    S.AllOther (S.add (S.fus l) a :: S.add (S.fus l) b :: l) ∧
    S.odd (S.add (S.fus l) a :: S.add (S.fus l) b :: l) = false := by
  have quiet : ∀ x, (∀ e ∈ l, S.B e x = false) → S.B (S.fus l) x = false := by
    intro x hx
    have : ∀ m : List S.V, (∀ e ∈ m, S.B e x = false) → S.B (S.fus m) x = false := by
      intro m; induction m with
      | nil => intro _; rw [fus, S.symm]; exact S.B_zero x
      | cons c m ih => intro hm; rw [fus, S.linear, hm c (by simp), ih (fun e he => hm e (by simp [he]))]; rfl
    exact this l hx
  have m := S.member_and_fusion l h
  refine ⟨?_, by simp [odd, even]⟩
  refine List.pairwise_cons.mpr ⟨?_, List.pairwise_cons.mpr ⟨?_, h⟩⟩
  · intro e he
    rcases List.mem_cons.mp he with r | r
    · subst r; rw [S.linear, S.linear', S.linear', S.silent, quiet b sb, S.symm a, quiet a sa, ab]; rfl
    · rw [S.symm, S.linear', m e r, sa e r, even]; rfl
  · intro e he; rw [S.symm, S.linear', m e he, sb e he, even]; rfl

/-- The fusion of the ends i < n that s picks. -/
def sel (e : Nat → S.V) (s : Ports) : Nat → S.V
  | 0 => S.zero
  | n+1 => if s n then S.add (sel e s n) (e n) else sel e s n
def every : Ports := fun _ => true
/-- **Other is the count of shared ends.** Let the ends all be other to each other. Then two sets of ends are
other by the ends they share, plus one more if both have an odd number. For lines, and for all even sets, it
is just the shared ends. That was the rule put in at step 29. -/
theorem other_counts_shared_ends (e : Nat → S.V) (n : Nat)
    (h : ∀ i j, i < n → j < n → i ≠ j → S.B (e i) (e j) = true) (s t : Ports) :
    S.B (S.sel e s n) (S.sel e t n) = ((common n s every && common n t every) ^^ common n s t) := by
  have one : ∀ m, m ≤ n → ∀ k, k < n → m ≤ k → ∀ u, S.B (S.sel e u m) (e k) = common m u every := by
    intro m; induction m with
    | zero => intro _ k _ _ u; rw [sel, S.symm]; exact S.B_zero _
    | succ m ih =>
      intro hm k hk mk u
      have i := ih (by omega) k hk (by omega) u
      cases x : u m
      · simp [sel, x, i, common]
      · simp [sel, x, S.linear, i, common, every, h m k (by omega) hk (by omega)]
  have main : ∀ m, m ≤ n → S.B (S.sel e s m) (S.sel e t m) =
      ((common m s every && common m t every) ^^ common m s t) := by
    intro m; induction m with
    | zero => intro _; exact S.B_zero _
    | succ m ih =>
      intro hm
      have i := ih (by omega)
      have a := one m (by omega) m (by omega) (by omega) s
      have b := one m (by omega) m (by omega) (by omega) t
      have c : S.B (e m) (S.sel e t m) = common m t every := by rw [S.symm]; exact b
      have ev : every m = true := rfl
      cases x : s m <;> cases y : t m <;>
        simp only [sel, x, y, common, ev, S.linear, S.linear', i, a, c, S.silent, ite_true, ite_false,
          Bool.false_eq_true] <;>
        generalize common m s every = p <;> generalize common m t every = q <;>
        generalize common m s t = r <;> cases p <;> cases q <;> cases r <;> rfl
  exact main n (Nat.le_refl n)

/-! ### The ports between two expressions -/
/-- **One port comes off.** a is held by one expression and b by the other, and they are other. Every other
charge x of the first can be made silent to b by fusing a in, and every y of the second silent to a. What is
left between x and y no longer has anything to do with a and b. -/
theorem port_comes_off (a b : S.V) (ab : S.B a b = true) (x y : S.V) :
    let x' := if S.B x b then S.add x a else x
    let y' := if S.B a y then S.add y b else y
    S.B x' b = false ∧ S.B a y' = false ∧ S.B x' y' = (S.B x y ^^ (S.B x b && S.B a y)) := by
  cases p : S.B x b <;> cases q : S.B a y <;> simp [S.linear, S.linear', p, q, ab]

/-! ### How an expression comes to hold a port -/
/-- **A port passes on.** a and c are silent. b is other to both. Let b act on a. Now a is other to c. -/
theorem port_passes (a b c : S.V) (ab : S.B b a = true) (bc : S.B b c = true) (ac : S.B a c = false) :
    S.B (S.turn b a) c = true := by rw [S.B_turn, ac, ab, bc]; rfl
/-- x can become this, by any number of turns by members of H or of G. -/
inductive Becomes (H G : S.V → Prop) (x : S.V) : S.V → Prop
  | start : Becomes H G x x
  | byH (y a : S.V) : Becomes H G x y → H a → Becomes H G x (S.turn a y)
  | byG (y a : S.V) : Becomes H G x y → G a → Becomes H G x (S.turn a y)
/-- **No port comes from silence.** If H is silent to G, and x is silent to G, then x stays silent to G, for
any number of turns by any of them. -/
theorem no_port_from_silence (H G : S.V → Prop) (hg : ∀ a, H a → ∀ g, G g → S.B a g = false) (x : S.V)
    (hx : ∀ g, G g → S.B x g = false) : ∀ y, S.Becomes H G x y → ∀ g, G g → S.B y g = false := by
  intro y h
  induction h with
  | start => exact hx
  | byH y a _ ha ih => intro g gg; rw [S.B_turn, ih g gg, hg a ha g gg]; simp
  | byG y a _ ga ih =>
    intro g gg
    have : S.B a y = false := by rw [S.symm]; exact ih a ga
    rw [S.B_turn, ih g gg, this]; rfl
/-- If nothing is other to anything, nothing ever moves. -/
theorem all_silent_all_still (h : ∀ a b, S.B a b = false) (a x : S.V) : S.turn a x = x := by
  simp [turn, h]
end Space

/-- A line between two ends that are other is a question exactly when the ends are of unlike kind. -/
theorem kind_rule (n : Nat) (p q : Many) (h : BB n p q = true) :
    own n (padd p q) = false ↔ own n p ≠ own n q := by
  rw [own_add, h]; cases own n p <;> cases own n q <;> simp

/-- **Every question has its two ports in it.** If T² is k², then each column of `T + k` is a direction that
T keeps, and each column of `T - k` is one that T turns over. -/
theorem ports_are_in_the_question (x z e k : Int) (h : fieldOf x z e = k*k) :
    mul (el x z e) (sum 1 (el x z e) k one) = sum k (sum 1 (el x z e) k one) 0 one ∧
    mul (el x z e) (sum 1 (el x z e) (-k) one) = sum (-k) (sum 1 (el x z e) (-k) one) 0 one := by
  simp only [fieldOf] at h
  constructor <;> simp [mul, el, sum, one] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

/-! ## 31. Can a new pair arise from inside -/
namespace Space
variable (S : Space)

theorem add_mid (a b c d : S.V) : S.add (S.add a b) (S.add c d) = S.add (S.add a c) (S.add b d) := by
  rw [S.assoc, ← S.assoc b c d, S.comm b c, S.assoc c b d, ← S.assoc]
theorem sel_fuse (e : Nat → S.V) (s t : Ports) : ∀ n,
    S.add (S.sel e s n) (S.sel e t n) = S.sel e (fuse s t) n
  | 0 => S.add_zero S.zero
  | n+1 => by
    have ih := sel_fuse e s t n
    cases x : s n <;> cases y : t n
    · simp [sel, fuse, x, y, ← ih]
    · simp [sel, fuse, x, y, ← ih, S.assoc]
    · simp only [sel, fuse, x, y, ← ih]
      simp only [ite_true, ite_false, Bool.false_eq_true, Bool.xor_false]
      rw [S.assoc, S.comm (e n), ← S.assoc]
    · simp only [sel, fuse, x, y, ← ih]
      simp only [ite_true, ite_false, Bool.false_eq_true, Bool.xor_self]
      rw [S.add_mid, S.add_self, S.add_zero]
/-- x is a fusion of some of the first m things. -/
def Inside (e : Nat → S.V) (m : Nat) (x : S.V) : Prop := ∃ s, x = S.sel e s m
theorem inside_add (e : Nat → S.V) (m : Nat) (x y : S.V) (hx : S.Inside e m x) (hy : S.Inside e m y) :
    S.Inside e m (S.add x y) := by
  obtain ⟨s, rfl⟩ := hx; obtain ⟨t, rfl⟩ := hy; exact ⟨fuse s t, S.sel_fuse e s t m⟩
/-- **What is made from inside is inside.** A turn of one by another gives nothing outside their fusions. -/
theorem turn_stays_inside (e : Nat → S.V) (m : Nat) (a x : S.V) (ha : S.Inside e m a) (hx : S.Inside e m x) :
    S.Inside e m (S.turn a x) := by
  unfold turn; split
  · exact S.inside_add e m x a hx ha
  · exact hx

/-- Things that can each be told apart by a test of their own: v i is other to w i, and silent to every other
w j. If they are all fusions of m things, there are at most m of them. -/
theorem no_more_than_put_in (e : Nat → S.V) : ∀ m (J : List Nat) (v w : Nat → S.V), J.Nodup →
    (∀ i ∈ J, S.Inside e m (v i)) → (∀ i ∈ J, ∀ j ∈ J, S.B (v i) (w j) = decide (i = j)) → J.length ≤ m
  | 0, J, v, w, _, hin, hB => by
    cases J with
    | nil => simp
    | cons i J =>
      obtain ⟨s, h⟩ := hin i (by simp)
      have := hB i (by simp) i (by simp)
      rw [h, sel, S.symm, S.B_zero] at this; simp at this
  | m+1, J, v, w, nd, hin, hB => by
    by_cases all : ∀ i ∈ J, S.Inside e m (v i)
    · exact Nat.le_succ_of_le (no_more_than_put_in e m J v w nd all hB)
    · obtain ⟨p, n⟩ := Classical.not_forall.mp all
      obtain ⟨hp, n⟩ := Classical.not_imp.mp n
      have form : ∀ i ∈ J, S.Inside e m (v i) ∨ S.Inside e m (S.add (v i) (v p)) := by
        intro i hi
        obtain ⟨s, hs⟩ := hin i hi; obtain ⟨t, ht⟩ := hin p hp
        have tm : t m = true := by
          cases k : t m
          · exact absurd ⟨t, by rw [ht]; simp [sel, k]⟩ n
          · rfl
        cases k : s m
        · left; exact ⟨s, by rw [hs]; simp [sel, k]⟩
        · right; refine ⟨fuse s t, ?_⟩
          rw [hs, ht, S.sel_fuse]; simp [sel, fuse, k, tm]
      let v' : Nat → S.V := fun i =>
        @ite _ (S.Inside e m (v i)) (Classical.propDecidable _) (v i) (S.add (v i) (v p))
      have k := no_more_than_put_in e m (J.erase p) v' w (nd.erase p) (by
          intro i hi
          have hi' := (List.Nodup.mem_erase_iff nd).mp hi
          simp only [v']; split
          · next h => exact h
          · next h => exact (form i hi'.2).resolve_left h) (by
          intro i hi j hj
          have hi' := (List.Nodup.mem_erase_iff nd).mp hi
          have hj' := (List.Nodup.mem_erase_iff nd).mp hj
          simp only [v']; split
          · exact hB i hi'.2 j hj'.2
          · rw [S.linear, hB i hi'.2 j hj'.2, hB p hp j hj'.2]
            have : ¬ p = j := fun h => hj'.1 h.symm
            simp [this])
      rw [List.length_erase_of_mem hp] at k
      have := List.length_pos_of_mem hp
      omega

/-- **The number of pairs is fixed.** a i and b i are k pairs: other to each other, and silent to all the rest.
If all of them are made from m things, then 2k is at most m. -/
theorem pairs_are_fixed (e : Nat → S.V) (m k : Nat) (a b : Nat → S.V)
    (ha : ∀ i, i < k → S.Inside e m (a i)) (hb : ∀ i, i < k → S.Inside e m (b i))
    (ab : ∀ i j, i < k → j < k → S.B (a i) (b j) = decide (i = j))
    (aa : ∀ i j, i < k → j < k → S.B (a i) (a j) = false)
    (bb : ∀ i j, i < k → j < k → S.B (b i) (b j) = false) : 2 * k ≤ m := by
  let v : Nat → S.V := fun i => if i < k then a i else b (i - k)
  let w : Nat → S.V := fun i => if i < k then b i else a (i - k)
  have := S.no_more_than_put_in e m (List.range (2*k)) v w List.nodup_range (by
      intro i hi; have hi := List.mem_range.mp hi
      simp only [v]; split
      · next h => exact ha i h
      · exact hb _ (by omega)) (by
      intro i hi j hj; have hi := List.mem_range.mp hi; have hj := List.mem_range.mp hj
      simp only [v, w]
      by_cases p : i < k <;> by_cases q : j < k <;> simp only [p, q, ite_true, ite_false]
      · exact ab i j p q
      · rw [aa i _ p (by omega)]; have : i ≠ j := by omega
        simp [this]
      · rw [bb _ j (by omega) q]; have : i ≠ j := by omega
        simp [this]
      · rw [S.symm, ab _ _ (by omega) (by omega)]
        by_cases r : i = j
        · subst r; simp
        · have : j - k ≠ i - k := by omega
          simp [r, this])
  simpa using this

/-- If one acts on all, nothing between them changes. If b acts on a and not on c, their comparison can. -/
theorem on_all_or_on_one (a b c : S.V) :
    S.B (S.turn b a) (S.turn b c) = S.B a c ∧ S.B (S.turn b a) c = (S.B a c ^^ (S.B b a && S.B b c)) :=
  ⟨S.turn_keeps b a c, S.B_turn b a c⟩
/-- **A bare port stays bare by one's own steps.** a is silent to all the expression has. Its own turns never
move a, and never make it other to anything it has. -/
theorem own_steps_make_no_pair (A : S.V → Prop) (a : S.V) (bare : ∀ x, A x → S.B x a = false) (x y : S.V)
    (hx : A x) (hy : A y) : S.turn x a = a ∧ S.B (S.turn x y) a = false := by
  constructor
  · simp [turn, bare x hx]
  · rw [S.B_turn, bare y hy, bare x hx]; simp

/-- **One new answer, one old one lost.** Ask a free c. Of the forced charges, those other to c go. But any two
of those, fused, stay. So exactly one independent answer is lost, and one is gained. -/
theorem one_in_one_out (F : S.V → Prop) (h : S.Full F) (c s t : S.V) (hs : F s) (ht : F t)
    (sc : S.B s c = true) (tc : S.B t c = true) :
    ¬ S.asked F c s ∧ S.asked F c (S.add s t) ∧ S.asked F c c := by
  refine ⟨?_, ⟨?_, .inl (S.full_adds h hs ht)⟩, ⟨S.silent c, .inr ?_⟩⟩
  · rintro ⟨k, _⟩; rw [sc] at k; cases k
  · rw [S.linear, sc, tc]; rfl
  · rw [S.add_self, h]; intro s _; rw [S.symm]; exact S.B_zero s

/-- **A pair can be cut off.** a and b are other. Every x is some of a and b, fused with a rest that is silent
to both. So whoever holds a pair can be cut into two that are silent to each other. -/
theorem cut_off_a_pair (a b x : S.V) (ab : S.B a b = true) :
    let r := S.add (if S.B x b then S.add x a else x) (if S.B x a then b else S.zero)
    S.B r a = false ∧ S.B r b = false := by
  have ba : S.B b a = true := by rw [S.symm]; exact ab
  have za : S.B S.zero a = false := by rw [S.symm]; exact S.B_zero a
  have zb : S.B S.zero b = false := by rw [S.symm]; exact S.B_zero b
  cases p : S.B x b <;> cases q : S.B x a <;> simp [S.linear, p, q, ab, ba, za, zb, S.silent]
end Space

end Obl

#print axioms Obl.Query.deterministic
#print axioms Obl.recover_iff
#print axioms Obl.force_unique
#print axioms Obl.Space.turn_turn
#print axioms Obl.Space.turn_keeps
#print axioms Obl.Space.same_result
#print axioms Obl.Space.crossing
#print axioms Obl.Space.who_acts
#print axioms Obl.Space.no_member_acts
#print axioms Obl.Space.fusion_swaps
#print axioms Obl.Space.idle_allowed
#print axioms Obl.idle_or_turn
#print axioms Obl.one_change
#print axioms Obl.sign_from_truth_tables
#print axioms Obl.superposed_question
#print axioms Obl.right_angles
#print axioms Obl.pass_Z
#print axioms Obl.balanced
#print axioms Obl.balanced_is_turn
#print axioms Obl.Expr.present_is_enough
#print axioms Obl.Expr.same_futures_step
#print axioms Obl.Expr.least_state
#print axioms Obl.Expr.inside_stays_inside
#print axioms Obl.odds_look_alike
#print axioms Obl.difference_returns
#print axioms Obl.odds_are_not_the_state
#print axioms Obl.other_is_forced
#print axioms Obl.comparison_is_forced
#print axioms Obl.order_is_otherness
#print axioms Obl.failure
#print axioms Obl.forced_iff
#print axioms Obl.balanced_iff
#print axioms Obl.step_iff_free
#print axioms Obl.questions_commute
#print axioms Obl.question_once
#print axioms Obl.Space.silent_turns_commute
#print axioms Obl.Space.other_turns_differ
#print axioms Obl.Space.order_matters_iff
#print axioms Obl.orders_differ_by_one_sign
#print axioms Obl.gap_is_failure
#print axioms Obl.cone
#print axioms Obl.ray_on_cone
#print axioms Obl.overlap_squared
#print axioms Obl.forced_then_balanced
#print axioms Obl.turning_keeps
#print axioms Obl.quarter
#print axioms Obl.leaning_multiplies
#print axioms Obl.gap_is_self_otherness
#print axioms Obl.evidence
#print axioms Obl.evidence_keeps
#print axioms Obl.push_keeps
#print axioms Obl.forgetting
#print axioms Obl.hidden_part
#print axioms Obl.told_part
#print axioms Obl.one_side_other
#print axioms Obl.joint_silent
#print axioms Obl.both_alone
#print axioms Obl.both_together
#print axioms Obl.shared_forced
#print axioms Obl.each_side_balanced
#print axioms Obl.two_ways
#print axioms Obl.no_list
#print axioms Obl.alone_changes_nothing_there
#print axioms Obl.asking_there_shows_nothing_here
#print axioms Obl.same_gap
#print axioms Obl.beside_no_link
#print axioms Obl.no_link_beside
#print axioms Obl.alone_keeps_link
#print axioms Obl.across_twice
#print axioms Obl.meeting_links
#print axioms Obl.message
#print axioms Obl.acts_back
#print axioms Obl.both_directions
#print axioms Obl.shared_is_made
#print axioms Obl.read_together
#print axioms Obl.seen_by_neither
#print axioms Obl.four_apart
#print axioms Obl.full_link_is_exclusive
#print axioms Obl.asking_breaks_link
#print axioms Obl.gap_is_links
#print axioms Obl.links_nonneg
#print axioms Obl.closed_is_unlinked
#print axioms Obl.three_way
#print axioms Obl.pair_is_lean
#print axioms Obl.shared_out
#print axioms Obl.two_plus_two
#print axioms Obl.link_after_asking
#print axioms Obl.alone_keeps_three
#print axioms Obl.cannot_unlink
#print axioms Obl.others_meet
#print axioms Obl.wire_joins
#print axioms Obl.ask_X_keeps_port
#print axioms Obl.ask_Z_ends_port
#print axioms Obl.port3_is_three_way
#print axioms Obl.one3_is_in_pairs
#print axioms Obl.links_compose
#print axioms Obl.carry_table
#print axioms Obl.carry_back
#print axioms Obl.crosses_whole
#print axioms Obl.no_copy
#print axioms Obl.right_angle_iff
#print axioms Obl.both_on_every_pair
#print axioms Obl.no_link_without_the_message
#print axioms Obl.ask_X_other_reply
#print axioms Obl.finding_tells_nothing
#print axioms Obl.square_is_own_change
#print axioms Obl.no_unit_alone
#print axioms Obl.no_third_alone
#print axioms Obl.the_unit
#print axioms Obl.third_axis
#print axioms Obl.third_axis_unique
#print axioms Obl.sphere
#print axioms Obl.gap_is_third
#print axioms Obl.hand_is_hidden
#print axioms Obl.own_turn
#print axioms Obl.meeting_turns
#print axioms Obl.paid_two
#print axioms Obl.agreed_unit
#print axioms Obl.after_third_question
#print axioms Obl.three_floor
#print axioms Obl.shares_settled
#print axioms Obl.paid_has_no_pair
#print axioms Obl.five_axes
#print axioms Obl.own_add
#print axioms Obl.BB_add
#print axioms Obl.marks_pay_nothing
#print axioms Obl.six_cannot
#print axioms Obl.one_axis_per_state
#print axioms Obl.state_is_its_question
#print axioms Obl.open_trade
#print axioms Obl.meeting_question_links
#print axioms Obl.own_question_unlinks
#print axioms Obl.each_opens_the_other
#print axioms Obl.choice_is_private
#print axioms Obl.same_direction_there
#print axioms Obl.along_the_lean
#print axioms Obl.a_third_joins
#print axioms Obl.one_leaves
#print axioms Obl.amt_two
#print axioms Obl.amt_back
#print axioms Obl.amt_mul
#print axioms Obl.amt_bar
#print axioms Obl.forced_inside
#print axioms Obl.groups_join
#print axioms Obl.groups_join_over
#print axioms Obl.member_leaves
#print axioms Obl.number_kept
#print axioms Obl.always_balanced
#print axioms Obl.joining_order
#print axioms Obl.one_turn
#print axioms Obl.order_is_local
#print axioms Obl.alone_is_a_group
#print axioms Obl.common_symm
#print axioms Obl.common_fuse
#print axioms Obl.common_one
#print axioms Obl.common_line
#print axioms Obl.ne_beq
#print axioms Obl.shared_port_is_other
#print axioms Obl.no_shared_port_is_silent
#print axioms Obl.turn_exchanges
#print axioms Obl.no_port_no_crossing
#print axioms Obl.port_makes_crossing
#print axioms Obl.rewiring
#print axioms Obl.silent_stays
#print axioms Obl.stays_a_pairing
#print axioms Obl.stays_unlike
#print axioms Obl.stays_apart
#print axioms Obl.two_takes
#print axioms Obl.rest_stands_still
#print axioms Obl.el_is_sum
#print axioms Obl.square_is_field
#print axioms Obl.bracket_rules
#print axioms Obl.other_is_bracket
#print axioms Obl.interior_no_port
#print axioms Obl.two_ports
#print axioms Obl.ports_and_fields
#print axioms Obl.boundary_is_equal_amounts
#print axioms Obl.line_across_the_fields
#print axioms Obl.state_in_field
#print axioms Obl.forced_line_joins
#print axioms Obl.meeting_field
#print axioms Obl.shared_iff_boundary
#print axioms Obl.linked_pair
#print axioms Obl.at_port_ports
#print axioms Obl.only_the_difference
#print axioms Obl.common_part_is_private
#print axioms Obl.meetings_add
#print axioms Obl.never_returns
#print axioms Obl.interior_returns
#print axioms Obl.only_the_port_stays
#print axioms Obl.difference_is_other
#print axioms Obl.Space.full_adds
#print axioms Obl.Space.law_keeps_full
#print axioms Obl.Space.law_is_forced
#print axioms Obl.Space.law_step
#print axioms Obl.Space.partners_from_law
#print axioms Obl.fm_symm
#print axioms Obl.fm_lin
#print axioms Obl.only_the_difference_many
#print axioms Obl.moves_add
#print axioms Obl.asked_is_silent
#print axioms Obl.asking_is_meeting
#print axioms Obl.ends_are_lines
#print axioms Obl.Space.port_iff_free
#print axioms Obl.Space.other_to_all
#print axioms Obl.Space.member_and_fusion
#print axioms Obl.Space.ends_grow
#print axioms Obl.Space.other_counts_shared_ends
#print axioms Obl.Space.port_comes_off
#print axioms Obl.Space.port_passes
#print axioms Obl.Space.no_port_from_silence
#print axioms Obl.Space.all_silent_all_still
#print axioms Obl.kind_rule
#print axioms Obl.ports_are_in_the_question
#print axioms Obl.Space.add_mid
#print axioms Obl.Space.sel_fuse
#print axioms Obl.Space.inside_add
#print axioms Obl.Space.turn_stays_inside
#print axioms Obl.Space.no_more_than_put_in
#print axioms Obl.Space.pairs_are_fixed
#print axioms Obl.Space.on_all_or_on_one
#print axioms Obl.Space.own_steps_make_no_pair
#print axioms Obl.Space.one_in_one_out
#print axioms Obl.Space.cut_off_a_pair
