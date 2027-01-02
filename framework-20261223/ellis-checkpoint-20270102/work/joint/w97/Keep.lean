import Mathlib
/-! # Whoever keeps something has an i. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 97.
B u v = 1: other, 0: silent. q: the charge, by twos. What acts make is odd. An i: an odd sum that is silent to everything in question. -/
open Finset
set_option linter.unusedSectionVars false
namespace Keep
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
section world
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2)
/-- **1. Keep one made thing J, and it is an i for all that is beside it.** Beside J: silent to J. Of v and v + J nothing beside J tells one from the other, and just one of the two is odd. So every question beside J is carried by something odd. -/
theorem keep_one (pol : ∀ u v, q (u + v) = q u + q v + B u v) (J : V) (odd : q J = 1) (v : V) (beside : B v J = 0) : (q v = 1 ∧ q (v + J) = 0 ∨ q v = 0 ∧ q (v + J) = 1) ∧ ∀ w, B w J = 0 → B w (v + J) = B w v := by
  refine ⟨?_, fun w hw => by rw [map_add, hw, add_zero]⟩
  rcases bit (q v) with z | z
  · exact .inr ⟨z, by rw [pol, z, odd, beside, zero_add, add_zero]⟩
  · exact .inl ⟨z, by rw [pol, z, odd, beside, add_zero]; rfl⟩
/-- **2. Whoever is sure of anything has an i.** All that is sure is spanned by made things C, which are silent to each other (run 94). If anything at all is sure, beside nothing, then something odd is, J. It is silent to all that is sure, and to all that can be asked without giving up what is sure. -/
theorem sure_has_one (C : Set V) (made : ∀ c ∈ C, q c = 1) (sil : ∀ u ∈ C, ∀ v ∈ C, B u v = 0) (any : ∃ s ∈ Submodule.span (ZMod 2) C, s ≠ 0) : ∃ J ∈ Submodule.span (ZMod 2) C, q J = 1 ∧ (∀ s ∈ Submodule.span (ZMod 2) C, B s J = 0) ∧ ∀ v, (∀ s ∈ Submodule.span (ZMod 2) C, B v s = 0) → B v J = 0 := by
  have : C.Nonempty := by
    by_contra e
    obtain ⟨s, hs, s0⟩ := any
    rw [Set.not_nonempty_iff_eq_empty.1 e, Submodule.span_empty, Submodule.mem_bot] at hs
    exact s0 hs
  obtain ⟨J, hJ⟩ := this
  refine ⟨J, Submodule.subset_span hJ, made J hJ, fun s hs => ?_, fun v h => h J (Submodule.subset_span hJ)⟩
  exact Submodule.span_induction (p := fun s _ => B s J = 0) (fun c hc => sil c hc J hJ) (by simp) (fun u v _ _ hu hv => by simp [hu, hv]) (fun r v _ hv => by simp [hv]) hs
/-- **2b. Who is sure only of agreements.** S: all that is sure, of any sort, perhaps with nothing odd in it. Then either something odd is silent to all of it, and can be taken on as an i without giving up anything. Or nothing more can be asked: all that is silent to S is silent to each other. -/
theorem can_take_one (pol : ∀ u v, q (u + v) = q u + q v + B u v) (S : Set V) : (∃ J, q J = 1 ∧ ∀ s ∈ S, B s J = 0) ∨ ∀ u v, (∀ s ∈ S, B s u = 0) → (∀ s ∈ S, B s v = 0) → B u v = 0 := by
  by_cases h : ∃ J, q J = 1 ∧ ∀ s ∈ S, B s J = 0
  · exact .inl h
  · have no : ∀ J, (∀ s ∈ S, B s J = 0) → q J = 0 := fun J hJ => (bit (q J)).resolve_right fun o => h ⟨J, o, hJ⟩
    refine .inr fun u v hu hv => ?_
    have p := pol u v
    rw [no u hu, no v hv, no (u + v) fun s hs => by rw [map_add, hu s hs, hv s hs, add_zero], add_zero, zero_add] at p
    exact p.symm
/-- **3. Two who keep.** What is sure together is silent to each other. So if J₁ and J₂ are both sure, J₁ + J₂ is sure as well, and is even: the two stay in step, as one i. If they are other, nobody is sure of both. -/
theorem two_keepers (pol : ∀ u v, q (u + v) = q u + q v + B u v) (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (J₁ J₂ : V) (h₁ : J₁ ∈ S) (h₂ : J₂ ∈ S) (o₁ : q J₁ = 1) (o₂ : q J₂ = 1) : B J₁ J₂ = 0 ∧ J₁ + J₂ ∈ S ∧ q (J₁ + J₂) = 0 :=
  ⟨iso _ h₁ _ h₂, S.add_mem h₁ h₂, by rw [pol, o₁, o₂, iso _ h₁ _ h₂, add_zero]; rfl⟩
/-- **4. Nobody who keeps J can tell whether the world has an i.** Take any world with an i: J is odd and silent to everything in it. Then there is a bigger world, with one thing c more, where J is no i: c is odd and other to J. And what lies beside J there is just the first world, with the same comparing and the same charge. -/
theorem nobody_can_tell (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (pol : ∀ u v, q (u + v) = q u + q v + B u v) (J : V) (odd : q J = 1) (sil : ∀ v, B v J = 0) : ∃ (B' : (V × ZMod 2) →ₗ[ZMod 2] (V × ZMod 2) →ₗ[ZMod 2] ZMod 2) (q' : V × ZMod 2 → ZMod 2), (∀ x, B' x x = 0) ∧ (∀ x y, B' x y = B' y x) ∧ (∀ x y, q' (x + y) = q' x + q' y + B' x y) ∧ (∀ u v, B' (u, 0) (v, 0) = B u v) ∧ (∀ v, q' (v, 0) = q v) ∧ q' (0, 1) = 1 ∧ B' (0, 1) (J, 0) = 1 ∧ ∀ x : V × ZMod 2, B' x (J, 0) = 0 ↔ x.2 = 0 := by
  have q0 : q 0 = 0 := by have := pol 0 0; simp only [add_zero, map_zero, self_eq_add_left] at this; exact this
  have J0 : J ≠ 0 := fun e => by rw [e, q0] at odd; exact zero_ne_one odd
  obtain ⟨f, hf⟩ : ∃ f : V →ₗ[ZMod 2] ZMod 2, f J ≠ 0 := by
    by_contra no; push_neg at no; exact J0 ((Module.forall_dual_apply_eq_zero_iff (ZMod 2) J).1 no)
  have f1 : f J = 1 := (bit _).resolve_left hf
  let B' : (V × ZMod 2) →ₗ[ZMod 2] (V × ZMod 2) →ₗ[ZMod 2] ZMod 2 := LinearMap.mk₂ (ZMod 2) (fun x y => B x.1 y.1 + x.2 * f y.1 + y.2 * f x.1)
    (fun x x' y => by simp only [Prod.fst_add, Prod.snd_add, map_add, LinearMap.add_apply]; ring) (fun c x y => by simp only [Prod.smul_fst, Prod.smul_snd, map_smul, LinearMap.smul_apply, smul_eq_mul]; ring)
    (fun x y y' => by simp only [Prod.fst_add, Prod.snd_add, map_add]; ring) (fun c x y => by simp only [Prod.smul_fst, Prod.smul_snd, map_smul, smul_eq_mul]; ring)
  have ev : ∀ x y, B' x y = B x.1 y.1 + x.2 * f y.1 + y.2 * f x.1 := fun _ _ => rfl
  have t : (2 : ZMod 2) = 0 := rfl
  refine ⟨B', fun x => q x.1 + x.2 + x.2 * f x.1, fun x => ?_, fun x y => ?_, fun x y => ?_, fun u v => ?_, fun v => ?_, ?_, ?_, fun x => ?_⟩
  · rw [ev, self]; linear_combination (x.2 * f x.1) * t
  · rw [ev, ev, sym]; ring
  · simp only [ev, Prod.fst_add, Prod.snd_add, pol, map_add]; ring
  · simp [ev]
  · simp
  · simp [q0]
  · simp [ev, f1]
  · simp [ev, sil, f1]
/-- **5. The price is one cell, and so six things again.** Two cells beside J: e₁ other to f₁, e₂ other to f₂, and no other pair. And something, c, is other to J. Then the world has three cells: six things of it are independent. -/
theorem six_again (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) [Module.Finite (ZMod 2) V] (e₁ f₁ e₂ f₂ J c : V) (h₁ : B e₁ f₁ = 1) (h₂ : B e₂ f₂ = 1) (a : B e₁ e₂ = 0) (b : B e₁ f₂ = 0) (d : B f₁ e₂ = 0) (g : B f₁ f₂ = 0) (j₁ : B e₁ J = 0) (j₂ : B f₁ J = 0) (j₃ : B e₂ J = 0) (j₄ : B f₂ J = 0) (o : B c J = 1) : 6 ≤ Module.finrank (ZMod 2) V := by
  have li : LinearIndependent (ZMod 2) ![c, e₁, f₁, e₂, f₂, J] := by
    rw [Fintype.linearIndependent_iff]
    intro w h
    simp only [Fin.sum_univ_six, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons, Matrix.cons_val_three, Matrix.cons_val_four, Matrix.cons_val', Matrix.cons_val_fin_one] at h
    have at' : ∀ x, B x (w 0 • c + w 1 • e₁ + w 2 • f₁ + w 3 • e₂ + w 4 • f₂ + w 5 • J) = 0 := fun x => by rw [show w 0 • c + w 1 • e₁ + w 2 • f₁ + w 3 • e₂ + w 4 • f₂ + w 5 • J = 0 from h, map_zero]
    have w0 : w 0 = 0 := by have := at' J; simpa [sym J c, sym J e₁, sym J f₁, sym J e₂, sym J f₂, o, j₁, j₂, j₃, j₄, self] using this
    have w1 : w 1 = 0 := by have := at' f₁; simpa [w0, sym f₁ e₁, h₁, self, d, g, j₂] using this
    have w2 : w 2 = 0 := by have := at' e₁; simpa [w0, h₁, self, a, b, j₁] using this
    have w3 : w 3 = 0 := by have := at' f₂; simpa [w0, w1, w2, sym f₂ e₂, h₂, self, j₄] using this
    have w4 : w 4 = 0 := by have := at' e₂; simpa [w0, w1, w2, h₂, self, j₃] using this
    have w5 : w 5 = 0 := by have := at' c; simpa [w0, w1, w2, w3, w4, o] using this
    intro i; fin_cases i <;> assumption
  simpa using li.fintype_card_le_finrank
end world
/-! ## The least world with records: a row of five and a sixth at its middle. A sum is a number below 64, its bits are its things. -/
def adj : ℕ → ℕ
  | 0 => 2 | 1 => 5 | 2 => 42 | 3 => 20 | 4 => 8 | 5 => 4 | _ => 0
def pop (n : ℕ) : ℕ := (List.range 6).countP fun i => n.testBit i
def other (u v : ℕ) : Bool := (List.range 6).countP (fun i => u.testBit i && pop (adj i &&& v) % 2 == 1) % 2 == 1
def charge (v : ℕ) : Bool := (pop v + (List.range 6).countP (fun i => v.testBit i && v.testBit (i + 1) && decide (i < 4)) + (if v.testBit 2 && v.testBit 5 then 1 else 0)) % 2 == 1
def things : List ℕ := (List.range 64).filter charge
/-- what lies beside a kept thing J -/
def beside (J : ℕ) : List ℕ := things.filter fun v => v != J && !other v J
/-- **6. The least world with records, one thing kept, is the place with four ways.** 36 odd sums. Whichever of them is kept, 15 are beside it, and they carry each question beside it just once. That is the complete place of two cells of run 95. -/
theorem keep_one_of_six : things.length = 36 ∧ ∀ J ∈ things, (beside J).length = 15 ∧ ((List.range 64).all fun v => other v J || v == 0 || v == J || ((beside J).contains v != (beside J).contains (v ^^^ J))) = true := by decide +kernel
/-- five beside the sixth thing, each two other; together they are the one that is kept -/
def five : List ℕ := [1, 2, 43, 51, 59]
theorem five_beside : (five.all fun v => (beside 32).contains v) = true ∧ (five.all fun u => five.all fun v => u == v || other u v) = true ∧ five.foldl (· ^^^ ·) 0 = 32 := by decide +kernel
/-! ## Each record has its own three cells, in every world (a reading of the Finster session, proved here) -/
section own
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- if no sum of some of the a i is silent to everything, each can be told alone -/
theorem told_alone {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → V) (indep : ∀ w : ι → ZMod 2, (∀ v, ∑ i, B v (a i) * w i = 0) → w = 0) : ∃ t : ι → V, ∀ i j, B (t i) (a j) = if i = j then 1 else 0 := by
  let φ : V →ₗ[ZMod 2] (ι → ZMod 2) := LinearMap.pi fun i => B.flip (a i)
  have onto : LinearMap.range φ = ⊤ := by
    by_contra no
    obtain ⟨f, f0, hf⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 no)
    have ev : ∀ g : ι → ZMod 2, f g = ∑ i, g i * f (Pi.single i 1) := fun g => by
      conv_lhs => rw [← Finset.univ_sum_single g]
      rw [map_sum]; refine sum_congr rfl fun i _ => ?_
      rw [show (Pi.single i (g i) : ι → ZMod 2) = g i • Pi.single i 1 by rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul, smul_eq_mul]
    have w0 := indep (fun i => f (Pi.single i 1)) fun v => by
      have : f (φ v) = 0 := hf ⟨v, rfl⟩
      rwa [ev] at this
    exact f0 (LinearMap.ext fun g => by rw [ev]; simp [fun i => congrFun w0 i])
  choose t ht using fun i => LinearMap.range_eq_top.1 onto (Pi.single i 1)
  exact ⟨t, fun i j => by have := congrFun (ht i) j; rw [Pi.single_apply] at this; simpa [φ, eq_comm] using this⟩
/-- **8. Every record has its own three cells.** Any world, of any size. a 0: the thing, a 1: its record, a 2: what the judge keeps. They are silent to each other and told apart, and c is other to all three (run 94). Then there are t 0, t 1, t 2, each other to its own a and silent to the other two, which together are c. So thing, record and judge have a cell each, c lies in the three together, and nothing in these three cells but nothing itself is silent to all six. -/
theorem own_three_cells (a : Fin 3 → V) (c : V) (sil : ∀ i j, B (a i) (a j) = 0) (o : ∀ i, B c (a i) = 1) (apart : ∀ i j, i ≠ j → ∃ v, B v (a i) ≠ B v (a j)) : ∃ t : Fin 3 → V, (∀ i j, B (t i) (a j) = if i = j then 1 else 0) ∧ t 0 + t 1 + t 2 = c ∧ ∀ α β : Fin 3 → ZMod 2, (∀ j, B (∑ i, α i • a i + ∑ i, β i • t i) (a j) = 0) → (∀ j, B (t j) (∑ i, α i • a i + ∑ i, β i • t i) = 0) → α = 0 ∧ β = 0 := by
  obtain ⟨s, hs⟩ := told_alone B a fun w h => by
    have hc := h c
    simp only [Fin.sum_univ_three, o, one_mul] at hc
    have pair : ∀ i j, i ≠ j → ¬ (∀ v, B v (a i) + B v (a j) = 0) := fun i j ij z => by
      obtain ⟨v, hv⟩ := apart i j ij
      have := z v
      rcases bit (B v (a i)) with p | p <;> rcases bit (B v (a j)) with q | q
      · exact hv (p.trans q.symm)
      · rw [p, q] at this; simp at this
      · rw [p, q] at this; simp at this
      · exact hv (p.trans q.symm)
    have h' : ∀ v, B v (a 0) * w 0 + B v (a 1) * w 1 + B v (a 2) * w 2 = 0 := fun v => by have := h v; rwa [Fin.sum_univ_three] at this
    rcases bit (w 0) with p | p <;> rcases bit (w 1) with q | q <;> rcases bit (w 2) with r | r
    · ext i; fin_cases i <;> assumption
    · rw [p, q, r] at hc; simp at hc
    · rw [p, q, r] at hc; simp at hc
    · exact (pair 1 2 (by decide) fun v => by simpa [p, q, r] using h' v).elim
    · rw [p, q, r] at hc; simp at hc
    · exact (pair 0 2 (by decide) fun v => by simpa [p, q, r] using h' v).elim
    · exact (pair 0 1 (by decide) fun v => by simpa [p, q, r] using h' v).elim
    · rw [p, q, r] at hc; exact absurd hc (by decide)
  have tw : ∀ v : V, v + v = 0 := fun v => by
    have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
    rwa [two_smul] at h
  have alone : ∀ i j, B ((![s 0, s 1, c + s 0 + s 1] : Fin 3 → V) i) (a j) = if i = j then 1 else 0 := by
    intro i j; fin_cases i <;> fin_cases j <;> simp [hs, o] <;> decide
  refine ⟨![s 0, s 1, c + s 0 + s 1], alone, ?_, fun α β h1 h2 => ?_⟩
  · show s 0 + s 1 + (c + s 0 + s 1) = c
    rw [show s 0 + s 1 + (c + s 0 + s 1) = (s 0 + s 0) + (s 1 + s 1) + c by abel, tw, tw, zero_add, zero_add]
  · generalize (![s 0, s 1, c + s 0 + s 1] : Fin 3 → V) = t at alone h1 h2
    have hβ : ∀ j, β j = 0 := fun j => by
      have := h1 j
      simpa [map_add, map_sum, LinearMap.add_apply, LinearMap.sum_apply, sil, alone] using this
    have hα : ∀ j, α j = 0 := fun j => by
      have := h2 j
      simpa [map_add, map_sum, hβ, alone] using this
    exact ⟨funext hα, funext hβ⟩
end own
end Keep
#print axioms Keep.keep_one
#print axioms Keep.sure_has_one
#print axioms Keep.can_take_one
#print axioms Keep.two_keepers
#print axioms Keep.nobody_can_tell
#print axioms Keep.six_again
#print axioms Keep.keep_one_of_six
#print axioms Keep.five_beside
#print axioms Keep.own_three_cells
