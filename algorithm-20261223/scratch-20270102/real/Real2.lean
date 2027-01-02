namespace Realize
open SwitchSAT
/-- The OR chain on the graph: incoming vertex e, literal vertices, first free vertex pos; palette vertices p0, p2. -/
def chainEdges (p0 p2 : Nat) : Nat → List Nat → Nat → List (Nat × Nat)
  | _, [], _ => []
  | e, [l], pos => [(pos, pos + 1), (pos + 1, pos + 2), (pos, pos + 2), (pos, e), (pos + 1, l), (pos + 2, p0)]
  | e, l :: l' :: ls, pos =>
    [(pos, p2), (pos + 1, p2), (pos, pos + 1),
     (pos + 2, pos + 3), (pos + 3, pos + 4), (pos + 2, pos + 4), (pos + 2, e), (pos + 3, l), (pos + 4, pos)] ++
    chainEdges p0 p2 (pos + 1) (l' :: ls) (pos + 5)
theorem bool_of (x : Fin 3) (h : x ≠ 2) : x = 0 ∨ x = 1 := by revert x; decide
/-- Colouring ⇒ the chain law, with palette colours 0 (p0) and 2 (p2). -/
theorem chain_forced (c : Nat → Fin 3) (p0 p2 : Nat) (h0 : c p0 = 0) (h2 : c p2 = 2) :
    ∀ (lits : List Nat) (e pos : Nat), lits ≠ [] → c e ≠ 2 → (∀ l ∈ lits, c l ≠ 2) →
    Proper (chainEdges p0 p2 e lits pos) c → chainB (decide (c e = 1)) (lits.map fun l => decide (c l = 1))
  | [], _, _, h, _, _, _ => absurd rfl h
  | [l], e, pos, _, he, hl, hP => by
    have E : ∀ x ∈ chainEdges p0 p2 e [l] pos, c x.1 ≠ c x.2 := hP
    simp only [chainEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at E
    obtain ⟨a, b, d, f, g, k⟩ := E
    have n := (tri_ok (c e) (c l) (c p0)).mp ⟨_, _, _, a, b, d, f, g, k⟩
    have hl' := hl l (List.mem_singleton_self l)
    simp only [List.map_cons, List.map_nil, chainB]
    rw [h0] at n
    rcases bool_of _ he with x | x <;> rcases bool_of _ hl' with y | y <;> simp_all
  | l :: l' :: ls, e, pos, _, he, hl, hP => by
    obtain ⟨hP1, hP2⟩ := proper_append _ _ c hP
    have E : ∀ x ∈ [(pos, p2), (pos + 1, p2), (pos, pos + 1), (pos + 2, pos + 3), (pos + 3, pos + 4), (pos + 2, pos + 4),
      (pos + 2, e), (pos + 3, l), (pos + 4, pos)], c x.1 ≠ c x.2 := hP1
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at E
    obtain ⟨u2, ub2, uub, a, b, d, f, g, k⟩ := E
    have n := (tri_ok (c e) (c l) (c pos)).mp ⟨_, _, _, a, b, d, f, g, k⟩
    have rest := chain_forced c p0 p2 h0 h2 (l' :: ls) (pos + 1) (pos + 5) (by simp) (by rw [h2] at ub2; exact ub2)
      (fun x hx => hl x (List.mem_cons_of_mem l hx)) hP2
    have hl' := hl l (List.mem_cons_self l _)
    rw [h2] at u2 ub2
    simp only [List.map_cons, chainB]
    refine ⟨decide (c pos = 1), ?_, ?_⟩
    · rcases bool_of _ he with x | x <;> rcases bool_of _ hl' with y | y <;> rcases bool_of _ u2 with z | z <;> simp_all
    · have : decide (c (pos + 1) = 1) = !decide (c pos = 1) := by
        rcases bool_of _ u2 with z | z <;> rcases bool_of _ ub2 with w | w <;> simp_all
      rw [← this]; simpa using rest
/-- The chain colouring: incoming value e, literal values, from position pos. -/
def chainCol (e : Bool) : List Bool → Nat → Nat → Fin 3
  | [], _, _ => 0
  | [l], pos, v => let t := corners (fb e) (fb l) 0
                   if v = pos then t.1 else if v = pos + 1 then t.2.1 else t.2.2
  | l :: l' :: ls, pos, v =>
    let u := !(e || l)
    let t := corners (fb e) (fb l) (fb u)
    if v = pos then fb u else if v = pos + 1 then fb (!u) else if v = pos + 2 then t.1 else if v = pos + 3 then t.2.1
    else if v = pos + 4 then t.2.2 else chainCol (!u) (l' :: ls) (pos + 5) v
theorem corners_ok : ∀ a b c : Fin 3, ¬ (a = b ∧ b = c) →
    (corners a b c).1 ≠ (corners a b c).2.1 ∧ (corners a b c).2.1 ≠ (corners a b c).2.2 ∧
    (corners a b c).1 ≠ (corners a b c).2.2 ∧ (corners a b c).1 ≠ a ∧ (corners a b c).2.1 ≠ b ∧
    (corners a b c).2.2 ≠ c := by decide
/-- The chain law ⇒ the chain colouring is proper, for any colouring that agrees with it on the chain vertices. -/
theorem chain_colour (c : Nat → Fin 3) (p0 p2 : Nat) (h0 : c p0 = 0) (h2 : c p2 = 2) :
    ∀ (lits : List Nat) (vals : List Bool) (e : Nat) (ev : Bool) (pos : Nat), lits.length = vals.length →
    c e = fb ev → (∀ i, i < lits.length → c (lits.getD i 0) = fb (vals.getD i false)) →
    (∀ v, pos ≤ v → v < pos + 5 * lits.length → c v = chainCol ev vals pos v) → (∀ l ∈ lits, l < pos) → e < pos →
    p0 < pos → p2 < pos →
    vals ≠ [] → chainB ev vals → Proper (chainEdges p0 p2 e lits pos) c
  | [], _, _, _, _, _, _, _, _, _, _, _, _, _, _ => fun x hx => by cases hx
  | [l], [lv], e, ev, pos, _, he, hl, hc, hlt, hepos, hp0, hp2, _, hch => by
    have hlv := hl 0 (by simp); simp only [List.getD_cons_zero] at hlv
    have nae : ¬ (fb ev = fb lv ∧ fb lv = 0) := by simp only [chainB] at hch; revert hch; cases ev <;> cases lv <;> decide
    have K := corners_ok (fb ev) (fb lv) 0 nae
    have c0 : c pos = (corners (fb ev) (fb lv) 0).1 := by rw [hc pos (Nat.le_refl _) (by simp)]; simp [chainCol]
    have c1 : c (pos + 1) = (corners (fb ev) (fb lv) 0).2.1 := by rw [hc _ (by omega) (by simp)]; simp [chainCol]
    have c2 : c (pos + 2) = (corners (fb ev) (fb lv) 0).2.2 := by rw [hc _ (by omega) (by simp)]; simp [chainCol]
    intro x hx
    simp only [chainEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [c0, c1, c2, he, hlv, h0] <;> simp only [K, ne_eq, not_false_eq_true]
  | [_], [], _, _, _, h, _, _, _, _, _, _, _, _, _ => by simp at h
  | [_], _ :: _ :: _, _, _, _, h, _, _, _, _, _, _, _, _, _ => by simp at h
  | l :: l' :: ls, lv :: vs, e, ev, pos, hlen, he, hl, hc, hlt, hepos, hp0, hp2, _, hch => by
    obtain ⟨lv', vs', rfl⟩ : ∃ lv' vs', vs = lv' :: vs' := by
      cases vs with
      | nil => simp at hlen
      | cons a b => exact ⟨a, b, rfl⟩
    have hlv := hl 0 (by simp); simp only [List.getD_cons_zero] at hlv
    let u := !(ev || lv)
    have nae : ¬ (fb ev = fb lv ∧ fb lv = fb u) := by
      show ¬ (fb ev = fb lv ∧ fb lv = fb (!(ev || lv))); cases ev <;> cases lv <;> decide
    have K := corners_ok (fb ev) (fb lv) (fb u) nae
    have L5 : ∀ j, j < 5 → pos + j < pos + 5 * (l :: l' :: ls).length := fun j hj => by simp; omega
    have cu : c pos = fb u := by rw [hc pos (Nat.le_refl _) (by have := L5 0 (by omega); omega)]; simp [chainCol, u]
    have cub : c (pos + 1) = fb (!u) := by rw [hc _ (by omega) (L5 1 (by omega))]; simp [chainCol, u]
    have k0 : c (pos + 2) = (corners (fb ev) (fb lv) (fb u)).1 := by rw [hc _ (by omega) (L5 2 (by omega))]; simp [chainCol, u]
    have k1 : c (pos + 3) = (corners (fb ev) (fb lv) (fb u)).2.1 := by rw [hc _ (by omega) (L5 3 (by omega))]; simp [chainCol, u]
    have k2 : c (pos + 4) = (corners (fb ev) (fb lv) (fb u)).2.2 := by rw [hc _ (by omega) (L5 4 (by omega))]; simp [chainCol, u]
    have hch' : chainB (!u) (lv' :: vs') := by
      simp only [chainB] at hch
      obtain ⟨w, hw1, hw2⟩ := hch
      have := (chainB_iff (lv' :: vs') (!w) (by simp)).mp hw2
      apply (chainB_iff (lv' :: vs') (!u) (by simp)).mpr
      show ((!(!(ev || lv))) || _) = true
      revert hw1 this; cases ev <;> cases lv <;> cases w <;> simp
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        simp only [cu, cub, k0, k1, k2, he, hlv, h2] <;> simp only [K, ne_eq, not_false_eq_true] <;>
        (try (cases u <;> decide))
    · exact chain_colour c p0 p2 h0 h2 (l' :: ls) (lv' :: vs') (pos + 1) (!u) (pos + 5) (by simpa using hlen) cub
        (fun i hi => by have := hl (i + 1) (by simp at hi ⊢; omega); simpa using this)
        (fun v hv hv' => by
          rw [hc v (by omega) (by simp at hv' ⊢; omega)]; simp only [chainCol, u]; rw [if_neg (by omega), if_neg (by omega),
          if_neg (by omega), if_neg (by omega), if_neg (by omega)])
        (fun x hx => by have := hlt x (List.mem_cons_of_mem l hx); omega) (by omega) (by omega) (by omega) (by simp) hch' x hx
end Realize
