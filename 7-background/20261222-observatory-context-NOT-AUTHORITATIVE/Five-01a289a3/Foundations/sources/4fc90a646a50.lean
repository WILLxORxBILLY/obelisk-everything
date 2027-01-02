import Obelisk
import FromRecord
open QB QB.Space
noncomputable section
namespace Orbit
variable {V W X : Type} {A : Space V} {B : Space W} {D : Space X}
  {h : V → ℤ} {k : W → ℤ} {d : X → ℤ}

theorem Same.refl (A : Space V) (h : V → ℤ) : Same A h A h :=
  ⟨Equiv.refl _,fun _ _ => rfl,fun _ _ => rfl,fun _ => rfl⟩

theorem Same.symm (a : Same A h B k) : Same B k A h := by
  obtain ⟨F,f,g,t⟩ := a
  refine ⟨F.symm,?_,?_,?_⟩
  · intro x y
    apply F.injective
    rw [f]; simp
  · intro x y
    simpa using (g (F.symm x) (F.symm y)).symm
  · intro x
    simpa using (t (F.symm x)).symm

theorem Same.trans (ab : Same A h B k) (bc : Same B k D d) : Same A h D d := by
  obtain ⟨F,f,g,t⟩ := ab
  obtain ⟨G,i,j,l⟩ := bc
  exact ⟨F.trans G,fun x y => (congrArg G (f x y)).trans (i _ _),
    fun x y => (g x y).trans (j _ _),fun x => (t x).trans (l _)⟩

theorem Same.transport {N : Type} {L : N → N → N → Prop}
    (a : Same A h B k) (r : Gives A h L) : Gives B k L := by
  obtain ⟨F,f,g,t⟩ := a
  obtain ⟨p,i,c,l⟩ := r
  refine ⟨F ∘ p,F.injective.comp i,?_,?_⟩
  · intro x y
    obtain ⟨u,rfl⟩ := F.surjective x
    obtain ⟨v,rfl⟩ := F.surjective y
    intro edge
    have v' : A.Full h u v = 1 := by
      unfold Full line at *
      rwa [g,t,t,t,f]
    obtain ⟨j,s⟩ := c _ _ v'
    exact ⟨j,congrArg F s⟩
  · intro x y z
    simp only [Function.comp_apply,l,g,t,←f,F.injective.eq_iff]

def Catalogue := (n : ℕ) → Space (Fin n) → (Fin n → ℤ) → Prop
def orbit (A : Space V) (h : V → ℤ) : Catalogue := fun _ D d => Same A h D d

theorem orbit_eq [Fintype V] : orbit A h = orbit B k ↔ Same A h B k := by
  constructor
  · intro v
    let n := Fintype.card V
    let f := Fintype.equivFin V
    let C : Space (Fin n) :=
      { z := f A.z
        add := fun x y => f (A.add (f.symm x) (f.symm y))
        comm := fun x y => congrArg f (A.comm _ _)
        assoc := fun x y t => by simp [A.assoc]
        zero := fun x => by simp [A.zero]
        cancel := fun x y => by simp [A.cancel]
        b := fun x y => A.b (f.symm x) (f.symm y)
        sym := fun x y => A.sym _ _
        mul := fun x y t => by simp [A.mul]
        alt := fun x => A.alt _
        unit := fun x y => A.unit _ _
        nondeg := fun x hx => by
          obtain ⟨y,p⟩ := A.nondeg (f.symm x) (fun s => hx (by rw [←s]; simp))
          exact ⟨f y,by simpa using p⟩ }
    have w : orbit A h n C (h ∘ f.symm) :=
      ⟨f,by simp [C],by simp [C],by simp⟩
    have u := w
    rw [v] at w
    exact Same.trans u (Same.symm w)
  · intro v
    funext n D d
    exact propext ⟨fun a => v.symm.trans a,fun a => v.trans a⟩

variable {I J N : Type} [Fintype I] [Fintype J] [Fintype N]

theorem completeInvariant (T : Table I) (U : Table J) (m k n l : ℕ)
    (a : Minimum T m k) (b : Minimum U n l) (L : N → N → N → Prop)
    (r : Gives T.space T.H L) :
    Gives U.space U.H L ↔ Same T.space T.H U.space U.H :=
  ⟨fun t => (orbitFromTriples T U m k n l a b L r t).2,fun s => s.transport r⟩

/-- A state may use any table size, rank, or naming. The observation is only a
ternary relation. The target lists all symplectically equivalent presentations. -/
theorem zeroBit {X : Type} (I : X → Type) [∀ x, Fintype (I x)]
    (T : ∀ x, Table (I x)) (m k : X → ℕ) (a : ∀ x, Minimum (T x) (m x) (k x))
    (read : X → N → N → N → Prop) (r : ∀ x, Gives (T x).space (T x).H (read x)) :
    ∃ decode : {l // ∃ x, read x = l} → Catalogue,
      ∀ x, decode ⟨read x,x,rfl⟩ = orbit (T x).space (T x).H := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y v
  exact orbit_eq.mpr ((completeInvariant _ _ _ _ _ _ (a x) (a y) _ (r x)).mp (by rw [v]; exact r y))

theorem inhabitedEveryRank (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (step : 2*(k:ℤ) = 2^m+2) :
    ∃ I : Type, ∃ _ : Fintype I, ∃ T : Table I, Minimum T m k ∧
    ∃ L : T.V → T.V → T.V → Prop, Gives T.space T.H L := by
  obtain ⟨I,f,T,s,p,o,e⟩ := QB.correctedWitness m k hq step
  exact ⟨I,f,T,⟨hq,step,s,p,o,e⟩,_,id,Function.injective_id,fun _ y _ => ⟨y,rfl⟩,fun _ _ _ => Iff.rfl⟩
end Orbit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.orbitFromTriples
#print axioms Orbit.completeInvariant
#print axioms Orbit.zeroBit
#print axioms Orbit.inhabitedEveryRank
