import GeneralLocal

/-! Two existential distinctions at one label suffice for support minimality.
No single distinction at a nonzero label suffices. Targets are real readings,
and a distinction is any inequality between the readings on two probes. -/
namespace Forcing.Reconstruction.Copies.Fewest
noncomputable section
open General

variable {T : Bag → Bag} {z v : Bag} {w : Bag → ℝ}

def Two (T : Bag → Bag) : Prop :=
  ∃ w : Bag → ℝ, Local.Fits T Local.label w ∧
    w isMark ≠ w 0 ∧ w Local.probe ≠ w 0

def One (T : Bag → Bag) (z a b : Bag) : Prop :=
  ∃ w : Bag → ℝ, Local.Fits T z w ∧ w a ≠ w b

private theorem zero {T : Bag → Bag} (h : Equivariant T) : T 0 = 0 := by
  have g := h.add 0 0
  rw [zero_add] at g
  exact add_left_cancel (g.symm.trans (add_zero _).symm)

private theorem negT (h : Equivariant T) (a : Bag) : T (-a) = -T a := by
  have g := h.add (-a) a
  rw [neg_add_cancel,zero h] at g
  exact eq_neg_of_add_eq_zero_left g.symm

private theorem dark (h : Equivariant T) (g : Local.Fits T z w) : w z = w 0 := by
  have d := g 0 0
  rw [zero h,add_zero,sub_zero,add_zero] at d
  linarith only [d]

private theorem shift (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) :
    w (z+T v) = 2*w v - w 0 := by
  have d := g v 0
  rw [zero h,add_zero,sub_zero,add_zero,dark h g] at d
  linarith

private theorem pool (h : Equivariant T) (g : Local.Fits T z w) (a b : Bag) :
    w (a+b) + w (a-b) = 2*w a + 2*w b - 2*w 0 := by
  rw [g,shift h g,shift h g]; ring

private theorem even (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) : w (-v) = w v := by
  have e := pool h g 0 v
  rw [zero_add,zero_sub] at e
  linarith

private theorem double (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) :
    w (T v) - w 0 = 2*(w v - w 0) := by
  have d := pool h g z (T v)
  rw [sub_eq_add_neg,← negT h v,shift h g,shift h g,even h g,dark h g] at d
  linarith

/-- A fixed label x+y forces a visible x to exclude a diagonal action on y. -/
theorem diagonal_other (h : Equivariant T) {x y : Bag} (g : Local.Fits T (x+y) w)
    (live : w x ≠ w 0) (q : ℤ) : T y ≠ q • y := by
  intro d
  have wy : w y = w 0 := by
    by_contra n
    exact diagonal h g n q d
  have dz := dark h g
  by_cases nq : q = 0
  · rw [nq,zero_smul] at d
    have r := double h g (x+y)
    rw [h.add,d,add_zero,dz] at r
    exact live (by linarith only [r,double h g x])
  have balance (u t) : w (u+t)+w (u-t) = w (T u) + w (T t) := by
    linarith only [pool h g u t,double h g u,double h g t]
  let F : Bag →+ ℝ :=
    ⟨⟨fun r => w (r+(x+y)) - w r - w (x+y) + w 0,by simp⟩,
      fun r s => balance_bilinear (zero h) balance r s (x+y)⟩
  have zf : F (T y) = 0 := by
    change w (T y + (x+y)) - w (T y) - w (x+y) + w 0 = 0
    rw [add_comm (T y) (x+y),shift h g,dz]
    linarith only [double h g y]
  rw [d,map_zsmul,zsmul_eq_mul] at zf
  have l := (mul_eq_zero.mp zf).resolve_left (by exact_mod_cast nq)
  change w (y + (x+y)) - w y - w (x+y) + w 0 = 0 at l
  have p := pool h g (x+y) y
  rw [add_sub_cancel_right,add_comm (x+y) y] at p
  exact live (by linarith only [p,l,wy,dz])

theorem support (h : Equivariant T) (test : Two T) : SupportLE H T := by
  obtain ⟨p,q,e,f,u,v',r,s⟩ := columns h
  obtain ⟨w,g,live,_⟩ := test
  have nf : f ≠ 0 := by
    intro zf
    apply diagonal h g live p
    rw [u,zf]
    funext i; fin_cases i <;> simp [isMark]
  have ne : e ≠ 0 := by
    intro ze
    apply diagonal_other h g (x := isMark) (y := bothMark) live q
    rw [r,ze]
    funext i; fin_cases i <;> simp [bothMark]
  intro d named i
  rcases named with rfl | rfl | rfl | rfl
  · rw [u]; fin_cases i <;> simp [H,isMark,nf]
  · rw [v']; fin_cases i <;> simp [H,isntMark,nf]
  · rw [r]; fin_cases i <;> simp [H,bothMark,ne]
  · rw [s]; fin_cases i <;> simp [H,neitherMark,ne]

theorem signs_two (s : T = H ∨ T = -H) : Two T := by
  let w (v : Bag) := (count Local.label v : ℝ)
  have g : Local.Fits H Local.label w := by
    intro a b
    simp only [w,← Int.cast_add,count_law]
  refine ⟨w,?_,?_,?_⟩
  · rcases s with rfl|rfl
    · exact g
    · exact Local.total_reversal (Local.canonical ▸ Local.admissible (-1) 1) g
  · exact fun e => (show count Local.label isMark ≠ count Local.label 0 by decide)
      (Int.cast_injective (α := ℝ) e)
  · exact fun e => (show count Local.label Local.probe ≠ count Local.label 0 by decide)
      (Int.cast_injective (α := ℝ) e)

theorem least_two :
    (Equivariant T ∧ Two T ∧ ∀ U, Equivariant U → Two U → SupportLE T U) ↔
      T = H ∨ T = -H := by
  constructor
  · rintro ⟨h,⟨w,g,_,n⟩,least⟩
    have le := least H (signs_work (.inl rfl)).1 (signs_two (.inl rfl))
    exact (Local.select_rule (local_of_le h le)).mp ⟨w,g,n⟩
  · intro s
    exact ⟨(signs_work s).1,signs_two s,fun _ g t d n i v' =>
      support g t d n i (signs_le s d n i v')⟩

/-- A rule supported entirely on the diagonal. -/
def D (v : Bag) : Bag := ![v 0,v 1,2*v 2,2*v 3]

theorem equiv_D : Equivariant D := by
  refine ⟨?_,?_,?_⟩
  · intro a b; funext i; fin_cases i <;> simp [D] <;> ring
  · intro a; funext i; fin_cases i <;> simp [D,Local.X]
  · intro a; funext i; fin_cases i <;> simp [D,Local.Z]

theorem misses : ¬ SupportLE H D := by
  intro e
  exact e isMark (.inl rfl) 2 (by decide) (by decide)

/-- Split the canonical counts between the equal-sign rival and D.
The residual may be negative, as allowed by the readout hypothesis. -/
def residual (d u : Bag) : ℤ := count d u - Local.alternate d u

private theorem factor (d u : Bag) : residual d u =
    8 * (d 0*u 1 - d 1*u 0) * (d 2*u 3 - d 3*u 2) := by
  simp only [residual,count,Local.alternate]
  simp [Local.back,flipPair,dot_raw]
  ring

theorem residual_law (d x y : Bag) :
    residual d (x+y) + residual d (x-y) =
    residual d (d+D x) + residual d (d+D y) := by
  simp only [factor,Pi.add_apply,Pi.sub_apply]
  simp [D]
  ring

theorem rival_le : SupportLE Local.rival H := by
  intro d named i
  rcases named with rfl | rfl | rfl | rfl <;> fin_cases i <;> decide

theorem rival_other : ¬ (Local.rival = H ∨ Local.rival = -H) := by
  intro s
  exact Local.witness.2.2 (Local.witnesses s)

/-- Any one distinction possible for H survives for at least one competing rule. -/
theorem obstruction {a b : Bag} (nz : z ≠ 0) (one : One H z a b) :
    One Local.rival z a b ∨ One D z a b := by
  obtain ⟨w,g,d⟩ := one
  obtain ⟨c,e⟩ := gain nz (show Law z w from g)
  have n : count z a ≠ count z b := by
    intro eq
    have r := congrArg (fun i : ℤ => (i:ℝ)) eq
    change (count z a:ℝ) = (count z b:ℝ) at r
    rw [count_real,count_real] at r
    have q := e a
    rw [show transition (antipode (realize z)) (realize a) =
        transition (antipode (realize z)) (realize b) by linarith only [r],← e] at q
    unfold response at q
    exact d (by linarith only [q])
  by_cases r : Local.alternate z a = Local.alternate z b
  · right
    refine ⟨fun x => (residual z x : ℝ),?_,?_⟩
    · intro x y; simp only [← Int.cast_add,residual_law]
    · intro eq
      have v := Int.cast_injective (α := ℝ) eq
      unfold residual at v
      rw [r] at v
      exact n (by linarith only [v])
  · left
    refine ⟨fun x => (Local.alternate z x : ℝ),?_,?_⟩
    · intro x y; simp only [← Int.cast_add,Local.alternate_law]
    · exact fun e => r (Int.cast_injective (α := ℝ) e)

def LeastOne (T : Bag → Bag) (z a b : Bag) : Prop :=
  Equivariant T ∧ One T z a b ∧ ∀ U, Equivariant U → One U z a b → SupportLE T U

/-- For any single comparison at a nonzero label, either H is not least or
an equally least rival survives. -/
theorem no_single {a b : Bag} (nz : z ≠ 0) (best : LeastOne H z a b) :
    ∃ U, LeastOne U z a b ∧ ¬ (U = H ∨ U = -H) := by
  rcases obstruction nz best.2.1 with r|d
  · exact ⟨Local.rival,⟨weakened Local.witness.1,r,fun U g t v n i e =>
      best.2.2 U g t v n i (rival_le v n i e)⟩,rival_other⟩
  · exact (misses (best.2.2 D equiv_D d)).elim

end
end Forcing.Reconstruction.Copies.Fewest
#print axioms Forcing.Reconstruction.Copies.Fewest.diagonal_other
#print axioms Forcing.Reconstruction.Copies.Fewest.least_two
#print axioms Forcing.Reconstruction.Copies.Fewest.residual_law
#print axioms Forcing.Reconstruction.Copies.Fewest.obstruction
#print axioms Forcing.Reconstruction.Copies.Fewest.no_single
