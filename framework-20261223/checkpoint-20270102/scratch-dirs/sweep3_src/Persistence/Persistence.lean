import Cut

/-! Preservation need only be one-way. The triangle identity
prevents the appearance of any extra split under common continuation. -/
namespace ChangeQuestion.Persistence
open Return Triangle Factor Cut
set_option autoImplicit false
variable {Q S : Type} {M : Machine Q S} {s : S}

def Persists (D : Test Q) :=
   ∀ u v w, D u v = true → D (u ++ w) (v ++ w) = true

theorem rigid (D : Test Q) (binary : Binary D) :
    Persists D ↔ Preserved D := by
  refine ⟨?_,fun h u v w e => (h u v w).trans e⟩
  intro keep u v w
  cases a : D u v with
  | true => exact keep u v w a
  | false =>
    by_cases outside : ∃ t, D u t = true
    · obtain ⟨t,b⟩ := outside
      have c : D v t = true := by simpa [a,b] using binary u v t
      have d := binary (u ++ w) (v ++ w) (t ++ w)
      rw [keep u t w b,keep v t w c] at d
      revert d
      cases D (u ++ w) (v ++ w) <;> decide
    have none (x : List Q) : D u x = false := by
      cases e : D u x with
      | false => rfl
      | true => exact (outside ⟨x,e⟩).elim
    simpa [none] using binary u (u ++ w) (v ++ w)

theorem characterize (D : Test Q) :
    Binary D ∧ Persists D ∧ Observable M s D ↔
      ∃ f, readable M s f ∧ D = make f := by
  rw [← criterion]
  exact ⟨fun ⟨b,p,o⟩ => ⟨b,(rigid D b).mp p,o⟩,
    fun ⟨b,p,o⟩ => ⟨b,(rigid D b).mpr p,o⟩⟩

/-- If a distinction means that no common continuation can ever
merge the two observable futures, persistence is automatic. -/
noncomputable def apart (M : Machine Q S) (s : S) (u v : List Q) : Bool := by
  classical
  exact decide (∀ w, ¬ Record.Same M (go M s (u ++ w)) (go M s (v ++ w)))

theorem apart_iff (u v : List Q) :
    apart M s u v = true ↔ ∀ w, ¬ Record.Same M (go M s (u ++ w)) (go M s (v ++ w)) := by
  classical
  exact decide_eq_true_iff

theorem automatic (M : Machine Q S) (s : S) : Persists (apart M s) := by
  intro u v w e
  apply (apart_iff _ _).mpr
  intro a
  rw [List.append_assoc,List.append_assoc]
  exact (apart_iff _ _).mp e (w ++ a)

theorem identity (M : Machine Q S) (s : S) : Observable M s (apart M s) := by
  have one (u v a b : List Q) (hu : Record.Same M (go M s u) (go M s a))
      (hv : Record.Same M (go M s v) (go M s b)) :
      apart M s u v = true → apart M s a b = true := by
    intro h
    apply (apart_iff _ _).mpr
    intro w e
    apply (apart_iff _ _).mp h w
    rw [Return.append,Return.append] at e ⊢
    exact Record.same_trans M (Record.stable M hu w)
      (Record.same_trans M e (Record.same_symm M (Record.stable M hv w)))
  intro u v a b hu hv
  have f := one u v a b hu hv
  have g := one a b u v (Record.same_symm M hu) (Record.same_symm M hv)
  revert f g
  cases apart M s u v <;> cases apart M s a b <;> decide

theorem intrinsic (b : Binary (apart M s)) :
    ∃ f, readable M s f ∧ apart M s = make f :=
  (characterize _).mp ⟨b,automatic M s,identity M s⟩

theorem bound (D : Test Q) (law : Law M s D) (u v : List Q) (e : D u v = true) :
    apart M s u v = true := by
  apply (apart_iff _ _).mpr
  intro w same
  have diff := law.2.1 u v w
  have equal := law.2.2 (u ++ w) (v ++ w) (v ++ w) (v ++ w) same (Record.same_refl M _)
  have diag := law.1 (v ++ w) (v ++ w) (v ++ w)
  rw [Bool.xor_self] at diag
  exact Bool.noConfusion (diag.trans (equal.symm.trans (diff.trans e)))

end ChangeQuestion.Persistence
#print axioms ChangeQuestion.Persistence.rigid
#print axioms ChangeQuestion.Persistence.characterize
#print axioms ChangeQuestion.Persistence.apart_iff
#print axioms ChangeQuestion.Persistence.automatic
#print axioms ChangeQuestion.Persistence.identity
#print axioms ChangeQuestion.Persistence.intrinsic
#print axioms ChangeQuestion.Persistence.bound
