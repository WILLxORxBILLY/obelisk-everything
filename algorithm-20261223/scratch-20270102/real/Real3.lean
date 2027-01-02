namespace Realize
open SwitchSAT
def bitOf (a x : Fin 3) : Fin 3 := if x = a then 0 else 1
/-- Internal colours (y, w1, w2, w3, w4) of the test gadget, found by search. -/
def tsearch : Fin 3 → Fin 3 → Fin 3 × Fin 3 × Fin 3 × Fin 3 × Fin 3
  | 0, 0 => (0, 1, 2, 0, 0) | 0, 1 => (0, 0, 0, 0, 0) | 0, 2 => (0, 0, 0, 0, 0)
  | 1, 0 => (0, 1, 1, 0, 0) | 1, 1 => (1, 0, 2, 0, 0) | 1, 2 => (0, 1, 1, 0, 0)
  | 2, 0 => (1, 2, 2, 0, 2) | 2, 1 => (1, 2, 0, 0, 2) | 2, 2 => (2, 1, 0, 1, 1)
theorem tsearch_ok : ∀ a x : Fin 3, okE (testEdges a) (lc x (bitOf a x) (tsearch a x).1 (tsearch a x).2.1
    (tsearch a x).2.2.1 (tsearch a x).2.2.2.1 (tsearch a x).2.2.2.2) = true := by decide
theorem bitOf_fb : ∀ a x : Fin 3, bitOf a x = fb (decide (x ≠ a)) := by decide
theorem test_small : ∀ a : Fin 3, ∀ e ∈ testEdges a, e.1 ≤ 9 ∧ e.2 ≤ 9 := by decide
theorem okE_congr (E : List (Nat × Nat)) (f g : Nat → Fin 3) (hE : ∀ e ∈ E, e.1 ≤ 9 ∧ e.2 ≤ 9)
    (h : ∀ v, v ≤ 9 → f v = g v) : okE E f = okE E g := by
  unfold okE
  induction E with
  | nil => rfl
  | cons e E ih =>
    simp only [List.all_cons]
    rw [h e.1 (hE e (List.mem_cons_self e E)).1, h e.2 (hE e (List.mem_cons_self e E)).2,
      ih (fun e' he' => hE e' (List.mem_cons_of_mem e he'))]
/-- Local test-gadget names to the graph: x ↦ input i, b ↦ β + 6i, y, w1..w4 ↦ β + 6i + 1..5, palette ↦ n, n+1, n+2. -/
def embT (n β i : Nat) (v : Nat) : Nat := if v = 0 then i else if v ≤ 6 then β + 6 * i + (v - 1) else n + (v - 7)
def blockEdges (n : Nat) (f : List (Fin 3)) (β : Nat) : List (Nat × Nat) :=
  ((List.range n).flatMap fun i => (testEdges (f.getD i 0)).map fun e => (embT n β i e.1, embT n β i e.2)) ++
  chainEdges n (n + 2) n ((List.range n).map fun i => β + 6 * i) (β + 6 * n)
def blocks (n : Nat) : Nat → List (List (Fin 3)) → List (Nat × Nat)
  | _, [] => []
  | β, f :: fs => blockEdges n f β ++ blocks n (β + 11 * n) fs
def pats : Nat → List (List (Fin 3))
  | 0 => [[]]
  | n + 1 => (pats n).flatMap fun p => allF.map fun a => a :: p
/-- The graph for a table R on n inputs (vertices 0..n-1): a palette triangle n, n+1, n+2, and one block per
    forbidden word. -/
def graph (n : Nat) (R : List (Fin 3) → Bool) : List (Nat × Nat) :=
  [(n, n + 1), (n + 1, n + 2), (n, n + 2)] ++ blocks n (n + 3) ((pats n).filter fun f => !R f)
theorem mem_pats : ∀ (n : Nat) (w : List (Fin 3)), w.length = n → w ∈ pats n
  | 0, [], _ => List.mem_singleton_self _
  | n + 1, a :: p, h => List.mem_flatMap.mpr ⟨p, mem_pats n p (by simpa using h), List.mem_map.mpr ⟨a, mem_allF a, rfl⟩⟩
theorem pats_len : ∀ (n : Nat) (w : List (Fin 3)), w ∈ pats n → w.length = n
  | 0, w, h => by simp [pats] at h; simp [h]
  | n + 1, w, h => by
    obtain ⟨p, hp, hw⟩ := List.mem_flatMap.mp h
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hw
    simp [pats_len n p hp]
theorem pat_ext : ∀ (w f : List (Fin 3)), w.length = f.length → (∀ i, i < w.length → w.getD i 0 = f.getD i 0) → w = f
  | [], [], _, _ => rfl
  | a :: w, b :: f, hl, h => by
    have h0 := h 0 (by simp); simp only [List.getD_cons_zero] at h0
    rw [h0, pat_ext w f (by simpa using hl) (fun i hi => by have := h (i + 1) (by simp; omega); simpa using this)]
  | [], _ :: _, hl, _ => by simp at hl
  | _ :: _, [], hl, _ => by simp at hl
theorem getD_range_map {α : Type} (g : Nat → α) (n i : Nat) (d : α) (hi : i < n) :
    ((List.range n).map g).getD i d = g i := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]
/-- The test gadget, inside the graph, forces bit i to be [x_i ≠ a]. -/
theorem test_forced (n β i : Nat) (a : Fin 3) (c : Nat → Fin 3) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2)
    (hP : Proper ((testEdges a).map fun e => (embT n β i e.1, embT n β i e.2)) c) :
    c (β + 6 * i) = bitOf a (c i) := by
  let g : Nat → Fin 3 := fun v => c (embT n β i v)
  have ok : okE (testEdges a) g = true := by
    unfold okE; rw [List.all_eq_true]; intro e he
    have := hP _ (List.mem_map.mpr ⟨e, he, rfl⟩); simpa [g] using this
  have agree : ∀ v, v ≤ 9 → g v = lc (g 0) (g 1) (g 2) (g 3) (g 4) (g 5) (g 6) v := by
    intro v hv
    match v, hv with
    | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl | 3, _ => rfl | 4, _ => rfl | 5, _ => rfl | 6, _ => rfl
    | 7, _ => simp [g, embT, lc, h0] | 8, _ => simp [g, embT, lc, h1] | 9, _ => simp [g, embT, lc, h2]
  rw [okE_congr _ _ _ (test_small a) agree] at ok
  have := (test_ok a (g 0) (g 1)).mp ⟨_, mem_allF _, _, mem_allF _, _, mem_allF _, _, mem_allF _, _, mem_allF _, ok⟩
  have e0 : g 0 = c i := by simp [g, embT]
  have e1 : g 1 = c (β + 6 * i) := by simp [g, embT]
  rw [← e1, this, e0]; rfl
/-- Colouring ⇒ the block's forbidden word is avoided. -/
theorem block_forced (n : Nat) (hn : 1 ≤ n) (f : List (Fin 3)) (β : Nat) (c : Nat → Fin 3)
    (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2) (hP : Proper (blockEdges n f β) c) :
    ∃ i, i < n ∧ c i ≠ f.getD i 0 := by
  obtain ⟨hT, hC⟩ := proper_append _ _ c hP
  have bit : ∀ i, i < n → c (β + 6 * i) = bitOf (f.getD i 0) (c i) := fun i hi =>
    test_forced n β i _ c h0 h1 h2 (fun e he => hT e (List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, he⟩))
  have ch := chain_forced c n (n + 2) h0 h2 ((List.range n).map fun i => β + 6 * i) n (β + 6 * n)
    (by cases n with | zero => omega | succ k => simp [List.range_succ_eq_map]) (by rw [h0]; decide)
    (fun l hl => by
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hl
      rw [bit i (List.mem_range.mp hi)]; unfold bitOf; split <;> decide) hC
  rw [h0, chainB_iff _ _ (by cases n with | zero => omega | succ k => simp [List.range_succ_eq_map])] at ch
  simp only [List.any_map, List.any_eq_true, List.mem_range, Function.comp, id, decide_eq_true_eq] at ch
  obtain ⟨i, hi, hci⟩ := by simpa using ch
  refine ⟨i, hi, fun he => ?_⟩
  rw [bit i hi, he] at hci; simp [bitOf] at hci
end Realize
