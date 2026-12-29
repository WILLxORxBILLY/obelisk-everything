import Bypass
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Fixation
open WhatIsCounted Bridge
namespace Participation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
variable {S : Nat → Prop} {h t : List Act} {i j k u v : Item} {q : Act} {x y : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "O" => out D seed
variable {a b z w : P n} {l : List Act}
local notation "V" => Has D seed
local notation "C" => Clean D seed
local notation "G" => Build D seed

-- Simulation involves a single replacement trace for all targets.
def Sim (S : Nat → Prop) (z : P n) (h l : List Act) :=
  ∀ i, present S h i → ¬ Row D (M i) z → V S l (M i)
local notation "R" => Sim D seed

theorem reflSim : R S z h h := fun i p _ => ⟨i,p,fun _ => rfl⟩

theorem extend (r : R S z h l) (s : List Act)
    (f : ¬ Row D (O q) z → V S (l ++ s) (O q)) :
    R S z (h ++ [q]) (l ++ s) := by
  intro i v d
  cases i with
  | start j => exact retain D seed (r (.start j) v d) s
  | made u v' =>
    rcases List.mem_append.mp (show (u,v') ∈ h ++ [q] from v) with e|e
    · exact retain D seed (r (.made u v') e d) s
    · have k := List.mem_singleton.mp e
      subst q
      exact f d

theorem transportBuild {d k : Nat} (r : G S z h x d) (e : Row D x y) (m : d ≤ k) :
    G S z h y k := by
  obtain ⟨t,p,g,f⟩ := r
  exact ⟨t,p,Nat.le_trans g m,changeRow D seed f e⟩

include sym diag
theorem step (g : B a b = true) (sum : Row D (a +ₒ b) z)
    (va : V S l a) (vb : V S l b) (r : R S z h l) (ok : ready S pos h q) :
    ∃ s, C S z l s ∧ s.length ≤ 2 ∧ R S z (h ++ [q]) (l ++ s) := by
  by_cases d : Row D (O q) z
  · exact ⟨[],trivial,by decide,extend D seed r [] (fun no => (no d).elim)⟩
  have hit : B (M q.1) (M q.2) = true := ok.2.2
  have eq : O q = M q.1 +ₒ M q.2 := by
    change F (M q.1) (M q.2) = _
    rw [produceProfile,ite_eq_left hit]
  have f : G S z l (O q) 2 := by
    rw [eq] at d ⊢
    by_cases i : Row D (M q.1) z
    · have e := (side D sym i (M q.2)).symm.trans hit
      have j := apart D sym diag ((pairD_symm D sym (M q.2) z).trans e)
      have m := bypass D sym diag seed g sum va vb (r q.2 ok.2.1 j) e
      exact transportBuild D seed m (sumRow D (fun w => (i w).symm) (fun _ => rfl)) (by decide)
    by_cases j : Row D (M q.2) z
    · have e := (side D sym j (M q.1)).symm.trans ((pairD_symm D sym _ _).trans hit)
      have m := bypass D sym diag seed g sum va vb (r q.1 ok.1 i) e
      rw [Activity.comm (M q.1)]
      exact transportBuild D seed m (sumRow D (fun w => (j w).symm) (fun _ => rfl)) (by decide)
    obtain ⟨s,c,n,v⟩ := make D sym seed (r q.1 ok.1 i) (r q.2 ok.2.1 j) hit i j d
    exact ⟨s,c,by omega,v⟩
  obtain ⟨s,c,n,v⟩ := f
  exact ⟨s,c,n,extend D seed r s (fun _ => v)⟩

theorem simulate (g : B a b = true) (sum : Row D (a +ₒ b) z)
    (va : V S l a) (vb : V S l b) (r : R S z h l) (ok : Runs S pos h t) :
    ∃ s, C S z l s ∧ s.length ≤ 2 * t.length ∧ R S z (h ++ t) (l ++ s) := by
  induction t generalizing h l with
  | nil => exact ⟨[],trivial,by simp,by simpa using r⟩
  | cons q t ih =>
    obtain ⟨first,rest⟩ := (runs_cons _ _ _).mp ok
    obtain ⟨s,c,n,e⟩ := step D sym diag seed g sum va vb r first
    obtain ⟨w,f,m,u⟩ := ih (retain D seed va s) (retain D seed vb s) e rest
    exact ⟨s ++ w,combine D seed c f,by rw [List.length_append,List.length_cons];omega,
      by simpa using u⟩

-- l can be the history just after the birth, or the history before it.
theorem eliminate (birth : ready S pos h q) (suffix : Runs S pos (h ++ [q]) t)
    (initial : R S (O q) h l) (a : present S l q.1) (b : present S l q.2) :
    ∃ s, Runs S pos l s ∧ C S (O q) l s ∧ s.length ≤ 2 * t.length ∧
      R S (O q) (h ++ [q] ++ t) (l ++ s) := by
  have hit : B (M q.1) (M q.2) = true := birth.2.2
  have f : Row D (M q.1 +ₒ M q.2) (O q) := by
    change Row D _ (F (M q.1) (M q.2))
    rw [produceProfile,ite_eq_left hit];intro;rfl
  have r : R S (O q) (h ++ [q]) l := by
    have e := extend D seed initial [] (q:=q) (fun no => (no (fun _ => rfl)).elim)
    simpa using e
  obtain ⟨s,c,n,v⟩ := simulate D sym diag seed hit f ⟨q.1,a,fun _ => rfl⟩
    ⟨q.2,b,fun _ => rfl⟩ r suffix
  exact ⟨s,legal D seed c,c,n,v⟩

theorem afterBirth (birth : ready S pos h q) (suffix : Runs S pos (h ++ [q]) t) :
    ∃ s, C S (O q) (h ++ [q]) s ∧ s.length ≤ 2 * t.length ∧
      R S (O q) (h ++ [q] ++ t) (h ++ [q] ++ s) := by
  have old : ∀ x ∈ h, x ∈ h ++ [q] := fun _ m => List.mem_append.mpr (.inl m)
  obtain ⟨s,_,c,n,v⟩ := eliminate D sym diag seed birth suffix
    (fun i e _ => ⟨i,present_mono old _ e,fun _ => rfl⟩)
    (present_mono old _ birth.1) (present_mono old _ birth.2.1)
  exact ⟨s,c,n,v⟩

theorem beforeBirth (birth : ready S pos h q) (suffix : Runs S pos (h ++ [q]) t) :
    ∃ s, C S (O q) h s ∧ s.length ≤ 2 * t.length ∧
      R S (O q) (h ++ [q] ++ t) (h ++ s) := by
  obtain ⟨s,_,c,n,v⟩ := eliminate D sym diag seed birth suffix (reflSim D seed) birth.1 birth.2.1
  exact ⟨s,c,n,v⟩

end Participation
#print axioms Participation.reflSim
#print axioms Participation.extend
#print axioms Participation.transportBuild
#print axioms Participation.step
#print axioms Participation.simulate
#print axioms Participation.eliminate
#print axioms Participation.afterBirth
#print axioms Participation.beforeBirth
