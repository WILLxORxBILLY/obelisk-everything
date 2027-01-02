/-
Two.lean -- hold two things, other to each other. One acts, the other gives way to the result. Lean 4.15.0 core only. No `sorry`.
A mix (a, b) says how many x's and how many y's a thing is made of. x is (1, 0), y is (0, 1); [p, q] has the mixes of p and q added.
A history is a list of choices, oldest first: true = the first acts and the second gives way; false = the other way round.
-/
import Missing
namespace Two
open Bit Start State
abbrev Mix := Nat × Nat
def plus (p q : Mix) : Mix := (p.1 + q.1, p.2 + q.2)
/-- one act on the two held things -/
def step (h : Mix × Mix) (d : Bool) : Mix × Mix := if d then (h.1, plus h.1 h.2) else (plus h.1 h.2, h.2)
def start : Mix × Mix := ((1, 0), (0, 1))
def held (t : List Bool) : Mix × Mix := t.foldl step start
/-- what the next act makes -/
def makes (t : List Bool) : Mix := plus (held t).1 (held t).2
theorem held_snoc (t : List Bool) (d : Bool) : held (t ++ [d]) = step (held t) d := by simp [held]
/-! ## 1. The one that is always kept -/
/-- **The determinant is exactly 1, after every history.** -/
theorem always_one (t : List Bool) : (held t).1.1 * (held t).2.2 = (held t).2.1 * (held t).1.2 + 1 := by
  have go : ∀ (t : List Bool) (h : Mix × Mix), h.1.1 * h.2.2 = h.2.1 * h.1.2 + 1 → (t.foldl step h).1.1 * (t.foldl step h).2.2 = (t.foldl step h).2.1 * (t.foldl step h).1.2 + 1 := by
    intro t; induction t with
    | nil => exact fun _ h => h
    | cons d t ih =>
      intro h e; refine ih _ ?_
      obtain ⟨⟨a, b⟩, ⟨c, e'⟩⟩ := h
      cases d <;> simp only [step, plus, if_true, Bool.false_eq_true, if_false, Nat.add_mul, Nat.mul_add] at e ⊢ <;> omega
  exact go t start (by decide)
/-- "other" is that 1 seen by twos: two mixes are other when the determinant is odd (F8 on the two ports) -/
def other (p q : Mix) : Bool := (p.1 * q.2 + q.1 * p.2) % 2 == 1
theorem always_other (t : List Bool) : other (held t).1 (held t).2 = true := by
  have h := always_one t; unfold other; rw [h]; simp only [beq_iff_eq]; omega
/-! ## 2. The history is in the two mixes -/
/-- putting an act at the BEGINNING of a history: every mix is changed in the same way -/
def early (d : Bool) (m : Mix) : Mix := if d then (m.1 + m.2, m.2) else (m.1, m.1 + m.2)
theorem held_cons (d : Bool) (t : List Bool) : held (d :: t) = (early d (held t).1, early d (held t).2) := by
  have go : ∀ (t : List Bool) (h : Mix × Mix), t.foldl step (early d h.1, early d h.2) = (early d (t.foldl step h).1, early d (t.foldl step h).2) := by
    intro t; induction t with
    | nil => exact fun _ => rfl
    | cons c t ih =>
      intro h
      have e : step (early d h.1, early d h.2) c = (early d (step h c).1, early d (step h c).2) := by
        obtain ⟨⟨a, b⟩, ⟨a', b'⟩⟩ := h
        cases c <;> cases d <;> simp [step, early, plus] <;> omega
      show t.foldl step (step _ c) = _; rw [e]; exact ih _
  have s : step start d = (early d start.1, early d start.2) := by cases d <;> rfl
  show t.foldl step (step start d) = _; rw [s]; exact go t start
theorem makes_cons (d : Bool) (t : List Bool) : makes (d :: t) = early d (makes t) := by
  unfold makes; rw [held_cons]; cases d <;> simp [early, plus] <;> omega
theorem makes_pos : ∀ t, 0 < (makes t).1 ∧ 0 < (makes t).2
  | [] => by decide
  | d :: t => by have := makes_pos t; rw [makes_cons]; cases d <;> simp [early] <;> omega
theorem early_inj (d : Bool) {m n : Mix} (h : early d m = early d n) : m = n := by
  obtain ⟨a, b⟩ := m; obtain ⟨c, e⟩ := n; cases d <;> simp [early] at h ⊢ <;> omega
/-- **What is made next tells the whole history.** Two histories that make the same mix are the same history. -/
theorem makes_tells : ∀ s t, makes s = makes t → s = t
  | [], [], _ => rfl
  | [], d :: t, h => by
      have p := makes_pos t; rw [makes_cons] at h; have h : (1, 1) = early d (makes t) := h
      cases d <;> simp [early, Prod.ext_iff] at h <;> omega
  | c :: s, [], h => by
      have p := makes_pos s; rw [makes_cons] at h; have h : early c (makes s) = (1, 1) := h
      cases c <;> simp [early, Prod.ext_iff] at h <;> omega
  | c :: s, d :: t, h => by
      have p := makes_pos s; have q := makes_pos t
      rw [makes_cons, makes_cons] at h
      cases c <;> cases d
      · rw [makes_tells s t (early_inj _ h)]
      · simp [early, Prod.ext_iff] at h; omega
      · simp [early, Prod.ext_iff] at h; omega
      · rw [makes_tells s t (early_inj _ h)]
/-- so the two held things tell the whole history, with no record kept -/
theorem held_tells (s t : List Bool) (h : held s = held t) : s = t := makes_tells s t (by unfold makes; rw [h])
/-! ## 3. Every mix without a common factor, exactly once -/
def Prime2 (m : Mix) : Prop := ∀ k, k ∣ m.1 → k ∣ m.2 → k = 1
theorem makes_prime2 (t : List Bool) : Prime2 (makes t) := by
  intro k h1 h2
  have e := always_one t
  have a : k ∣ (makes t).1 * (held t).2.2 := Nat.dvd_trans h1 (Nat.dvd_mul_right _ _)
  have b : k ∣ (makes t).2 * (held t).2.1 := Nat.dvd_trans h2 (Nat.dvd_mul_right _ _)
  have c : (makes t).1 * (held t).2.2 = (makes t).2 * (held t).2.1 + 1 := by
    unfold makes plus; simp only [Nat.add_mul]; rw [e, Nat.mul_comm (held t).1.2, Nat.mul_comm (held t).2.2 (held t).2.1]; omega
  rw [c] at a; exact Nat.dvd_one.mp ((Nat.dvd_add_iff_right b).mpr a)
/-- **Each mix a x + b y without a common factor is made by one history, and only one.** -/
theorem each_once : ∀ n (m : Mix), m.1 + m.2 ≤ n → 0 < m.1 → 0 < m.2 → Prime2 m → ∃ t, makes t = m ∧ ∀ s, makes s = m → s = t := by
  have ex : ∀ n (m : Mix), m.1 + m.2 ≤ n → 0 < m.1 → 0 < m.2 → Prime2 m → ∃ t, makes t = m := by
    intro n; induction n with
    | zero => intro m h a _ _; omega
    | succ n ih =>
      rintro ⟨a, b⟩ h ha hb pr
      simp only at h ha hb
      rcases Nat.lt_trichotomy a b with l | l | l
      · obtain ⟨t, e⟩ := ih (a, b - a) (by simp only; omega) ha (by simp only; omega) (fun k h1 h2 => pr k h1 (by
          have := Nat.dvd_add h1 h2; simp only at this ⊢; rwa [Nat.add_sub_cancel' (Nat.le_of_lt l)] at this))
        exact ⟨false :: t, by rw [makes_cons, e]; simp [early]; omega⟩
      · subst l; have := pr a (Nat.dvd_refl _) (Nat.dvd_refl _); subst this; exact ⟨[], rfl⟩
      · obtain ⟨t, e⟩ := ih (a - b, b) (by simp only; omega) (by simp only; omega) hb (fun k h1 h2 => pr k (by
          have := Nat.dvd_add h1 h2; simp only at this ⊢; rwa [Nat.sub_add_cancel (Nat.le_of_lt l)] at this) h2)
        exact ⟨true :: t, by rw [makes_cons, e]; simp [early]; omega⟩
  intro n m h a b p; obtain ⟨t, e⟩ := ex n m h a b p; exact ⟨t, e, fun s hs => makes_tells s t (hs.trans e.symm)⟩
/-! ## 4. It never ends, whoever acts: every act makes something new -/
def total (m : Mix) : Nat := m.1 + m.2
theorem bigger (t : List Bool) (d : Bool) : total (makes t) < total (makes (t ++ [d])) := by
  have e := always_one t; unfold makes; rw [held_snoc]
  have p : 0 < total (held t).1 ∧ 0 < total (held t).2 := by
    unfold total; constructor
    · rcases Nat.eq_zero_or_pos ((held t).1.1) with z | z
      · rw [z, Nat.zero_mul] at e; omega
      · omega
    · rcases Nat.eq_zero_or_pos ((held t).2.2) with z | z
      · rw [z, Nat.mul_zero] at e; omega
      · omega
  cases d <;> simp only [step, plus, total, if_true, Bool.false_eq_true, if_false] at p ⊢ <;> omega
theorem never_again (t : List Bool) : ∀ s, s ≠ [] → makes (t ++ s) ≠ makes t := by
  intro s h e; have := makes_tells _ _ e
  have l := congrArg List.length this; rw [List.length_append] at l
  exact h (List.eq_nil_of_length_eq_zero (by omega))
/-! ## 5. The missing yes or no is gone -/
variable {V : Type} {add : V → V → V} {B : V → V → Bool}
/-- the same history, by meaning, from any two that are other -/
def means (add : V → V → V) (u v : V) (t : List Bool) : V × V := t.foldl (fun h d => if d then (h.1, add h.1 h.2) else (add h.1 h.2, h.2)) (u, v)
theorem means_other (R : Rules add B) {u v : V} (uv : B u v = true) (t : List Bool) : three add u v (means add u v t).1 ∧ three add u v (means add u v t).2 ∧ B (means add u v t).1 (means add u v t).2 = true := by
  have go : ∀ (t : List Bool) (h : V × V), three add u v h.1 → three add u v h.2 → B h.1 h.2 = true →
      let r := t.foldl (fun h d => if d then (h.1, add h.1 h.2) else (add h.1 h.2, h.2)) h; three add u v r.1 ∧ three add u v r.2 ∧ B r.1 r.2 = true := by
    intro t; induction t with
    | nil => exact fun _ a b c => ⟨a, b, c⟩
    | cons d t ih =>
      intro h a b c
      have s := three_closed R u v _ _ a b c
      have r := reads R c
      cases d
      · exact ih _ s b r.2.2.2.2
      · exact ih _ a s r.2.1
  exact go t (u, v) (.inl rfl) (.inr (.inl rfl)) uv
/-- **A nameless law that reads the present two and permits an act at x, y permits both acts at every later moment, whoever acted.** Nothing else is assumed: not "all", not "no priority", not decision 1 at other starts. -/
theorem no_missing_bit (R : Rules add B) {u v : V} (uv : B u v = true) (L : Law V Prop) (n : Nameless add B L) (d1 : Missing.Acts B L (Start.two u v)) (t : List Bool) :
    L (Start.two (means add u v t).1 (means add u v t).2) (means add u v t).1 (means add u v t).2 = true ∧
    L (Start.two (means add u v t).1 (means add u v t).2) (means add u v t).2 (means add u v t).1 = true := by
  obtain ⟨a, b, c⟩ := means_other R uv t
  have k := Missing.at_two R uv L n d1
  refine ⟨k _ _ a b c, ?_⟩
  have e : Start.two (means add u v t).2 (means add u v t).1 = Start.two (means add u v t).1 (means add u v t).2 := by funext x; exact propext or_comm
  rw [← e]; exact k _ _ b a (by rw [R.sym]; exact c)
#print axioms always_one
#print axioms makes_tells
#print axioms each_once
#print axioms never_again
#print axioms no_missing_bit
end Two
