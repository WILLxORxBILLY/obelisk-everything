import Lattice
import Reverse

/-! Tick-four-only ambiguity is a readout collision, even when all
endpoint margins are read. The underlying full tables are different. -/
namespace PF
set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2000000

def oddBand (x : Cuts) : Prop :=
  x.c11 = 0 ∧ x.c13 = 0 ∧ x.c15 = 0 ∧ x.c22 = 0 ∧ x.c24 = 0 ∧
  x.c33 = 0 ∧ x.c35 = 0 ∧ x.c44 = 0 ∧ x.c55 = 0

def evenBand (x : Cuts) : Prop :=
  x.c12 = 0 ∧ x.c14 = 0 ∧ x.c23 = 0 ∧ x.c25 = 0 ∧ x.c34 = 0 ∧ x.c45 = 0

theorem flipOdd (x : Cuts) (h : oddBand x) : evenBand (path x) := by
  simp only [oddBand,evenBand,path] at *
  omega

theorem flipEven (x : Cuts) (h : evenBand x) : oddBand (path x) := by
  simp only [oddBand,evenBand,path] at *
  omega

theorem blank (x : Table) (h : balance x) (k : oddBand (liftAll x)) : noMargins x := by
  simp only [oddBand,liftAll,balance,noMargins] at *
  repeat' apply And.intro
  all_goals omega

theorem afterTwo (x : Table) (h : balance x) (k : oddBand (liftAll x)) :
    balance (step (step x)) ∧ oddBand (liftAll (step (step x))) := by
  refine ⟨stays _ (stays _ h), ?_⟩
  rw [intertwine _ (stays _ h),intertwine _ h]
  exact flipEven _ (flipOdd _ k)

theorem afterFour (x : Table) (h : noMargins x) (k : oddBand (liftAll x)) :
    noMargins (finalTable x) := by
  have ⟨a,b⟩ := afterTwo _ (balanced _ h) k
  have ⟨c,d⟩ := afterTwo _ a b
  exact blank _ c d

def pairI  : Table := ⟨0,0,0,0,0,0, 0,12,0,0,0, 0,12,0,0, 0,0,0, 0,0, 0⟩
def pairII : Table := ⟨0,0,0,0,0,0, 0,0,12,0,0, 12,0,0,0, 0,0,0, 0,0, 0⟩
def base   : Table := ⟨1,1,1,1,1,1, 1,1,1,1,1, 1,1,1,1, 1,1,1, 1,1, 4⟩
def odd45  : Table := ⟨1,1,1,1,1,1, 1,1,1,1,1, 1,1,1,1, 1,2,0, 0,2, 4⟩

theorem original : noMargins (sub pairI pairII) ∧
    coord (sub pairI pairII) = ⟨0,0,0,0,12,0,0,0,0,0⟩ ∧
    subtract (acquire pairI) (acquire pairII) = ⟨0,12,12,0,0,36,108,108,0,0⟩ := by
  have e : noMargins (sub pairI pairII) := by unfold noMargins; decide +kernel
  rw [← acquire_sub,from_actual _ e]
  exact ⟨e,by decide +kernel,by decide +kernel⟩

theorem odd_example : noMargins (sub odd45 base) ∧
    noMargins (sub (finalTable odd45) (finalTable base)) ∧
    finalTable odd45 ≠ finalTable base ∧
    subtract (acquire odd45) (acquire base) = ⟨0,0,0,0,0,0,0,3,0,0⟩ := by
  have e : noMargins (sub odd45 base) := by unfold noMargins; decide +kernel
  have o : oddBand (liftAll (sub odd45 base)) := by unfold oddBand; decide +kernel
  have q := afterFour _ e o
  unfold finalTable at q
  simp only [linear] at q
  rw [← acquire_sub,from_actual _ e]
  exact ⟨e,q,fun h => (by decide +kernel : odd45 ≠ base) (withMargins _ _ h e),
    by decide +kernel⟩

#print axioms flipOdd
#print axioms flipEven
#print axioms afterFour
#print axioms original
#print axioms odd_example
end PF
