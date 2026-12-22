import Silence
import Mathlib.Data.Set.Operations

/-! Keep exactly the continuations that can erase a reply at the reference.
The resulting code reflects silence. It is the coarsest such code whose
replies suffice to compute a joint reply. -/
namespace Obelisk.Grouping.Replies

variable {X D E : Type*} [Group X] {K : X → X → D} {z : D} {r : X}

def profile (K : X → X → D) (z : D) (r : X) (x : D) (t : X) : Prop :=
  ∀ a, K a r = x → K (a*t) r = z

abbrev Code (K : X → X → D) (z : D) (r : X) := Set.range (profile K z r)

def encode (K : X → X → D) (z : D) (r : X) (x : D) : Code K z r :=
  ⟨profile K z r x,x,rfl⟩

def recode (K : X → X → D) (z : D) (r : X) (x p : X) := encode K z r (K x p)

/-- Every silence-reflecting code with a merge rule must retain every
distinction made by the continuation profiles. -/
theorem least (e : D → E) (reflects : ∀ x, e x = e z ↔ x = z)
    (det : Determines (fun a p => e (K a p))) (onto : Function.Surjective (fun a => K a r))
    {x y : D} (eq : e x = e y) : encode K z r x = encode K z r y := by
  obtain ⟨a,rfl⟩ := onto x
  obtain ⟨b,rfl⟩ := onto y
  apply Subtype.ext
  funext t
  apply propext
  constructor
  · intro h c hc
    exact (reflects _).mp ((det c t r a t r ((congrArg e hc).trans eq.symm) rfl).trans
      ((reflects _).mpr (h a rfl)))
  · intro h c hc
    exact (reflects _).mp ((det c t r b t r ((congrArg e hc).trans eq) rfl).trans
      ((reflects _).mpr (h b rfl)))

section
variable (empty : ∀ p, K 1 p = z) (tri : Transfers K z r)
include empty tri

theorem pair {a b p u v : X} (e : K a p = K u r) (f : K b p = K v r)
    (h : K (a*b) p = z) : K (u*v) r = z := by
  simpa using tri a b 1 p u v 1 e f ((empty p).trans (empty r).symm) (by simpa using h)

theorem exact_profile (a t : X) : profile K z r (K a r) t ↔ K (a*t) r = z :=
  ⟨fun h => h a rfl,fun h _ e => pair empty tri e.symm rfl h⟩

theorem same (a b : X) :
    recode K z r a r = recode K z r b r ↔ K (a*b⁻¹) r = z := by
  constructor
  · intro eq
    have e : profile K z r (K a r) = profile K z r (K b r) := congrArg Subtype.val eq
    rw [← exact_profile empty tri,e,exact_profile empty tri]
    simp [empty]
  · intro h
    have iff (t : X) : K (a*t) r = z ↔ K (b*t) r = z := by
      have decomp : a*b⁻¹*(b*t) = a*t := by simp [mul_assoc]
      have e := h.trans (empty r).symm
      rw [← decomp]
      exact ⟨fun f => by simpa using pair empty tri e (rfl : K (b*t) r = _) f,
        fun f => pair empty tri e.symm rfl (by simpa using f)⟩
    apply Subtype.ext
    funext t
    exact propext ((exact_profile empty tri a t).trans
      ((iff t).trans (exact_profile empty tri b t).symm))

theorem context {a b : X} (eq : recode K z r a r = recode K z r b r) (x y : X) :
    recode K z r (x*a*y) r = recode K z r (x*b*y) r := by
  have silent := (same empty tri a b).mp eq
  apply (same empty tri _ _).mpr
  have cancel : K ((x*1)*x⁻¹) r = z := by simp [empty]
  have h := tri x 1 x⁻¹ r x (a*b⁻¹) x⁻¹ rfl ((empty r).trans silent.symm) rfl cancel
  simpa [mul_assoc] using h

variable (onto : Function.Surjective (fun a => K a r))
include onto

theorem reflects (x : D) : encode K z r x = encode K z r z ↔ x = z := by
  obtain ⟨a,rfl⟩ := onto x
  change recode K z r a r = encode K z r z ↔ _
  have eq : encode K z r z = recode K z r 1 r := congrArg _ (empty r).symm
  rw [eq,same empty tri]
  simp

theorem profile_lift {a b p u v : X} (e : K a p = K u r) (f : K b p = K v r) :
    recode K z r (a*b) p = recode K z r (u*v) r := by
  let c := (a*b)⁻¹
  have zero : K ((a*b)*c) p = z := by simp [c,empty]
  obtain ⟨w,hw⟩ := onto (K c p)
  obtain ⟨d,hd⟩ := onto (K (a*b) p)
  have cancel (y : X) (h : K (y*w) r = z) : recode K z r y r = recode K z r w⁻¹ r :=
    (same empty tri _ _).mpr (by simpa using h)
  exact (congrArg (encode K z r) hd.symm).trans
    ((cancel d (pair empty tri hd.symm hw.symm zero)).trans
      (cancel (u*v) (tri a b c p u v w e f hw.symm zero)).symm)

theorem sufficient : Determines (recode K z r) := by
  intro a b p c d q ac bd
  obtain ⟨u,hu⟩ := onto (K a p)
  obtain ⟨v,hv⟩ := onto (K b p)
  obtain ⟨x,hx⟩ := onto (K c q)
  obtain ⟨y,hy⟩ := onto (K d q)
  have ux : recode K z r u r = recode K z r x r :=
    (congrArg (encode K z r) hu).trans (ac.trans (congrArg _ hx.symm))
  have vy : recode K z r v r = recode K z r y r :=
    (congrArg (encode K z r) hv).trans (bd.trans (congrArg _ hy.symm))
  have step : recode K z r (u*v) r = recode K z r (x*v) r := by
    simpa using context empty tri ux 1 v
  have next : recode K z r (x*v) r = recode K z r (x*y) r := by
    simpa using context empty tri vy x 1
  exact (profile_lift empty tri onto hu.symm hv.symm).trans
    (step.trans (next.trans (profile_lift empty tri onto hx.symm hy.symm).symm))

theorem profile_group (tests : Tests K z) :
    ∃! f, Joins (recode K z r) f ∧ Other (recode K z r) f ∧
      ∃ g : CommGroup (Code K z r), g.mul = f ∧ g.one = encode K z r z := by
  have full : Function.Surjective (fun a => recode K z r a r) := by
    rintro ⟨_,x,rfl⟩
    obtain ⟨a,ha⟩ := onto x
    exact ⟨a,congrArg (encode K z r) ha⟩
  have t : Tests (recode K z r) (encode K z r z) :=
    ⟨fun a => congrArg (encode K z r) (tests.diagonal a),fun a b => congrArg (encode K z r) (tests.front a b),
    fun a b => congrArg (encode K z r) (tests.back a b),fun a b => congrArg (encode K z r) (tests.front' a b),
    fun a b => congrArg (encode K z r) (tests.back' a b),fun a b c p => congrArg (encode K z r) (tests.grouping a b c p)⟩
  exact (criterion (pack full) t).mp (sufficient empty tri onto)

end

/-- Exact criterion for the existence of *any* sufficient coding which
preserves and reflects silence. -/
theorem existence (empty : ∀ p, K 1 p = z) (onto : Function.Surjective (fun a => K a r)) :
    Transfers K z r ↔ (∃ e : D → Code K z r, (∀ x, e x = e z ↔ x = z) ∧
      Determines (fun a p => e (K a p))) := by
  constructor
  · exact fun t => ⟨encode K z r,reflects empty t onto,sufficient empty t onto⟩
  · rintro ⟨e,ref,det⟩ a b c p u v w h i j zero
    have ab := det a b p u v r (congrArg e h) (congrArg e i)
    exact (ref _).mp ((det _ _ p _ _ r ab (congrArg e j)).symm.trans (congrArg e zero))

end Obelisk.Grouping.Replies
#print axioms Obelisk.Grouping.Replies.least
#print axioms Obelisk.Grouping.Replies.same
#print axioms Obelisk.Grouping.Replies.reflects
#print axioms Obelisk.Grouping.Replies.sufficient
#print axioms Obelisk.Grouping.Replies.profile_group
#print axioms Obelisk.Grouping.Replies.existence
