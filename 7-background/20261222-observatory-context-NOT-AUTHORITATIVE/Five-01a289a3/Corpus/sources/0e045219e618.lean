import Missing
namespace Directions
namespace Positive
set_option maxHeartbeats 3000000

def keep45 (a : Fin 4) (i j : V8) : Prop :=
  i.val < 3 ∧ 3 ≤ j.val ∧ j.val ≠ a.val+3 ∧ (a.val ≠ 0 ∨ j.val ≠ 7)

theorem thin_block (col : V8 → V8 → C7)
    (sym : ∀ i j, col i j = col j i)
    (proper : ∀ i j k, i ≠ j → i ≠ k → col i j = col i k → j = k)
    (miss : ∀ a, ∃ c, ∀ i j, keep45 a i j → col i j ≠ c) : False := by
  choose extra h using miss
  have find (c : C7) (i : V8) : ∃ j, i ≠ j ∧ col i j = c := by
    let row := fun j => if i = j then none else some (col i j)
    have inj : Function.Injective row := by
      intro j k e
      by_cases u : i = j
      · subst j
        by_cases v : i = k
        · exact v
        · simp [row,v] at e
      by_cases v : i = k
      · subst k; simp [row,u] at e
      exact proper i j k u v (by simpa [row,u,v] using e)
    have onto := ((Fintype.bijective_iff_injective_and_card row).mpr
      ⟨inj,by simp [V8,C7]⟩).2
    obtain ⟨j,e⟩ := onto (some c)
    by_cases d : i = j
    · simp [row,d] at e
    · exact ⟨j,d,by simpa [row,d] using e⟩
  choose p hp using find
  have inv (c : C7) (i : V8) : p c (p c i) = i := by
    apply proper (p c i) _ _ (hp c _).1 (hp c _).1.symm
    rw [(hp c _).2,sym (p c i) i,(hp c _).2]
  have allow (a : Fin 4) (i : V8) (u : i.val < 3) :
      (p (extra a) i).val < 3 ∨ (p (extra a) i).val = a.val+3 ∨
        (a.val = 0 ∧ (p (extra a) i).val = 7) := by
    have d : ¬ keep45 a i (p (extra a) i) := fun e => h a _ _ e (hp _ _).2
    unfold keep45 at d
    omega
  have outside (c : C7) : ∃ i : V8, i.val < 3 ∧ 3 ≤ (p c i).val := by
    apply Classical.byContradiction
    intro neg
    have b (i : V8) (hi : i.val < 3) : (p c i).val < 3 :=
      Nat.lt_of_not_ge (fun t => neg ⟨i,hi,t⟩)
    have t : ∀ i j k : V8, i.val < 3 → j.val < 3 → k.val < 3 →
        0 ≠ i → 1 ≠ j → 2 ≠ k → (i = 1 → j = 0) → (i = 2 → k = 0) →
        (j = 2 → k = 1) → (k = 1 → j = 2) → (k = 0 → i = 2) → (j = 0 → i = 1) → False := by decide
    apply t _ _ _ (b 0 (by decide)) (b 1 (by decide)) (b 2 (by decide))
      (hp c 0).1 (hp c 1).1 (hp c 2).1
    all_goals intro e; rw [← e,inv]
  have diff : Function.Injective extra := by
    intro a b e
    obtain ⟨i,u,v⟩ := outside (extra a)
    have z := allow a i u
    have w := allow b i u
    rw [← e] at w
    exact Fin.ext (by omega)
  let inner := fun j : Fin 3 => if j = 0 then col 0 1 else if j = 1 then col 0 2 else col 1 2
  apply four_block inner extra diff
  intro a
  have slot : ∃ i : V8, i.val < 3 ∧ (p (extra a) i).val < 3 := by
    apply Classical.byContradiction
    intro n
    have out (i : V8) (u : i.val < 3) := (allow a i u).resolve_left (fun d => n ⟨i,u,d⟩)
    have inj : Function.Injective (p (extra a)) := Function.LeftInverse.injective (inv (extra a))
    have x := out 0 (by decide)
    have y := out 1 (by decide)
    have z := out 2 (by decide)
    have r := inj.ne (show (0 : V8) ≠ 1 by decide)
    have s := inj.ne (show (0 : V8) ≠ 2 by decide)
    have t := inj.ne (show (1 : V8) ≠ 2 by decide)
    have pigeon : ∀ b x y z : Nat, (x = b ∨ x = 7) → (y = b ∨ y = 7) → (z = b ∨ z = 7) →
        x = y ∨ x = z ∨ y = z := by intros; omega
    rcases pigeon (a.val+3) _ _ _ (x.imp_right And.right) (y.imp_right And.right)
      (z.imp_right And.right) with d|d|d
    · exact r (Fin.ext d)
    · exact s (Fin.ext d)
    · exact t (Fin.ext d)
  obtain ⟨i,u,v⟩ := slot
  have cases3 : ∀ i j : V8, i.val < 3 → j.val < 3 → i ≠ j →
      (i=0 ∧ j=1) ∨ (i=0 ∧ j=2) ∨ (i=1 ∧ j=2) ∨
      (j=0 ∧ i=1) ∨ (j=0 ∧ i=2) ∨ (j=1 ∧ i=2) := by decide
  have e := (hp (extra a) i).2
  rcases cases3 i _ u v (hp _ _).1 with g|g|g|g|g|g
  · exact ⟨0,by rw [← e,g.2,g.1];rfl⟩
  · exact ⟨1,by rw [← e,g.2,g.1];rfl⟩
  · exact ⟨2,by rw [← e,g.2,g.1];rfl⟩
  · exact ⟨0,by rw [← e,sym i _,g.1,g.2];rfl⟩
  · exact ⟨1,by rw [← e,sym i _,g.1,g.2];rfl⟩
  · exact ⟨2,by rw [← e,sym i _,g.1,g.2];rfl⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms thin_block
end Positive
end Directions
