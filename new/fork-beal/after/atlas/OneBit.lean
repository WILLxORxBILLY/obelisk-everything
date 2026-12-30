import Switch
namespace Passage.Promise.Switch
open Wrap Cap
set_option autoImplicit false
variable {m w : Nat} {A : Family} {D : (Fin m → Bit) → Word w}

/-- No optimality or local support hypothesis. A single missed cube
    forces an order matrix in a fixed output coordinate of D. -/
theorem one_bit (amb : CubeAt A 0) (ok : Sections A D)
    (miss : ¬Full D (fun x i => Y (x i) 0)) :
    ∃ (a : Fin m) (p : Fin w) (x x' : Nat → Bit) (z : Nat → Fin m → Bit),
      (∀ i, Y (x i) 0 ≠ Y (x' i) 0) ∧
      ∀ i j, D (patch a (x i) (z j)) p ≠ D (patch a (x' i) (z j)) p ↔ i ≤ j := by
  classical
  obtain ⟨X,label,quiet⟩ := stages amb ok
  let color := fun (t : Fin m → Nat) (v : Word m) => D (fun j => X (t j) (v j))
  obtain ⟨s,f,inc,stable⟩ := TupleRamsey.homogeneous color
  have non : ¬∀ u v, f u = f v := by
    intro const
    apply miss
    refine ⟨f (fun _ => false),fun y => ⟨fun i => X (s i.val) (y i),?_,?_⟩⟩
    · exact (congrFun (stable Fin.val (fun _ _ h => h)) y).trans (const ..)
    · exact funext fun i => label ..
  obtain ⟨a,u,v,agree,diff⟩ := edge non
  have flip : u a ≠ v a := by
    intro eq
    exact diff (congrArg f (funext fun i => by
      by_cases h : i = a
      · exact h.symm ▸ eq
      · exact agree i h))
  obtain ⟨p,hd⟩ := Function.ne_iff.mp diff
  let x := fun i b => X (s (start m i)) b
  let z := fun j (k : Fin m) => X (s (pos a j j k)) (u k)
  refine ⟨a,p,fun i => x i (u a),fun i => x i (v a),z,?_,?_⟩
  · intro i
    simp only [x,label]
    exact flip
  intro i j
  by_cases h : i ≤ j
  · have fixed (y : Word m) (same : ∀ k, k ≠ a → u k = y k) :
        D (patch a (x i (y a)) (z j)) = f y := by
      refine Eq.trans ?_ (congrFun (stable (pos a i j) (rising a h)) y)
      apply congrArg D
      funext k
      by_cases eq : k = a
      · subst k
        simp [patch,pos,x]
      · simp only [patch,eq,ite_false,z,Function.comp_apply,pos,same k eq]
    rw [fixed u (fun _ _ => rfl),fixed v agree]
    exact iff_of_true hd h
  · have e := quiet (s (start m i)) a (u a) (v a) (s ∘ pos a j j) u
      (fun k => inc (old a (Nat.lt_of_not_ge h) k))
    exact iff_of_false (not_not.mpr (congrFun e p)) h

#print axioms one_bit
end Passage.Promise.Switch
