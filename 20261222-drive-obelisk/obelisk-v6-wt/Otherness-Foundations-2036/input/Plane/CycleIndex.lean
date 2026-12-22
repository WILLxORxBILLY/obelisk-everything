import OrbitBound

/-! Choose one start in each nonzero orbit by an arbitrary indexing
of the finite space. No preferred order enters the resulting count. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter
variable {V : Type} [AddCommGroup V] [Module F V] {J : V →ₗ[F] V}

theorem distinct (cycle : Cycles J) {x : V} (hx : x ≠ 0) :
    x ≠ J x ∧ x ≠ J (J x) ∧ J x ≠ J (J x) := by
  have off : J x ≠ 0 := by
    intro h
    have e := cycle x
    rw [h,map_zero,add_zero] at e
    exact hx e.symm
  have third : J x ≠ J (J x) := by
    rw [cycle x]
    exact fun e => hx (add_eq_right.mp e.symm)
  refine ⟨fun e => third (congrArg J e),?_,third⟩
  rw [cycle x]
  exact fun e => off (add_eq_left.mp e.symm)

theorem cycle_index [Fintype V] (cycle : Cycles J) :
    ∃ (I : Type) (_ : Fintype I) (p : I → V), Function.Injective (enumerate J p) ∧
      (∀ x, x ≠ 0 → ∃ r, enumerate J p r = x) ∧ (∀ i, p i ≠ 0) := by
  classical
  let n (x : V) := (Fintype.equivFin V x).val
  have inj : Function.Injective n := fun _ _ e => (Fintype.equivFin V).injective (Fin.ext e)
  let I := {x : V // n x < n (J x) ∧ n x < n (J (J x))}
  let p (r : I) := r.val
  have off (r : I) : p r ≠ 0 := by
    intro h
    have e : n (p r) < n (J (p r)) := r.property.1
    rw [h,map_zero] at e
    exact lt_irrefl _ e
  refine ⟨I,inferInstance,p,?_,?_,off⟩
  · have separates (i j : I) (e : p i = J (p j)) : False := by
      have h : n (p i) < n (J (J (p i))) := i.property.2
      have k : n (p j) < n (J (p j)) := j.property.1
      rw [e,third_power cycle] at h
      exact (lt_asymm h k)
    have separates' (i j : I) (e : p i = J (J (p j))) : False := by
      have eq := congrArg J e
      rw [third_power cycle] at eq
      exact separates j i eq.symm
    have ji : Function.Injective J := by
      intro x y h
      have e := congrArg (fun z => J (J z)) h
      simpa only [third_power cycle] using e
    have three : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide +kernel
    rintro ⟨i,u⟩ ⟨j,v⟩ h
    rcases three u with rfl|rfl|rfl <;> rcases three v with rfl|rfl|rfl
    · exact Prod.ext (Subtype.ext h) rfl
    · exact (separates i j h).elim
    · exact (separates' i j h).elim
    · exact (separates j i h.symm).elim
    · exact Prod.ext (Subtype.ext (ji h)) rfl
    · exact (separates i j (ji h)).elim
    · exact (separates' j i h.symm).elim
    · exact (separates j i (ji h.symm)).elim
    · exact Prod.ext (Subtype.ext (ji (ji h))) rfl
  · intro x hx
    obtain ⟨u,v,w⟩ := distinct cycle hx
    have e₁ := inj.ne u
    have e₂ := inj.ne v
    have e₃ := inj.ne w
    by_cases first : n x < n (J x) ∧ n x < n (J (J x))
    · exact ⟨(⟨x,first⟩,0),rfl⟩
    by_cases second : n (J x) < n (J (J x))
    · have fit : n (J x) < n (J (J x)) ∧ n (J x) < n (J (J (J x))) := by
        rw [third_power cycle]; omega
      exact ⟨(⟨J x,fit⟩,2),third_power cycle x⟩
    · have fit : n (J (J x)) < n (J (J (J x))) ∧ n (J (J x)) < n (J (J (J (J x)))) := by
        simp only [third_power cycle]; omega
      exact ⟨(⟨J (J x),fit⟩,1),third_power cycle x⟩

end Otherness.Return.Quarter
#print axioms Otherness.Return.Quarter.cycle_index
