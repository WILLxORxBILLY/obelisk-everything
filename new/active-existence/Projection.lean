import Bridge
open ObeliskDictionary Preservation WhatIsCounted Bridge

-- Change only what identifies an offered pair. Define the observed domain by
-- projecting already allowed words. No extra transition is introduced.
namespace Projection
variable {n : Nat} (D : Fin n → Fin n → Bool) (seed : Nat → P n) (S : Nat → Prop)
local notation "M" => meaning D seed
local notation "ok" => positive D seed
def label (p : Act) := (M p.1,M p.2)
def holds (h : List Act) (v : P n) := ∃ i, present S h i ∧ M i = v
def domain (h : List Act) (w : List (P n × P n)) :=
  ∃ t, Runs S ok h t ∧ t.map (label D seed) = w

theorem added (h : List Act) (p : Act) (v : P n) :
    holds D seed S (h ++ [p]) v ↔ holds D seed S h v ∨
      produceProfile D (label D seed p).1 (label D seed p).2 = v := by
  constructor
  · rintro ⟨i,e,rfl⟩
    cases i with
    | start i => exact Or.inl ⟨.start i,e,rfl⟩
    | made a b =>
      rcases List.mem_append.mp (show (a,b) ∈ h ++ [p] from e) with f|f
      · exact Or.inl ⟨.made a b,f,rfl⟩
      · obtain rfl := List.mem_singleton.mp f
        exact Or.inr rfl
  · rintro (⟨i,e,f⟩|g)
    · exact ⟨i,present_mono (fun _ m => List.mem_append.mpr (.inl m)) i e,f⟩
    · exact ⟨.made p.1 p.2,by simp [present],g⟩

theorem simulate {h k} (same : holds D seed S h = holds D seed S k)
    (t : List Act) (l : Runs S ok h t) :
    ∃ s, Runs S ok k s ∧ s.map (label D seed) = t.map (label D seed) ∧
      holds D seed S (h ++ t) = holds D seed S (k ++ s) := by
  induction t generalizing h k with
  | nil => exact ⟨[],Past.nilRuns _,rfl,by simpa using same⟩
  | cons p t ih =>
    obtain ⟨r,e⟩ := (runs_cons _ _ _).mp l
    have first : holds D seed S k (M p.1) := same ▸ (show holds D seed S h (M p.1) from ⟨p.1,r.1,rfl⟩)
    have second : holds D seed S k (M p.2) := same ▸ (show holds D seed S h (M p.2) from ⟨p.2,r.2.1,rfl⟩)
    obtain ⟨i,u,a⟩ := first
    obtain ⟨j,v,b⟩ := second
    have eq : label D seed (i,j) = label D seed p := Prod.ext a b
    have ready' : ready S ok k (i,j) :=
      ⟨u,v,show pairD D (M i) (M j) = true from by rw [a,b]; exact r.2.2⟩
    have next : holds D seed S (h ++ [p]) = holds D seed S (k ++ [(i,j)]) := by
      funext x; apply propext; rw [added,added,same,eq]
    obtain ⟨s,l',es,endEq⟩ := ih next e
    exact ⟨(i,j)::s,(runs_cons _ _ _).mpr ⟨ready',l'⟩,
      by simp only [List.map_cons,eq,es],by simpa using endEq⟩

theorem all_words {h k} (same : holds D seed S h = holds D seed S k) :
    domain D seed S h = domain D seed S k := by
  funext w; apply propext
  constructor <;> rintro ⟨t,l,rfl⟩
  · obtain ⟨s,a,b,_⟩ := simulate D seed S same t l
    exact ⟨s,a,b⟩
  · obtain ⟨s,a,b,_⟩ := simulate D seed S same.symm t l
    exact ⟨s,a,b⟩

open Exhibits Cert_Retained
theorem collision :
    holds modelD anchor start h = holds modelD anchor start k ∧
    domain modelD anchor start h = domain modelD anchor start k ∧
    ¬ Past.SameFuture start act h k := by
  have same : holds modelD anchor start h = holds modelD anchor start k := by
    change holds modelD anchor start h = holds modelD anchor start (h ++ [(p,b)])
    funext x; apply propext
    rw [added]
    refine ⟨Or.inl,?_⟩
    rintro (e|e)
    · exact e
    · exact ⟨a,actual.2.2.1,agrees.2.2.1.symm.trans e⟩
  exact ⟨same,all_words _ _ _ same,different⟩
end Projection
#print axioms Projection.added
#print axioms Projection.simulate
#print axioms Projection.all_words
#print axioms Projection.collision
