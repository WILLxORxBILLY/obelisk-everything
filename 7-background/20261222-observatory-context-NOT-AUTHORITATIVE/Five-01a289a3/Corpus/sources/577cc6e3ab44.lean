import Twist
import Witness
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem nineBoundary (rank : T.Rank 8) (c : T.profiles.card = 136)
    (out : ∀ g, T.space.Base g 16 → 7 < dist T.H g) :
    160 ≤ triples (T.space.Full T.H) ∧
    (triples (T.space.Full T.H) = 160 ↔ T.space.Optimal T.H 16 5) ∧ Attained 4 5 := by
  have size := T.size (m := 4) rank
  have mass := T.onePastMass 4 rank c
  norm_num at size mass
  have back (o : T.space.Optimal T.H 16 5) : triples (T.space.Full T.H) = 160 := by
    obtain ⟨g,b,d,e⟩ := o
    have t := (T.space.editLaw T.H 16 5 size T.h0 T.hu mass g b d).2.2.2.mpr e
    norm_num [threshold] at t
    omega
  by_cases few : triples (T.space.Full T.H) ≤ 160
  · obtain ⟨g,z,u,cl,d⟩ := T.space.decodeTen T.H size T.h0 T.hu mass few
    have high : 2 < ∑ x, g x := by
      by_contra! low
      have := T.space.smallMassCost g size z u cl T.H T.h0 T.hu mass d low
      omega
    obtain ⟨p,m⟩ := T.space.cleanMass g z u cl high 16 (by decide) size
    have b : T.space.Base g 16 := ⟨z,u,p,m⟩
    obtain ⟨i,j,_⟩ := T.space.counts T.H g T.hu u T.h0
    have e : bits g T.space.z = 1 := by simp [bits,z]
    have lo := out g b
    have r : dist T.H g = 2*((5:ℕ):ℤ)-1 := by omega
    obtain ⟨_,_,l,t⟩ := T.space.editLaw T.H 16 5 size T.h0 T.hu mass g b r
    norm_num [threshold] at l t
    exact ⟨by omega,⟨fun _ => ⟨g,b,r,t.mp (by omega)⟩,back⟩,nineWitness⟩
  exact ⟨by omega,⟨fun _ => by omega,back⟩,nineWitness⟩
end QB.Table
#print axioms QB.Table.nineBoundary
