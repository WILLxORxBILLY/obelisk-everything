import PathRead
import TwoDerivations
import Chain
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Five Activity
namespace LinkFive
section
open Cert_TwoDerivations
local notation "c" => (atomProfile (n:=6) 2)
local notation "d" => (atomProfile (n:=6) 3)
local notation "f" => (atomProfile (n:=6) 5)
local notation "B" => pairD modelD
local notation "p" => alg_p

theorem different :
    B (atomProfile 0) (atomProfile 1) = true ∧
    Positive modelD p [c,d] ∧ Positive modelD p [d,c] ∧
    read_firstD = [0,1] ∧ read_middleE = [0,1] ∧ read_flipped = [1,1] ∧
    ¬ Row modelD alg_pc alg_pd ∧ alg_u = alg_v := by
  refine ⟨by decide,⟨by decide,by decide,trivial⟩,⟨by decide,by decide,trivial⟩,
    by decide,by decide,by decide,?_,?_⟩
  · exact fun e => (show B f alg_pc ≠ B f alg_pd by decide) (e f)
  · funext j; revert j; decide

theorem actor_needed :
    ∀ w, Uses (fun i => i = c ∨ i = d) w → Flip modelD p f w →
      ∃ a ∈ hits modelD p w, a = d := by
  apply (cut modelD (fun i => i = d)).mpr
  intro w use route
  have h (v : List (P 6)) (z : P 6) (m : Uses (fun i => i = c ∨ i = d) v)
      (q : Through modelD z f v) (k : B f z = false) : ∃ a ∈ v, a = d := by
    induction v generalizing z with
    | nil => rw [Through,k] at q; contradiction
    | cons b v ih =>
      rw [Through] at q
      rcases m b List.mem_cons_self with rfl|rfl
      · obtain ⟨i,l,e⟩ := ih c (fun i r => m i (List.mem_cons_of_mem _ r)) q.2 (by decide)
        exact ⟨i,List.mem_cons_of_mem _ l,e⟩
      · exact ⟨d,List.mem_cons_self,rfl⟩
  exact h w p use route.2 (by decide)
end
section
open Cert_Chain
local notation "c" => (atomProfile (n:=8) 2)
local notation "d" => (atomProfile (n:=8) 3)
local notation "g" => (atomProfile (n:=8) 4)
local notation "r" => (atomProfile (n:=8) 5)
local notation "t" => (atomProfile (n:=8) 6)
local notation "p" => alg_p
local notation "B" => pairD modelD
def actors (i : P 8) := i = c ∨ i = d ∨ i = g ∨ i = t

theorem fullchain : Unique modelD p [c,d,g] := by
  have n : [c,d,g].Nodup := by
    have h : c ≠ d := fun e => (show c 2 ≠ d 2 by decide) (congrFun e 2)
    have j : c ≠ g := fun e => (show c 2 ≠ g 2 by decide) (congrFun e 2)
    have k : d ≠ g := fun e => (show d 3 ≠ g 3 by decide) (congrFun e 3)
    simp [h,j,k]
  apply (exact_order modelD modelD_valid.1 n).mpr
  simp only [PathGraph,OnlyHead,List.forall_mem_cons,List.not_mem_nil,
    false_implies,implies_true,and_true]
  decide

theorem two_starts :
    Positive modelD p [c,d,g] ∧ Positive modelD p [t,c,d,g] ∧
    Flip modelD p r [c,d,g] ∧ Flip modelD p r [t,c,d,g] ∧
    read_goal = [1,0,0,0,0,0] ∧ read_side = [0,1] ∧ read_result = [1,1] := by
  refine ⟨fullchain.1,?_,?_,?_,by decide,by decide,by decide⟩
  · exact ⟨by decide,by decide,by decide,by decide,trivial⟩
  · unfold Flip; decide
  · unfold Flip; decide

-- The comparison graph alone certifies these ordered occurrences.
theorem all_routes (w : List (P 8)) (u : Uses actors w) :
    (Through modelD p r w → [c,d,g].Sublist w) ∧
    (Through modelD c r w → [d,g].Sublist w) ∧
    (Through modelD d r w → [g].Sublist w) ∧
    (Through modelD t r w → False) := by
  induction w with
  | nil =>
    simp only [Through]
    exact ⟨fun h => ((show B r p ≠ true by decide) h).elim,
      fun h => ((show B r c ≠ true by decide) h).elim,
      fun h => ((show B r d ≠ true by decide) h).elim,fun h => (show B r t ≠ true by decide) h⟩
  | cons b w ih =>
    obtain ⟨_,cc,dd,tt⟩ := ih (fun i m => u i (List.mem_cons_of_mem _ m))
    simp only [Through]
    rcases u b List.mem_cons_self with rfl|rfl|rfl|rfl
    · exact ⟨fun h => .cons_cons _ (cc h.2),
        fun h => ((show B c c ≠ true by decide) h.1).elim,
        fun h => .cons _ ((List.Sublist.cons d (List.Sublist.refl [g])).trans (cc h.2)),
        fun h => (show B c t ≠ true by decide) h.1⟩
    · exact ⟨fun h => ((show B d p ≠ true by decide) h.1).elim,
        fun h => .cons_cons _ (dd h.2),fun h => ((show B d d ≠ true by decide) h.1).elim,
        fun h => (show B d t ≠ true by decide) h.1⟩
    · exact ⟨fun h => ((show B g p ≠ true by decide) h.1).elim,
        fun h => ((show B g c ≠ true by decide) h.1).elim,
        fun _ => .cons_cons _ (List.nil_sublist _),fun h => (show B g t ≠ true by decide) h.1⟩
    · exact ⟨fun h => (tt h.2).elim,fun h => (tt h.2).elim,fun h => (tt h.2).elim,fun h => tt h.2⟩

theorem forced_subsequence :
    ∀ w, Uses actors w → Flip modelD p r w → [c,d,g].Sublist (hits modelD p w) :=
  (ordered modelD [c,d,g]).mpr (fun w m h => (all_routes w m).1 h.2)
end

end LinkFive
#print axioms LinkFive.different
#print axioms LinkFive.actor_needed
#print axioms LinkFive.fullchain
#print axioms LinkFive.two_starts
#print axioms LinkFive.all_routes
#print axioms LinkFive.forced_subsequence
