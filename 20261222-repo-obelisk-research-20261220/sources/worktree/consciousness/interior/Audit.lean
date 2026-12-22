import Interior
set_option autoImplicit false
namespace Interior.Audit
variable {S : Type}
-- n windows, clean earlier then k interrupted windows, clipped at n.
def lastK (f : Nat → Bool → S → S) (s : S) : Nat → Nat → S
  | 0, _ => s
  | n+1, 0 => f n false (lastK f s n 0)
  | n+1, k+1 => f n true (lastK f s n k)

-- Lists in reverse chronological order.
def run (f : Nat → Bool → S → S) (s : S) : List Bool → S
  | [] => s
  | b::bs => f bs.length b (run f s bs)

abbrev Words (n : Nat) := {bs : List Bool // bs.length = n}
def exactAt (f : Nat → Bool → S → S) (s : S) (n : Nat) :=
  Recovers (fun w : Words n => run f s w.val) (fun w => true ∈ w.val)

theorem earlier (f : Nat → Bool → S → S) (s : S) (n : Nat) (ok : exactAt f s (n+1)) :
    exactAt f s n := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    ⟨false::a.val,by simp [a.property]⟩ ⟨false::b.val,by simp [b.property]⟩
    (by simp only [run,a.property,b.property,e])
  simpa using h

theorem witness (f : Nat → Bool → S → S) (s : S) (n k : Nat) (le : k ≤ n) :
    ∃ w : Words n, run f s w.val = lastK f s n k ∧ (true ∈ w.val ↔ k ≠ 0) := by
  induction n generalizing k with
  | zero =>
    have hk : k = 0 := by omega
    exact ⟨⟨[],rfl⟩,rfl,by simp [hk]⟩
  | succ n ih =>
    cases k with
    | zero =>
      obtain ⟨w,e,h⟩ := ih 0 (by omega)
      exact ⟨⟨false::w.val,by simp [w.property]⟩,by simp [run,lastK,w.property,e],by simp [h]⟩
    | succ k =>
      obtain ⟨w,e,_⟩ := ih k (by omega)
      exact ⟨⟨true::w.val,by simp [w.property]⟩,by simp [run,lastK,w.property,e],by simp⟩

theorem distinct (f : Nat → Bool → S → S) (s : S)
    (inj : ∀ i, Function.Injective (f i true)) (n : Nat) (ok : exactAt f s n) :
    ∀ i j, i ≤ n → j ≤ n → lastK f s n i = lastK f s n j → i = j := by
  induction n with
  | zero => intros; omega
  | succ n ih =>
    intro i j l r e
    obtain ⟨a,u,h⟩ := witness f s _ i l
    obtain ⟨b,v,k⟩ := witness f s _ j r
    have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok a b
      (u.trans (e.trans v.symm))
    have z := h.symm.trans ((Iff.of_eq eq).trans k)
    cases i with
    | zero => omega
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        rw [lastK,lastK] at e
        exact congrArg Nat.succ (ih (earlier f s n ok) i j (by omega) (by omega) (inj n e))

theorem lower [Fintype S] (f : Nat → Bool → S → S) (s : S)
    (inj : ∀ i, Function.Injective (f i true)) (n : Nat) (ok : exactAt f s n) :
    n+1 ≤ Fintype.card S := by
  have h := Fintype.card_le_of_injective (fun k : Fin (n+1) => lastK f s n k.val)
    (fun i j e => Fin.ext (distinct f s inj n ok i j (by omega) (by omega) e))
  simpa using h
def counter (n : Nat) (_ : Nat) (b : Bool) (x : ZMod (n+1)) :=
  x + (if b then 1 else 0)

theorem reversible (n i : Nat) (b : Bool) : Function.Bijective (counter n i b) := by
  refine ⟨fun _ _ e => add_right_cancel e,fun y => ⟨y - (if b then 1 else 0),?_⟩⟩
  exact sub_add_cancel _ _

theorem count (n : Nat) (bs : List Bool) :
    run (counter n) 0 bs = (bs.count true : ZMod (n+1)) := by
  induction bs with
  | nil => simp [run]
  | cons b bs ih => cases b <;> simp [run,counter,ih]

theorem upper (n : Nat) : exactAt (counter n) 0 n := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  rw [count,count] at e
  have k := congrArg ZMod.val e
  have l := List.count_le_length (a := true) (l := a.val)
  have r := List.count_le_length (a := true) (l := b.val)
  rw [a.property] at l
  rw [b.property] at r
  rw [ZMod.val_natCast,ZMod.val_natCast,Nat.mod_eq_of_lt (Nat.lt_succ_of_le l),
      Nat.mod_eq_of_lt (Nat.lt_succ_of_le r)] at k
  apply propext
  by_cases h : true ∈ a.val
  · have g : true ∈ b.val := by
      by_contra bad
      exact (List.count_eq_zero.mp (k.trans (List.count_eq_zero.mpr bad))) h
    exact iff_of_true h g
  · have g := List.count_eq_zero.mp (k.symm.trans (List.count_eq_zero.mpr h))
    exact iff_of_false h g
#print axioms lower
#print axioms upper
#print axioms reversible
end Interior.Audit
