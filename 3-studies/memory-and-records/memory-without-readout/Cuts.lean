import Std

universe u
variable {X : Type u}

-- C may be any library of common contexts, including a bounded one.
inductive Path (C : (X → X) → Prop) (x y : X) : X → X → Prop
  | refl (a) : Path C x y a a
  | edge (f) (hf : C f) : Path C x y (f x) (f y)
  | symm {a b} : Path C x y a b → Path C x y b a
  | trans {a b c} : Path C x y a b → Path C x y b c → Path C x y a c

theorem cut_criterion (C : (X → X) → Prop) (x y : X) :
    (∀ a b, Path C x y a b) ↔
    ∀ o : X → Bool, (∃ a b, o a ≠ o b) → ∃ f, C f ∧ o (f x) ≠ o (f y) := by
  classical
  constructor
  · intro h o ho
    obtain ⟨a,b,ne⟩ := ho
    apply Classical.byContradiction
    intro fail
    apply ne
    have path := h a b
    clear ne
    induction path with
    | refl => rfl
    | edge f hf =>
      apply Classical.byContradiction
      intro diff
      exact fail ⟨f,hf,diff⟩
    | symm _ ih => exact ih.symm
    | trans _ _ ih ij => exact ih.trans ij
  · intro h a b
    apply Classical.byContradiction
    intro miss
    let o := fun z => decide (Path C x y a z)
    have diff : o a ≠ o b := by simp [o, Path.refl, miss]
    obtain ⟨f,hf,ne⟩ := h o ⟨a,b,diff⟩
    have e := Path.edge (x:=x) (y:=y) f hf
    have iffPath : Path C x y a (f x) ↔ Path C x y a (f y) :=
      ⟨fun p => p.trans e, fun p => p.trans e.symm⟩
    exact ne (by simp [o, iffPath])

