/-
NoClock.lean -- if nothing schedules the acts, what does that force?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace NoClock

/-! ## 1. If more company never forbids an act, every fair order makes the same items. -/
section Order
variable {I : Type} (mk : I → I → I) (L : List I → I → I → Prop)
/-- what may be done may still be done when more is present -/
def NeverForbidden : Prop := ∀ X Y : List I, (∀ k, k ∈ X → k ∈ Y) → ∀ i j, L X i j → L Y i j
/-- one way of doing things: any acts at each stage, one or many at a time; nothing allowed waits for ever -/
structure Order (start : List I) (Y : Nat → List I) : Prop where
  begins : Y 0 = start
  keeps : ∀ n k, k ∈ Y n → k ∈ Y (n + 1)
  honest : ∀ n k, k ∈ Y (n + 1) → k ∈ Y n ∨ ∃ i j, i ∈ Y n ∧ j ∈ Y n ∧ L (Y n) i j ∧ k = mk i j
  fair : ∀ n i j, i ∈ Y n → j ∈ Y n → (∀ m, n ≤ m → L (Y m) i j) → ∃ m, mk i j ∈ Y m
variable {mk L}
theorem later {start : List I} {Y : Nat → List I} (o : Order mk L start Y) (n : Nat) : ∀ d k, k ∈ Y n → k ∈ Y (n + d)
  | 0, _, h => h
  | d + 1, k, h => o.keeps _ _ (later o n d k h)
theorem all_at_once {start : List I} {Z : Nat → List I} (o : Order mk L start Z) : ∀ X : List I, (∀ k, k ∈ X → ∃ m, k ∈ Z m) → ∃ m, ∀ k, k ∈ X → k ∈ Z m
  | [], _ => ⟨0, fun _ h => absurd h (List.not_mem_nil _)⟩
  | x :: xs, h => by
      obtain ⟨a, ha⟩ := h x (List.mem_cons_self _ _)
      obtain ⟨b, hb⟩ := all_at_once o xs (fun k hk => h k (List.mem_cons_of_mem _ hk))
      refine ⟨a + b, fun k hk => ?_⟩
      rcases List.mem_cons.mp hk with rfl | hk
      · exact later o a b _ ha
      · rw [Nat.add_comm]; exact later o b a _ (hb k hk)
/-- **No order matters.** Whatever one order makes, every other fair order makes too. -/
theorem same_items (mono : NeverForbidden L) {start : List I} {Y Z : Nat → List I} (oy : Order mk L start Y) (oz : Order mk L start Z) :
    ∀ n k, k ∈ Y n → ∃ m, k ∈ Z m
  | 0, k, h => ⟨0, by rw [oz.begins, ← oy.begins]; exact h⟩
  | n + 1, k, h => by
      have ih := same_items mono oy oz n
      rcases oy.honest n k h with h | ⟨i, j, hi, hj, l, rfl⟩
      · exact ih k h
      · obtain ⟨m, hm⟩ := all_at_once oz (Y n) ih
        exact oz.fair m i j (hm i hi) (hm j hj) fun m' hm' => by
          obtain ⟨d, rfl⟩ := Nat.le.dest hm'
          exact mono (Y n) _ (fun k hk => later oz m d k (hm k hk)) i j l
end Order

/-! ## 2. One step forces them all. A law may read the meanings of the pair and how many items of each meaning are
present. It may not read names, and more company never forbids an act. Any number of pairs. -/
section Step
variable {V : Type} (B : V → V → Bool) (law : (V → Nat) → V → V → Prop)
def MoreIsFine : Prop := ∀ c c' : V → Nat, (∀ x, c x ≤ c' x) → ∀ u v, law c u v → law c' u v
/-- g keeps every comparison; the law cannot tell a situation from its copy under g -/
def NoNames : Prop := ∀ g : V → V, (∀ x y, B (g x) (g y) = B x y) → ∀ c c' : V → Nat, (∀ x, c' (g x) = c x) →
  ∀ u v, law c u v → law c' (g u) (g v)
/-- **If a step happens with only two things present, every other pair is performed, in every company.** -/
theorem one_step_forces_all [DecidableEq V] (more : MoreIsFine law) (names : NoNames B law) (a b : V)
    (step : law (fun x => if x = a ∨ x = b then 1 else 0) a b)
    (u v : V) (g : V → V) (keep : ∀ x y, B (g x) (g y) = B x y) (inj : ∀ x y, g x = g y → x = y) (ga : g a = u) (gb : g b = v)
    (c : V → Nat) (hu : 1 ≤ c u) (hv : 1 ≤ c v) : law c u v := by
  have h := names g keep _ (fun x => if x = u ∨ x = v then 1 else 0) (fun x => by
    show (if g x = u ∨ g x = v then 1 else 0) = if x = a ∨ x = b then 1 else 0
    by_cases k : x = a ∨ x = b
    · rw [if_pos k]; rcases k with rfl | rfl <;> simp [ga, gb]
    · rw [if_neg k, if_neg]; rintro (r | r)
      · exact k (Or.inl (inj _ _ (r.trans ga.symm)))
      · exact k (Or.inr (inj _ _ (r.trans gb.symm)))) a b step
  rw [ga, gb] at h
  refine more _ c (fun x => ?_) u v h
  show (if x = u ∨ x = v then 1 else 0) ≤ c x
  by_cases k : x = u ∨ x = v
  · rw [if_pos k]; rcases k with rfl | rfl <;> assumption
  · rw [if_neg k]; exact Nat.zero_le _
/-- the other start the project considers: if the start looks the same after g, a step on one pair is a step on its copy, for ever -/
theorem even_start (more : MoreIsFine law) (names : NoNames B law) (start : V → Nat) (a b : V) (step : law start a b)
    (g : V → V) (keep : ∀ x y, B (g x) (g y) = B x y) (even : ∀ x, start (g x) = start x)
    (c : V → Nat) (grown : ∀ x, start x ≤ c x) : law c (g a) (g b) :=
  more start c grown _ _ (names g keep start start even a b step)
end Step

/-! ## 3. One pair: every other pair is a copy of every other. Meanings 0 nothing, 1 is, 2 isn't, 3 both. -/
def B1 (x y : Fin 4) : Bool := ((x.val % 2) * (y.val / 2) + (x.val / 2) * (y.val % 2)) % 2 == 1
def add (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
def carry (u v x : Fin 4) : Fin 4 := add (if x.val % 2 = 1 then u else 0) (if x.val / 2 = 1 then v else 0)
theorem carries : ∀ u v : Fin 4, B1 u v = true → carry u v 1 = u ∧ carry u v 2 = v ∧
    (∀ x y, B1 (carry u v x) (carry u v y) = B1 x y) ∧ (∀ x y, carry u v x = carry u v y → x = y) := by decide
/-- one pair, from the start {is, isn't}: one step, and every positive comparison is performed in every company -/
theorem one_pair (law : (Fin 4 → Nat) → Fin 4 → Fin 4 → Prop) (more : MoreIsFine law) (names : NoNames B1 law)
    (step : law (fun x => if x = 1 ∨ x = 2 then 1 else 0) 1 2) (u v : Fin 4) (o : B1 u v = true)
    (c : Fin 4 → Nat) (hu : 1 ≤ c u) (hv : 1 ≤ c v) : law c u v := by
  obtain ⟨ga, gb, keep, inj⟩ := carries u v o
  exact one_step_forces_all B1 law more names 1 2 step u v (carry u v) keep inj ga gb c hu hv

#print axioms same_items
#print axioms one_step_forces_all
#print axioms even_start
#print axioms one_pair
end NoClock
