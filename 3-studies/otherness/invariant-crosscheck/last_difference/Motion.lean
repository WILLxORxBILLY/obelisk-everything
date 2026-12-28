import Rays

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {p a b c : P}

def shift (H : Op P) (p a b : P) (t : P) :=
  s H p (s H a b p) (s H p a t)

theorem maps (h : Axiom H) (m : Room P) (a b p : P) :
    shift H p a b a = s H p (s H a b p) a := by
  rw [shift,(Encounter.ends h m p a).2]

theorem send (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    shift H p a b a = b := by
  rw [maps h (of_triple pa pb ab)]
  exact (h.fourth a b p ab pa.symm pb.symm).2.2.2.2.1

theorem commute (h : Axiom H) (p a b u v t : P) :
    shift H p a b (s H u v t) =
      s H (shift H p a b u) (shift H p a b v) (shift H p a b t) := by
  have L := (axiom_iff H).mp h
  unfold shift
  rw [L.carry p a u v t,L.carry p (s H a b p)]

theorem next (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) (t : P) :
    shift H p a b t = s H p b (s H p (s H a b p) t) := by
  have L := (axiom_iff H).mp h
  have m := of_triple pa pb ab
  have step := (h.fourth a b p ab pa.symm pb.symm).2.2.2.2.1
  rw [shift,L.carry p (s H a b p) p a t,(Encounter.ends h m p _).1,step]

theorem advance (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    shift H p a b b = s H p b a := by
  rw [next h pa pb ab,(h.fourth a b p ab pa.symm pb.symm).2.2.2.2.2.1]

theorem reverse (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) (t : P) :
    shift H p b a (shift H p a b t) = t := by
  have L := (axiom_iff H).mp h
  rw [next h pa pb ab,shift,L.sym b a,L.twice,L.twice]

-- Only a common reply at the middle site is required. The maps agree
-- everywhere, not just on this triple.
theorem matching (h : Axiom H) (m : Room P) (pb : p ≠ b) (out : s H a c b = p) :
    shift H p a b = shift H p b c := by
  have L := (axiom_iff H).mp h
  obtain ⟨pa,_,ab,_,_,r⟩ := localStep h m pb out
  funext t
  rw [next h pa pb ab,L.carry p b p (s H a b p) t,L.carry p b a b p,
      (Encounter.ends h m p b).1,(Encounter.ends h m p b).2,r,L.sym c b]
  rfl

theorem localIff (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (pc : p ≠ c)
    (ab : a ≠ b) (bc : b ≠ c) :
    s H a c b = p ↔ shift H p a b = shift H p b c := by
  refine ⟨matching h (of_triple pa pb ab) pb,fun e => ?_⟩
  have k := (advance h pa pb ab).symm.trans ((congrFun e b).trans (send h pb pc bc))
  rw [← k]
  exact (h.fourth p b a pb pa ab.symm).2.2.2.2.2.1

#print axioms maps
#print axioms send
#print axioms commute
#print axioms next
#print axioms advance
#print axioms reverse
#print axioms matching
#print axioms localIff
end
end LastDifference
