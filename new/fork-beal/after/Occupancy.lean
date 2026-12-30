import Avoid

/- Count failures at near-maximal record width. No factor for the
   omission decoder is needed if each panel admits many disjoint blocks. -/
namespace Passage.Count
open Fintype
open scoped Classical
set_option autoImplicit false

variable {X R Y U : Type} [Fintype X] [Fintype R] [Fintype Y] [Fintype U]

abbrev Bad (Q : X → R) (Y : Type) := {f : X → Y // ¬Full Q f}
abbrev Miss (Y : Type) := {f : Y → Y // ¬Function.Surjective f}

theorem miss_size (Y : Type) [Fintype Y] :
    card (Miss Y) ≤ card Y ^ card Y - (card Y).factorial := by
  let inc : Equiv.Perm Y → {f : Y → Y // Function.Surjective f} :=
    fun e => ⟨e,e.surjective⟩
  have inj : Function.Injective inc := by
    intro e g h
    exact Equiv.ext (congrFun (congrArg Subtype.val h))
  have le := card_le_of_injective _ inj
  rw [card_perm] at le
  unfold Miss
  rw [card_subtype_compl,card_fun]
  exact Nat.sub_le_sub_left le _

theorem chunk (Q : X → R) (h : card R * (card Y - 1) < card X) :
    ∃ (e : Y ↪ X) (r : R), ∀ i, Q (e i) = r := by
  have large : ∃ r, card Y ≤ card {x : X // Q x = r} := by
    by_contra! no
    let i : X → (Σ r, {x : X // Q x = r}) := fun x => ⟨Q x,x,rfl⟩
    have inj : Function.Injective i := fun _ _ g =>
      congrArg (fun p : (Σ r, {x : X // Q x = r}) => p.2.val) g
    have le := card_le_of_injective _ inj
    rw [card_sigma] at le
    apply (not_lt_of_ge (le.trans _)) h
    simpa only [Finset.card_univ,smul_eq_mul] using
      (Finset.sum_le_card_nsmul Finset.univ (fun r => card {x : X // Q x = r})
        (card Y - 1) (fun r _ => Nat.le_sub_one_of_lt (no r)))
  obtain ⟨r,le⟩ := large
  obtain ⟨i⟩ := Function.Embedding.nonempty_of_card_le le
  exact ⟨i.trans (Function.Embedding.subtype _),r,fun j => (i j).property⟩

abbrev Rest (e : Y ↪ X) := {x : X // x ∉ Set.range e}

theorem remainder [DecidableEq X] (e : Y ↪ X) : card Y + card (Rest e) = card X := by
  have eq := card_congr (Equiv.sumCompl (fun x => x ∈ Set.range e))
  rw [card_sum,← card_congr (Equiv.ofInjective e e.injective)] at eq
  exact eq

omit [Fintype R] in
theorem peel [DecidableEq X] (Q : X → R) (e : Y ↪ X) (r : R) (same : ∀ y, Q (e y) = r) :
    card (Bad Q Y) ≤ card (Miss Y) * card (Bad (fun x : Rest e => Q x.val) Y) := by
  let out := fun x : Rest e => Q x.val
  have first (f : Bad Q Y) : ¬ Function.Surjective (f.val ∘ e) := by
    intro onto
    apply f.property
    refine ⟨r,fun y => ?_⟩
    obtain ⟨i,hi⟩ := onto y
    exact ⟨e i,same i,hi⟩
  have next (f : Bad Q Y) : ¬ Full out (fun x => f.val x.val) := by
    rintro ⟨u,w⟩
    apply f.property
    refine ⟨u,fun y => ?_⟩
    obtain ⟨i,h,k⟩ := w y
    exact ⟨i.val,h,k⟩
  let code : Bad Q Y → Miss Y × Bad out Y := fun f =>
    (⟨_,first f⟩,⟨_,next f⟩)
  have inj : Function.Injective code := by
    intro f g h
    apply Subtype.ext
    funext x
    by_cases t : x ∈ Set.range e
    · obtain ⟨i,rfl⟩ := t
      exact congrArg (fun p : Miss Y × Bad out Y => p.1.val i) h
    · exact congrArg (fun p : Miss Y × Bad out Y => p.2.val ⟨x,t⟩) h
  simpa only [card_prod] using card_le_of_injective _ inj

theorem blocks [DecidableEq X] (Q : X → R) (p : 0 < card Y) (l : Nat)
    (room : card R * (card Y - 1) + l * card Y ≤ card X) :
    card (Bad Q Y) * (card Y ^ card Y)^l ≤
      (card Y ^ card Y - (card Y).factorial)^l * card Y ^ card X := by
  induction l generalizing X with
  | zero =>
    simp
  | succ l ih =>
    rw [Nat.succ_mul] at room
    obtain ⟨e,r,h⟩ := chunk (Y:=Y) Q (by omega)
    have eq := remainder e
    let out := fun x : Rest e => Q x.val
    have a := (peel Q e r h).trans (Nat.mul_le_mul_right _ (miss_size Y))
    have b := ih out (by omega)
    let u := card Y ^ card Y - (card Y).factorial
    let v := card Y ^ card Y
    apply (Nat.mul_le_mul_right _ a).trans
    calc
      _ = u * (card (Bad out Y) * v^l) * v := by
        rw [pow_succ];simp only [u,v,out,Nat.mul_assoc]
      _ ≤ u * (u^l * card Y ^ card (Rest e)) * v :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ b)
      _ = _ := by
        rw [← eq,pow_succ,pow_add (card Y) (card Y)]
        simp only [u,v,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]

#print axioms miss_size
#print axioms chunk
#print axioms remainder
#print axioms peel
#print axioms blocks
end Passage.Count
