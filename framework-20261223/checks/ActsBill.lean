/-
ActsBill.lean -- does the register's count stay below the act count? Lean 4.15.0 core only. No `sorry`. Imports PaidStep.
Agent-written, Jan 1, 2027 (Maldacena session). Step 240: step 228's open item (turns by things that carry x, several comparings).
A program is PaidStep's own: things are trees (`Act`: x, a fixed thing, or one thing turned by another), and a reading
(`Ask`) is one comparing or the sum of several. Acts = turns + comparings.
Part 1, any program: `factor` and `leaves`. A comparing depends only on x's answers to the fixed things its two trees use,
  and fixed things used + uses of x = turns + 2. So a comparing that uses x depends on at most (its acts) answers.
Part 2, a register program written as a formula (`Fm`): answers and constants are free, each product costs one.
Part 3, x used once in each comparing, with any nesting and turns by things that carry x:
  `one_product_per_paid`: the comparing is read with at most one product per turn in which the thing carrying x does the turning;
  `bill`: a sum of such comparings is read with at most (its turns) products, so at most (acts - comparings).
-/
import PaidStep
namespace ActsBill
open WhatComesOut PaidStep
variable {U : Type} {E : U → U → Bool}
/-- the fixed things a tree uses, the uses of x, the turns, the size -/
def fixeds : Act U → List U | .x => [] | .fixed u => [u] | .turned s t => fixeds s ++ fixeds t
def xs : Act U → Nat | .x => 1 | .fixed _ => 0 | .turned s t => xs s + xs t
def turns : Act U → Nat | .x => 0 | .fixed _ => 0 | .turned s t => turns s + turns t + 1
def size : Act U → Nat | .x => 1 | .fixed _ => 1 | .turned s t => size s + size t + 1
theorem size_pos (a : Act U) : 1 ≤ size a := by cases a <;> simp [size] <;> omega
/-- membership helpers -/
theorem m_left {p q r : List U} {f : U} (h : f ∈ p ∨ f ∈ q) : (f ∈ p ∨ f ∈ q) ∨ f ∈ r := Or.inl h
theorem mem3 {s t b : List U} (f : U) :
    ((f ∈ t ∨ f ∈ b) → (f ∈ s ∨ f ∈ t) ∨ f ∈ b) ∧ ((f ∈ s ∨ f ∈ t) → (f ∈ s ∨ f ∈ t) ∨ f ∈ b) ∧ ((f ∈ s ∨ f ∈ b) → (f ∈ s ∨ f ∈ t) ∨ f ∈ b) := by
  refine ⟨fun h => ?_, fun h => Or.inl h, fun h => ?_⟩
  · rcases h with h | h
    · exact Or.inl (Or.inr h)
    · exact Or.inr h
  · rcases h with h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inr h
theorem mem3' {s t b : List U} (f : U) :
    ((f ∈ t ∨ f ∈ b) → f ∈ b ∨ (f ∈ s ∨ f ∈ t)) ∧ ((f ∈ s ∨ f ∈ t) → f ∈ b ∨ (f ∈ s ∨ f ∈ t)) ∧ ((f ∈ s ∨ f ∈ b) → f ∈ b ∨ (f ∈ s ∨ f ∈ t)) := by
  refine ⟨fun h => ?_, fun h => Or.inr h, fun h => ?_⟩
  · rcases h with h | h
    · exact Or.inr (Or.inr h)
    · exact Or.inl h
  · rcases h with h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
/-- **Every tree: fixed things used + uses of x = turns + 1.** -/
theorem leaves (a : Act U) : (fixeds a).length + xs a = turns a + 1 := by
  induction a with
  | x => rfl
  | fixed u => rfl
  | turned s t hs ht => simp only [fixeds, xs, turns, List.length_append]; omega
/-- **A reading depends only on the answers to the fixed things used.** -/
theorem factor (F : Frame E) : ∀ n (a b : Act U), size a + size b ≤ n → ∀ x x' : U,
    (∀ f ∈ fixeds a ++ fixeds b, E f x = E f x') → E (a.at F x) (b.at F x) = E (a.at F x') (b.at F x') := by
  intro n
  induction n with
  | zero => intro a b h; have := size_pos a; omega
  | succ n ih =>
    intro a b hs x x' hf
    have sub : ∀ (p q : Act U), (∀ f, f ∈ fixeds p ++ fixeds q → f ∈ fixeds a ++ fixeds b) → size p + size q ≤ n →
        E (p.at F x) (q.at F x) = E (p.at F x') (q.at F x') := fun p q hpq hn => ih p q hn x x' fun f m => hf f (hpq f m)
    cases a with
    | turned s t =>
      show E (turn F (s.at F x) (t.at F x)) (b.at F x) = E (turn F (s.at F x') (t.at F x')) (b.at F x')
      have hs' := size_pos s; have ht' := size_pos t; have hb' := size_pos b
      simp only [size] at hs
      rw [turn_is F, turn_is F,
        sub t b (fun f m => by simp only [fixeds, List.mem_append] at m ⊢; exact (mem3 f).1 m) (by omega),
        sub s t (fun f m => by simp only [fixeds, List.mem_append] at m ⊢; exact (mem3 f).2.1 m) (by omega),
        sub s b (fun f m => by simp only [fixeds, List.mem_append] at m ⊢; exact (mem3 f).2.2 m) (by omega)]
    | x =>
      cases b with
      | turned s t =>
        show E x (turn F (s.at F x) (t.at F x)) = E x' (turn F (s.at F x') (t.at F x'))
        have hs' := size_pos s; have ht' := size_pos t
        simp only [size] at hs
        have h1 : E (Act.at F x t) x = E (Act.at F x' t) x' := sub t .x (fun f m => by
          rw [show fixeds (Act.x : Act U) = [] from rfl, List.append_nil] at m; exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inr m)))) (by simp only [size]; omega)
        have h2 : E (Act.at F x s) (Act.at F x t) = E (Act.at F x' s) (Act.at F x' t) := sub s t (fun f m => List.mem_append.2 (Or.inr m)) (by omega)
        have h3 : E (Act.at F x s) x = E (Act.at F x' s) x' := sub s .x (fun f m => by
          rw [show fixeds (Act.x : Act U) = [] from rfl, List.append_nil] at m; exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inl m)))) (by simp only [size]; omega)
        rw [F.sym x, F.sym x', turn_is F, turn_is F, h1, h2, h3]
      | x => show E x x = E x' x'; rw [F.self, F.self]
      | fixed g => show E x g = E x' g; rw [F.sym x, F.sym x']; exact hf g (by simp [fixeds])
    | fixed u =>
      cases b with
      | turned s t =>
        show E u (turn F (s.at F x) (t.at F x)) = E u (turn F (s.at F x') (t.at F x'))
        have hs' := size_pos s; have ht' := size_pos t
        simp only [size] at hs
        have h1 : E (Act.at F x t) u = E (Act.at F x' t) u := sub t (.fixed u) (fun f m => by
          rcases List.mem_append.1 m with h | h
          · exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inr h)))
          · exact List.mem_append.2 (Or.inl h)) (by simp only [size]; omega)
        have h2 : E (Act.at F x s) (Act.at F x t) = E (Act.at F x' s) (Act.at F x' t) := sub s t (fun f m => List.mem_append.2 (Or.inr m)) (by omega)
        have h3 : E (Act.at F x s) u = E (Act.at F x' s) u := sub s (.fixed u) (fun f m => by
          rcases List.mem_append.1 m with h | h
          · exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inl h)))
          · exact List.mem_append.2 (Or.inl h)) (by simp only [size]; omega)
        rw [F.sym u, F.sym u, turn_is F, turn_is F, h1, h2, h3]
      | x => show E u x = E u x'; exact hf u (by simp [fixeds])
      | fixed g => rfl
/-- **So a reading that uses x depends on at most as many answers as there are acts** (turns + the comparing). -/
theorem at_most_acts (a b : Act U) (hx : 1 ≤ xs a + xs b) : (fixeds a ++ fixeds b).length ≤ turns a + turns b + 1 := by
  have := leaves a; have := leaves b; simp only [List.length_append]; omega

/-! ## Part 2: a register program, written as a formula -/
inductive Fm (U : Type) | ans (g : U) | const (c : Bool) | add (p q : Fm U) | mul (p q : Fm U)
/-- its value, given x's answers `a g` -/
def Fm.ev (a : U → Bool) : Fm U → Bool
  | .ans g => a g | .const c => c | .add p q => xor (p.ev a) (q.ev a) | .mul p q => p.ev a && q.ev a
/-- its products -/
def Fm.cost : Fm U → Nat | .ans _ => 0 | .const _ => 0 | .add p q => p.cost + q.cost | .mul p q => p.cost + q.cost + 1
/-- put a formula in place of each answer -/
def Fm.sub (σ : U → Fm U) : Fm U → Fm U
  | .ans g => σ g | .const c => .const c | .add p q => .add (p.sub σ) (q.sub σ) | .mul p q => .mul (p.sub σ) (q.sub σ)
theorem ev_sub (σ : U → Fm U) (a : U → Bool) (p : Fm U) : (p.sub σ).ev a = p.ev (fun g => (σ g).ev a) := by
  induction p with
  | ans g => rfl
  | const c => rfl
  | add p q hp hq => simp only [Fm.sub, Fm.ev, hp, hq]
  | mul p q hp hq => simp only [Fm.sub, Fm.ev, hp, hq]
theorem cost_sub (σ : U → Fm U) (h : ∀ g, (σ g).cost = 0) (p : Fm U) : (p.sub σ).cost = p.cost := by
  induction p with
  | ans g => exact h g
  | const c => rfl
  | add p q hp hq => simp only [Fm.sub, Fm.cost, hp, hq]
  | mul p q hp hq => simp only [Fm.sub, Fm.cost, hp, hq]

/-! ## Part 3: x used once -/
/-- one step on the way from x: the thing that carries x is turned by σ, or it turns σ -/
inductive Step (U : Type) | by_ (σ : U) | turns (σ : U)
noncomputable def Step.go (F : Frame E) : Step U → U → U | .by_ σ, u => turn F σ u | .turns σ, u => turn F u σ
noncomputable def walk (F : Frame E) : List (Step U) → U → U | [], x => x | st :: l, x => walk F l (st.go F x)
/-- the steps in which the thing that carries x does the turning -/
def paid : List (Step U) → Nat | [] => 0 | .by_ _ :: l => paid l | .turns _ :: l => paid l + 1
theorem paid_append (l l' : List (Step U)) : paid (l ++ l') = paid l + paid l' := by
  induction l with
  | nil => simp [paid]
  | cons st l ih =>
    cases st with
    | by_ σ => show paid (l ++ l') = paid l + paid l'; exact ih
    | turns σ => show paid (l ++ l') + 1 = paid l + 1 + paid l'; rw [ih]; omega
theorem walk_append (F : Frame E) (l : List (Step U)) (st : Step U) (x : U) : walk F (l ++ [st]) x = st.go F (walk F l x) := by
  induction l generalizing x with
  | nil => rfl
  | cons a l ih => exact ih (a.go F x)
/-- **One product for each turn made by the thing that carries x; none for the others.** -/
theorem one_product_per_paid (F : Frame E) : ∀ (l : List (Step U)) (w : U),
    ∃ Φ : Fm U, Φ.cost ≤ paid l ∧ ∀ x, E (walk F l x) w = Φ.ev (fun g => E g x)
  | [], w => ⟨.ans w, Nat.le_refl 0, fun x => F.sym x w⟩
  | .by_ σ :: l, w => by
    obtain ⟨Φ, hc, hv⟩ := one_product_per_paid F l w
    refine ⟨Φ.sub (fun g => if E σ g then .add (.ans g) (.ans σ) else .ans g), ?_, fun x => ?_⟩
    · rw [cost_sub]
      · exact hc
      · intro g; by_cases h : E σ g = true
        · simp only [h, if_true]; rfl
        · simp only [h]; rfl
    · show E (walk F l (turn F σ x)) w = _
      rw [hv, ev_sub]; congr 1; funext g
      rw [F.sym g (turn F σ x), turn_is F, F.sym x g]
      by_cases h : E σ g = true
      · simp only [h, if_true, Fm.ev, Bool.and_true]
      · simp only [h, Fm.ev, Bool.and_false, Bool.xor_false, Bool.false_eq_true, if_false]
  | .turns σ :: l, w => by
    obtain ⟨Φ, hc, hv⟩ := one_product_per_paid F l w
    refine ⟨.add (.const (E (walk F l σ) w)) (.mul (.ans σ) (.add (.const (E (walk F l σ) w)) (Φ.sub (fun g => .add (.ans g) (.const (E σ g)))))), ?_, fun x => ?_⟩
    · simp only [Fm.cost]; rw [cost_sub _ (fun _ => rfl)]; simp only [paid]; omega
    · show E (walk F l (turn F x σ)) w = _
      simp only [Fm.ev]
      cases hx : E σ x
      · rw [(placed F σ x).1 hx]; cases E (walk F l σ) w <;> rfl
      · rw [hv, ev_sub]
        have hs : (fun g => E g (turn F x σ)) = (fun g => (Fm.add (.ans g) (.const (E σ g))).ev (fun g => E g x)) := by
          funext g; rw [F.sym g (turn F x σ), turn_is F, F.sym x σ, hx, F.sym x g]; simp only [Fm.ev, Bool.true_and]
          cases E σ g <;> cases E g x <;> rfl
        rw [← hs]; cases E (walk F l σ) w <;> cases Φ.ev (fun g => E g (turn F x σ)) <;> rfl
/-- a tree without x gives the same thing for every x -/
theorem const_at (F : Frame E) : ∀ (a : Act U), xs a = 0 → ∀ x x', a.at F x = a.at F x'
  | .x, h => absurd h (by simp [xs])
  | .fixed _, _ => fun _ _ => rfl
  | .turned s t, h => fun x x' => by
    simp only [xs] at h
    show turn F (s.at F x) (t.at F x) = turn F (s.at F x') (t.at F x')
    rw [const_at F s (by omega) x x', const_at F t (by omega) x x']
/-- a tree that uses x once is a walk from x, with no more paid steps than turns -/
theorem to_walk (F : Frame E) (x0 : U) : ∀ (a : Act U), xs a = 1 → ∃ l : List (Step U), paid l ≤ turns a ∧ ∀ x, a.at F x = walk F l x
  | .x, _ => ⟨[], Nat.le_refl 0, fun _ => rfl⟩
  | .fixed _, h => absurd h (by simp [xs])
  | .turned s t, h => by
    simp only [xs] at h
    rcases (show (xs s = 1 ∧ xs t = 0) ∨ (xs s = 0 ∧ xs t = 1) by omega) with ⟨hs, ht⟩ | ⟨hs, ht⟩
    · obtain ⟨l, hp, hw⟩ := to_walk F x0 s hs
      refine ⟨l ++ [.turns (t.at F x0)], ?_, fun x => ?_⟩
      · rw [paid_append]; simp only [paid, turns]; omega
      · show turn F (s.at F x) (t.at F x) = _; rw [walk_append, ← hw, const_at F t ht x x0]; rfl
    · obtain ⟨l, hp, hw⟩ := to_walk F x0 t ht
      refine ⟨l ++ [.by_ (s.at F x0)], ?_, fun x => ?_⟩
      · rw [paid_append]; simp only [paid, turns]; omega
      · show turn F (s.at F x) (t.at F x) = _; rw [walk_append, ← hw, const_at F s hs x x0]; rfl
/-- each comparing of the reading uses x at most once -/
def OnceEach : Ask U → Prop | .compare s t => xs s + xs t ≤ 1 | .other p q => OnceEach p ∧ OnceEach q
def askTurns : Ask U → Nat | .compare s t => turns s + turns t | .other p q => askTurns p + askTurns q
def comparings : Ask U → Nat | .compare _ _ => 1 | .other p q => comparings p + comparings q
/-- **The bill.** A reading whose comparings each use x at most once needs at most (its turns) products:
    at most (acts - comparings), so below the act count, whatever the nesting and whoever does the turning. -/
theorem bill (F : Frame E) (x0 : U) : ∀ q : Ask U, OnceEach q →
    ∃ Φ : Fm U, Φ.cost ≤ askTurns q ∧ Φ.cost + comparings q ≤ askTurns q + comparings q ∧ ∀ x, q.at F x = Φ.ev (fun g => E g x)
  | .compare s t, h => by
    simp only [OnceEach] at h
    suffices ∃ Φ : Fm U, Φ.cost ≤ turns s + turns t ∧ ∀ x, E (s.at F x) (t.at F x) = Φ.ev (fun g => E g x) by
      obtain ⟨Φ, hc, hv⟩ := this; exact ⟨Φ, hc, by simp only [askTurns, comparings]; omega, hv⟩
    rcases (show (xs s = 0 ∧ xs t = 0) ∨ (xs s = 1 ∧ xs t = 0) ∨ (xs s = 0 ∧ xs t = 1) by omega) with ⟨hs, ht⟩ | ⟨hs, ht⟩ | ⟨hs, ht⟩
    · exact ⟨.const (E (s.at F x0) (t.at F x0)), Nat.zero_le _, fun x => by rw [const_at F s hs x x0, const_at F t ht x x0]; rfl⟩
    · obtain ⟨l, hp, hw⟩ := to_walk F x0 s hs
      obtain ⟨Φ, hc, hv⟩ := one_product_per_paid F l (t.at F x0)
      exact ⟨Φ, by omega, fun x => by rw [hw, const_at F t ht x x0, hv]⟩
    · obtain ⟨l, hp, hw⟩ := to_walk F x0 t ht
      obtain ⟨Φ, hc, hv⟩ := one_product_per_paid F l (s.at F x0)
      exact ⟨Φ, by omega, fun x => by rw [hw, const_at F s hs x x0, F.sym, hv]⟩
  | .other p q, h => by
    obtain ⟨Φ, hc, -, hv⟩ := bill F x0 p h.1
    obtain ⟨Ψ, hc', -, hv'⟩ := bill F x0 q h.2
    exact ⟨.add Φ Ψ, by simp only [Fm.cost, askTurns]; omega, by simp only [Fm.cost, askTurns, comparings]; omega,
      fun x => by show xor (p.at F x) (q.at F x) = xor (Φ.ev _) (Ψ.ev _); rw [hv, hv']⟩
#print axioms leaves
#print axioms factor
#print axioms at_most_acts
#print axioms one_product_per_paid
#print axioms to_walk
#print axioms bill
end ActsBill
