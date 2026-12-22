import FirstContact
namespace Anonymity
open Dihedral Flow
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
    (free : ∀ b x, F b x ≠ x)
lemma join (w v : List Bool) (x : X) :
    eval F h (w++v) x = eval F h w (eval F h v x) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change F b (eval F h (w++v) x) = F b (eval F h w (eval F h v x))
    rw [ih]
lemma inv (w : List Bool) (x : X) :
    eval F h w.reverse (eval F h w x) = x := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [List.reverse_cons,join]
    change eval F h w.reverse (F b (F b (eval F h w x))) = x
    rw [h b _,ih]
include free in
theorem stabilizer (w : List Bool) (z : X) (a : eval F h w z = z) (b : Bool) :
    eval F h w (F b z) = F b z := by
  rcases normal F h w with ⟨k,e⟩|⟨k,e⟩
  · rw [e] at a ⊢
    have t := reflectApply F h b z k
    rw [a] at t
    have u := congrArg (⇑(rot F h ^ k)) t
    rw [← Equiv.Perm.mul_apply,← zpow_add,add_neg_cancel,zpow_zero] at u
    exact u
  · rw [e] at a
    exact (noOddFixed F h free k z a).elim
def link (z : X) (b : Bool) (x y : X) :=
  ∃ w : List Bool, eval F h w z = x ∧ eval F h w (F b z) = y
lemma swap (z : X) (b : Bool) {x y : X} (a : link F h z b x y) :
    link F h z b y x := by
  obtain ⟨w,rfl,rfl⟩ := a
  refine ⟨w++[b],join F h w [b] z,?_⟩
  rw [join]
  change eval F h w (F b (F b z)) = _
  rw [h b _]
lemma carry (z : X) (b c : Bool) {x y : X} (a : link F h z b x y) :
    link F h z b (F c x) (F c y) := by
  obtain ⟨w,rfl,rfl⟩ := a
  exact ⟨c::w,rfl,rfl⟩
include free in
lemma single (z : X) (b : Bool) {x y u : X} (a : link F h z b x y) (j : link F h z b x u) :
    y = u := by
  obtain ⟨w,rfl,rfl⟩ := a
  obtain ⟨v,t,rfl⟩ := j
  have r : eval F h (v.reverse++w) z = z := by rw [join,← t,inv]
  have e := stabilizer F h free _ _ r b
  rw [join] at e
  apply (eval F h v.reverse).injective
  rw [e,inv]
noncomputable def exchange (z : X) (b : Bool) (x : X) : X := by
  classical
  exact if a : ∃ y, link F h z b x y then Classical.choose a else x
lemma outside (z : X) (b : Bool) (x : X) (a : ¬∃ y, link F h z b x y) :
    exchange F h z b x = x := by simp [exchange,a]
include free
lemma inside (z : X) (b : Bool) {x y : X} (a : link F h z b x y) :
    exchange F h z b x = y := by
  have e : ∃ y, link F h z b x y := ⟨y,a⟩
  unfold exchange
  simp only [e,↓reduceDIte]
  exact single F h free _ _ (Classical.choose_spec e) a
theorem symmetry (z : X) (b : Bool) :
    Function.Involutive (exchange F h z b) ∧
    (∀ c x, exchange F h z b (F c x) = F c (exchange F h z b x)) ∧
    exchange F h z b z = F b z := by
  refine ⟨?_,?_,inside F h free _ _ ⟨[],rfl,rfl⟩⟩
  · intro x
    by_cases a : ∃ y, link F h z b x y
    · obtain ⟨y,t⟩ := a
      rw [inside F h free _ _ t,inside F h free _ _ (swap F h _ _ t)]
    · rw [outside F h z b x a,outside F h z b x a]
  · intro c x
    by_cases a : ∃ y, link F h z b x y
    · obtain ⟨y,t⟩ := a
      rw [inside F h free _ _ t,inside F h free _ _ (carry F h _ _ c t)]
    · rw [outside F h z b x a]
      apply outside
      rintro ⟨y,e⟩
      have k := carry F h _ _ c e
      rw [h c _] at k;exact a ⟨_,k⟩
theorem constant (P : X → Prop) (p : intrinsic F P) (w : List Bool) (x : X) :
    P (eval F h w x) ↔ P x := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    obtain ⟨a,e,t⟩ := symmetry F h free (eval F h w x) b
    have s := p _ a.bijective e (eval F h w x)
    rw [t] at s
    exact s.trans ih
theorem adaptive (P : X → Prop) (p : intrinsic F P) (T : X → X)
    (reachable : ∀ x, ∃ w, eval F h w x = T x) (x : X) : P (T x) ↔ P x := by
  obtain ⟨w,u⟩ := reachable x
  rw [← u];exact constant F h free P p w x
