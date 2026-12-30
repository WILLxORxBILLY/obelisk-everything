/-
Audit30.lean -- audit of FIRST.md, third version, and Begins.lean (round 30). Lean 4.15.0, core only. No `sorry`. Imports Begins.
1. `a_difference_begins`  a record in which any two things are other has two that are other and whose making is not in it. No making need be in the record, and no maker need be kept.
2. `given_fits`           ANY finite record of ANY loop-free world is also the record of a world with a beginning, "all of it" kept, in which exactly its unexplained things are given.
3. `made_fits`            and it is also the record of a world, "all of it" kept, in which each of its things that is other to something was made. So no record tells.
4. `three_first`          but with three first things a LONGER record can tell: c may be what a and b make by way of a thing that is not in the record.
5. `given_stays`, `all_go`   a given thing stays unexplained in every record, however long. If all the first things were made, there is a longer record in which none of them is first.
-/
import Begins
namespace Audit30
open Begins
variable {W : Type}
/-! ## 1. Any difference -/
theorem a_difference_begins {p : Past W} {B : W → W → Bool} (f : Full p B) (nl : ∀ c, ¬ Into p c c) (P : List W) {a b : W} (ha : a ∈ P) (hb : b ∈ P) (o : B a b = true) :
    ∃ s ∈ P, ∃ t ∈ P, B s t = true ∧ (s = a ∨ Into p s a) ∧ (t = b ∨ Into p t b) ∧ ¬ Explains p P s ∧ ¬ Explains p P t := by
  have item : ∀ m, ∀ a ∈ P, B a m = true → ∃ s ∈ P, (s = a ∨ Into p s a) ∧ ¬ Explains p P s ∧ B s m = true := fun m =>
    climb nl P (Q := fun a => B a m = true → ∃ s ∈ P, (s = a ∨ Into p s a) ∧ ¬ Explains p P s ∧ B s m = true) fun a ha ih b => by
      by_cases e : Explains p P a
      · obtain ⟨u, v, e, hu, hv⟩ := e
        rw [f.adds a u v e] at b
        have up : ∀ w ∈ P, (w = u ∨ w = v) → B w m = true → ∃ s ∈ P, (s = a ∨ Into p s a) ∧ ¬ Explains p P s ∧ B s m = true := fun w hw o bw => by
          obtain ⟨s, hs, i, n, bs⟩ := ih w hw (.one e o) bw
          exact ⟨s, hs, .inr (i.elim (fun i => .one e (i ▸ o)) fun i => .more i (.one e o)), n, bs⟩
        cases hu' : B u m with
        | true => exact up u hu (.inl rfl) hu'
        | false => rw [hu'] at b; exact up v hv (.inr rfl) (by simpa using b)
      · exact ⟨a, ha, .inl rfl, e, b⟩
  obtain ⟨s, hs, is, ns, bs⟩ := item b a ha o
  obtain ⟨t, ht, it, nt, bt⟩ := item s b hb ((f.symm b s).trans bs)
  exact ⟨s, hs, t, ht, (f.symm s t).trans bt, is, it, ns, nt⟩
/-! ## 2. The same record, with a beginning -/
/-- a was one of the two makers of c -/
def Mk (p : Past W) (a c : W) : Prop := ∃ u v, p c = some (u, v) ∧ (a = u ∨ a = v)
/-- the things of the record P of world p, seen in world q: same otherness, same making among them -/
structure Same {V : Type} (p : Past W) (B : W → W → Bool) (P : List W) (q : Past V) (C : V → V → Bool) (g : { c // c ∈ P } → V) : Prop where
  inj : ∀ c d, g c = g d → c = d
  other : ∀ c d, C (g c) (g d) = B c.1 d.1
  made : ∀ c u v, q (g c) = some (g u, g v) ↔ p c.1 = some (u.1, v.1)
open Classical in
/-- keep the making of c only if both its makers are in P -/
noncomputable def cut (p : Past W) (P : List W) : Past W := fun c => match p c with
  | none => none
  | some m => if m.1 ∈ P ∧ m.2 ∈ P then some m else none
theorem cut_some {p : Past W} {P : List W} {c u v : W} : cut p P c = some (u, v) ↔ p c = some (u, v) ∧ u ∈ P ∧ v ∈ P := by
  unfold cut
  cases p c with
  | none => simp
  | some m => simp only; split
              · rename_i i; constructor
                · intro h; cases h; exact ⟨rfl, i⟩
                · exact fun h => h.1
              · rename_i i; constructor
                · intro h; cases h
                · intro h; have := h.1; cases this; exact absurd h.2 i
/-- the things of the record, and what is made of two things -/
inductive C (W : Type) | base (c : W) | mk (u v : C W)
open C
def row (B : W → W → Bool) : C W → W → Bool | base c, d => B c d | mk u v, d => xor (row B u d) (row B v d)
def bet (B : W → W → Bool) : C W → C W → Bool | t, base d => row B t d | t, mk u v => xor (bet B t u) (bet B t v)
theorem bet_left (B : W → W → Bool) (u v : C W) : ∀ s, bet B (mk u v) s = xor (bet B u s) (bet B v s)
  | base _ => rfl
  | mk s t => by simp only [bet]; rw [bet_left B u v s, bet_left B u v t]; cases bet B u s <;> cases bet B v s <;> cases bet B u t <;> cases bet B v t <;> rfl
theorem bet_symm {B : W → W → Bool} (sy : ∀ a b, B a b = B b a) : ∀ t s, bet B s t = bet B t s
  | base d, s => by
    show row B s d = _
    induction s with
    | base c => exact sy c d
    | mk u v iu iv => simp only [row, bet]; rw [iu, iv]
  | mk u v, s => by rw [bet_left, ← bet_symm sy u s, ← bet_symm sy v s]; rfl
theorem bet_self {B : W → W → Bool} (sy : ∀ a b, B a b = B b a) (se : ∀ a, B a a = false) : ∀ t, bet B t t = false
  | base c => se c
  | mk u v => by
    show xor (bet B (mk u v) u) (bet B (mk u v) v) = false
    rw [bet_left, bet_left, bet_self sy se u, bet_self sy se v, bet_symm sy u v]; cases bet B u v <;> rfl
def raw (q : Past W) : C W → Option (C W × C W) | base c => (q c).map fun m => (base m.1, base m.2) | mk u v => some (u, v)
/-- what is there: the record; and what two others make, unless the record has it -/
def Here (q : Past W) (B : W → W → Bool) (P : List W) : C W → Prop
  | base c => c ∈ P
  | mk u v => Here q B P u ∧ Here q B P v ∧ bet B u v = true ∧ ¬ ∃ c ∈ P, raw q (base c) = some (u, v)
theorem raw_base {q : Past W} {c : W} {u v : C W} : raw q (base c) = some (u, v) ↔ ∃ a b, q c = some (a, b) ∧ u = base a ∧ v = base b := by
  simp only [raw]
  cases q c with
  | none => simp
  | some m => simp only [Option.map_some', Option.some.injEq, Prod.mk.injEq]
              constructor
              · intro h; exact ⟨m.1, m.2, rfl, h.1.symm, h.2.symm⟩
              · rintro ⟨a, b, e, h1, h2⟩; subst e; exact ⟨h1.symm, h2.symm⟩
theorem raw_here {p : Past W} {B : W → W → Bool} {P : List W} : ∀ {c u v}, Here (cut p P) B P c → raw (cut p P) c = some (u, v) → Here (cut p P) B P u ∧ Here (cut p P) B P v
  | base _, _, _, _, e => by obtain ⟨a, b, e0, h1, h2⟩ := raw_base.1 e; subst h1; subst h2; exact (cut_some.1 e0).2
  | mk _ _, _, _, h, e => by cases e; exact ⟨h.1, h.2.1⟩
abbrev V (p : Past W) (B : W → W → Bool) (P : List W) := { c : C W // Here (cut p P) B P c }
noncomputable def past (p : Past W) (B : W → W → Bool) (P : List W) : Past (V p B P) := fun c =>
  match e : raw (cut p P) c.1 with
  | none => none
  | some m => some (⟨m.1, (raw_here c.2 e).1⟩, ⟨m.2, (raw_here c.2 e).2⟩)
theorem past_some {p : Past W} {B : W → W → Bool} {P : List W} {c u v : V p B P} : past p B P c = some (u, v) ↔ raw (cut p P) c.1 = some (u.1, v.1) := by
  unfold past
  split
  · rename_i e; rw [e]; simp
  · rename_i m e
    constructor
    · intro h; cases h; exact e
    · intro h; have h := Option.some.inj (e.symm.trans h); subst h; rfl
theorem past_none {p : Past W} {B : W → W → Bool} {P : List W} {c : V p B P} : past p B P c = none ↔ raw (cut p P) c.1 = none := by
  unfold past; split
  · rename_i e; rw [e]; simp
  · rename_i m e
    constructor
    · intro h; cases h
    · intro h; rw [e] at h; cases h
/-- **With a beginning.** Any finite record of any loop-free world is the record of a world with a beginning: "all of it" holds there, every past stops, and what is given is just what the record does not explain. -/
theorem given_fits {p : Past W} {B : W → W → Bool} (f : Full p B) (nl : ∀ c, ¬ Into p c c) (P : List W) :
    ∃ (V : Type) (q : Past V) (D : V → V → Bool) (g : { c // c ∈ P } → V), Full q D ∧ (∀ u v, D u v = true → ∃ c, q c = some (u, v)) ∧ (∀ c, Acc (Mk q) c) ∧ Same p B P q D g ∧
      (∀ v, q v = none ↔ ∃ c, v = g c ∧ ¬ Explains p P c.1) ∧ ((∀ c d, p c = p d → p c ≠ none → c = d) → ∀ c d, q c = q d → q c ≠ none → c = d) := by
  have unex : ∀ c, cut p P c = none ↔ ¬ Explains p P c := fun c => by
    constructor
    · rintro h ⟨u, v, e, hu, hv⟩; rw [cut_some.2 ⟨e, hu, hv⟩] at h; cases h
    · intro n; cases h : cut p P c with
      | none => rfl
      | some m => have := cut_some.1 (show cut p P c = some (m.1, m.2) from h); exact absurd ⟨m.1, m.2, this⟩ n
  have adds : ∀ c u v, raw (cut p P) c = some (u, v) → ∀ s, bet B c s = xor (bet B u s) (bet B v s) := fun c u v h s => by
    cases c with
    | mk _ _ => cases h; exact bet_left B _ _ s
    | base c =>
      obtain ⟨a, b, e, h1, h2⟩ := raw_base.1 h; subst h1; subst h2
      induction s with
      | base d => exact f.adds c a b (cut_some.1 e).1 d
      | mk s t is it => simp only [bet]; rw [is, it]; cases bet B (base a) s <;> cases bet B (base b) s <;> cases bet B (base a) t <;> cases bet B (base b) t <;> rfl
  have stopP : ∀ c ∈ P, Acc (Mk (cut p P)) c := climb nl P (Q := Acc (Mk (cut p P))) fun c _ ih => ⟨c, fun a ⟨u, v, e, m⟩ => by
    have h := cut_some.1 e
    refine ih a ?_ (.one h.1 m)
    rcases m with rfl | rfl
    · exact h.2.1
    · exact h.2.2⟩
  have stop : ∀ c (h : Here (cut p P) B P c), Acc (Mk (past p B P)) ⟨c, h⟩ := fun c => by
    induction c with
    | base c =>
      intro h
      have : ∀ c, Acc (Mk (cut p P)) c → ∀ h, Acc (Mk (past p B P)) ⟨base c, h⟩ := fun c ac => by
        induction ac with
        | intro c _ ih =>
          refine fun h => ⟨_, fun a ⟨u, v, e, m⟩ => ?_⟩
          obtain ⟨a0, b0, e0, h1, h2⟩ := raw_base.1 (past_some.1 e)
          obtain ⟨u, hu⟩ := u; obtain ⟨v, hv⟩ := v
          have h1 : u = base a0 := h1; have h2 : v = base b0 := h2
          subst h1; subst h2
          rcases m with rfl | rfl
          · exact ih a0 ⟨_, _, e0, .inl rfl⟩ hu
          · exact ih b0 ⟨_, _, e0, .inr rfl⟩ hv
      exact this c (stopP c h) h
    | mk u v iu iv =>
      refine fun h => ⟨_, fun a ⟨u', v', e, m⟩ => ?_⟩
      have e := past_some.1 e
      obtain ⟨u', hu⟩ := u'; obtain ⟨v', hv⟩ := v'
      injection e with e; injection e with h1 h2
      have h1 : u = u' := h1; have h2 : v = v' := h2
      subst h1; subst h2
      rcases m with rfl | rfl
      · exact iu hu
      · exact iv hv
  refine ⟨V p B P, past p B P, fun c d => bet B c.1 d.1, fun c => ⟨base c.1, c.2⟩, ⟨fun a => bet_self f.symm f.self _, fun a b => bet_symm f.symm _ _, fun c u v h d => adds _ _ _ (past_some.1 h) _, fun c u v h => ?_⟩, fun u v b => ?_, fun c => stop c.1 c.2, ⟨fun c d h => ?_, fun _ _ => rfl, fun c u v => ?_⟩, fun v => ?_, fun one c d e n => ?_⟩
  · have h := past_some.1 h
    obtain ⟨c, hc⟩ := c
    cases c with
    | base c => obtain ⟨a, b, e, h1, h2⟩ := raw_base.1 h; show bet B u.1 v.1 = true; rw [h1, h2]; exact f.others _ _ _ (cut_some.1 e).1
    | mk s t => injection h with h; injection h with h1 h2; show bet B u.1 v.1 = true; rw [← h1, ← h2]; exact hc.2.2.1
  · by_cases r : ∃ c ∈ P, raw (cut p P) (base c) = some (u.1, v.1)
    · obtain ⟨c, hc, e⟩ := r; exact ⟨⟨base c, hc⟩, past_some.2 e⟩
    · exact ⟨⟨mk u.1 v.1, u.2, v.2, b, r⟩, past_some.2 rfl⟩
  · have := congrArg Subtype.val h; injection this with this; exact Subtype.ext this
  · refine past_some.trans (raw_base.trans ⟨?_, fun h => ⟨u.1, v.1, cut_some.2 ⟨h, u.2, v.2⟩, rfl, rfl⟩⟩)
    rintro ⟨a, b, e, h1, h2⟩; injection h1 with h1; injection h2 with h2; rw [h1, h2]; exact (cut_some.1 e).1
  · refine past_none.trans ?_
    obtain ⟨v, hv⟩ := v
    cases v with
    | base c =>
      constructor
      · intro h; refine ⟨⟨c, hv⟩, rfl, (unex c).1 ?_⟩; cases k : cut p P c with
        | none => rfl
        | some m => simp [raw, k] at h
      · rintro ⟨d, e, n⟩; have := congrArg Subtype.val e; injection this with this; simp only [raw]; rw [this, (unex _).2 n]; rfl
    | mk s t => constructor
                · intro h; cases h
                · rintro ⟨d, e, _⟩; have := congrArg Subtype.val e; cases this
  · cases k : past p B P c with
    | none => exact absurd k n
    | some m =>
      have h1 := past_some.1 (show past p B P c = some (m.1, m.2) from k); have h2 := past_some.1 (show past p B P d = some (m.1, m.2) from e ▸ k)
      obtain ⟨c, hc⟩ := c; obtain ⟨d, hd⟩ := d
      cases c with
      | base c => cases d with
        | base d =>
          obtain ⟨a, b, e1, k1, k2⟩ := raw_base.1 h1; obtain ⟨a', b', e2, k3, k4⟩ := raw_base.1 h2
          have k3 := k1.symm.trans k3; have k4 := k2.symm.trans k4; injection k3 with k3; injection k4 with k4; subst k3; subst k4
          have e1 := (cut_some.1 e1).1; have e2 := (cut_some.1 e2).1
          have := one c d (e1.trans e2.symm) (by rw [e1]; exact fun h => by cases h); subst this; rfl
        | mk s t => injection h2 with h2; injection h2 with k1 k2; exact absurd ⟨c, hc, by rw [h1, ← k1, ← k2]⟩ hd.2.2.2
      | mk s t => cases d with
        | base d => injection h1 with h1; injection h1 with k1 k2; exact absurd ⟨d, hd, by rw [h2, ← k1, ← k2]⟩ hc.2.2.2
        | mk s' t' => injection h1 with h1; injection h1 with k1 k2; injection h2 with h2; injection h2 with k3 k4
                      have k1 : s = s' := k1.trans k3.symm; have k2 : t = t' := k2.trans k4.symm; subst k1; subst k2; rfl
/-! ## 3. The same record, made before -/
abbrev More (W : Type) := W ⊕ (W × Bool)
/-- e s: a thing other to s. Two new things for s: one that means what e s means, and one that means e s and s together. -/
def leaf (e : W → W) : More W → List W | .inl c => [c] | .inr (s, false) => [e s] | .inr (s, true) => [e s, s]
def sumL (h : W → Bool) : List W → Bool | [] => false | a :: l => xor (h a) (sumL h l)
def two (B : W → W → Bool) (l k : List W) : Bool := sumL (fun a => sumL (fun b => B a b) k) l
/-- **Made before.** Any finite record of any loop-free world is the record of a world, with "all of it", in which each of its things that is other to something was made. -/
theorem made_fits {p : Past W} {B : W → W → Bool} (f : Full p B) (nl : ∀ c, ¬ Into p c c) (P : List W) :
    ∃ (V : Type) (q : Past V) (D : V → V → Bool) (g : { c // c ∈ P } → V), Full q D ∧ (∀ u v, D u v = true → ∃ c, q c = some (u, v)) ∧ (∀ c, Acc (Mk q) c) ∧ Same p B P q D g ∧
      ∀ c, (∃ d, B c.1 d = true) → q (g c) ≠ none := by
  classical
  let e : W → W := fun s => if h : ∃ d, B s d = true then Classical.choose h else s
  have he : ∀ s, (∃ d, B s d = true) → B s (e s) = true := fun s h => by simp only [e, dif_pos h]; exact Classical.choose_spec h
  let p' : Past (More W) := fun c => match c with
    | .inr _ => none
    | .inl s => match p s with
      | some m => some (.inl m.1, .inl m.2)
      | none => if ∃ d, B s d = true then some (.inr (s, false), .inr (s, true)) else none
  let B' : More W → More W → Bool := fun a b => two B (leaf e a) (leaf e b)
  have old : ∀ {s u v}, p s = some (u, v) → p' (.inl s) = some (.inl u, .inl v) := fun {s u v} h => by simp only [p', h]
  have new : ∀ {s}, p s = none → (∃ d, B s d = true) → p' (.inl s) = some (.inr (s, false), .inr (s, true)) := fun {s} h o => by simp only [p', h, if_pos o]
  have which : ∀ {c u v}, p' c = some (u, v) → ∃ s, c = .inl s ∧ ((∃ a b, p s = some (a, b) ∧ u = .inl a ∧ v = .inl b) ∨ (p s = none ∧ (∃ d, B s d = true) ∧ u = .inr (s, false) ∧ v = .inr (s, true))) := fun {c u v} h => by
    cases c with
    | inr _ => cases h
    | inl s =>
      refine ⟨s, rfl, ?_⟩
      cases k : p s with
      | some m => rw [old (show p s = some (m.1, m.2) from k)] at h; cases h; exact .inl ⟨_, _, rfl, rfl, rfl⟩
      | none =>
        by_cases o : ∃ d, B s d = true
        · rw [new k o] at h; cases h; exact .inr ⟨rfl, o, rfl, rfl⟩
        · simp only [p', k, if_neg o] at h; cases h
  have f' : Full p' B' := by
    refine ⟨fun a => ?_, fun a b => ?_, fun c u v h d => ?_, fun c u v h => ?_⟩
    · match a with
      | .inl c => simp [B', leaf, two, sumL, f.self]
      | .inr (s, false) => simp [B', leaf, two, sumL, f.self]
      | .inr (s, true) => simp only [B', leaf, two, sumL, f.self, f.symm s (e s)]; cases B (e s) s <;> rfl
    · have sw : ∀ a b c d : Bool, xor (xor a (xor b false)) (xor (xor c (xor d false)) false) = xor (xor a (xor c false)) (xor (xor b (xor d false)) false) := by decide
      match a, b with
      | .inl _, .inl _ | .inl _, .inr (_, false) | .inr (_, false), .inl _ | .inr (_, false), .inr (_, false) => simp only [B', leaf, two, sumL]; rw [f.symm]
      | .inl c, .inr (s, true) => simp only [B', leaf, two, sumL]; rw [f.symm c, f.symm c]; cases B (e s) c <;> cases B s c <;> rfl
      | .inr (s, true), .inl c => simp only [B', leaf, two, sumL]; rw [f.symm c, f.symm c]; cases B (e s) c <;> cases B s c <;> rfl
      | .inr (c, false), .inr (s, true) => simp only [B', leaf, two, sumL]; rw [f.symm (e c), f.symm (e c)]; cases B (e s) (e c) <;> cases B s (e c) <;> rfl
      | .inr (s, true), .inr (c, false) => simp only [B', leaf, two, sumL]; rw [f.symm (e c), f.symm (e c)]; cases B (e s) (e c) <;> cases B s (e c) <;> rfl
      | .inr (s, true), .inr (t, true) => simp only [B', leaf, two, sumL]; rw [f.symm (e t) (e s), f.symm (e t) s, f.symm t (e s), f.symm t s]; exact sw _ _ _ _
    · obtain ⟨s, rfl, ⟨a, b, k, rfl, rfl⟩ | ⟨_, _, rfl, rfl⟩⟩ := which h
      · have : ∀ l : List W, sumL (fun d => B s d) l = xor (sumL (fun d => B a d) l) (sumL (fun d => B b d) l) := fun l => by
          induction l with
          | nil => rfl
          | cons x l ih => simp only [sumL]; rw [ih, f.adds s a b k]; cases B a x <;> cases B b x <;> cases sumL (fun d => B a d) l <;> cases sumL (fun d => B b d) l <;> rfl
        simp only [B', leaf, two, sumL, Bool.xor_false]; exact this _
      · show two B [s] (leaf e d) = xor (two B [e s] (leaf e d)) (two B [e s, s] (leaf e d))
        generalize leaf e d = k; simp only [two, sumL, Bool.xor_false]; cases sumL (fun b => B (e s) b) k <;> cases sumL (fun b => B s b) k <;> rfl
    · obtain ⟨s, rfl, ⟨a, b, k, rfl, rfl⟩ | ⟨_, o, rfl, rfl⟩⟩ := which h
      · simp only [B', leaf, two, sumL, Bool.xor_false]; exact f.others _ _ _ k
      · simp only [B', leaf, two, sumL, Bool.xor_false, f.self]; rw [f.symm, he s o]; rfl
  have low : ∀ {a c}, Into p' a c → ∃ c0, c = .inl c0 ∧ ((∃ b, a = .inr b) ∨ ∃ a0, a = .inl a0 ∧ Into p a0 c0) := fun i => by
    induction i with
    | @one a c u v h m =>
      obtain ⟨s, rfl, ⟨a', b', k, rfl, rfl⟩ | ⟨_, _, rfl, rfl⟩⟩ := which h
      · refine ⟨s, rfl, .inr ?_⟩
        rcases m with rfl | rfl
        · exact ⟨a', rfl, .one k (.inl rfl)⟩
        · exact ⟨b', rfl, .one k (.inr rfl)⟩
      · refine ⟨s, rfl, .inl ?_⟩; rcases m with rfl | rfl <;> exact ⟨_, rfl⟩
    | more _ _ i1 i2 =>
      obtain ⟨b0, rfl, k1⟩ := i1; obtain ⟨c0, rfl, k2⟩ := i2
      refine ⟨c0, rfl, k1.imp id fun ⟨a0, ea, i⟩ => ?_⟩
      rcases k2 with ⟨_, h⟩ | ⟨b1, h, j⟩
      · cases h
      · cases h; exact ⟨a0, ea, .more i j⟩
  have nl' : ∀ c, ¬ Into p' c c := fun c i => by
    obtain ⟨c0, rfl, ⟨_, h⟩ | ⟨a0, h, j⟩⟩ := low i
    · cases h
    · cases h; exact nl _ j
  let l : List (More W) := P.map .inl
  let P' : List (More W) := l ++ l.flatMap fun c => match p' c with | none => [] | some m => [m.1, m.2]
  have inP : ∀ c : { c // c ∈ P }, (.inl c.1 : More W) ∈ P' := fun c => List.mem_append.2 (.inl (List.mem_map_of_mem _ c.2))
  obtain ⟨V, q, D, g, fq, all, st, sm, gi, _⟩ := given_fits f' nl' P'
  refine ⟨V, q, D, fun c => g ⟨.inl c.1, inP c⟩, fq, all, st, ⟨fun c d h => ?_, fun c d => ?_, fun c u v => ?_⟩, fun c o h => ?_⟩
  · have := congrArg Subtype.val (sm.inj _ _ h); injection this with this; exact Subtype.ext this
  · rw [sm.other]; simp [B', leaf, two, sumL]
  · refine (sm.made _ _ _).trans ⟨fun h => ?_, old⟩
    obtain ⟨s, h0, ⟨a, b, k, h1, h2⟩ | ⟨_, _, h1, _⟩⟩ := which (c := .inl c.1) (u := .inl u.1) (v := .inl v.1) h
    · injection h0 with h0; injection h1 with h1; injection h2 with h2; rw [h0, h1, h2]; exact k
    · cases h1
  · obtain ⟨d, hd, n⟩ := (gi _).1 h
    have hd := sm.inj _ _ hd; subst hd
    have : ∃ m, p' (.inl c.1) = some m := by
      cases k : p c.1 with
      | some m => exact ⟨_, old (show p c.1 = some (m.1, m.2) from k)⟩
      | none => exact ⟨_, new k o⟩
    obtain ⟨m, hm⟩ := this
    have mem : ∀ z ∈ [m.1, m.2], z ∈ P' := fun z hz => List.mem_append.2 (.inr (List.mem_flatMap.2 ⟨.inl c.1, List.mem_map_of_mem _ c.2, by simp only [hm]; exact hz⟩))
    exact n ⟨m.1, m.2, hm, mem _ (.head _), mem _ (.tail _ (.head _))⟩
/-! ## 4. Three first things: a longer record can tell -/
/-- a, b given; d = [a, b]; c = [d, b] -/
def four : Past (Fin 4) := fun c => if c = 2 then some (0, 1) else if c = 3 then some (2, 1) else none
def fourB (c d : Fin 4) : Bool := (c.1 % 3 != d.1 % 3)
/-- The record [a, b, c] explains nothing, and in this world c was made of a and b alone, by way of d. In the world of `given_fits` for this record c is given: what a and b make there, with b, makes another thing. -/
theorem three_first : Full four fourB ∧ (∀ c, ¬ Into four c c) ∧ (∀ c ∈ [0, 1, 3], ¬ Explains four [0, 1, 3] c) ∧ four 2 = some (0, 1) ∧ four 3 = some (2, 1) := by
  refine ⟨⟨by decide, by decide, by decide, by decide⟩, fun c i => ?_, fun c hc ⟨u, v, e, hu, hv⟩ => ?_, rfl, rfl⟩
  · have lt : ∀ {a c}, Into four a c → a < c := fun i => by
      induction i with
      | @one a c u v h m => have := (by decide : ∀ c u v : Fin 4, four c = some (u, v) → u < c ∧ v < c) c u v h; exact m.elim (fun e => e ▸ this.1) fun e => e ▸ this.2
      | more _ _ i j => exact Nat.lt_trans i j
    exact Nat.lt_irrefl _ (lt i)
  · exact (by decide : ∀ c u v : Fin 4, c ∈ [0, 1, 3] → four c = some (u, v) → u ∈ [0, 1, 3] → v ∈ [0, 1, 3] → False) c u v hc e hu hv
/-! ## 5. Looking further back -/
theorem given_stays {p : Past W} {s : W} (g : p s = none) (P : List W) : ¬ Explains p P s := fun ⟨_, _, e, _⟩ => by rw [g] at e; cases e
/-- If everything in P was made, a longer record explains all of P. So a beginning of that longer record lies outside P. -/
theorem all_go {p : Past W} (P : List W) (m : ∀ c ∈ P, p c ≠ none) : ∃ P', (∀ c ∈ P, c ∈ P') ∧ ∀ s, ¬ Explains p P' s → s ∉ P := by
  refine ⟨P ++ P.flatMap fun c => (match p c with | none => [] | some m => [m.1, m.2]), fun c h => List.mem_append.2 (.inl h), fun s n hs => ?_⟩
  cases e : p s with
  | none => exact m s hs e
  | some k =>
    have mem : ∀ z ∈ [k.1, k.2], z ∈ P ++ P.flatMap fun c => (match p c with | none => [] | some m => [m.1, m.2]) := fun z hz => List.mem_append.2 (.inr (List.mem_flatMap.2 ⟨s, hs, by simp only [e]; exact hz⟩))
    exact n ⟨k.1, k.2, e, mem _ (.head _), mem _ (.tail _ (.head _))⟩
end Audit30
#print axioms Audit30.a_difference_begins
#print axioms Audit30.given_fits
#print axioms Audit30.made_fits
#print axioms Audit30.three_first
#print axioms Audit30.given_stays
#print axioms Audit30.all_go
