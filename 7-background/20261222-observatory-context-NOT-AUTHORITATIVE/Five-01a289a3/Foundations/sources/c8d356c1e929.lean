import EndTable

/-! Compulsory information for the specified observation. Only a common
composition operation and one closed answer are required of a summary.
Restricted menus and the unmarked sublanguage give controls. -/
namespace TwistStudy.Memory
open Bond Context
set_option maxHeartbeats 16000000

theorem compulsory {A : Type} (read : Word → A) (combine : A → A → A)
    (observe : A → Prop) (glue : ∀ x y, read (x++y) = combine (read x) (read y))
    (correct : ∀ w, Shut w ↔ observe (read w)) :
    ∃ embed : E → A, ∀ a b, embed a = embed b → a = b := by
  refine ⟨fun a => read (word a),eight read ?_⟩
  intro u v he l r
  simp only [correct,glue,he]

theorem bit_cost {n : Nat} (read : Word → Fin n) (h : Enough read) : 8 ≤ n := by
  let f := fun a => read (word a)
  have inj : ∀ a b, f a = f b → a = b := eight read h
  have nd : (all.map f).Nodup := by
    exact List.Pairwise.map (R := fun a b : E => a ≠ b) (S := fun a b : Fin n => a ≠ b) f (fun a b ne eq => ne (inj a b eq)) (by decide : all.Nodup)
  have sub : all.map f ⊆ List.finRange n := by intro a _; exact List.mem_finRange a
  have hle := nd.length_le_of_subset sub
  simpa only [List.length_map,List.length_finRange,show all.length = 8 by rfl] using hle

theorem exact_code : Enough code ∧ (∀ u v, code (u++v) = D (code u) (code v)) ∧
    (∀ w, Shut w ↔ yes (code w) = true) := ⟨attained,concat,closure⟩

-- A proper serially closed set of continuations always loses a distinction.
theorem closed_menu (cs : List E) (cl : ∀ a b, a ∈ cs → b ∈ cs → D a b ∈ cs) :
    Resolves cs ↔ ∀ a : E, a ∈ cs := by
  constructor
  · intro h
    have pick (b : Bool) : ∃ i : E, ∀ j, j ∉ cs → block j = b → j = i := by
      by_cases e : ∃ i, i ∉ cs ∧ block i = b
      · obtain ⟨i,p,q⟩ := e
        exact ⟨i,fun j hj r => (criterion cs).mp h j i hj p (r.trans q.symm)⟩
      · exact ⟨0,fun j hj r => False.elim (e ⟨j,hj,r⟩)⟩
    obtain ⟨i,hi⟩ := pick true
    obtain ⟨j,hj⟩ := pick false
    have mem (a : E) (p : a ≠ i) (q : a ≠ j) : a ∈ cs := by
      apply Classical.byContradiction; intro hn
      cases e : block a
      · exact q (hj a hn e)
      · exact p (hi a hn e)
    have cover : ∀ a i j : E, ∃ u v, u ≠ i ∧ u ≠ j ∧ v ≠ i ∧ v ≠ j ∧ D u v = a :=
      by decide +kernel
    intro a
    obtain ⟨u,v,pu,qu,pv,qv,rfl⟩ := cover a i j
    exact cl _ _ (mem _ pu qu) (mem _ pv qv)
  · intro h
    exact (criterion _).mpr (fun i _ e _ _ => False.elim (e (h i)))

-- With only homogeneous squares every loop accepts the blank assignment.
theorem no_marks (w : Word) (h : false ∉ w) : Shut w := by
  refine ⟨blank,?_⟩
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b
    · simp at h
    · exact ⟨blank,(square_law _ _ _).mpr rfl,ih (by simpa using h)⟩

-- C76 changes the square of an exchange. The sign has the same index
-- as MSMS in the untwisted observation algebra.
theorem square_test : ∀ t a, shift a = true →
    prod t a a = (if t then code [false,true,false,true] else 0) := by decide +kernel

#print axioms compulsory
#print axioms bit_cost
#print axioms exact_code
#print axioms closed_menu
#print axioms no_marks
#print axioms square_test
end TwistStudy.Memory
