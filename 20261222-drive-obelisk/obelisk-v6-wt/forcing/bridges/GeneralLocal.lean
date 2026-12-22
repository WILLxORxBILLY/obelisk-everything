import Local

/-! Inclusion-minimal support, with no assumption that a rule must change
the number of filled slots. Three visibility probes suffice. -/
namespace Forcing.Reconstruction.Copies.General
noncomputable section

structure Equivariant (T : Bag → Bag) : Prop where
  add : ∀ a b, T (a+b) = T a + T b
  swap : ∀ a, T (Local.X a) = Local.X (T a)
  rev : ∀ a, T (Local.Z a) = Local.Z (T a)

def RealAt (T : Bag → Bag) (z v : Bag) : Prop :=
  ∃ w : Bag → ℝ, Local.Fits T z w ∧ w v ≠ w 0

def Tests (T : Bag → Bag) : Prop :=
  RealAt T isMark isntMark ∧ RealAt T bothMark neitherMark ∧ Local.Visible T

def AllVisible (T : Bag → Bag) : Prop :=
  ∀ z, z ≠ 0 → RealAt T z (flipPair z)

def Named (v : Bag) : Prop :=
  v = isMark ∨ v = isntMark ∨ v = bothMark ∨ v = neitherMark

def SupportLE (T U : Bag → Bag) : Prop :=
  ∀ v, Named v → ∀ i, T v i ≠ 0 → U v i ≠ 0

variable {T : Bag → Bag} {z v : Bag} {w : Bag → ℝ}

theorem weakened (h : Local.Admissible T) : Equivariant T :=
  ⟨h.add,h.swap,h.rev⟩

theorem three (h : AllVisible T) : Tests T := by
  refine ⟨?_,?_,?_⟩
  · rw [← show flipPair isMark = isntMark by decide]
    exact h _ (by decide)
  · rw [← show flipPair bothMark = neitherMark by decide]
    exact h _ (by decide)
  · have d := h _ Local.label_ne
    rw [Local.complementary] at d
    exact d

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

private theorem quadratic (h : Equivariant T) (g : Local.Fits T z w) (v : Bag) (m : ℤ) :
    w (m • v) - w 0 = (m:ℝ)^2 * (w v - w 0) := by
  have balance (x y) : w (x+y)+w (x-y) = w (T x) + w (T y) := by
    linarith only [pool h g x y,double h g x,double h g y]
  let B (a b : Bag) := w (a+b)-w a-w b+w 0
  have symm (a b : Bag) : B a b = B b a := by
    unfold B; rw [add_comm a b]; ring
  have linear (a b : Bag) : B (m • a) b = (m:ℝ)*B a b := by
    let F : Bag →+ ℝ := ⟨⟨fun x => B x b,by simp [B]⟩,
      fun x y => balance_bilinear (zero h) balance x y b⟩
    change F (m • a) = (m:ℝ)*F a
    simpa only [zsmul_eq_mul] using map_zsmul F m a
  have diagonal (a : Bag) : B a a = 2*(w a - w 0) := by
    have k := pool h g a a
    rw [sub_self] at k
    unfold B; linarith only [k]
  have q := diagonal (m • v)
  rw [linear,symm v,linear,diagonal] at q
  linarith only [q]


/-- Any visible probe must be sent outside its own integer multiples. -/
theorem diagonal (h : Equivariant T) (g : Local.Fits T z w)
    (live : w v ≠ w 0) (m : ℤ) : T v ≠ m • v := by
  intro e
  have u := double h g v
  rw [e,quadratic h g] at u
  have sq : (m:ℝ)^2 = 2 := mul_right_cancel₀ (sub_ne_zero.mpr live) u
  have odd : m^2 = 2 := by exact_mod_cast sq
  have b : m = 0 ∨ m = 1 ∨ m = -1 := by
    have l : -2 < m := by by_contra! j; nlinarith
    have r : m < 2 := by by_contra! j; nlinarith
    omega
  rcases b with rfl | rfl | rfl <;> norm_num at odd

/-- Four free coefficients before any support constraint. -/
theorem columns (h : Equivariant T) :
    ∃ p q e f : ℤ, T isMark = ![p,0,f,f] ∧ T isntMark = ![0,p,f,-f] ∧
      T bothMark = ![e,e,q,0] ∧ T neitherMark = ![e,-e,0,q] := by
  have a := h.rev isMark
  have b := h.swap bothMark
  rw [show Local.Z isMark = isMark by decide] at a
  rw [show Local.X bothMark = bothMark by decide] at b
  have a1 := congrFun a 1
  have a2 := congrFun a 2
  have b0 := congrFun b 0
  have b3 := congrFun b 3
  simp [Local.Z,Local.X] at a1 a2 b0 b3
  have u : T isMark = ![T isMark 0,0,T isMark 2,T isMark 2] := by
    funext i; fin_cases i
    · rfl
    · exact show T isMark 1 = 0 by omega
    · rfl
    · exact a2.symm
  have r : T bothMark = ![T bothMark 0,T bothMark 0,T bothMark 2,0] := by
    funext i; fin_cases i
    · rfl
    · exact b0.symm
    · rfl
    · exact show T bothMark 3 = 0 by omega
  refine ⟨_,_,_,_,u,?_,r,?_⟩
  · rw [← show Local.X isMark = isntMark by decide,h.swap]
    conv_lhs => rw [u]
    rfl
  · rw [← show Local.Z bothMark = neitherMark by decide,h.rev]
    conv_lhs => rw [r]
    rfl

/-- The first two probes force the full incidence support. -/
theorem contains_H (h : Equivariant T)
    (a : RealAt T isMark isntMark) (b : RealAt T bothMark neitherMark) :
    SupportLE H T := by
  obtain ⟨p,q,e,f,u,v',r,s⟩ := columns h
  obtain ⟨w,g,live⟩ := a
  obtain ⟨w',g',live'⟩ := b
  have nf : f ≠ 0 := by
    intro zf
    apply diagonal h g live p
    rw [v',zf]
    funext i; fin_cases i <;> simp [isntMark]
  have ne : e ≠ 0 := by
    intro ze
    apply diagonal h g' live' q
    rw [s,ze]
    funext i; fin_cases i <;> simp [neitherMark]
  intro d named i
  rcases named with rfl | rfl | rfl | rfl
  · rw [u]; fin_cases i <;> simp [H,isMark,nf]
  · rw [v']; fin_cases i <;> simp [H,isntMark,nf]
  · rw [r]; fin_cases i <;> simp [H,bothMark,ne]
  · rw [s]; fin_cases i <;> simp [H,neitherMark,ne]

/-- Support inclusion in the other direction already implies locality. -/
theorem local_of_le (h : Equivariant T) (le : SupportLE T H) : Local.Admissible T := by
  refine ⟨h.add,h.swap,h.rev,?_,?_⟩
  · by_contra d
    exact le isMark (.inl rfl) 0 d (by decide)
  · by_contra d
    exact le bothMark (.inr (.inr (.inl rfl))) 2 d (by decide)

theorem signs_le (s : T = H ∨ T = -H) : SupportLE T H := by
  intro a _ i
  rcases s with rfl|rfl
  · exact id
  · simp

theorem signs_work (s : T = H ∨ T = -H) : Equivariant T ∧ AllVisible T := by
  have h : Local.Admissible T := by
    rcases s with rfl|rfl
    · rw [← Local.canonical]; exact Local.admissible _ _
    · rw [← Local.reflected]; exact Local.admissible _ _
  refine ⟨weakened h,?_⟩
  intro d ne
  obtain ⟨w,g,n⟩ := (Local.at_iff h).mpr s d ne
  refine ⟨fun a => w a,fun a b => ?_,?_⟩
  · simpa only [Int.cast_add] using congrArg (fun i : ℤ => (i : ℝ)) (g a b)
  · exact fun e => n (Int.cast_injective (α := ℝ) e)

/-- A least support exists under the three qualitative probes, and
its only two rules differ by simultaneous reversal. -/
theorem least_three :
    (Equivariant T ∧ Tests T ∧ ∀ U, Equivariant U → Tests U → SupportLE T U) ↔
      T = H ∨ T = -H := by
  constructor
  · rintro ⟨h,a,least⟩
    have worked := signs_work (T := H) (.inl rfl)
    have le := least H worked.1 (three worked.2)
    exact (Local.select_rule (local_of_le h le)).mp a.2.2
  · intro s
    obtain ⟨h,a⟩ := signs_work s
    exact ⟨h,three a,fun _ g t d n i v' =>
      contains_H g t.1 t.2.1 d n i (signs_le s d n i v')⟩

/-- The same least support if the distinction is required for every
nonempty label and its complementary probe. -/
theorem least_all :
    (Equivariant T ∧ AllVisible T ∧ ∀ U, Equivariant U → AllVisible U → SupportLE T U) ↔
      T = H ∨ T = -H := by
  constructor
  · rintro ⟨h,a,least⟩
    have worked := signs_work (T := H) (.inl rfl)
    have le := least H worked.1 worked.2
    exact (Local.select_rule (local_of_le h le)).mp (three a).2.2
  · intro s
    obtain ⟨h,a⟩ := signs_work s
    exact ⟨h,a,fun U g t => (least_three.mpr s).2.2 U g (three t)⟩

end
end Forcing.Reconstruction.Copies.General
#print axioms Forcing.Reconstruction.Copies.General.diagonal
#print axioms Forcing.Reconstruction.Copies.General.columns
#print axioms Forcing.Reconstruction.Copies.General.contains_H
#print axioms Forcing.Reconstruction.Copies.General.local_of_le
#print axioms Forcing.Reconstruction.Copies.General.least_three
#print axioms Forcing.Reconstruction.Copies.General.least_all
