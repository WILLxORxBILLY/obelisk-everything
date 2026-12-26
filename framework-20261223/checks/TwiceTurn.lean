/-! # What a turn done twice leaves (steps 26a, 26c, 26d): the sign bit and whether a turn fired.
Lean 4.15.0 core, no Mathlib. From the third pass of the Pusey session, Dec 26, 2026; see `related/Pusey-third.md`. -/

section Words
variable {E : Type} (mul : E → E → E)

/-- **Twice leaves exactly the order sign.** `U` acts on words as a turn: it keeps products, it leaves its
own actor `t` alone (silence does nothing), it sends the other word `x` to `t·x`, and it keeps the central
square `x·x`. `ω` is the trace that order leaves between `x` and `t`: `x·t = ω·(t·x)`. Then `U (U x) = ω·x`. -/
theorem twice_leaves_the_sign
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one : E) (one_mul : ∀ a, mul one a = a)
    (cancel : ∀ a b c, mul a c = mul b c → a = b)
    (ω : E) (ωc : ∀ g, mul ω g = mul g ω) (ω2 : mul ω ω = one)
    (U : E → E) (hom : ∀ g h, U (mul g h) = mul (U g) (U h))
    (t x : E) (own : U t = t) (acts : U x = mul t x) (keeps : U (mul x x) = mul x x)
    (trace : mul x t = mul ω (mul t x)) :
    U (U x) = mul ω x := by
  have h1 : mul (mul t x) (mul t x) = mul x x := by rw [← keeps, hom, acts]
  have h2 : mul (mul ω (mul t t)) (mul x x) = mul one (mul x x) := by
    have e : mul (mul t x) (mul t x) = mul (mul ω (mul t t)) (mul x x) := by
      calc mul (mul t x) (mul t x) = mul t (mul (mul x t) x) := by rw [assoc t x, ← assoc x t x]
        _ = mul t (mul ω (mul t (mul x x))) := by rw [trace, assoc ω, assoc t x x]
        _ = mul (mul ω (mul t t)) (mul x x) := by rw [← assoc t ω, ← ωc t, assoc ω t, assoc ω, assoc t t]
    rw [one_mul, ← e, h1]
  have h3 : mul ω (mul t t) = one := cancel _ _ _ h2
  have h4 : mul t t = ω := by
    have := congrArg (mul ω) h3
    rw [← assoc, ω2, one_mul] at this
    rw [this, ωc, one_mul]
  rw [acts, hom, own, acts, ← assoc, h4]

/-- Four times leaves nothing. -/
theorem four_times_nothing (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one : E)
    (one_mul : ∀ a, mul one a = a) (ω : E) (ω2 : mul ω ω = one) (U : E → E)
    (hom : ∀ g h, U (mul g h) = mul (U g) (U h)) (fixω : U ω = ω) (x : E) (tw : U (U x) = mul ω x) :
    U (U (U (U x))) = x := by
  rw [tw, hom, hom, fixω, fixω, tw, ← assoc, ω2, one_mul]

/-- `n` turns by the same actor. -/
def rep (U : E → E) : Nat → E → E
  | 0, x => x
  | n + 1, x => U (rep U n x)

/-- **One turn, repeated, reads the quarter turn.** Any reading `σ` that the order sign flips obeys
`s (i+2) = not (s i)` along the run, which is the law 0,0,1,1. -/
theorem one_turn_reads_the_quarter_turn (ω : E) (U : E → E)
    (hom : ∀ g h, U (mul g h) = mul (U g) (U h)) (fixω : U ω = ω) (x : E) (tw : U (U x) = mul ω x)
    (σ : E → Bool) (flip : ∀ g, σ (mul ω g) = !σ g) (i : Nat) :
    σ (rep U (i + 2) x) = !σ (rep U i x) := by
  have h : ∀ i, rep U (i + 2) x = mul ω (rep U i x) := by
    intro i
    induction i with
    | zero => exact tw
    | succ n ih =>
      show U (rep U (n + 2) x) = _
      rw [ih, hom, fixω]; rfl
  rw [h, flip]

/-- **Exact names and a sign cannot both hold.** Suppose the crossing law holds as an equality of actions
when turns are named by labels alone: `Ua Ub = Uc Ua` and `Ua Uc = Ub Ua`, where the turn by `a` carries the
label of `b` to that of `c` and back. Then the trace that a double turn leaves on the word `Ub a` is nothing. -/
theorem exact_names_leave_no_sign (ω a : E) (Ua Ub Uc : E → E)
    (n1 : ∀ x, Ua (Ub x) = Uc (Ua x)) (n2 : ∀ x, Ua (Uc x) = Ub (Ua x)) (own : Ua a = a)
    (tw : Ua (Ua (Ub a)) = mul ω (Ub a)) : mul ω (Ub a) = Ub a := by
  rw [← tw, n1, own, n2, own]
/-- **Who acts on whom.** Let `g` be a renaming that swaps the words `a` and `x` and leaves the centre alone,
and let the turn by `x` be the renamed turn by `a`. On labels the two turns give the same item. On words the
item from "x acts on a" is the order sign times the item from "a acts on x". -/
theorem roles_differ_by_the_sign (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (ω k a x : E) (ωc : ∀ h, mul ω h = mul h ω) (Ua Ux g : E → E)
    (gh : ∀ p q, g (mul p q) = mul (g p) (g q)) (ga : g a = x) (gx : g x = a) (gk : g k = k)
    (renamed : ∀ y, Ux (g y) = g (Ua y)) (acts : Ua x = mul k (mul a x))
    (trace : mul x a = mul ω (mul a x)) :
    Ux a = mul ω (Ua x) := by
  have h := renamed x
  rw [gx, acts, gh, gk, gh, ga, gx, trace, ← assoc, ← ωc k, assoc] at h
  rw [h, acts]
end Words

/-! ## One bit for each connected piece of who can turn whom -/
section Pieces
variable {V : Type} (add : V → V → V) (B w : V → V → Bool)
def T' (a x : V) : V := if B x a then add x a else x

/-- Two admitted actors that are other to each other share the bit. Only their own two turns are used. -/
theorem others_share_the_bit
    (Bsymm : ∀ x y, B x y = B y x) (wsymm : ∀ x y, w x y = w y x)
    (wadd : ∀ x y z, w (add x y) z = xor (w x z) (w y z)) (wself : ∀ x, w x x = false)
    (a b : V) (ab : B a b = true)
    (ia : ∀ x y, w (T' add B a x) (T' add B a y) = w x y)
    (ib : ∀ x y, w (T' add B b x) (T' add B b y) = w x y) :
    (∀ x, w x a = (w a b && B x a)) ∧ (∀ x, w x b = (w a b && B x b)) := by
  have wadd' : ∀ x y z, w x (add y z) = xor (w x y) (w x z) := by
    intro x y z; rw [wsymm, wadd, wsymm y, wsymm z]
  have s1 : ∀ c, (∀ x y, w (T' add B c x) (T' add B c y) = w x y) → ∀ x y, B y c = true →
      w x c = (w y c && B x c) := by
    intro c inv x y hy
    have h := inv x y
    unfold T' at h
    rw [if_pos hy] at h
    cases hx : B x c
    · rw [hx, if_neg (by decide), wadd'] at h
      revert h; cases w x y <;> cases w x c <;> simp
    · rw [hx, if_pos rfl, wadd, wadd', wadd', wself, wsymm c y] at h
      revert h; cases w x y <;> cases w x c <;> cases w y c <;> simp
  refine ⟨fun x => ?_, fun x => ?_⟩
  · rw [s1 a ia x b (by rw [Bsymm]; exact ab), wsymm b a]
  · exact s1 b ib x a ab

/-- Reachable through admitted actors, each other to the next. -/
inductive Piece (A : V → Prop) : V → V → Prop
  | here (a : V) : A a → Piece A a a
  | step {a b c : V} : Piece A a b → A c → B b c = true → Piece A a c

/-- Along a connected piece of the admitted actors the bit is the same: `w x a = (c && B x a)` with one `c`. -/
theorem one_bit_per_piece
    (Bsymm : ∀ x y, B x y = B y x) (wsymm : ∀ x y, w x y = w y x)
    (wadd : ∀ x y z, w (add x y) z = xor (w x z) (w y z)) (wself : ∀ x, w x x = false)
    (A : V → Prop) (inv : ∀ a, A a → ∀ x y, w (T' add B a x) (T' add B a y) = w x y)
    (a : V) (c : Bool) (ha : ∀ x, w x a = (c && B x a)) (b : V) (h : Piece B A a b) (hAa : A a)
    (hne : ∃ y, B y a = true) : A b ∧ (∀ x, w x b = (c && B x b)) ∧ ∃ y, B y b = true := by
  induction h with
  | here _ => exact ⟨hAa, ha, hne⟩
  | @step b d _ hd hbd ih =>
    obtain ⟨hAb, hb, _⟩ := ih
    obtain ⟨_, h2⟩ := others_share_the_bit add B w Bsymm wsymm wadd wself b d hbd (inv b hAb) (inv d hd)
    refine ⟨hd, fun x => ?_, b, hbd⟩
    have hc : w b d = c := by rw [wsymm, hb d, Bsymm, hbd, Bool.and_true]
    rw [h2 x, hc]
end Pieces

#print axioms twice_leaves_the_sign
#print axioms four_times_nothing
#print axioms one_turn_reads_the_quarter_turn
#print axioms exact_names_leave_no_sign
#print axioms roles_differ_by_the_sign
#print axioms others_share_the_bit
#print axioms one_bit_per_piece
