/-
Time.lean -- what the start alone fixes about before and after, and what must be supplied. Lean 4.15.0 core only. No `sorry`. Imports Now.
1. `before_iff`      of two made things a, b: a is done before b in EVERY run that leaves nothing out, one act at a time, exactly when a went into the making of b. `either_first`: else both orders happen.
2. `depth_is_least`  of all clocks that put a thing after its makers, depth is the least; and it is the only one in which nothing waits (`none_waits`).
3. `what_gets_made`  if any two others that are there get compared sooner or later, what is ever there is exactly what can be made of the start. No other premise. `something_iff`: something is made exactly when two start items are other.
4. `two_steps`, `they_meet`  things that hang together are other, or something is other to both; so any two of them go into one later thing.
-/
import Now
namespace Time
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## 1. Before and after -/
/-- c went into the making of the thing -/
inductive In (c : Thing M) : Thing M → Prop
  | left {v : Thing M} : In c (made c v)
  | right {u : Thing M} : In c (made u c)
  | goL {u v : Thing M} : In c u → In c (made u v)
  | goR {u v : Thing M} : In c v → In c (made u v)
def isMade : Thing M → Prop | start _ _ => False | made _ _ => True
/-- a run that leaves nothing out, one act at a time: t c is the number of the act that makes c. Each thing that can be made has a number, no two have the same, and a thing comes after its makers. (Start items are there from the beginning.) -/
structure Run1 (S : Rec M) (t : Thing M → Nat) : Prop where
  one : ∀ a b, From F S a → From F S b → isMade a → isMade b → t a = t b → a = b
  makers : ∀ u v, From F S (made u v) → (isMade u → t u < t (made u v)) ∧ (isMade v → t v < t (made u v))
/-- each thing has a number of its own, larger than those of its makers (the auditor's, round 20) -/
def pair (a b : Nat) : Nat := 2 ^ a * (2 * b + 1)
theorem pair_inj : ∀ a b a' b', pair a b = pair a' b' → a = a' ∧ b = b' := by
  intro a; induction a with
  | zero => intro b a' b' h; cases a' with
    | zero => simp [pair] at h; exact ⟨rfl, by omega⟩
    | succ a' => simp only [pair, Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at h; rw [show 2 ^ a' * 2 * (2 * b' + 1) = 2 * (2 ^ a' * (2 * b' + 1)) by ac_rfl] at h; omega
  | succ a ih => intro b a' b' h; cases a' with
    | zero => simp only [pair, Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at h; rw [show 2 ^ a * 2 * (2 * b + 1) = 2 * (2 ^ a * (2 * b + 1)) by ac_rfl] at h; omega
    | succ a' =>
      have : pair a b = pair a' b' := by
        simp only [pair, Nat.pow_succ] at h ⊢
        rw [show 2 ^ a * 2 * (2 * b + 1) = 2 * (2 ^ a * (2 * b + 1)) by ac_rfl, show 2 ^ a' * 2 * (2 * b' + 1) = 2 * (2 ^ a' * (2 * b' + 1)) by ac_rfl] at h; omega
      obtain ⟨x, y⟩ := ih _ _ _ this; exact ⟨by rw [x], y⟩
theorem lt_pow2 : ∀ a : Nat, a < 2 ^ a | 0 => by decide | a+1 => by have := lt_pow2 a; rw [Nat.pow_succ]; omega
theorem pair_big (a b : Nat) : a < pair a b ∧ b < pair a b := by
  have p := lt_pow2 a
  have q : 1 ≤ 2 ^ a := by omega
  constructor
  · calc a < 2 ^ a * 1 := by omega
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  · calc b < 1 * (2 * b + 1) := by omega
      _ ≤ _ := Nat.mul_le_mul_right _ q
def code (num : M → Nat) : Thing M → Nat | start m i => 2 * pair (num m) i | made u v => 2 * pair (code num u) (code num v) + 1
theorem code_inj {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) : ∀ s t, code num s = code num t → s = t
  | start m i, start n j, h => by obtain ⟨a, b⟩ := pair_inj _ _ _ _ (show pair (num m) i = pair (num n) j by simp only [code] at h; omega); rw [inj _ _ a, b]
  | start _ _, made _ _, h => by simp only [code] at h; omega
  | made _ _, start _ _, h => by simp only [code] at h; omega
  | made u v, made u' v', h => by obtain ⟨a, b⟩ := pair_inj _ _ _ _ (show pair (code num u) (code num v) = pair (code num u') (code num v') by simp only [code] at h; omega); rw [code_inj inj u u' a, code_inj inj v v' b]
theorem makers_first (num : M → Nat) (u v : Thing M) : code num u < code num (made u v) ∧ code num v < code num (made u v) := by
  have := pair_big (code num u) (code num v); simp only [code]; omega
theorem in_code (num : M → Nat) {c b : Thing M} (h : In c b) : code num c < code num b := by
  induction h with
  | left => exact (makers_first num _ _).1
  | right => exact (makers_first num _ _).2
  | goL _ ih => exact Nat.lt_trans ih (makers_first num _ _).1
  | goR _ ih => exact Nat.lt_trans ih (makers_first num _ _).2
theorem from_makers {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) {u v : Thing M} (h : From F S (made u v)) : From F S u ∧ From F S v := by
  cases h with
  | there h => obtain ⟨m, i, e⟩ := st _ h; cases e
  | made a b _ => exact ⟨a, b⟩
/-- the run by number -/
theorem by_number {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) (S : Rec M) : Run1 F S (code num) :=
  ⟨fun a b _ _ _ _ h => code_inj inj a b h, fun u v _ => ⟨fun _ => (makers_first num u v).1, fun _ => (makers_first num u v).2⟩⟩
open Classical in
/-- first all that goes into b, then b, then the rest -/
theorem b_first {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) (S : Rec M) (b : Thing M) : Run1 F S (fun c => if c = b ∨ In c b then code num c else code num b + 1 + code num c) := by
  have small : ∀ c, c = b ∨ In c b → code num c ≤ code num b := fun c h => h.elim (fun e => e ▸ Nat.le_refl _) fun h => Nat.le_of_lt (in_code num h)
  refine ⟨fun a c _ _ _ _ h => ?_, fun u v _ => ⟨fun _ => ?_, fun _ => ?_⟩⟩
  · by_cases p : a = b ∨ In a b <;> by_cases q : c = b ∨ In c b <;> simp only [p, q, if_true, if_false] at h
    · exact code_inj inj a c h
    · have := small a p; omega
    · have := small c q; omega
    · exact code_inj inj a c (by omega)
  · have m := (makers_first num u v).1
    by_cases q : made u v = b ∨ In (made u v) b
    · have p : u = b ∨ In u b := .inr (by
        rcases q with q | q
        · exact q ▸ .left
        · clear m small; induction q with
          | left => exact .goL .left
          | right => exact .goR .left
          | goL _ ih => exact .goL ih
          | goR _ ih => exact .goR ih)
      simp only [p, q, if_true]; exact m
    · simp only [q, if_false]; split
      · next p => have := small u p; omega
      · omega
  · have m := (makers_first num u v).2
    by_cases q : made u v = b ∨ In (made u v) b
    · have p : v = b ∨ In v b := .inr (by
        rcases q with q | q
        · exact q ▸ .right
        · clear m small; induction q with
          | left => exact .goL .right
          | right => exact .goR .right
          | goL _ ih => exact .goL ih
          | goR _ ih => exact .goR ih)
      simp only [p, q, if_true]; exact m
    · simp only [q, if_false]; split
      · next p => have := small v p; omega
      · omega
/-- **Before is "went into the making of", and nothing more.** a and b are made things. a is done before b in every run that leaves nothing out, one act at a time, exactly when a went into the making of b. (num: the meanings can be numbered.) -/
theorem before_iff {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) {a b : Thing M} (ha : isMade a) (hb : From F S b) :
    (∀ t, Run1 F S t → t a < t b) ↔ In a b := by
  constructor
  · intro all; apply Classical.byContradiction; intro no
    have := all _ (b_first F inj S b)
    by_cases e : a = b
    · rw [e] at this; exact Nat.lt_irrefl _ this
    · have p : ¬ (a = b ∨ In a b) := fun h => h.elim e no
      simp only [p, if_false, true_or, if_true] at this; omega
  · intro h t r
    have mk : ∀ {c d : Thing M}, In c d → isMade d := fun h => by cases h <;> trivial
    induction h with
    | left => exact (r.makers _ _ hb).1 ha
    | right => exact (r.makers _ _ hb).2 ha
    | goL i ih => exact Nat.lt_trans (ih (from_makers F st hb).1) ((r.makers _ _ hb).1 (mk i))
    | goR i ih => exact Nat.lt_trans (ih (from_makers F st hb).2) ((r.makers _ _ hb).2 (mk i))
/-- if neither went into the other, some run has a first and some run has b first -/
theorem either_first {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) (S : Rec M) {a b : Thing M} (ne : a ≠ b) (no : ¬ In a b) (no' : ¬ In b a) :
    (∃ t, Run1 F S t ∧ t a < t b) ∧ ∃ t, Run1 F S t ∧ t b < t a := by
  have go : ∀ a b : Thing M, a ≠ b → ¬ In a b → ∃ t, Run1 F S t ∧ t b < t a := fun a b ne no => by
    refine ⟨_, b_first F inj S b, ?_⟩
    have p : ¬ (a = b ∨ In a b) := fun h => h.elim ne no
    simp only [p, if_false, true_or, if_true]; omega
  exact ⟨go b a (Ne.symm ne) no', go a b ne no⟩
/-! ## 2. Depth is the least clock -/
/-- **Depth is the least clock.** Several things may come at one moment. -/
theorem depth_is_least {t : Thing M → Nat} (after : ∀ u v, t u < t (made u v) ∧ t v < t (made u v)) : ∀ c, depth c ≤ t c
  | start _ _ => Nat.zero_le _
  | made u v => by have a := depth_is_least after u; have b := depth_is_least after v; have c := after u v; show max (depth u) (depth v) + 1 ≤ _; omega
/-- and the only one in which nothing waits: each made thing comes at the first moment after its makers -/
theorem none_waits {t : Thing M → Nat} (zero : ∀ m i, t (start m i) = 0) (at_once : ∀ u v, t (made u v) = max (t u) (t v) + 1) : ∀ c, t c = depth c
  | start m i => zero m i
  | made u v => by rw [at_once, none_waits zero at_once u, none_waits zero at_once v]; rfl
/-! ## 3. What must be supplied -/
/-- **What gets made.** `only`: what is new was made of two others that were there. `all`: any two others that are there at some time are compared at some time. Then what is ever there is exactly what can be made of the start. -/
theorem what_gets_made {R : Nat → Rec M} (only : ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true)
    (all : ∀ u v, (∃ n, u ∈ R n) → (∃ n, v ∈ R n) → F.B (mean F u) (mean F v) = true → ∃ n, made u v ∈ R n) (c : Thing M) : (∃ n, c ∈ R n) ↔ From F (R 0) c := by
  constructor
  · rintro ⟨n, h⟩; induction n generalizing c with
    | zero => exact .there h
    | succ n ih => rcases only n c h with h | ⟨u, v, e, hu, hv, b⟩
                   · exact ih c h
                   · rw [e]; exact .made (ih u hu) (ih v hv) b
  · intro h; induction h with
    | there h => exact ⟨0, h⟩
    | made _ _ b iu iv => exact all _ _ iu iv b
/-- **Something is made exactly when two start items are other.** So "a step has happened" (decision 1) is no second thing to supply: it says that the start holds two others. -/
theorem something_iff {R : Nat → Rec M} (st : ∀ c ∈ R 0, ∃ m i, c = start m i) (only : ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true)
    (all : ∀ u v, (∃ n, u ∈ R n) → (∃ n, v ∈ R n) → F.B (mean F u) (mean F v) = true → ∃ n, made u v ∈ R n) :
    (∃ n u v, made u v ∈ R n) ↔ ∃ x ∈ R 0, ∃ y ∈ R 0, F.B (mean F x) (mean F y) = true := by
  constructor
  · rintro ⟨n, h⟩
    apply Classical.byContradiction; intro no
    have still : ∀ n c, c ∈ R n → c ∈ R 0 := fun n => by
      induction n with
      | zero => exact fun _ h => h
      | succ n ih => intro c h; rcases only n c h with h | ⟨u, v, _, hu, hv, b⟩
                     · exact ih c h
                     · exact absurd ⟨u, ih u hu, v, ih v hv, b⟩ no
    obtain ⟨u, v, h⟩ := h; obtain ⟨m, i, e⟩ := st _ (still n _ h); cases e
  · rintro ⟨x, hx, y, hy, b⟩; obtain ⟨n, h⟩ := all x y ⟨0, hx⟩ ⟨0, hy⟩ b; exact ⟨n, x, y, h⟩
/-! ## 4. What hangs together meets -/
/-- a chain of others, all of them things that can be made of S -/
inductive Hang (S : Rec M) (u : Thing M) : Thing M → Prop
  | next {v : Thing M} : From F S v → F.B (mean F u) (mean F v) = true → Hang S u v
  | on {v w : Thing M} : Hang S u v → From F S w → F.B (mean F v) (mean F w) = true → Hang S u w
/-- **Two steps are enough:** if u and v hang together, they are other, or something that can be made is other to both. -/
theorem two_steps {S : Rec M} {u v : Thing M} (h : Hang F S u v) : F.B (mean F u) (mean F v) = true ∨ ∃ g, From F S g ∧ F.B (mean F u) (mean F g) = true ∧ F.B (mean F g) (mean F v) = true := by
  have good : ∀ {v}, Hang F S u v → From F S v := fun h => by cases h with | next h _ => exact h | on _ h _ => exact h
  induction h with
  | next _ b => exact .inl b
  | @on v w hv _ b ih =>
    rcases ih with a | ⟨g, hg, a, a'⟩
    · exact .inr ⟨v, good hv, a, b⟩
    · cases gw : F.B (mean F g) (mean F w) with
      | true => exact .inr ⟨g, hg, a, gw⟩
      | false => cases uv : F.B (mean F u) (mean F v) with
        | true => exact .inr ⟨v, good hv, uv, b⟩
        | false =>
          refine .inr ⟨made g v, .made hg (good hv) a', ?_, ?_⟩
          · show F.B _ (F.add _ _) = true; rw [F.B_add, a, uv]; rfl
          · show F.B (F.add _ _) _ = true; rw [B_add', gw, b]; rfl
/-- **They meet.** Any two things that hang together both go into one later thing. -/
theorem they_meet {S : Rec M} {u v : Thing M} (hu : From F S u) (h : Hang F S u v) : ∃ w, From F S w ∧ In u w ∧ In v w := by
  have hv : From F S v := by cases h with | next h _ => exact h | on _ h _ => exact h
  cases b : F.B (mean F u) (mean F v) with
  | true => exact ⟨made u v, .made hu hv b, .left, .right⟩
  | false =>
    rcases two_steps F h with a | ⟨g, hg, a, a'⟩
    · rw [b] at a; cases a
    · refine ⟨made (made u g) v, .made (.made hu hg a) hv ?_, .goL .left, .right⟩
      show F.B (F.add _ _) _ = true; rw [B_add', b, a']; rfl
#print axioms before_iff
#print axioms either_first
#print axioms depth_is_least
#print axioms none_waits
#print axioms what_gets_made
#print axioms something_iff
#print axioms two_steps
#print axioms they_meet
end Time
