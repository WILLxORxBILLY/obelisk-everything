s{theorem edge_box : .*?\ntheorem face_box : .*?\n}{/-- the same list with a number for each link, for the kernel to count fast (as in run 77) -/
def coded (l : List ((Pl × Pl) × ℤ)) : List (ℕ × ℤ) := l.map fun t => (codeL t.1 + 34636833, t.2)
theorem find_val (l : List ((Pl × Pl) × ℤ)) (hl : ∀ t ∈ l, small t.1.1 ∧ small t.1.2) {f : Pl × Pl} (h : small f.1 ∧ small f.2) : find (codeL f + 34636833) (coded l) = val l f := by
  unfold val coded
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ha := hl a (List.mem_cons_self _ _)
    have ht := ih fun x hx => hl x (List.mem_cons_of_mem _ hx)
    obtain ⟨a1, a2⟩ := a
    rw [List.map_cons, List.lookup_cons, find_cons, ht]
    by_cases e : f = a1
    · subst e; simp
    · have e' : codeL f + 34636833 ≠ codeL a1 + 34636833 := fun c => e (codeL_inj h ha (by omega))
      have e2 : Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) = false := by
        cases hb : Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) with
        | false => rfl
        | true => exact absurd (Nat.eq_of_beq_eq_true hb) e'
      rw [e2, beq_eq_false_iff_ne.2 e]; rfl
def edgeC : List (ℕ × ℤ) := [EDGEC]
def faceC : List (ℕ × ℤ) := [FACEC]
theorem edgeC_is : edgeC = coded edge := by decide +kernel
theorem faceC_is : faceC = coded face := by decide +kernel
theorem edge_count : box.all (fun p => count edgeC (codeL (p, p)) (starL (odd p)) == 0) = true := by decide +kernel
theorem face_count : box.all (fun p => count faceC (codeL (p, p)) (starL (odd p)) == 0) = true := by decide +kernel
};
s{(/-- what is 0 in the box is 0 everywhere)}{theorem star_near2 : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.2.1 ∧ t.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.1 ∧ t.2.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.2 ∧ t.2.2.2.2 ≤ 1) := by decide +kernel
theorem box_in {p : Pl} (h : p ∈ box) : (-4 ≤ p.1 ∧ p.1 ≤ 4) ∧ (-4 ≤ p.2.1 ∧ p.2.1 ≤ 4) ∧ (-3 ≤ p.2.2 ∧ p.2.2 ≤ 3) := by
  unfold box at h
  obtain ⟨i, hi, h⟩ := List.mem_flatMap.1 h; obtain ⟨j, hj, h⟩ := List.mem_flatMap.1 h; obtain ⟨k, hk, rfl⟩ := List.mem_map.1 h
  have a := List.mem_range.1 hi; have b := List.mem_range.1 hj; have c := List.mem_range.1 hk
  simp only; omega
/-- the fast count is the law -/
theorem counted (l : List ((Pl × Pl) × ℤ)) (hl : ∀ t ∈ l, small t.1.1 ∧ small t.1.2) (c : box.all (fun p => count (coded l) (codeL (p, p)) (starL (odd p)) == 0) = true) : box.all (fun p => lawZ l p == 0) = true := by
  refine List.all_eq_true.2 fun p hp => ?_
  have h := beq_iff_eq.1 (List.all_eq_true.1 c p hp)
  refine beq_iff_eq.2 ?_
  rw [← h, count_is, starL_is]
  unfold lawZ starC
  rw [List.map_map]
  refine congrArg List.sum (List.map_congr_left fun t ht => ?_)
  have a := star_near _ t ht; have b := star_near2 _ t ht; have d := box_in hp
  have s : small (p + t.2.1) ∧ small (p + t.2.2) := by unfold small; simp only [Prod.fst_add, Prod.snd_add]; omega
  have e : codeL (p, p) + (stepC t.2.1 * 32768 + stepC t.2.2) = codeL (p + t.2.1, p + t.2.2) + 34636833 := by
    unfold codeL code stepC; simp only [Prod.fst_add, Prod.snd_add]; omega
  show t.1 * val l (p + t.2.1, p + t.2.2) = t.1 * find (codeL (p, p) + (stepC t.2.1 * 32768 + stepC t.2.2)) (coded l)
  rw [e, find_val l hl s]
theorem edge_box : box.all (fun p => lawZ edge p == 0) = true := counted edge (by decide +kernel) (by rw [← edgeC_is]; exact edge_count)
theorem face_box : box.all (fun p => lawZ face p == 0) = true := counted face (by decide +kernel) (by rw [← faceC_is]; exact face_count)
$1};
