import Gate

namespace Drive
open Gate Receipt

-- No clock in this relation. An empty prefix is admissible everywhere.
def follows (g : Bool) (p w : V) : List V → Prop
  | [] => True
  | a :: s => a ∈ menu g p w ∧ follows g (step a p w).1 (step a p w).2 s

-- Only local grants are required. No assertion that a prefix can be completed.
theorem inside (g : Bool) (p w : V) (n : Nat) (s : List V)
    (ok : follows g p w s) (size : s.length = n) :
    ∃ t ∈ expand g p w n, s <+: t := by
  -- At a full depth, expansion gives [] on halt or the error [0].
  induction n generalizing p w s with
  | zero =>
    have e : s = [] := by cases s <;> simp_all
    subst s
    rw [expand]; split
    · exact ⟨[], by simp, List.prefix_refl _⟩
    · exact ⟨[0], by simp, by simp⟩
  | succ n ih =>
    cases s with
    | nil => simp at size
    | cons a s =>
      simp only [follows] at ok
      obtain ⟨t,ht,hp⟩ := ih _ _ _ ok.2 (by simpa using size)
      have ne : (menu g p w).isEmpty = false := by
        have h := ok.1
        cases hq : menu g p w with
        | nil => simp [hq] at h
        | cons => rfl
      refine ⟨a::t,?_,?_⟩
      · rw [expand, if_neg (by simp [ne])]
        exact List.mem_flatMap.mpr ⟨a,ok.1,List.mem_map.mpr ⟨t,ht,rfl⟩⟩
      · obtain ⟨u,hu⟩ := hp
        exact ⟨u,by simp [hu]⟩

-- Nine receipts suffice by the kernel-checked closed tree.
theorem nine (g : Bool) (s : List V) (ok : follows g 0 14 s)
    (h : s.length = 9) : valid g s = true := by
  obtain ⟨t,ht,u,hu⟩ := inside g 0 14 9 s ok h
  have v := List.all_eq_true.mp (both g).2 t ht
  have k : t.length = 9 := by
    have z := v
    simp only [valid, Bool.and_eq_true, beq_iff_eq] at z
    exact z.1.1.1.1.1.1.1.1
  have m := congrArg List.length hu
  simp [k,h] at m
  simp [m] at hu
  rw [hu];exact v

theorem firstNine (g : Bool) (s : List V) (ok : follows g 0 14 s)
    (h : 9 ≤ s.length) : valid g s = true := by
  have f : ∀ (p w : V) (t u : List V), follows g p w (t ++ u) →
       follows g p w t ∧ follows g (t.foldl (fun x a => step a x.1 x.2) (p,w)).1
          (t.foldl (fun x a => step a x.1 x.2) (p,w)).2 u := by
    intro p w t
    induction t generalizing p w with
    | nil => intro u a; exact ⟨trivial,a⟩
    | cons a t ih =>
      intro u e
      simp only [List.cons_append, follows] at e
      have z := ih _ _ u e.2
      exact ⟨⟨e.1,z.1⟩,z.2⟩
  have r := f 0 14 (s.take 9) (s.drop 9) (by simpa using ok)
  have v := nine g (s.take 9) r.1 (by simp [Nat.min_eq_left h])
  have k : (menu g (endAt (s.take 9)).1 (endAt (s.take 9)).2).isEmpty = true := by
    have z := v
    simp only [valid, Bool.and_eq_true] at z
    exact z.2
  have z : follows g (endAt (s.take 9)).1 (endAt (s.take 9)).2 (s.drop 9) := r.2
  have d : s.drop 9 = [] := by
    cases e : s.drop 9 with
    | nil => rfl
    | cons a u =>
      rw [e, follows] at z
      have m := z.1
      simp [List.isEmpty_iff.mp k] at m
  have hh := List.take_append_drop 9 s
  rw [d,List.append_nil] at hh
  rw [← hh]; exact v

-- Credits are integer quanta at a cut, scaled by any positive denominator.
-- An unfinished prefix fits its real contacts, buffer and allowed losses only.
theorem force (g : Bool) (s : List V) (ok : follows g 0 14 s)
    (input cap loss scale : Nat)
    (capacity : s.length < 9 → input ≤ s.length * scale + cap + loss)
    (over : 8 * scale + cap + loss < input) : valid g s = true := by
  apply firstNine g s ok
  by_cases short : s.length < 9
  case neg => omega
  have a := capacity (by omega)
  have b : s.length * scale ≤ 8 * scale :=
    Nat.mul_le_mul_right scale (by omega)
  omega

#print axioms inside
#print axioms nine
#print axioms firstNine
#print axioms force
end Drive

namespace Drive
-- Positive gap under arbitrary reachable waiting cuts, in common integer units.
theorem headroom (initial source y cap lost leakage scale j : Nat)
    (held : y ≤ cap) (spent : lost ≤ leakage) (pending : j ≤ 8)
    (budget : initial = source + y + lost + j * scale)
    (over : 8 * scale + 2 * cap + leakage < initial) :
    source > y := by
  have h : j*scale ≤ 8*scale := Nat.mul_le_mul_right scale pending
  omega

#print axioms headroom
end Drive
