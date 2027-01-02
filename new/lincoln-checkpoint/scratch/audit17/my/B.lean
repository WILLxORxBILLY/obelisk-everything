import One
namespace Audit17
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY kept pairs oth)
/-! ## 2. One mark that may go back to the front, one hand, one question, nothing made twice -/
/-- The world: the list, the thing in the hand, the place of the mark, and one bit of mind (`true` = "take next").
The only question asked: is the thing at the mark the thing in the hand? If not, the two act on each other, both ways round, if they are other (the law's part), and the mark goes on by one.
If so, the mark goes on by one; then the hand takes the thing at the mark and the mark goes back to the front. Nothing is read about meanings. -/
def back (w : List Item × Item × Nat × Bool) : List Item × Item × Nat × Bool :=
  if w.2.2.2 = true then (w.1, w.1.getD w.2.2.1 Finite.X, 0, false)
  else if w.1.getD w.2.2.1 Finite.X = w.2.1 then (w.1, w.2.1, w.2.2.1 + 1, true)
  else (w.1 ++ (if oth (w.1.getD w.2.2.1 Finite.X) w.2.1 then [.made (w.1.getD w.2.2.1 Finite.X) w.2.1, .made w.2.1 (w.1.getD w.2.2.1 Finite.X)] else []), w.2.1, w.2.2.1 + 1, false)
def hb : Nat → List Item × Item × Nat × Bool | 0 => ([Finite.X, Finite.Y], Finite.X, 0, false) | n+1 => back (hb n)
theorem hb_kept : ∀ b, ∃ n, b ≤ n ∧ hb n = (kept b, (kept b).getD b Finite.X, 0, false)
  | 0 => ⟨0, Nat.le_refl _, rfl⟩
  | b+1 => by
      obtain ⟨n, le, e⟩ := hb_kept b
      have lb := Past.long b
      have at_ : ∀ a c, a ≤ b → (kept b ++ c).getD a Finite.X = (kept b).getD a Finite.X := fun a c h => by simp [List.getD, List.getElem?_append_left (show a < (kept b).length by omega)]
      have go : ∀ a, a ≤ b → hb (n+a) = (kept b ++ (List.range a).flatMap (fun a => pairs (kept b) a b), (kept b).getD b Finite.X, a, false) := by
        intro a; induction a with
        | zero => intro _; simpa using e
        | succ a ih =>
          intro h
          have ne : ¬ (kept b).getD a Finite.X = (kept b).getD b Finite.X := fun q => by
            have := One.pl_inj (One.kept_once b) (show a < (kept b).length by omega) lb q; omega
          show back (hb (n+a)) = _; rw [ih (by omega)]; unfold back
          rw [if_neg (by show ¬ false = true; decide), if_neg (by show ¬ (kept b ++ _).getD a _ = _; rw [at_ a _ (by omega)]; exact ne)]
          show (_ ++ (if oth ((kept b ++ _).getD a _) _ then _ else _), _, _, _) = _
          rw [at_ a _ (by omega), List.range_succ, List.flatMap_append, List.append_assoc]; simp [pairs]
      refine ⟨n+b+1+1, by omega, ?_⟩
      show back (back (hb (n+b))) = _; rw [go b (Nat.le_refl b)]
      have s1 : back (kept b ++ (List.range b).flatMap (fun a => pairs (kept b) a b), (kept b).getD b Finite.X, b, false) = (kept (b+1), (kept b).getD b Finite.X, b+1, true) := by
        unfold back; rw [if_neg (by show ¬ false = true; decide), if_pos (by show (kept b ++ _).getD b _ = _; exact at_ b _ (Nat.le_refl b))]; rfl
      rw [s1]; rfl
theorem hb_grows (n k : Nat) : ∃ M, (hb (n+k)).1 = (hb n).1 ++ M := by
  induction k with
  | zero => exact ⟨[], by simp⟩
  | succ k ih =>
    obtain ⟨M, e⟩ := ih
    have s : ∀ w, ∃ M, (back w).1 = w.1 ++ M := fun w => by
      unfold back; split
      · exact ⟨[], by simp⟩
      · split
        · exact ⟨[], by simp⟩
        · exact ⟨_, rfl⟩
    obtain ⟨M', e'⟩ := s (hb (n+k)); exact ⟨M ++ M', by show (back (hb (n+k))).1 = _; rw [e', e, List.append_assoc]⟩
/-- **One mark and one hand make every allowed thing, each exactly once, if the mark may go back to the front** and the mind is told one thing: whether the thing at the mark is the thing in the hand. -/
theorem hand_and_back : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (hb n).1) ∧ (∀ n x, x ∈ (hb n).1 → XY x ∧ Allowed mean2 B2 x) ∧ ∀ n, (hb n).1.Nodup := by
  have pre : ∀ n, ∃ M, kept n = (hb n).1 ++ M := fun n => by
    obtain ⟨n', le, e⟩ := hb_kept n; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, q⟩ := hb_grows n k; exact ⟨M, by rw [← q, e]⟩
  refine ⟨fun x xy a => ?_, fun n x h => ?_, fun n => ?_⟩
  · obtain ⟨b, i, h, e⟩ := Past.kept_all x xy a; obtain ⟨n, _, q⟩ := hb_kept b
    exact ⟨n, by rw [q, ← e, Past.getD_get _ _ h]; exact List.getElem_mem _⟩
  · obtain ⟨M, e⟩ := pre n; obtain ⟨k, q⟩ := Past.marks_are_kept n
    exact Past.two_marks.2 k x (by rw [q, e]; exact List.mem_append.mpr (.inl h))
  · obtain ⟨M, e⟩ := pre n; have := One.kept_once n; rw [e] at this; exact (List.pairwise_append.mp this).1
/-! ## 3. The two marks: nothing twice at every moment (One.kept_once says it only at the ends of rounds) -/
theorem marks_reach : ∀ b, ∃ n, b ≤ n ∧ Past.marks n = (kept b, 0, b) := fun b => by
  obtain ⟨n, e⟩ := Past.marks_are_kept b
  have le : ∀ n, (Past.marks n).2.2 ≤ n := by
    intro n; induction n with
    | zero => exact Nat.le_refl 0
    | succ n ih => show (Past.tick (Past.marks n)).2.2 ≤ _; unfold Past.tick; split; exact Nat.succ_le_succ ih; exact Nat.le_succ_of_le ih
  exact ⟨n, by have := le n; rw [e] at this; exact this, e⟩
theorem marks_once : ∀ n, (Past.marks n).1.Nodup := by
  have g : ∀ n k, ∃ M, (Past.marks (n+k)).1 = (Past.marks n).1 ++ M := by
    intro n k; induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih =>
      obtain ⟨M, e⟩ := ih
      have s : ∀ w, ∃ M, (Past.tick w).1 = w.1 ++ M := fun w => by
        unfold Past.tick; split
        · exact ⟨[], by simp⟩
        · exact ⟨_, rfl⟩
      obtain ⟨M', e'⟩ := s (Past.marks (n+k)); exact ⟨M ++ M', by show (Past.tick (Past.marks (n+k))).1 = _; rw [e', e, List.append_assoc]⟩
  intro n; obtain ⟨n', le, e⟩ := marks_reach n; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, q⟩ := g n k
  have := One.kept_once n; rw [e] at q; have q : kept n = (Past.marks n).1 ++ M := q; rw [q] at this; exact (List.pairwise_append.mp this).1
#print axioms hand_and_back
#print axioms marks_once
end Audit17
