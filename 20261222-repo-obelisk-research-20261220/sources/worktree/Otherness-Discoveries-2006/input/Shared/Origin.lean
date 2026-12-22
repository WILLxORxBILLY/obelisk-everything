import Identity

/-! Origin after the marks on the generating set are forgotten.
No assumption of finite dimension or choice of coordinates. -/

set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

def Active (x : W) := ∃ t, B.test x t = true

/-- Surjectivity and preservation of comparisons imply injectivity and
preservation of the join in the separated algebra. -/
def IsAuto (f : W → W) :=
  (∀ z, ∃ x, f x = z) ∧ ∀ x y, B.test (f x) (f y) = B.test x y

def Intrinsic (p : W → Prop) :=
  ∀ f, B.IsAuto f → ∀ x, p (f x) ↔ p x

theorem faithful {f : W → W} (h : B.IsAuto f) {x y : W} (e : f x = f y) : x = y := by
  apply B.sep
  intro t
  rw [← h.2 x t,← h.2 y t,e]

theorem respects {f : W → W} (h : B.IsAuto f) (x y : W) :
    f (B.join x y) = B.join (f x) (f y) := by
  apply B.sep
  intro z
  obtain ⟨t,rfl⟩ := h.1 z
  rw [h.2,B.law,B.law,h.2,h.2]

theorem both {f g : W → W} (h : B.IsAuto f) (k : B.IsAuto g) :
    B.IsAuto (fun x => g (f x)) := by
  constructor
  · intro z
    obtain ⟨y,rfl⟩ := k.1 z
    obtain ⟨x,rfl⟩ := h.1 y
    exact ⟨x,rfl⟩
  · intro x y
    exact (k.2 _ _).trans (h.2 x y)

theorem active_intrinsic : B.Intrinsic B.Active := by
  intro f h x
  constructor
  · rintro ⟨t,e⟩
    obtain ⟨u,rfl⟩ := h.1 t
    exact ⟨u,(h.2 _ _).symm.trans e⟩
  · rintro ⟨t,e⟩
    exact ⟨f t,(h.2 _ _).trans e⟩

theorem same_silent {x y : W} (u : ¬ B.Active x) (v : ¬ B.Active y) : x = y := by
  apply B.sep
  intro t
  have left := Bool.eq_false_iff.mpr (fun e => u ⟨t,e⟩)
  have right := Bool.eq_false_iff.mpr (fun e => v ⟨t,e⟩)
  exact left.trans right.symm

theorem second (x y z : W) :
    B.test x (B.join y z) = xor (B.test x y) (B.test x z) := by
  rw [B.sym x,B.law,B.sym y x,B.sym z x]

theorem cancel (x y : W) : B.join (B.join x y) y = x := by
  apply B.sep
  intro t
  rw [B.law,B.law]
  cases B.test x t <;> cases B.test y t <;> rfl

/-- A transvection. It is a change of names, not an evolution. -/
def flipAt (v x : W) := if B.test x v then B.join x v else x

theorem twice (v x : W) : B.flipAt v (B.flipAt v x) = x := by
  cases e : B.test x v <;> simp [flipAt,e,B.law,B.diag v,B.cancel]

theorem flip_auto (v : W) : B.IsAuto (B.flipAt v) := by
  refine ⟨fun x => ⟨_,B.twice v x⟩,?_⟩
  intro x y
  have r := B.sym v y
  cases h : B.test x v <;> cases k : B.test y v <;>
    simp [flipAt,h,k,B.law,B.second,r,B.diag v]

theorem edge_exchange {x y : W} (h : B.test x y = true) :
    B.flipAt (B.join x y) x = y := by
  have e : B.test x (B.join x y) = true := by rw [B.second,B.diag,h]; rfl
  unfold flipAt
  simp only [e,ite_true]
  apply B.sep
  intro t
  rw [B.law,B.law]
  cases B.test x t <;> cases B.test y t <;> rfl

/-- A shared probe can be chosen inside any join-closed set of probes. -/
theorem common {P : W → Prop} (closed : ∀ u v, P u → P v → P (B.join u v))
    {x y : W} (h : ∃ u, P u ∧ B.test x u = true) (k : ∃ v, P v ∧ B.test y v = true) :
    ∃ w, P w ∧ B.test x w = true ∧ B.test y w = true := by
  obtain ⟨u,pu,xu⟩ := h
  obtain ⟨v,pv,yv⟩ := k
  cases a : B.test x v with
  | true => exact ⟨v,pv,a,yv⟩
  | false =>
    cases b : B.test y u with
    | true => exact ⟨u,pu,xu,b⟩
    | false =>
      refine ⟨B.join u v,closed _ _ pu pv,?_,?_⟩ <;> rw [B.second] <;>
        simp only [a,b,xu,yv] <;> rfl

/-- One exchange if the two profiles pair positively, otherwise two suffice. -/
theorem move {x y : W} (h : B.Active x) (k : B.Active y) :
    ∃ f, B.IsAuto f ∧ f x = y := by
  obtain ⟨a,ha⟩ := h
  obtain ⟨b,hb⟩ := k
  obtain ⟨w,_,u,v⟩ := B.common (P := fun _ => True) (fun _ _ _ _ => trivial)
    (x := x) (y := y) ⟨a,trivial,ha⟩ ⟨b,trivial,hb⟩
  have r := (B.sym w y).trans v
  refine ⟨_,B.both (B.flip_auto (B.join x w)) (B.flip_auto (B.join w y)),?_⟩
  exact (congrArg _ (B.edge_exchange u)).trans (B.edge_exchange r)

/-- The complete list of intrinsic unary distinctions: only whether the
profile has a positive comparison can matter. -/
theorem intrinsic_iff (p : W → Prop) :
    B.Intrinsic p ↔ ∀ x y, B.Active x → B.Active y → (p x ↔ p y) := by
  constructor
  · intro inv x y a b
    obtain ⟨f,h,rfl⟩ := B.move a b
    exact (inv f h x).symm
  · intro all f h x
    by_cases act : B.Active x
    · exact all _ _ ((B.active_intrinsic f h x).mpr act) act
    · have no := mt (B.active_intrinsic f h x).mp act
      rw [B.same_silent no act]

/-- There are no irreducible active profiles, even if the two ingredients
must be distinct from each other and from the result, and pair positively. -/
theorem decomposes {x : W} (h : B.Active x) :
    ∃ y z, B.test y z = true ∧ y ≠ z ∧ y ≠ x ∧ z ≠ x ∧ B.join y z = x := by
  obtain ⟨y,e⟩ := h
  have yz : B.test y (B.join x y) = true := by rw [B.second,B.diag,B.sym y x,e]; rfl
  have xz : B.test x (B.join x y) = true := by rw [B.second,B.diag,e]; rfl
  have ne (p q : W) (edge : B.test p q = true) : p ≠ q := by
    rintro rfl
    rw [B.diag] at edge
    contradiction
  refine ⟨y,B.join x y,yz,ne _ _ yz,Ne.symm (ne _ _ e),Ne.symm (ne _ _ xz),?_⟩
  apply B.sep
  intro z
  rw [B.law,B.law]
  cases B.test x z <;> cases B.test y z <;> rfl

end Response.Algebra
#print axioms Response.Algebra.respects
#print axioms Response.Algebra.flip_auto
#print axioms Response.Algebra.twice
#print axioms Response.Algebra.move
#print axioms Response.Algebra.intrinsic_iff
#print axioms Response.Algebra.decomposes
