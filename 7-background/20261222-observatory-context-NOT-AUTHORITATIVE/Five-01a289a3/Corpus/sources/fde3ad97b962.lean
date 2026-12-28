import Structure
import Attainment
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem correction (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    ((2:ℤ)^m)^3-2*2^m ≤ 16*triples (T.space.Full T.H) ∧
    (16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m ↔
      ∃! w : (T.V → ℤ) × T.V, T.space.Corrected T.H w.1 ((2:ℤ)^m) w.2) ∧
    (∃ J : Type, ∃ _ : Fintype J, ∃ U : Table J,
      U.Rank (2*m) ∧ U.profiles.card = limit m + 1 ∧
      U.space.Beyond U.H ((2:ℤ)^m) k ∧
      16*triples (U.space.Full U.H) = ((2:ℤ)^m)^3-2*2^m) := by
  have rev (w : (T.V → ℤ) × T.V) (v : T.space.Corrected T.H w.1 ((2:ℤ)^m) w.2) :=
    T.space.patternCost T.H w.1 _ w.2 (T.size rank) T.hu v
  have att := correctedWitness m k hq big
  by_cases few : 16*triples (T.space.Full T.H) ≤ ((2:ℤ)^m)^3-2*2^m
  · obtain ⟨g,b,d,i,j⟩ := T.breakWindow m k hq big rank c out few
    obtain ⟨x,v⟩ := T.space.enforce T.H g m _ rfl hq (T.size rank) b T.hu
      (by omega) (by omega) few
    have a := rev (g,x) v
    refine ⟨a.ge,⟨fun _ => ⟨(g,x),v,?_⟩,fun ⟨w,l,_⟩ => rev w l⟩,att⟩
    rintro ⟨f,y⟩ s
    change T.space.Corrected T.H f _ y at s
    have r := s.removed
    have t := s.added
    have z : bits f T.space.z = 1 := by simp [bits,s.base.1]
    have dd := (T.space.counts T.H f T.hu s.base.2.1 T.h0).2.1
    have sz : 4*((2:ℤ)^m+1) < (Fintype.card T.V : ℤ) := by rw [T.size rank]; nlinarith
    have fg := T.space.uniqueBall _ _ sz T.H f g s.base b (by omega) (by omega)
    have mx := (T.space.exceptional T.H g _ hq (T.size rank) T.hu x v).2
    have my := (T.space.exceptional T.H f _ hq (T.size rank) T.hu y s).2
    apply Prod.ext fg
    change y = x
    by_contra ne
    exact (lt_asymm (mx y ne) (my x (Ne.symm ne)))
  exact ⟨by omega,⟨fun _ => by omega,fun ⟨w,l,_⟩ => rev w l⟩,att⟩

theorem incidenceAlone (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k)
    (optimal : 16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m)
    {W : Type} [Fintype W] (L : W → W → W → Prop)
    (f : W → T.V) (inj : Function.Injective f)
    (complete : ∀ x y, T.space.Full T.H x y = 1 → ∃ j, f j = y)
    (lines : ∀ i j l, L i j l ↔ T.space.b (f i) (f j) = -1 ∧ T.H (f i) = 1 ∧
      T.H (f j) = 1 ∧ T.H (f l) = 1 ∧ T.space.add (f i) (f j) = f l) :
    ∃ i, (∀ j, j ≠ i → deg (projected L) j < deg (projected L) i) ∧
      (∃ g, T.space.Corrected T.H g ((2:ℤ)^m) (f i)) := by
  obtain ⟨⟨g,e⟩,s,_⟩ := (T.correction m k hq big rank c out).2.1.mp optimal
  obtain ⟨p,v⟩ := T.space.exceptional T.H g _ hq (T.size rank) T.hu e s
  obtain ⟨i,fi,l⟩ := T.space.observedMaximum T.H L f inj complete lines e p v
  exact ⟨i,l,g,by rw [fi]; exact s⟩

theorem firstCorrected16 (rank : T.Rank 8) (c : T.profiles.card = 136)
    (out : ∀ g, T.space.Base g 16 → 15 < dist T.H g) :
    254 ≤ triples (T.space.Full T.H) ∧ (triples (T.space.Full T.H) = 254 ↔
      ∃! w : (T.V → ℤ) × T.V, T.space.Corrected T.H w.1 16 w.2) := by
  obtain ⟨lo,eq,_⟩ := T.correction 4 9 (by decide) (by decide) rank c out
  norm_num at lo eq
  exact ⟨by omega,(show triples (T.space.Full T.H) = 254 ↔
    16*triples (T.space.Full T.H) = 4064 by omega).trans eq⟩
end QB.Table
#print axioms QB.Table.correction
#print axioms QB.Table.incidenceAlone
#print axioms QB.Table.firstCorrected16
#print axioms Obelisk.recovery_iff_constant_on_fibres
