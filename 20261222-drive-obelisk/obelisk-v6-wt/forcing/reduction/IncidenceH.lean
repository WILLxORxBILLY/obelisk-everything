import Records

/-!
The action of H on a signed record uses just filling and erasing slots.
The recipe works in any additive group of record values. The four rational
coordinates below verify the realization used in Records.
-/
namespace Forcing.Reconstruction.Raw
noncomputable section
open Obelisk.Paired (Mark rev)

/-- Joint reversal is negation, so only four representatives are needed. -/
def signedMark : Mark × Mark → R
  | (.here,.pair)   => ![1,0,0,0]
  | (.there,.pair)  => ![-1,0,0,0]
  | (.pair,.here)   => ![0,1,0,0]
  | (.pair,.there)  => ![0,-1,0,0]
  | (.here,.here)   => ![0,0,1,0]
  | (.there,.there) => ![0,0,-1,0]
  | (.here,.there)  => ![0,0,0,1]
  | (.there,.here)  => ![0,0,0,-1]
  | (.pair,.pair)   => 0

/-- Fill the single whole slot in both ways. If both slots are filled,
erase each in turn and reverse the sum. Two whole slots contribute nothing. -/
def incidence {A : Type*} [AddCommGroup A] (r : Mark × Mark → A) : Mark × Mark → A
  | (.pair,.pair) => 0
  | (.pair,q) => r (.here,q) + r (.there,q)
  | (p,.pair) => r (p,.here) + r (p,.there)
  | (p,q) => -(r (.pair,q) + r (p,.pair))

theorem signed_actions (s : Mark × Mark) :
    signedMark (Obelisk.Paired.C rev s) = -signedMark s ∧
    signedMark (Obelisk.Paired.X s) = swap (signedMark s) ∧
    signedMark (Obelisk.Paired.Z rev s) = second (signedMark s) := by
  rcases s with ⟨p,q⟩
  cases p <;> cases q <;> refine ⟨?_,?_,?_⟩ <;> funext i <;> fin_cases i <;>
    norm_num [signedMark,Obelisk.Paired.C,Obelisk.Paired.X,Obelisk.Paired.Z,
      rev,swap,second]

theorem incidence_H (s : Mark × Mark) : incidence signedMark s = H (signedMark s) := by
  rcases s with ⟨p,q⟩
  cases p <;> cases q <;> funext i <;> fin_cases i <;>
    norm_num [incidence,signedMark,H]

end
end Forcing.Reconstruction.Raw
#print axioms Forcing.Reconstruction.Raw.signed_actions
#print axioms Forcing.Reconstruction.Raw.incidence_H
