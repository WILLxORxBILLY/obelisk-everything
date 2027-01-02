
/-! ## 62. Inevitability's count (3-studies/otherness/inevitability/boundary.md, lines 94 to 100):
    B_n = (3^n + 3)/6 relabelling classes of three-colour responses of n named inputs, for n ≥ 1, and an exact
    summary needs B_n bits. Proved for every n: each class holds exactly one list in first-appearance order, and
    there are exactly (3^n + 3)/6 such lists. -/
namespace Inevitability
/-- First-appearance order: m symbols seen so far, and the next new symbol must be m. -/
def rg (m : Nat) : List (Fin 3) → Bool
  | [] => true
  | a :: l => if a.val < m then rg m l else if a.val = m then rg (m + 1) l else false
theorem rg_big (m : Nat) (hm : 2 ≤ m) (l : List (Fin 3)) : rg m l = true := by
  induction l generalizing m with
  | nil => rfl
  | cons a l ih =>
    unfold rg
    by_cases h : a.val < m
    · rw [if_pos h]; exact ih m hm
    · have : a.val = m := by have := a.isLt; omega
      rw [if_neg h, if_pos this]; exact ih (m + 1) (by omega)
/-- Every list is a run of one symbol, or a run then a different symbol then the rest. -/
theorem split (a : Fin 3) : ∀ t : List (Fin 3), (∀ x ∈ t, x = a) ∨
    ∃ j b rest, b ≠ a ∧ t = List.replicate j a ++ b :: rest := by
  intro t
  induction t with
  | nil => exact Or.inl fun x h => by cases h
  | cons x t ih =>
    by_cases hx : x = a
    · rcases ih with h | ⟨j, b, rest, hb, e⟩
      · exact Or.inl fun y hy => by
          rcases List.mem_cons.mp hy with e | e
          · rw [e, hx]
          · exact h y e
      · exact Or.inr ⟨j + 1, b, rest, hb, by rw [e, hx]; rfl⟩
    · exact Or.inr ⟨0, x, t, hx, rfl⟩
theorem rg1_zeros (j : Nat) (l : List (Fin 3)) (h : rg 1 l = true) : rg 1 (List.replicate j 0 ++ l) = true := by
  induction j with
  | zero => exact h
  | succ j ih => show rg 1 (0 :: (List.replicate j 0 ++ l)) = true; unfold rg; simp; exact ih
theorem rg1_zeros_inv (j : Nat) (l : List (Fin 3)) (h : rg 1 (List.replicate j 0 ++ l) = true) : rg 1 l = true := by
  induction j with
  | zero => exact h
  | succ j ih => apply ih; have h' : rg 1 (0 :: (List.replicate j 0 ++ l)) = true := h; unfold rg at h'; simpa using h'
theorem rg1_allzero (t : List (Fin 3)) (h : ∀ x ∈ t, x = 0) : rg 1 t = true := by
  induction t with
  | nil => rfl
  | cons x t ih =>
    have hx := h x (List.mem_cons_self x t)
    subst hx; unfold rg; simp; exact ih fun y hy => h y (List.mem_cons_of_mem _ hy)
/-- The relabelling sending a to 0, b to 1 and the third colour to 2. -/
def lab (a b : Fin 3) (x : Fin 3) : Fin 3 := if x = a then 0 else if x = b then 1 else 2
theorem lab_inj : ∀ a b : Fin 3, a ≠ b → ∀ x y, lab a b x = lab a b y → x = y := by decide
theorem map_replicate_eq (σ : Fin 3 → Fin 3) (j : Nat) (a : Fin 3) :
    (List.replicate j a).map σ = List.replicate j (σ a) := by
  induction j with
  | zero => rfl
  | succ j ih => show σ a :: (List.replicate j a).map σ = σ a :: List.replicate j (σ a); rw [ih]
/-- Every class holds a list in first-appearance order. -/
theorem exists_rg (l : List (Fin 3)) : ∃ σ : Fin 3 → Fin 3, (∀ x y, σ x = σ y → x = y) ∧ rg 0 (l.map σ) = true := by
  cases l with
  | nil => exact ⟨id, fun _ _ h => h, rfl⟩
  | cons a t =>
    let b : Fin 3 := if a = 0 then 1 else 0
    have hab : b ≠ a := by revert a; decide
    rcases split a t with h | ⟨j, c, rest, hc, e⟩
    · refine ⟨lab a b, lab_inj a b hab.symm, ?_⟩
      show rg 0 (lab a b a :: t.map (lab a b)) = true
      have : lab a b a = 0 := by unfold lab; simp
      rw [this]; unfold rg; simp
      exact rg1_allzero _ fun x hx => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
        rw [h y hy]; unfold lab; simp
    · refine ⟨lab a c, lab_inj a c hc.symm, ?_⟩
      rw [e]
      show rg 0 (lab a c a :: (List.replicate j a ++ c :: rest).map (lab a c)) = true
      rw [List.map_append, map_replicate_eq]
      have h0 : lab a c a = 0 := by unfold lab; simp
      have h1 : lab a c c = 1 := by unfold lab; simp [hc]
      rw [h0]; unfold rg; simp
      apply rg1_zeros
      show rg 1 (lab a c c :: rest.map (lab a c)) = true
      rw [h1]; unfold rg; simp; exact rg_big 2 (by omega) _
/-- And only one: a relabelling of a list in first-appearance order that is again in that order changes nothing. -/
theorem unique_rg (l : List (Fin 3)) (σ : Fin 3 → Fin 3) (inj : ∀ x y, σ x = σ y → x = y)
    (h1 : rg 0 l = true) (h2 : rg 0 (l.map σ) = true) : l.map σ = l := by
  cases l with
  | nil => rfl
  | cons a t =>
    have ha : a = 0 := by
      unfold rg at h1; revert h1; by_cases e : a.val = 0
      · intro _; exact Fin.ext e
      · simp [e]
    subst ha
    have hs0 : σ 0 = 0 := by
      have h2' : rg 0 (σ 0 :: t.map σ) = true := h2
      unfold rg at h2'; revert h2'; by_cases e : (σ 0).val = 0
      · intro _; exact Fin.ext e
      · simp [e]
    have ht1 : rg 1 t = true := by unfold rg at h1; simpa using h1
    have ht2 : rg 1 (t.map σ) = true := by
      have h2' : rg 0 (σ 0 :: t.map σ) = true := h2; rw [hs0] at h2'; unfold rg at h2'; simpa using h2'
    rcases split 0 t with h | ⟨j, c, rest, hc, e⟩
    · show σ 0 :: t.map σ = 0 :: t
      rw [hs0]; congr 1
      conv => rhs; rw [← List.map_id t]
      exact List.map_congr_left fun x hx => by rw [h x hx, hs0]; rfl
    · have hc1 : c = 1 := by
        have h' : rg 1 (c :: rest) = true := rg1_zeros_inv j _ (e ▸ ht1)
        have cn : c.val ≠ 0 := fun h => hc (Fin.ext h)
        by_cases h1 : c.val = 1
        · exact Fin.ext h1
        · unfold rg at h'; rw [if_neg (by omega), if_neg h1] at h'; cases h'
      subst hc1
      have hs1 : σ 1 = 1 := by
        rw [e, List.map_append, map_replicate_eq, hs0] at ht2
        have := rg1_zeros_inv j _ ht2
        have h' : rg 1 (σ 1 :: rest.map σ) = true := this
        have ne : (σ 1).val ≠ 0 := fun e' => by
          have q : σ 1 = σ 0 := by rw [hs0]; exact Fin.ext e'
          exact absurd (inj 1 0 q) (by decide)
        by_cases h1 : (σ 1).val = 1
        · exact Fin.ext h1
        · unfold rg at h'; rw [if_neg (by omega), if_neg h1] at h'; cases h'
      have hs2 : σ 2 = 2 := by
        have n0 : σ 2 ≠ 0 := fun e' => absurd (inj 2 0 (by rw [e', hs0])) (by decide)
        have n1 : σ 2 ≠ 1 := fun e' => absurd (inj 2 1 (by rw [e', hs1])) (by decide)
        revert n0 n1; generalize σ 2 = s; revert s; decide
      have hid : σ = id := funext fun x => by
        match x with
        | 0 => exact hs0
        | 1 => exact hs1
        | 2 => exact hs2
      rw [hid, List.map_id]
/-- So relabelling classes and lists in first-appearance order correspond one to one. -/
theorem one_per_class : (∀ l : List (Fin 3), ∃ l', rg 0 l' = true ∧ ∃ σ : Fin 3 → Fin 3,
      (∀ x y, σ x = σ y → x = y) ∧ l.map σ = l') ∧
    (∀ l l' : List (Fin 3), rg 0 l = true → rg 0 l' = true → (∃ σ : Fin 3 → Fin 3,
      (∀ x y, σ x = σ y → x = y) ∧ l.map σ = l') → l = l') := by
  refine ⟨fun l => ?_, fun l l' h1 h2 ⟨σ, inj, e⟩ => ?_⟩
  · obtain ⟨σ, inj, h⟩ := exists_rg l; exact ⟨l.map σ, h, σ, inj, rfl⟩
  · subst e; exact (unique_rg l σ inj h1 h2).symm
/-- All 3^n responses of n named inputs. -/
def allL : Nat → List (List (Fin 3))
  | 0 => [[]]
  | n + 1 => (allL n).flatMap fun l => [0 :: l, 1 :: l, 2 :: l]
/-- The enumeration holds every response of length n ... -/
theorem mem_allL : ∀ l : List (Fin 3), l ∈ allL l.length := by
  intro l
  induction l with
  | nil => exact List.mem_singleton.mpr rfl
  | cons a l ih =>
    show a :: l ∈ (allL l.length).flatMap _
    refine List.mem_flatMap.mpr ⟨l, ih, ?_⟩
    match a with
    | 0 => simp
    | 1 => simp
    | 2 => simp
theorem tail_mem (L : List (List (Fin 3))) (a : Fin 3) (l : List (Fin 3))
    (h : a :: l ∈ L.flatMap fun l => [0 :: l, 1 :: l, 2 :: l]) : l ∈ L := by
  obtain ⟨l', hl', hm⟩ := List.mem_flatMap.mp h
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hm
  rcases hm with e | e | e <;> (injection e with _ e2; rw [e2]; exact hl')
/-- ... exactly once. -/
theorem allL_nodup : ∀ n, (allL n).Nodup := by
  intro n
  induction n with
  | zero => exact List.pairwise_singleton _ _
  | succ n ih =>
    show ((allL n).flatMap _).Nodup
    generalize allL n = L at ih
    induction L with
    | nil => exact List.nodup_nil
    | cons l L ih2 =>
      rw [List.flatMap_cons]
      show List.Pairwise (· ≠ ·) _
      rw [List.pairwise_append]
      have hl : l ∉ L := (List.nodup_cons.mp ih).1
      refine ⟨by simp, ih2 (List.nodup_cons.mp ih).2, ?_⟩
      intro x hx y hy e
      subst e
      simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
      rcases hx with e | e | e <;> (subst e; exact hl (tail_mem L _ l hy))
theorem count_step (L : List (List (Fin 3))) (p : List (Fin 3) → Bool) :
    ((L.flatMap fun l => [0 :: l, 1 :: l, 2 :: l]).filter p).length =
      (L.filter fun l => p (0 :: l)).length + (L.filter fun l => p (1 :: l)).length +
        (L.filter fun l => p (2 :: l)).length := by
  induction L with
  | nil => rfl
  | cons l L ih =>
    rw [List.flatMap_cons, List.filter_append, List.length_append, ih]
    simp only [List.filter_cons]
    cases p (0 :: l) <;> cases p (1 :: l) <;> cases p (2 :: l) <;> simp <;> omega
theorem count_false (L : List (List (Fin 3))) : (L.filter fun _ => false).length = 0 := by
  induction L with
  | nil => rfl
  | cons l L ih => simp [List.filter_cons]
theorem count_all (n : Nat) : ((allL n).filter fun _ => true).length = 3 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [allL, count_step, ih, Nat.pow_succ]; omega
theorem count_rg1 (n : Nat) : 2 * ((allL n).filter (rg 1)).length = 3 ^ n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [allL, count_step]
    have e0 : (fun l => rg 1 ((0 : Fin 3) :: l)) = rg 1 := funext fun l => by simp [rg]
    have e1 : (fun l => rg 1 ((1 : Fin 3) :: l)) = fun _ => true := funext fun l => by unfold rg; simp; exact rg_big 2 (by omega) l
    have e2 : (fun l => rg 1 ((2 : Fin 3) :: l)) = fun _ => false := funext fun l => by unfold rg; simp
    rw [e0, e1, e2, count_all, count_false, Nat.pow_succ]; omega
/-- The count: for n ≥ 1, 6 · B_n = 3^n + 3. -/
theorem count_classes (n : Nat) : 6 * ((allL (n + 1)).filter (rg 0)).length = 3 ^ (n + 1) + 3 := by
  rw [allL, count_step]
  have e0 : (fun l => rg 0 ((0 : Fin 3) :: l)) = rg 1 := funext fun l => by simp [rg]
  have e1 : (fun l => rg 0 ((1 : Fin 3) :: l)) = fun _ => false := funext fun l => by unfold rg; simp
  have e2 : (fun l => rg 0 ((2 : Fin 3) :: l)) = fun _ => false := funext fun l => by unfold rg; simp
  rw [e0, e1, e2, count_false, Nat.pow_succ]
  have := count_rg1 n; omega
theorem ten_inputs : (3 ^ 10 + 3) / 6 = 9842 := by decide
/-- An exact summary needs B bits: the binary strings shorter than B number 2^B − 1. -/
def shorter : Nat → Nat
  | 0 => 0
  | k + 1 => shorter k + 2 ^ k
theorem shorter_eq (B : Nat) : shorter B + 1 = 2 ^ B := by
  induction B with
  | zero => rfl
  | succ k ih => rw [shorter, Nat.pow_succ]; omega
end Inevitability
