namespace Anchors
open Native Coordinates Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
def generated (H : Op P) (a b x : P) := ∃ t, Seed.eval H a b t = x
theorem hull (h : Axiom H) (ab : a ≠ b) (x : P) :
    generated H a b x ↔ x=a ∨ x=b := by
  constructor
  · rintro ⟨t,rfl⟩;exact Seed.closed h ab t
  · rintro (rfl|rfl)
    · exact ⟨.left,rfl⟩
    · exact ⟨.right,rfl⟩
theorem still (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    {x y z} (u : generated H a b x) (v : generated H a b y) (w : generated H a b z) :
    s H x y z = z :=
  Seed.onlyPair h ab c ac bc _ _ _ ((hull h ab x).mp u)
    ((hull h ab y).mp v) ((hull h ab z).mp w)
theorem separation (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : ℕ) (x : P) (k : generated H a b x) : ¬generated H c (far H a b c n) x := by
  obtain ⟨_,_,_,ad,bd,cd⟩ := disjoint h ab ac bc n
  rw [hull h cd]
  rcases (hull h ab x).mp k with rfl|rfl
  · exact not_or.mpr ⟨ac,ad⟩
  · exact not_or.mpr ⟨bc,bd⟩
-- Giving permission to reference the other pair is exactly what changes the generated set.
theorem singleton (H : Op P) (a : P) (x : P) : generated H a a x ↔ x=a := by
  have e (t) : Seed.eval H a a t = a := by
    induction t with
    | left | right => rfl
    | act _ _ _ i j k => simp [Seed.eval,i,j,k]
  constructor
  · rintro ⟨t,rfl⟩;exact e t
  · rintro rfl;exact ⟨.left,rfl⟩
end
end Anchors
