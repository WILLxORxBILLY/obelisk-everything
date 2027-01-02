import Mathlib.Data.Finset.Card

namespace Cut28

variable {I : Type}

def keep (S : Finset (I → Bool)) : List (I × Bool) → Finset (I → Bool)
  | [] => S
  | (i,b) :: r => keep (S.filter fun x => x i = b) r

/-- Lower bound on the odd fibre support of a record. The cylinder parity
    premise is the point at which the written product-degree proof enters. -/
theorem oddSupport (d : Nat) (S : Finset (I → Bool)) (pos : S.Nonempty)
    (par : ∀ r, List.length r < d → (keep S r).card % 2 = 0) :
    2 ^ d ≤ S.card := by
  induction d generalizing S with
  | zero => simpa using (Finset.card_pos.mpr pos)
  | succ d ih =>
    have even := par [] (Nat.succ_pos d)
    simp only [keep] at even
    have p := Finset.card_pos.mpr pos
    obtain ⟨x,hx,y,hy,hxy⟩ := Finset.one_lt_card.mp (show 1 < S.card by omega)
    obtain ⟨i,ne⟩ : ∃ i, x i ≠ y i := by
      by_contra h
      apply hxy
      funext i
      by_contra hne
      exact h ⟨i,hne⟩
    have side (z : I → Bool) (hz : z ∈ S) :
        2 ^ d ≤ (S.filter fun q => q i = z i).card := by
      apply ih (S.filter fun q => q i = z i)
      · exact ⟨z,Finset.mem_filter.mpr ⟨hz,rfl⟩⟩
      intro r hr
      exact par ((i,z i)::r) (Nat.succ_lt_succ hr)
    have swap : (fun q : I → Bool => ¬q i = x i) = (fun q => q i = y i) := by
      funext q
      apply propext
      cases h1 : x i <;> cases h2 : y i <;> cases q i <;> simp_all
    have total := Finset.card_filter_add_card_filter_not (s:=S) (fun q => q i = x i)
    have t : (S.filter fun q => ¬ q i = x i) = (S.filter fun q => q i = y i) := by
      ext q
      simp only [Finset.mem_filter]
      exact and_congr_right fun _ => Iff.of_eq (congrFun swap q)
    rw [t] at total
    rw [Nat.pow_succ]
    have sx := side x hx
    have sy := side y hy
    omega

theorem paid (N k : Nat) (S : Finset (I → Bool)) (pos : S.Nonempty)
    (degree : ∀ r, List.length r + k < N → (keep S r).card % 2 = 0) :
    2 ^ (N-k) ≤ S.card := by
  apply oddSupport _ _ pos
  intro r hr
  exact degree r (by omega)

#print axioms paid
end Cut28

namespace Cut28

def cross (x y z w t r : Bool) : Bool × Bool :=
  let g := y && (!x)
  let h := (g ^^ x ^^ w) && (!t)
  let p := z && (!w)
  let q := p && (!z)
  ((g ^^ x ^^ r) ^^ p, (h ^^ t ^^ (r && (!(h ^^ t)))) ^^ q)

theorem separate (x y z w t r : Bool) :
    cross x y z w t r = (false,false) ↔
      x = false ∧ y = false ∧ z = false ∧ w = false ∧ t = false ∧ r = false := by
  cases x <;> cases y <;> cases z <;> cases w <;> cases t <;> cases r <;> decide

#print axioms separate
end Cut28
