import Std
namespace Orbit38

-- A terminal actor in span(d,v,z) cannot simultaneously preserve p and q
-- and pair positively with z. The first five arguments are coefficients
-- and pairings. In particular this works even for dependent triples.
theorem noHot : ∀ (a b c p q : Bool),
    (b ^^ (c && p)) = false → (a ^^ (c && q)) = false →
    ((a && p) ^^ (b && q)) = false := by decide

-- Exact hit pattern on all stations in both phases. 'next' is cyclic
-- successor. Excluding a one- or two-cycle is necessary for the owner test.
theorem marker {I : Type} (next prev : I → I) (inv : ∀ j, next (prev j) = j)
    (rev : ∀ j, prev (next j) = j) (ban : ∀ i, next (next i) ≠ i) (i j : I) (b : Prop) :
    ((j = i ∨ (b ∧ j = next i)) ∧
     ¬ (prev j = i ∨ (b ∧ prev j = next i))) ↔ j = i := by
  constructor
  · rintro ⟨h,n⟩
    rcases h with h|h
    · exact h
    ·
      exact False.elim (n (Or.inl (by rw [h.2,rev])))
  · intro hh; subst i
    refine ⟨Or.inl rfl, ?_⟩
    intro h
    have u := inv j
    rcases h with h | h
    · rw [h] at u
      exact ban j (by rw [u,u])
    · rw [h.2] at u
      exact ban j u

-- At the profile boundary the marker is m. This abstracts F18 and XOR.
structure Ops (I : Type) where
  zero : I
  add : I → I → I
  hit : I → I → Bool
  right : ∀ a, add a zero = a
  left : ∀ a, add zero a = a
  twice : ∀ a, add a a = zero
  cancel : ∀ a b, add (add a b) b = a
  cancel' : ∀ a b, add a (add b a) = b
  alt : ∀ a, hit a a = false
  empty : ∀ a, hit a zero = false
namespace Ops
variable {I : Type} (F : Ops I)
def turn (a b : I) := if F.hit a b then F.add a b else b
def actor (c z m : I) := F.add z (F.turn c (F.add (F.turn z m) m))
theorem idle (c z : I) : F.actor c z F.zero = z ∧ F.turn (F.actor c z F.zero) z = z := by
  simp [actor,turn,F.empty,F.alt,F.right]
theorem moves (c z m : I) (hm : F.hit z m = true) (hc : F.hit c z = true) :
    F.actor c z m = c ∧ F.turn (F.actor c z m) z = F.add c z := by
  simp [actor,turn,hm,hc,F.cancel,F.cancel']
theorem noChoice (a b c m : I) (ab : F.add c a = b) (ba : F.add c b = a)
    (ha : F.hit a m = true) (hb : F.hit b m = true)
    (ca : F.hit c a = true) (cb : F.hit c b = true) :
    F.turn (F.actor c a m) a = b ∧ F.turn (F.actor c b m) b = a :=
  ⟨(F.moves c a m ha ca).2.trans ab,(F.moves c b m hb cb).2.trans ba⟩
end Ops
#print axioms noHot
#print axioms marker
#print axioms Ops.idle
#print axioms Ops.moves
#print axioms Ops.noChoice
end Orbit38
