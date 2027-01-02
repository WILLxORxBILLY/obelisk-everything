import FaceTwo

/-! Existence, with the machine, preparation, bulk and decoration
held fixed. Replacing a chart is allowed only in existential claims.
No equivalence here identifies abstract regularity with cut invariance
of an arbitrarily supplied chart. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

def Excludes (m : Return.Machine) := ∀ y, ¬ Reach (moves m) y (twin y)

theorem excludes_iff (r : Reuse m x) : Excludes m ↔ m.Regular :=
  ⟨fun h => Classical.byContradiction fun bad =>
    h ((x,0),false) ((silent_swap r _).mpr bad),fun g y n => (silent_swap r y).mp n g⟩

theorem by_cut (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (cut : Cut P) (a : Feet P ∨ Levels P 3) : Options m x A := by
  apply cut_options r J tab p
  apply motion r J tab p cut
  intro n
  rcases a with d|l
  · exact fewer_sixteen n d (wide_faithful r p)
  · exact fewer_three J.bounds n l

def HasClosure (m : Return.Machine) (x : Point) (A : Dec) :=
  ∃ P c e, Join m x A P c e ∧ FaithfulPoint m x P ∧ Feet P ∧ Unmarked P c e
def HasGap (m : Return.Machine) (x : Point) (A : Dec) :=
  ∃ P c e, Join m x A P c e ∧ Wide P 16 ∧ Feet P ∧ ¬Rectangle P
def HasLevels (m : Return.Machine) (x : Point) (A : Dec) (n : Nat) :=
  ∃ P c e, Join m x A P c e ∧ FlatProduct P ∧ OpenPair P ∧ Levels P n
def HasInteraction (m : Return.Machine) (x : Point) (A : Dec) :=
  ∃ P c e, Join m x A P c e ∧ FlatProduct P ∧ OpenPair P ∧ Interaction P

theorem equivalences (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) :
    (HasClosure m x A ↔ Excludes m ∧ Matches F twist) ∧
    (HasGap m x A ↔ Excludes m ∧ Matches F twist) ∧
    (HasInteraction m x A ↔ Excludes m ∧ Matches F twist) ∧
    ∀ n, 5 ≤ n → n ≤ 8 → (HasLevels m x A n ↔ Excludes m ∧ Matches F twist) := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  have opt := options_iff F hf z₀ hz a a₀ l₀ ha r
  have project (p : Excludes m ∧ Matches F twist) :=
    realizes ((excludes_iff r).mp p.1) x (((end_iff F hf z₀ hz a a₀ l₀).2 A ha).2.1.mpr p.2) 0
  have done (o : Options m x A) : Excludes m ∧ Matches F twist :=
    ⟨(excludes_iff r).mpr (opt.mp o).1,(opt.mp o).2⟩
  have test {P c e} (j : Join m x A P c e) (l : FlatProduct P) (n : OpenPair P)
      (b : Test P) : Excludes m ∧ Matches F twist := by
    obtain ⟨g,k,_⟩ := measured hf hz a ha r j l n b
    exact ⟨(excludes_iff r).mpr g,k⟩
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,fun n l h => ⟨?_,?_⟩⟩
  · rintro ⟨_,_,_,j,p,d,k⟩; exact done (by_cut r j tab p (recut k) (.inl d))
  · intro p
    obtain ⟨_,_,j,_,k,z,d,_⟩ := project p
    exact ⟨_,_,_,j,z,d,k⟩
  · rintro ⟨_,_,_,j,z,d,n⟩; exact done (gap_options r j tab z d n)
  · intro p
    obtain ⟨_,_,j,_,_,z,d,g,_⟩ := project p
    exact ⟨_,_,_,j,wide_faithful r z,d,g⟩
  · rintro ⟨_,_,_,j,z,d,g⟩; exact test j z d (.inr g)
  · intro p
    obtain ⟨_,_,j,_,_,_,_,_,b,d,_,g⟩ := project p
    exact ⟨_,_,_,j,b,d,g⟩
  · rintro ⟨_,_,_,j,z,d,g⟩; exact test j z d (.inl (level_le g l))
  · intro p
    obtain ⟨_,_,j,_,_,_,_,_,b,d,g,_⟩ := project p
    exact ⟨_,_,_,j,b,d,level_le g h⟩

theorem upper (J : Join m x A P c e) (tab : Table A (prod t)) {n} (d : Levels P n) :
    n ≤ 8 := by
  obtain ⟨s,p⟩ := (realizations tab).1 c J.first
  exact width (wide_levels J.bounds d).1 (away t s)
    (fun u v l => J.radial _ _ ((p u v).mpr l))

#print axioms excludes_iff
#print axioms by_cut
#print axioms equivalences
#print axioms upper
end TwistStudy.Memory.React.Formation.Handoff.Meridian
