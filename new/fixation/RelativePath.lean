import Relative
import Words
open ObeliskDictionary Preservation Cert_Relative RoleWords
namespace RelativePath
local notation "B" => pairD modelD

def observed (s : Bool) : Bool → List Bool → List Bool
  | _, [] => []
  | i, j::t => B (output s (useRole i)) (output s (useRole j)) :: observed s j t

def integrate : Bool → List Bool → List Bool
  | _, [] => []
  | i, d::t => xor i d :: integrate (xor i d) t

theorem recover (s i : Bool) (w : List Bool) : integrate i (observed s i w) = w := by
  induction w generalizing i with
  | nil => rfl
  | cons j t ih =>
    have h : B (output s (useRole i)) (output s (useRole j)) = xor i j := transition s i j
    rw [observed,integrate,h,show xor i (xor i j) = j by cases i <;> cases j <;> rfl,ih]

theorem realize (s i : Bool) (w : List Bool) : observed s i (integrate i w) = w := by
  induction w generalizing i with
  | nil => rfl
  | cons d t ih =>
    have h : B (output s (useRole i)) (output s (useRole (xor i d))) = xor i (xor i d) :=
      transition s i (xor i d)
    rw [integrate,observed,h,show xor i (xor i d) = d by cases i <;> cases d <;> rfl,ih]

theorem absoluteHidden (s t i : Bool) (w v : List Bool) :
    observed s i w = observed t i v ↔ w = v := by
  constructor
  · intro e
    have k := congrArg (integrate i) e
    rwa [recover,recover] at k
  · rintro rfl
    calc
      observed s i w = observed s i (integrate i (observed t i w)) := by rw [recover]
      _ = observed t i w := realize _ _ _

-- Exact recovery within the two-act menu. The existence proof uses the
-- supplied observation word as a test index, never as an input oracle.
theorem paths (s : Bool) (v : List Bool) :
    ∃ w, WhatIsCounted.Allowed avail (act s) (prefixActs ++ w.map useRole) ∧
      Past.SameFuture avail (act s) prefixActs (prefixActs ++ w.map useRole) ∧
      observed s false w = v ∧ ∀ t u, observed t false u = v → u = w := by
  obtain ⟨i,j,_⟩ := allWords s (integrate false v)
  exact ⟨integrate false v,i,j,realize _ _ _,fun t u e =>
    (absoluteHidden t s false u _).mp (e.trans (realize _ _ _).symm)⟩

def differences (xs ys : List (P 2)) :=
  List.zipWith (fun x y => (B x y).toNat) xs ys

theorem nativeComparisons :
    read_c1 = differences case_t0 case_t1 ∧
    read_c2 = differences case_t1 case_t2 ∧
    read_c3 = differences case_t2 case_t3 := by
  exact ⟨by decide,by decide,by decide⟩

def bit (l : List Nat) (j : Fin 16) := l.getD j.val 0 != 0

theorem nativeWords : ∀ j : Fin 16,
    observed (bit read_initial j) false [bit read_r1 j,bit read_r2 j,bit read_r3 j] =
      [bit read_c1 j,bit read_c2 j,bit read_c3 j] := by decide

end RelativePath
#print axioms RelativePath.recover
#print axioms RelativePath.realize
#print axioms RelativePath.absoluteHidden
#print axioms RelativePath.paths
#print axioms RelativePath.nativeComparisons
#print axioms RelativePath.nativeWords
