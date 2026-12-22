import Origin

/-! An intrinsic partial order on reversible comparison symmetries.
We ask which profiles they move. No coordinates, weights, dimension, elapsed
time, gate set or notion of autonomous evolution occur in the classification. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

/-- Every point fixed by the second transformation is fixed by the first. -/
def Within (g f : W → W) : Prop := ∀ x, f x = x → g x = x

/-- Nonidentity with no different nonidentity symmetry supported inside it. -/
def Atom (f : W → W) : Prop :=
  B.IsAuto f ∧ f ≠ id ∧
    ∀ g, B.IsAuto g → g ≠ id → Within g f → g = f

theorem flip_fixed (v x : W) : B.flipAt v x = x ↔ B.test x v = false := by
  cases e : B.test x v with
  | false => simp [flipAt,e]
  | true =>
    have n : B.join x v ≠ x := by
      intro eq
      have r := B.law x v x
      rw [eq,B.diag,B.sym v x,e] at r
      contradiction
    simp [flipAt,e,n]

theorem flip_nontrivial {v : W} (h : B.Active v) : B.flipAt v ≠ id := by
  obtain ⟨x,hx⟩ := h
  intro he
  have u := (B.flip_fixed v x).mp (congrFun he x)
  rw [B.sym,hx] at u
  contradiction

/-- Any moved input supplies a smaller or equal change, with center x + f x. -/
theorem smaller {f : W → W} (hf : B.IsAuto f) (hn : f ≠ id) :
    ∃ v, B.Active v ∧ Within (B.flipAt v) f := by
  have h : ∃ x, f x ≠ x := by
    apply Classical.byContradiction
    intro he
    exact hn (funext fun t => Classical.byContradiction fun ne => he ⟨t,ne⟩)
  obtain ⟨x,hx⟩ := h
  refine ⟨B.join x (f x),?_,?_⟩
  · apply Classical.byContradiction
    intro ha
    apply hx
    apply B.sep
    intro t
    have eq : B.test (B.join x (f x)) t = false :=
      Bool.eq_false_iff.mpr (fun e => ha ⟨t,e⟩)
    rw [B.law] at eq
    cases e : B.test x t <;> cases d : B.test (f x) t <;> simp [e,d] at eq ⊢
  · intro t ht
    apply (B.flip_fixed _ _).mpr
    have r := hf.2 t x
    rw [ht] at r
    rw [B.second,r]
    cases B.test t x <;> rfl

/-- A reversible symmetry fixing v-perpendicular pointwise either fixes
everything or adds v exactly to the profiles detecting v. -/
theorem rigidity {v : W} {f : W → W} (hf : B.IsAuto f)
    (hn : f ≠ id) (sub : Within f (B.flipAt v)) : f = B.flipAt v := by
  have fix : ∀ t, B.test t v = false → f t = t :=
    fun t e => sub t ((B.flip_fixed v t).mpr e)
  funext x
  cases xv : B.test x v with
  | false => exact (fix x xv).trans ((B.flip_fixed v x).mpr xv).symm
  | true =>
    have on : ∀ t, B.test (f x) t =
        xor (B.test x t) (B.test (f x) x && B.test t v) := by
      intro t
      cases tv : B.test t v with
      | false =>
        have r := hf.2 x t
        rw [fix t tv] at r
        simpa using r
      | true =>
        have ht : B.test (B.join x t) v = false := by rw [B.law,xv,tv]; rfl
        have r := hf.2 x (B.join x t)
        rw [fix _ ht,B.second,B.second,B.diag] at r
        cases a : B.test (f x) x <;> cases b : B.test (f x) t <;>
          cases c : B.test x t <;> simp [a,b,c] at r ⊢
    have move : f x ≠ x := by
      intro hx
      apply hn
      funext t
      change f t = t
      cases tv : B.test t v with
      | false => exact fix t tv
      | true =>
        have h := fix (B.join t x) (by rw [B.law,tv,xv]; rfl)
        rw [B.respects hf,hx] at h
        exact (B.cancel (f t) x).symm.trans
          ((congrArg (fun y => B.join y x) h).trans (B.cancel t x))
    have hits : B.test (f x) x = true := by
      cases h : B.test (f x) x with
      | true => rfl
      | false =>
        apply False.elim
        apply move
        apply B.sep
        intro t
        simpa [h] using on t
    apply B.sep
    intro t
    rw [on,hits,flipAt,ite_eq_left xv,B.law,B.sym t v]
    simp

theorem atom_iff (f : W → W) :
    B.Atom f ↔ ∃ v, B.Active v ∧ f = B.flipAt v := by
  constructor
  · rintro ⟨hf,hn,mins⟩
    obtain ⟨v,h,s⟩ := B.smaller hf hn
    exact ⟨v,h,(mins _ (B.flip_auto v) (B.flip_nontrivial h) s).symm⟩
  · rintro ⟨v,h,rfl⟩
    exact ⟨B.flip_auto v,B.flip_nontrivial h,fun _ hf hn sub => B.rigidity hf hn sub⟩

/-- A single comparison symmetry invariant under all relabelings must be identity. -/
theorem no_preferred {f : W → W} (hf : B.IsAuto f)
    (natural : ∀ g, B.IsAuto g → ∀ x, f (g x) = g (f x)) : f = id := by
  funext x
  apply B.sep
  intro v
  have test : B.test (f x) v = false ↔ B.test x v = false := by
    rw [← B.flip_fixed, ← B.flip_fixed, ← natural _ (B.flip_auto v)]
    exact ⟨B.faithful hf,congrArg f⟩
  change B.test (f x) v = B.test x v
  cases a : B.test (f x) v <;> cases b : B.test x v <;> simp [a,b] at test ⊢

/-- Every elementary center has the same status under unrestricted relabeling. -/
theorem conjugate {u v : W} (hu : B.Active u) (hv : B.Active v) :
    ∃ g, B.IsAuto g ∧ ∀ x, g (B.flipAt u x) = B.flipAt v (g x) := by
  obtain ⟨g,h,rfl⟩ := B.move hu hv
  refine ⟨g,h,fun x => ?_⟩
  cases e : B.test x u <;> simp [flipAt,h.2,e,B.respects h]

#print axioms flip_fixed
#print axioms smaller
#print axioms rigidity
#print axioms atom_iff
#print axioms no_preferred
#print axioms conjugate
end Response.Algebra

namespace Response.Algebra
variable {W : Type} (B : Algebra W)

/-- The nonzero center of a transvection is read from its fixed profiles. -/
theorem center_unique {u v : W} (eq : ∀ z, B.flipAt u z = B.flipAt v z) : u = v := by
  apply B.sep
  intro z
  have test : B.test z u = false ↔ B.test z v = false := by
    rw [← B.flip_fixed,← B.flip_fixed,eq z]
  rw [B.sym u z,B.sym v z]
  cases a : B.test z u <;> cases b : B.test z v <;> simp [a,b] at test ⊢

theorem push {f : W → W} (hf : B.IsAuto f) (u x : W) :
    f (B.flipAt u x) = B.flipAt (f u) (f x) := by
  cases e : B.test x u <;> simp [flipAt,hf.2,e,B.respects hf]

/-- With just one named profile, the symmetry group fixing it permits
one and only one nonidentity reversible response for an active profile. -/
theorem one_mark (v : W) {f : W → W} (hf : B.IsAuto f) :
    (∀ g, B.IsAuto g → g v = v → ∀ x, f (g x) = g (f x)) ↔
      f = id ∨ f = B.flipAt v := by
  constructor
  · intro natural
    by_cases hn : f = id
    · exact Or.inl hn
    apply Or.inr
    apply B.rigidity hf hn
    intro z hz
    have vv : B.flipAt z v = v := by
      apply (B.flip_fixed z v).mpr
      rw [B.sym]
      exact (B.flip_fixed v z).mp hz
    apply B.center_unique
    intro t
    obtain ⟨x,rfl⟩ := hf.1 t
    rw [← B.push hf z x,natural _ (B.flip_auto z) vv]
  · rintro (rfl | rfl) g hg gv x
    · rfl
    · exact (by rw [B.push hg v x,gv])

/-- One unmarked rule for responses to a profile. A single nonidentity
example forces the formula everywhere by relabeling. -/
theorem unique_response (F : W → W → W)
    (reversible : ∀ v, B.IsAuto (F v))
    (uniform : ∀ g, B.IsAuto g → ∀ v x, g (F v x) = F (g v) (g x))
    (active : ∃ v, F v ≠ id) : F = B.flipAt := by
  have either (v : W) : F v = id ∨ F v = B.flipAt v := by
    apply (B.one_mark v (reversible v)).mp
    intro g hg gv x
    rw [uniform g hg,gv]
  have live (v : W) (n : F v ≠ id) : B.Active v := by
    apply Classical.byContradiction
    intro silent
    apply n
    rw [(either v).resolve_left n]
    funext x
    apply (B.flip_fixed v x).mpr
    rw [B.sym]
    exact Bool.eq_false_iff.mpr (fun h => silent ⟨x,h⟩)
  obtain ⟨u,nu⟩ := active
  have first := (either u).resolve_left nu
  funext v x
  by_cases h : B.Active v
  · obtain ⟨g,hg,rfl⟩ := B.move (live u nu) h
    obtain ⟨y,rfl⟩ := hg.1 x
    rw [← uniform g hg,first,B.push hg]
  · have e : F v = id := Classical.byContradiction fun n => h (live v n)
    rw [e]
    symm
    apply (B.flip_fixed v x).mpr
    rw [B.sym]
    exact Bool.eq_false_iff.mpr (fun t => h ⟨x,t⟩)

#print axioms center_unique
#print axioms push
#print axioms one_mark
#print axioms unique_response
end Response.Algebra
