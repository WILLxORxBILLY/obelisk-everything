import Std

/-! Compare two rows of the same table. This gives a new relation whose
fixed points are exactly the inequalities between classes of a partition.
Allowing only external probes places a further restriction on the partition.
No finiteness, initial symmetry or initial zero diagonal is required. -/
set_option autoImplicit false
namespace Fixed
variable {A : Type} (D : A → A → Bool)

def Same (x y : A) := ∀ t, D x t = D y t
def Separated := ∀ x y, Same D x y → x = y

noncomputable def Phi (x y : A) : Bool := by
  classical
  exact decide (∃ t, D x t ≠ D y t)

def Between (E : A → A → Prop) := ∀ x y, D x y = true ↔ ¬ E x y

theorem phi_true (x y : A) : Phi D x y = true ↔ ∃ t, D x t ≠ D y t := by
  classical
  exact decide_eq_true_iff

theorem same_equiv : Equivalence (Same D) where
  refl _ _ := rfl
  symm h t := (h t).symm
  trans h k t := (h t).trans (k t)

theorem phi_between : Between (Phi D) (Same D) := by
  intro x y
  rw [phi_true]
  exact ⟨fun ⟨t,h⟩ e => h (e t),fun h => Classical.not_forall.mp h⟩

private theorem truth {b c : Bool} (e : b = true ↔ c = true) : b = c := by
  cases b <;> cases c <;> simp_all

theorem recover_classes {E : A → A → Prop} (eqv : Equivalence E) (p : Between D E)
    (x y : A) : Same D x y ↔ E x y := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have on := (p x y).mpr no
    rw [h y] at on
    exact (p y y).mp on (eqv.refl y)
  · intro e t
    apply truth
    rw [p,p]
    exact ⟨fun n h => n (eqv.trans e h),fun n h => n (eqv.trans (eqv.symm e) h)⟩

theorem fixed_iff : Phi D = D ↔ ∃ E, Equivalence E ∧ Between D E := by
  constructor
  · intro e
    exact ⟨Same D,same_equiv D,by simpa only [e] using phi_between D⟩
  · rintro ⟨E,eqv,p⟩
    funext x y
    apply truth
    rw [phi_between D, p, recover_classes D eqv p]

theorem idempotent : Phi (Phi D) = Phi D :=
  (fixed_iff _).mpr ⟨Same D,same_equiv D,phi_between D⟩

/-- On two possibilities even the all-zero comparison is a fixed point.
Only the other fixed point distinguishes them. -/
theorem two_fixed (d : Bool → Bool → Bool) :
    Phi d = d ↔ d = (fun _ _ => false) ∨ d = xor := by
  constructor
  · intro h
    have p := phi_between d
    rw [h] at p
    have diag (x : Bool) : d x x = false :=
      Bool.eq_false_iff.mpr fun e => (p x x).mp e ((same_equiv d).refl x)
    have flip : d true false = d false true := by
      apply truth
      rw [p, p]
      exact ⟨fun h k => h ((same_equiv d).symm k),fun h k => h ((same_equiv d).symm k)⟩
    cases e : d false true with
    | false =>
      left
      funext x y
      cases x <;> cases y <;> first | exact diag _ | exact e | exact flip.trans e
    | true =>
      right
      funext x y
      cases x <;> cases y <;> first | exact diag _ | exact e | exact flip.trans e
  · rintro (rfl|rfl)
    · exact (fixed_iff _).mpr ⟨fun _ _ => True, ⟨fun _ => trivial,
        fun _ => trivial, fun _ _ => trivial⟩, fun _ _ => by simp⟩
    · exact (fixed_iff _).mpr ⟨Eq,⟨fun _ => rfl,Eq.symm,Eq.trans⟩,
        fun x y => by cases x <;> cases y <;> decide⟩

theorem separated_fixed_iff (sep : Separated D) :
    Phi D = D ↔ ∀ x y, D x y = true ↔ x ≠ y := by
  constructor
  · intro e x y
    have k := phi_between D x y
    rw [e] at k
    exact k.trans ⟨fun n h => n (h ▸ (same_equiv D).refl x),fun n h => n (sep x y h)⟩
  · intro p
    exact (fixed_iff D).mpr ⟨Eq,⟨fun _ => rfl,Eq.symm,Eq.trans⟩,p⟩

def ExternalFixed := ∀ x y, D x y = true ↔
  ∃ t, t ≠ x ∧ t ≠ y ∧ D x t ≠ D y t
def Singleton (E : A → A → Prop) (x : A) := ∀ t, E x t → t = x
def AtMostOneSingleton (E : A → A → Prop) :=
  ∀ x y, Singleton E x → Singleton E y → x = y

/-- The external equation implies the usual one. Every negative entry
forces equal rows, including at the two endpoint columns. -/
theorem external_implies_fixed (ext : ExternalFixed D) : Phi D = D := by
  have diag (x : A) : D x x = false := by
    apply Bool.eq_false_iff.mpr
    intro h
    obtain ⟨t,_,_,ne⟩ := (ext x x).mp h
    exact ne rfl
  funext x y
  apply truth
  rw [phi_true]
  constructor
  · rintro ⟨t,ne⟩
    by_cases tx : t = x
    · subst t
      have hit : D y x = true := by
        cases h : D y x with
        | true => rfl
        | false => exact False.elim (ne ((diag x).trans h.symm))
      obtain ⟨w,wy,wx,diff⟩ := (ext y x).mp hit
      exact (ext x y).mpr ⟨w,wx,wy,Ne.symm diff⟩
    by_cases ty : t = y
    · subst t
      cases h : D x y with
      | true => rfl
      | false => exact False.elim (ne (h.trans (diag y).symm))
    exact (ext x y).mpr ⟨t,tx,ty,ne⟩
  · intro hit
    obtain ⟨w,_,_,ne⟩ := (ext x y).mp hit
    exact ⟨w,ne⟩

theorem external_fixed_iff :
    ExternalFixed D ↔ ∃ E, Equivalence E ∧ Between D E ∧ AtMostOneSingleton E := by
  constructor
  · intro ext
    obtain ⟨E,eqv,p⟩ := (fixed_iff D).mp (external_implies_fixed D ext)
    refine ⟨E,eqv,p,?_⟩
    intro x y sx sy
    apply Classical.byContradiction
    intro ne
    have hit := (p x y).mpr (fun h => ne (sx y h).symm)
    obtain ⟨t,tx,ty,diff⟩ := (ext x y).mp hit
    exact diff (((p x t).mpr (fun h => tx (sx t h))).trans
      ((p y t).mpr (fun h => ty (sy t h))).symm)
  · rintro ⟨E,eqv,p,single⟩ x y
    constructor
    · intro hit
      have n := (p x y).mp hit
      apply Classical.byContradiction
      intro none
      have sx : Singleton E x := by
        intro t xt
        apply Classical.byContradiction
        intro tx
        have yt : ¬ E y t := fun h => n (eqv.trans xt (eqv.symm h))
        have ty : t ≠ y := fun e => yt (e ▸ eqv.refl y)
        exact none ⟨t,tx,ty,fun e =>
          (p x t).mp (e.trans ((p y t).mpr yt)) xt⟩
      have sy : Singleton E y := by
        intro t yt
        apply Classical.byContradiction
        intro ty
        have xt : ¬ E x t := fun h => n (eqv.trans h (eqv.symm yt))
        have tx : t ≠ x := fun e => xt (e ▸ eqv.refl x)
        exact none ⟨t,tx,ty,fun e =>
          (p y t).mp (e.symm.trans ((p x t).mpr xt)) yt⟩
      exact n ((single x y sx sy) ▸ eqv.refl x)
    · rintro ⟨t,_,_,diff⟩
      exact (p x y).mpr (fun e => diff ((recover_classes D eqv p x y).mpr e t))

theorem external_separated_trivial (ext : ExternalFixed D) (sep : Separated D)
    (x y : A) : x = y := by
  obtain ⟨E,eqv,p,single⟩ := (external_fixed_iff D).mp ext
  have all (a : A) : Singleton E a :=
    fun t e => (sep a t ((recover_classes D eqv p a t).mpr e)).symm
  exact single x y (all x) (all y)

end Fixed
#print axioms Fixed.phi_between
#print axioms Fixed.fixed_iff
#print axioms Fixed.idempotent
#print axioms Fixed.two_fixed
#print axioms Fixed.separated_fixed_iff
#print axioms Fixed.external_implies_fixed
#print axioms Fixed.external_fixed_iff
#print axioms Fixed.external_separated_trivial
