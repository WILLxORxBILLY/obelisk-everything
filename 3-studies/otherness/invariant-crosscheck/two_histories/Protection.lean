import Samples
import Anchor
import Mathlib.Data.Fintype.Card

/- The world is an entire integer line returning p. We protect n known
   site values against e substitutions, with no fallible address bits. -/
namespace Join
open LastDifference Obelisk.One Anchor
noncomputable section
variable {P Z : Type} {H : Op P} {p a b : P} {n : ℕ}

def samples (pos : Fin n → ℤ) (w : World H p) (j : Fin n) := w.val (pos j)
def changed (w : World H p) : Prop := ∃ i, p ≠ w.val i
abbrev Safe (pos : Fin n → ℤ) (e : ℕ) (t : World H p → Z) :=
  Anchor.Maintains (Damage (samples pos) e) t

theorem budget (pos : Fin n → ℤ) (e : ℕ) (t : World H p → Z) :
    Safe pos e t ↔ ∀ x z (L R : Finset (Fin n)), L.card ≤ e → R.card ≤ e →
      Cover (samples pos x) (samples pos z) (L ∪ R) → t x = t z := by
  have bridge := Anchor.local_iff (samples pos) e t
  unfold Safe Anchor.Maintains Anchor.Rec at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at bridge ⊢
  simp only [Cover, Finset.mem_union] at bridge ⊢
  exact bridge

theorem hidden (n e : ℕ) :
    ∃ L R : Finset (Fin n), L.card ≤ e ∧ R.card ≤ e ∧
      ∀ i : Fin n, i ∉ L ∪ R → 2*e ≤ i.val := by
  let L := Finset.univ.filter (fun i : Fin n => i.val < e)
  let R := Finset.univ.filter (fun i : Fin n => e ≤ i.val ∧ i.val < 2*e)
  refine ⟨L,R,?_,?_,?_⟩
  · have inc : Set.MapsTo Fin.val (L : Set (Fin n)) (Finset.range e) :=
      fun _ h => Finset.mem_range.mpr (Finset.mem_filter.mp h).2
    simpa using Finset.card_le_card_of_injOn Fin.val inc (Fin.val_injective.injOn)
  · let f (i : Fin n) := i.val - e
    have inc : Set.MapsTo f (R : Set (Fin n)) (Finset.range e) := by
      intro i h
      have k := (Finset.mem_filter.mp h).2
      apply Finset.mem_range.mpr
      unfold f
      omega
    have inj : Set.InjOn f R := by
      intro i hi j hj eq
      have x := (Finset.mem_filter.mp hi).2
      have y := (Finset.mem_filter.mp hj).2
      unfold f at eq
      exact Fin.ext (by omega)
    simpa using Finset.card_le_card_of_injOn f inc inj
  · intro i h
    simp only [L,R,Finset.mem_union,Finset.mem_filter,Finset.mem_univ,true_and] at h
    omega

theorem outside {e : ℕ} (L R : Finset (Fin n)) (l : L.card ≤ e) (r : R.card ≤ e) :
    n ≤ (Finset.univ \ (L ∪ R)).card + 2*e := by
  have h := Finset.card_le_card_sdiff_add_card (s := (Finset.univ : Finset (Fin n))) (t := L ∪ R)
  rw [Finset.card_univ,Fintype.card_fin] at h
  have := Finset.card_union_le L R
  omega

theorem two (h : Axiom H) (m : Room P) {x z : World H p}
    {i j : ℤ} (ij : i ≠ j) (a : x.val i = z.val i) (b : x.val j = z.val j) : x = z := by
  rcases lt_or_gt_of_ne ij with v | v
  · apply determines h m a
    rw [← missingNeighbor h m x v,← missingNeighbor h m z v,a,b]
  · apply determines h m b
    rw [← missingNeighbor h m x v,← missingNeighbor h m z v,a,b]

theorem enoughAll (h : Axiom H) (m : Room P) {pos : Fin n → ℤ} (inj : Function.Injective pos)
    {e : ℕ} (count : 2*e+2 ≤ n) (t : World H p → Z) : Safe pos e t := by
  apply (budget _ _ _).mpr
  intro x z L R l r cov
  have size : 1 < (Finset.univ \ (L ∪ R)).card := by have := outside L R l r; omega
  obtain ⟨i,j,hi,hj,ne⟩ := Finset.one_lt_card_iff.mp size
  exact congrArg t (two h m (inj.ne ne) (cov i (Finset.mem_sdiff.mp hi).2)
    (cov j (Finset.mem_sdiff.mp hj).2))

theorem precise (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    {pos : Fin n → ℤ} (inj : Function.Injective pos) (e : ℕ) :
    (Safe pos e (motion (H := H) (p := p)) ↔ 2*e+2 ≤ n) ∧
    (Safe pos e (fun w : World H p => w.val) ↔ 2*e+2 ≤ n) := by
  have m := of_triple pa pb ab
  have lower (ok : Safe pos e (motion (H := H) (p := p))) : 2*e+2 ≤ n := by
    by_contra small
    obtain ⟨L,R,l,r,s⟩ := hidden n e
    let A (z : ℤ) := ∃ i, i ∉ L ∪ R ∧ pos i = z
    have few : ¬ TwoSites A := by
      rintro ⟨i,j,⟨u,hu,rfl⟩,⟨v,hv,rfl⟩,lt⟩
      have f := s u hu
      have g := s v hv
      have same : u = v := Fin.ext (by omega)
      exact lt.ne (congrArg pos same)
    obtain ⟨x,z,eq,ne,_⟩ := collision h pa pb ab few
    apply ne
    apply (budget _ _ _).mp ok x z L R l r
    intro i quiet
    exact congrFun (congrArg Prod.snd eq) ⟨pos i,i,quiet,rfl⟩
  refine ⟨⟨lower,fun k => enoughAll h m inj k _⟩,?_,fun k => enoughAll h m inj k _⟩
  intro ok
  apply lower
  apply (budget _ _ _).mpr
  exact fun x z L R l r cov =>
    congrArg motion (Subtype.ext ((budget _ _ _).mp ok x z L R l r cov))

theorem detect (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    (pos : Fin n → ℤ) (e : ℕ) :
    Safe pos e (changed (H := H) (p := p)) ↔ 2*e+1 ≤ n := by
  rw [budget]
  constructor
  · intro d
    by_contra small
    obtain ⟨L,R,l,r,s⟩ := hidden n e
    obtain ⟨x,_,_,live⟩ := seed h pa pb ab 0
    let flat : World H p := ⟨fun _ => p,by intro i; simp [reply]⟩
    have eq := d x flat L R l r (by intro i hi; have := s i hi; omega)
    obtain ⟨_,ne⟩ := eq.mp (show changed x from ⟨0,live 0⟩)
    exact ne rfl
  · intro k x z L R l r cov
    have size : 0 < (Finset.univ \ (L ∪ R)).card := by have := outside L R l r; omega
    obtain ⟨i,hi⟩ := Finset.card_pos.mp size
    have hit : x.val (pos i) = z.val (pos i) := cov i (Finset.mem_sdiff.mp hi).2
    have test (w : World H p) : changed w ↔ p ≠ w.val (pos i) :=
      ⟨fun ⟨_,nz⟩ => away h (of_triple pa pb ab) w.property nz _,fun nz => ⟨_,nz⟩⟩
    exact propext ((test x).trans ((congrArg (fun t => p ≠ t) hit).to_iff.trans (test z).symm))

#print axioms budget
#print axioms hidden
#print axioms outside
#print axioms two
#print axioms enoughAll
#print axioms precise
#print axioms detect
end
end Join
