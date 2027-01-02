import Std
namespace Physical
set_option autoImplicit false

variable {A B : Type}
theorem pool [DecidableEq A] (l : List A) (nd : l.Nodup) :
    ∃ xs : List (A → Bool), xs.Nodup ∧ xs.length = 2^l.length ∧
      ∀ f ∈ xs, ∀ a, a ∉ l → f a = false := by
  induction l with
  | nil => exact ⟨[fun _ => false],by simp,by simp,by simp⟩
  | cons a l ih =>
    obtain ⟨out,d⟩ := List.nodup_cons.mp nd
    obtain ⟨xs,h,len,z⟩ := ih d
    let flip := fun (f : A → Bool) (x : A) => if x = a then !(f a) else f x
    have inv (f : A → Bool) : flip (flip f) = f := by
      funext x; by_cases e : x = a <;> simp [flip,e]
    refine ⟨xs ++ xs.map flip, List.nodup_append.mpr ⟨h,?_,?_⟩,?_,?_⟩
    · apply List.pairwise_map.mpr
      apply List.Pairwise.imp _ h
      intro f g n e
      exact n ((inv f).symm.trans ((congrArg flip e).trans (inv g)))
    · intro f hf g hg
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hg
      intro e
      have v := congrFun e a
      simp [flip,z f hf a out,z k hk a out] at v
    · simp [len,Nat.pow_succ,Nat.mul_two]
    · intro f hf x hx
      simp at hx
      rcases List.mem_append.mp hf with e|e
      · exact z f e x hx.2
      obtain ⟨g,hg,rfl⟩ := List.mem_map.mp e
      simp [flip,hx.1,z g hg x hx.2]

theorem logs (l : List B) : ∃ xs : List (List Bool), xs.length = 2^l.length ∧
    ∀ f : B → Bool, l.map f ∈ xs := by
  induction l with
  | nil => exact ⟨[[]],rfl,by simp⟩
  | cons b l ih =>
    obtain ⟨xs,len,h⟩ := ih
    refine ⟨xs.map (false :: ·) ++ xs.map (true :: ·),?_,?_⟩
    · simp [len,Nat.pow_succ,Nat.mul_two]
    · intro f
      cases e : f b <;> simp [e,h f]

theorem two [DecidableEq A] (l : List A) (nd : l.Nodup)
    (ts : List B) (lt : ts.length < l.length) (read : (A → Bool) → B → Bool) :
    ∃ a b : A → Bool, a ≠ b ∧ ∀ t ∈ ts, read a t = read b t := by
  obtain ⟨xs,h,len,_⟩ := pool l nd
  obtain ⟨ys,sz,sub⟩ := logs ts
  apply Classical.byContradiction
  intro bad
  have d : (xs.map (fun f => ts.map (read f))).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ h
    intro a b ne eq
    exact bad ⟨a,b,ne,List.map_inj_left.mp eq⟩
  have le := d.length_le_of_subset (l₂ := ys) (by
    intro v hv
    obtain ⟨f,_,rfl⟩ := List.mem_map.mp hv
    exact sub _)
  rw [List.length_map,len,sz] at le
  exact Nat.not_le_of_lt (Nat.pow_lt_pow_right (by decide : 1 < 2) lt) le

end Physical
#print axioms Physical.pool
#print axioms Physical.logs
#print axioms Physical.two
