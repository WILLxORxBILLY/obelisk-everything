import Derive

/-!
The axiom quantifies exclusively over ports. The two orders of each
anchor pair are selected by the ports r,s,u,v. No function quantifier,
colour, set variable, recursion, number, comparison or metric is used.
-/
namespace Obelisk.One
noncomputable section
variable {P : Type}

/-- The single sentence. Each let expands to a term in the same table.
The short names sample, pull, push and s are defined in One.lean. -/
def Axiom (H : Op P) : Prop :=
  ∀ a b c r t u v p q x y z : P,
    a ≠ b → a ≠ c →
    ((r = a ∧ t = b) ∨ (r = b ∧ t = a)) →
    ((u = a ∧ v = c) ∨ (u = c ∧ v = a)) →
    let f := s H r t
    let g := s H u v
    sample H a b f g p → sample H a b f g q →
    (f (s H x y (g (pull H a b p z))) = s H (f x) (f y) (push H a b q z)
      ↔ b = c ∨ z = a)

theorem axiom_iff (H : Op P) : Axiom H ↔ Law H := by
  constructor
  · intro rule a b c ab ac f g hf hg p q hp hq x y z
    rcases hf with rfl | rfl <;> rcases hg with rfl | rfl
    · exact rule a b c a b a c p q x y z ab ac (.inl ⟨rfl,rfl⟩) (.inl ⟨rfl,rfl⟩) hp hq
    · exact rule a b c a b c a p q x y z ab ac (.inl ⟨rfl,rfl⟩) (.inr ⟨rfl,rfl⟩) hp hq
    · exact rule a b c b a a c p q x y z ab ac (.inr ⟨rfl,rfl⟩) (.inl ⟨rfl,rfl⟩) hp hq
    · exact rule a b c b a c a p q x y z ab ac (.inr ⟨rfl,rfl⟩) (.inr ⟨rfl,rfl⟩) hp hq
  · intro h a b c r t u v p q x y z ab ac rt uv
    have f : atPair H a b (s H r t) := by
      rcases rt with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
      · exact .inl rfl
      · exact .inr rfl
    have g : atPair H a c (s H u v) := by
      rcases uv with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
      · exact .inl rfl
      · exact .inr rfl
    exact fun hp hq => h a b c ab ac _ _ f g p q hp hq x y z

/-- From any actual triple the two reference exchanges are reciprocal.
The two answers with interchanged roles are necessarily different. -/
theorem Axiom.fourth {H : Op P} (h : Axiom H) (a b e : P)
    (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) :
    let d := s H a b e
    d ≠ a ∧ d ≠ b ∧ d ≠ e ∧ s H a b d = e ∧
      s H e d a = b ∧ s H e d b = a ∧ d ≠ s H a e b := by
  let k := (axiom_iff H).mp h
  let M := of_triple ab ae be
  let L := k.exchange M
  let d := s H a b e
  have da : d ≠ a := by
    intro eq
    have t := k.twice a b e
    rw [show s H a b e = a from eq,k.anchor M _ _ ab] at t
    exact ae t
  have db : d ≠ b := by
    intro eq
    have t := k.twice a b e
    rw [show s H a b e = b from eq, k.sym, k.anchor M _ _ ab.symm] at t
    exact be t
  have de : d ≠ e := fun eq => ((L.fixed _ _ ab _).mp eq).elim ae.symm be.symm
  have swap : s H e d a = b := L.reciprocal ab de.symm rfl
  have back : s H e d b = a := by rw [← swap,k.twice]
  refine ⟨da,db,de,k.twice _ _ _,swap,back,?_⟩
  intro eq
  have other : s H b d a = e := L.reciprocal ae db.symm eq.symm
  have hit : L.imageOf a b e e := by
    refine .inr ⟨e,ae.symm,be.symm,?_⟩
    exact (L.fixed _ _ de.symm e).mpr (.inl rfl)
  have g := k.gap M a b e ab ae be e e hit hit
  apply g
  change s H a (s H b d a) e = e
  rw [other]
  exact (L.fixed a e ae e).mpr (.inr rfl)

end
end Obelisk.One
#print axioms Obelisk.One.axiom_iff
#print axioms Obelisk.One.Axiom.fourth
