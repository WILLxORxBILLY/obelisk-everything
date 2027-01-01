import Crossing
/- Local cancellation of three paid letters. Relative to the current
   guard vector, each hit toggles exactly the other coordinates. -/
namespace Triple26
open Signed26
variable {I : Type} [DecidableEq I]

def shift (P : I → Bool) (a : I) : I → Bool := fun b => P b ^^ (decide (a ≠ b))
def legal (P : I → Bool) : List I → Bool
 | [] => true
 | a::t => P a && legal (shift P a) t

def hist (w : List I) := fun i => w.count i
abbrev Weight (I : Type) := (I → Nat) → Int
def bump (W : Weight I) (d : I) : Weight I :=
 fun f => W (fun i => f i + if d == i then 2 else 0)
def value (P : I → Bool) (K : I → I → Bool) (W : Weight I) (w : List I) :=
 if legal P w then (if phase K w then -W (hist w) else W (hist w)) else 0

variable (P : I → Bool) (K : I → I → Bool) (W : Weight I)

theorem twice (i : I) : shift (shift P i) i = P := by
 funext j
 unfold shift
 cases P j <;> cases (decide (i ≠ j)) <;> rfl

theorem leftLegal (d i : I) (t : List I) :
    legal P (d::d::i::t) = (P d && legal P (i::t)) := by
 simp only [legal, twice]
 simp [shift]

theorem rightLegal {d i : I} (h : d ≠ i) (t : List I) :
    legal P (i::d::d::t) = (!P d && legal P (i::t)) := by
 simp only [legal,twice]
 have e : shift (shift P i) d d = !P d := by simp [shift,Ne.symm h]
 rw [e]
 have b : shift P i d = !P d := by simp [shift,Ne.symm h]
 rw [b]
 cases P d <;> cases P i <;> rfl

theorem noGap {i j : I} (h : i ≠ j) (t : List I) :
    legal P (i::j::i::t) = false := by
 have b : shift (shift P i) j i = !P i := by simp [shift,Ne.symm h]
 simp only [legal,b]
 cases P i <;> simp

theorem turnBack (i j k : I) :
    shift (shift (shift P i) j) k = shift (shift (shift P k) j) i := by
 funext x
 simp only [shift]
 cases P x <;> cases (decide (i ≠ x)) <;> cases (decide (j ≠ x)) <;> cases (decide (k ≠ x)) <;> rfl

theorem reverseLegal {i j k : I} (a : i ≠ j) (b : i ≠ k) (c : j ≠ k)
   (t : List I) :
    legal P (i::j::k::t) = legal P (k::j::i::t) := by
 have lhs : shift (shift P i) j k = P k := by simp [shift,b,c]
 have rhs : shift (shift P k) j i = P i := by simp [shift,Ne.symm b,Ne.symm a]
 have l : shift P i j = !P j := by simp [shift,a]
 have r : shift P k j = !P j := by simp [shift,Ne.symm c]
 simp only [legal,lhs,rhs,l,r,turnBack P i j k]
 cases P i <;> cases P j <;> cases P k <;> rfl

structure Orientation (M : I → I → Bool) : Prop where
 diag : ∀ i, M i i = false
 skew : ∀ i j, i ≠ j → M i j = !M j i

omit [DecidableEq I] in
theorem pairPhase (h : Orientation K) (d i : I) (t : List I) :
    phase K (d::d::i::t) = phase K (i::t) ∧
    phase K (i::d::d::t) = phase K (i::t) := by
 simp only [phase,row,h.diag,Bool.false_xor,← Bool.xor_assoc,
            Bool.xor_self,true_and]

omit [DecidableEq I] in
theorem reversePhase (h : Orientation K) {i j k : I}
 (a : i ≠ j) (b : i ≠ k) (c : j ≠ k) (t : List I) :
    phase K (i::j::k::t) = !phase K (k::j::i::t) := by
 have p : [i,j,k].Perm [k,j,i] := by
   simpa using List.reverse_perm [i,j,k] |>.symm
 have f : phase K [i,j,k] = !phase K [k,j,i] := by
   simp only [phase,row,Bool.xor_false,h.skew i j a,h.skew i k b,h.skew j k c]
   cases K j i <;> cases K k i <;> cases K k j <;> rfl
 change phase K ([i,j,k] ++ t) = !phase K ([k,j,i] ++ t)
 rw [concatenate,concatenate,crossL K p,f,Bool.not_xor,Bool.not_xor]

theorem pairHist (d i : I) (t : List I) :
    W (hist (d::d::i::t)) = bump W d (hist (i::t)) ∧
    W (hist (i::d::d::t)) = bump W d (hist (i::t)) := by
 unfold hist bump
 constructor <;> apply congrArg W <;> funext x <;> simp only [List.count_cons] <;>
    cases (d==x) <;> cases (i==x) <;> simp <;> omega

theorem reverseHist (i j k : I) (t : List I) :
    hist (i::j::k::t) = hist (k::j::i::t) := by
 funext x
 simp only [hist,List.count_cons]
 omega

def diagTerm (t : List I) (i j k : I) : Int :=
 (if i=j then (if P j then value P K (bump W j) (k::t) else 0) else 0) +
 (if k=j then (if P j then 0 else value P K (bump W j) (i::t)) else 0)

def residue (t : List I) (i j k : I) :=
 value P K W (i::j::k::t) - diagTerm P K W t i j k

theorem leftZero (h : Orientation K) (t : List I) (j k : I) :
    residue P K W t j j k = 0 := by
 unfold residue diagTerm value
 rw [leftLegal, (pairPhase K h _ _ _).1, (pairHist W _ _ _).1]
 by_cases e : k = j
 · subst k; cases b : P j <;> simp [legal,b]
 · cases b : P j <;> simp [e]

theorem rightZero (h : Orientation K) (t : List I) (i j : I) :
    residue P K W t i j j = 0 := by
 by_cases e : i = j
 · subst i; exact leftZero _ _ _ h _ _ _
 unfold residue diagTerm value
 rw [rightLegal P (Ne.symm e), (pairPhase K h _ _ _).2, (pairHist W _ _ _).2]
 cases b : P j <;> simp [e]

theorem skewResidue (h : Orientation K) (t : List I) (i j k : I) :
    residue P K W t i j k = -residue P K W t k j i := by
 by_cases a : i = j
 · subst i; rw [leftZero _ _ _ h,rightZero _ _ _ h]; rfl
 by_cases c : j = k
 · subst k; rw [rightZero _ _ _ h,leftZero _ _ _ h]; rfl
 by_cases b : i = k
 · subst k; simp [residue,diagTerm,a,value,noGap P a]
 unfold residue diagTerm value
 rw [reverseLegal P a b c, reversePhase K h a b c, reverseHist]
 cases phase K (k::j::i::t) <;> cases legal P (k::j::i::t) <;>
    simp [a,Ne.symm c]

end Triple26
#print axioms Triple26.twice
#print axioms Triple26.leftLegal
#print axioms Triple26.rightLegal
#print axioms Triple26.noGap
#print axioms Triple26.reverseLegal
#print axioms Triple26.pairPhase
#print axioms Triple26.reversePhase
#print axioms Triple26.pairHist
#print axioms Triple26.skewResidue
