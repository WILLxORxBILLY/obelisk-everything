import Grading
import Hodge
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/- The effective root chart of a comb with d internal edges, all exterior
   labels τ, in the orientation of O §1. We divide every channel by the
   common all-τ character, i.e. tensor the fiber by the dual top line.
   Coordinates on the base are the d smoothing roots, before taking the
   quotient. On this chart the flat bundle is the equivariant product.
   The computed grading is at the origin, not a flat grading nearby. -/
set_option autoImplicit false
noncomputable section
namespace Fibers
open Grading Module

def channels (d : ℕ) : Finset (List Bool) :=
  ⟨(words d).filter (separated true), (wordsUnique d).filter _⟩

def grades (d j : ℕ) : Finset (List Bool) :=
  ⟨(words d).filter (atGrade j), (wordsUnique d).filter _⟩

abbrev Ch (d : ℕ) := ↥(channels d)
abbrev Fiber (d : ℕ) := Ch d → ℂ
abbrev Base (d : ℕ) := Fin d → ℂ
abbrev Inertia (d : ℕ) := Fin d → ↥(rootsOfUnity 5 ℂ)

variable {d : ℕ}

theorem mem (x : List Bool) :
    x ∈ channels d ↔ x.length = d ∧ separated true x := by
  change x ∈ (words d).filter (separated true) ↔ _
  rw [List.mem_filter,wordsComplete]

theorem memGrade (x : List Bool) (j : ℕ) :
    x ∈ grades d j ↔ x ∈ channels d ∧ vacua x = j := by
  change x ∈ (words d).filter (atGrade j) ↔ _
  rw [List.mem_filter,wordsComplete,mem]
  simp [atGrade,and_assoc]

def label (c : Ch d) (i : Fin d) : Bool :=
  c.val[i.val]'(by rw [((mem _).mp c.property).1]; exact i.isLt)

theorem distinguish {a b : Ch d} (h : ∀ i, label a i = label b i) : a = b := by
  have la := ((mem _).mp a.property).1
  have lb := ((mem _).mp b.property).1
  apply Subtype.ext
  exact List.ext_getElem (la.trans lb.symm)
    fun i hi _ => h ⟨i,la ▸ hi⟩

private theorem allTau (n : ℕ) (b : Bool) :
    separated b (List.replicate n true) ∧ vacua (List.replicate n true) = 0 := by
  induction n generalizing b with
  | zero => simp [separated,vacua]
  | succ n ih => simp [List.replicate_succ,separated,vacua,(ih true).1,(ih true).2]

private theorem oneVac (n m : ℕ) :
    let x := List.replicate n true ++ false :: List.replicate m true
    separated true x ∧ vacua x = 1 := by
  induction n with
  | zero => simp [separated,vacua,(allTau m false).1,(allTau m false).2]
  | succ n ih => simpa [List.replicate_succ,separated,vacua] using ih

def top (d : ℕ) : Ch d :=
  ⟨List.replicate d true, (mem _).mpr ⟨List.length_replicate, (allTau d true).1⟩⟩

def single (i : Fin d) : Ch d :=
  ⟨List.replicate i.val true ++ false :: List.replicate (d - (i.val+1)) true,
    (mem _).mpr ⟨by simp; omega, (oneVac _ _).1⟩⟩

theorem single_grade (i : Fin d) : vacua (single i).val = 1 := (oneVac _ _).2

theorem single_label (i k : Fin d) : label (single i) k = false ↔ i = k := by
  change (List.replicate i.val true ++ false :: List.replicate (d - (i.val+1)) true)[k.val]'(by simp; omega) = false ↔ _
  by_cases h : k.val < i.val
  · rw [List.getElem_append_left (by simpa using h),List.getElem_replicate]
    simp [show i ≠ k by omega]
  rw [List.getElem_append_right (by simp; omega)]
  simp only [List.length_replicate]
  by_cases e : i = k
  · subst k; simp
  obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (show k.val - i.val ≠ 0 by omega)
  simp [hn,e]

def coeff (g : Inertia d) (i : Fin d) : ℂ := (g i).val.val

def phase (g : Inertia d) (c : Ch d) : ℂ :=
  ∏ i, if label c i = false then coeff g i else 1

def rotate (g : Inertia d) : End ℂ (Fiber d) where
  toFun v c := phase g c * v c
  map_add' v w := by ext c; simp [mul_add]
  map_smul' a v := by ext c; simp [mul_left_comm]

def baseAct (g : Inertia d) (s : Base d) : Base d := fun i => coeff g i * s i

def coarse (s : Base d) : Base d := fun i => s i ^ 5

theorem coarse_invariant (g : Inertia d) (s : Base d) :
    coarse (baseAct g s) = coarse s := by
  funext i
  have eq : coeff g i ^ 5 = 1 := by
    have h : (g i).val ^ 5 = 1 := (g i).property
    exact congrArg Units.val h
  simp only [coarse,baseAct,mul_pow,eq,one_mul]

theorem phase_mul (g h : Inertia d) (c : Ch d) :
    phase (g*h) c = phase g c * phase h c := by
  unfold phase
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i _
  by_cases e : label c i = false
  · simp only [e,ite_true]; rfl
  · simp [e]

def totalAct (g : Inertia d) (x : Base d × Fiber d) : Base d × Fiber d :=
  (baseAct g x.1,rotate g x.2)

theorem total_one (x : Base d × Fiber d) : totalAct 1 x = x := by
  apply Prod.ext
  · funext i
    exact one_mul _
  · funext c
    change phase 1 c * x.2 c = _
    simp [phase,coeff]

theorem total_mul (g h : Inertia d) (x : Base d × Fiber d) :
    totalAct (g*h) x = totalAct g (totalAct h x) := by
  apply Prod.ext
  · funext i
    exact mul_assoc (coeff g i) (coeff h i) (x.1 i)
  · funext c
    exact (congrArg (· * x.2 c) (phase_mul g h c)).trans (mul_assoc _ _ _)

theorem phase_top (g : Inertia d) : phase g (top d) = 1 := by
  have t (i : Fin d) : label (top d) i = true := List.getElem_replicate _
  simp [phase,t]

theorem phase_single (g : Inertia d) (i : Fin d) : phase g (single i) = coeff g i := by
  simp [phase,single_label,Finset.prod_ite_eq]

def ket (a : Ch d) : Fiber d := fun b => if b = a then 1 else 0

theorem faithful (g h : Inertia d) (z : ℂ) (eq : ∀ v, rotate g v = z • rotate h v) :
    z = 1 ∧ g = h := by
  have e (a : Ch d) : phase g a = z * phase h a := by
    have u := congrFun (eq (ket a)) a
    change phase g a * ket a a = z * (phase h a * ket a a) at u
    simpa [ket] using u
  have zz : z = 1 := by simpa [phase_top] using (e (top d)).symm
  refine ⟨zz,?_⟩
  funext i
  apply Subtype.ext
  apply Units.ext
  simpa [phase_single,zz,coeff] using e (single i)

def generator (w : ↥(rootsOfUnity 5 ℂ)) (i : Fin d) : Inertia d :=
  fun k => if k = i then w else 1

theorem generator_phase (w : ↥(rootsOfUnity 5 ℂ)) (i : Fin d) (c : Ch d) :
    phase (generator w i) c = if label c i = false then w.val.val else 1 := by
  unfold phase
  rw [Finset.prod_eq_single i]
  · simp [coeff,generator]
  · intro k _ ne
    simp [coeff,generator,ne]
  · simp

variable (w : ↥(rootsOfUnity 5 ℂ))

abbrev joint (a : Ch d) := Hodge.Splitting.joint
    (fun i : Fin d => rotate (generator w i))
    (fun i => phase (generator w i) a)

theorem ket_joint (a : Ch d) : ket a ∈ joint w a := by
  rw [joint,Hodge.Splitting.criterion]
  intro i
  funext b
  change phase (generator w i) b * ket a b = phase (generator w i) a * ket a b
  by_cases eq : b = a <;> simp [ket,eq]

theorem line (ne : w.val.val ≠ 1) (a : Ch d) (v : Fiber d) (hv : v ∈ joint w a) :
    v = v a • ket a := by
  rw [joint,Hodge.Splitting.criterion] at hv
  funext b
  by_cases eq : b = a
  · simp [eq,ket]
  simp only [Pi.smul_apply,smul_eq_mul,ket,ite_eq_right eq,mul_zero]
  by_contra h
  apply eq
  apply distinguish
  intro i
  have h' := congrFun (hv i) b
  change phase (generator w i) b * v b = phase (generator w i) a * v b at h'
  have e := mul_right_cancel₀ h h'
  rw [generator_phase,generator_phase] at e
  cases p : label b i <;> cases q : label a i <;> simp [p,q,ne,Ne.symm ne] at e ⊢

theorem one_type (ne : w.val.val ≠ 1) (a : Ch d) {J : Type} [Fintype J]
    (P : Hodge.Splitting J (Fiber d))
    (pres : ∀ i j v, rotate (generator w i) (P.proj j v) = P.proj j (rotate (generator w i) v)) :
    ∃! j, ∀ v ∈ joint w a, P.proj j v = v := by
  refine P.one_type _ _ pres (ket_joint w a) ?_ (fun y hy => ⟨y a,line w ne a y hy⟩)
  intro e
  simpa [ket] using congrFun e a

/-- The grade summands in the continued fusion frame at the origin. -/
def E (d j : ℕ) : Submodule ℂ (Fiber d) where
  carrier := {v | ∀ a, vacua a.val ≠ j → v a = 0}
  add_mem' ha hb a h := by simp [ha a h,hb a h]
  zero_mem' _ _ := rfl
  smul_mem' z _ ha a h := by simp [ha a h]

def forget {j : ℕ} (x : ↥(grades d j)) : Ch d :=
  ⟨x.val,((memGrade _ _).mp x.property).1⟩

def restrict (d j : ℕ) : E d j →ₗ[ℂ] (↥(grades d j) → ℂ) where
  toFun v a := v.val (forget a)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem bijective (d j : ℕ) : Function.Bijective (restrict d j) := by
  constructor
  · intro u v h
    apply Subtype.ext
    funext a
    by_cases ha : vacua a.val = j
    · exact congrFun h ⟨a.val,(memGrade _ _).mpr ⟨a.property,ha⟩⟩
    · rw [u.property a ha,v.property a ha]
  · intro f
    let x : Fiber d := fun a => if h : a.val ∈ grades d j then f ⟨a.val,h⟩ else 0
    have hx : x ∈ E d j := by
      intro a h
      exact dite_eq_right (fun y => h ((memGrade _ _).mp y).2)
    refine ⟨⟨x,hx⟩,?_⟩
    funext a
    change x (forget a) = f a
    exact dite_eq_left a.property

theorem dimension (d j : ℕ) : finrank ℂ (E d j) = Grading.rank d j := by
  rw [(LinearEquiv.ofBijective _ (bijective d j)).finrank_eq,finrank_pi,Fintype.card_coe,
    Grading.rank,List.countP_eq_length_filter]
  rfl

theorem fiberRanks :
    (List.range 4).map (fun j => finrank ℂ (E 3 j)) = [1,3,1,0] ∧
    (List.range 4).map (fun j => finrank ℂ (E 4 j)) = [1,4,3,0] ∧
    (List.range 4).map (fun j => finrank ℂ (E 5 j)) = [1,5,6,1] ∧
    (List.range 4).map (fun j => finrank ℂ (E 6 j)) = [1,6,10,4] ∧ finrank ℂ (E 7 4) = 1 := by
  simp only [dimension]
  exact dimensions

theorem coarse_orbit (x y : Base d) : coarse x = coarse y ↔ ∃ g, baseAct g x = y := by
  constructor
  · intro eq
    have lift (i : Fin d) : ∃ g : ↥(rootsOfUnity 5 ℂ), g.val.val * x i = y i := by
      have h : x i ^ 5 = y i ^ 5 := congrFun eq i
      by_cases e : x i = 0
      · have e' : y i = 0 := by simpa [e] using h.symm
        exact ⟨1,by simp [e,e']⟩
      have e' : y i ≠ 0 := by intro h'; simp [e,h'] at h
      let u : ℂˣ := Units.mk0 (y i / x i) (div_ne_zero e' e)
      have member : u ^ 5 = 1 := by
        apply Units.ext
        change (y i / x i) ^ 5 = 1
        rw [div_pow,← h,div_self (pow_ne_zero 5 e)]
      exact ⟨⟨u,member⟩,div_mul_cancel₀ _ e⟩
    choose g hg using lift
    exact ⟨g,funext hg⟩
  · rintro ⟨g,rfl⟩
    exact (coarse_invariant g x).symm

def axis (i : Fin d) : Base d := fun k => if k = i then 1 else 0

theorem split (v : Base d) : v = ∑ i, v i • axis i := by
  funext k
  simp [Finset.sum_apply,axis]

theorem axis_char (g : Inertia d) (i : Fin d) :
    baseAct g (axis i) = coeff g i • axis i := by
  funext k
  by_cases e : k = i <;> simp [baseAct,axis,e]

theorem single_inj : Function.Injective (single (d := d)) := by
  intro i j eq
  exact (single_label i j).mp (by rw [eq,single_label])

theorem nextRank (d : ℕ) : finrank ℂ (E d 1) = d := by
  rw [dimension,combRank,Nat.add_sub_cancel]
  induction d with
  | zero => rfl
  | succ d ih => rw [choose,choose,ih]

/-- At a comb origin, the first derivative after evaluation on the top
line has the normalized inertia representation as target. -/
theorem differential (ne : w.val.val ≠ 1)
    (T : Base d →ₗ[ℂ] Fiber d)
    (equiv : ∀ g x, T (baseAct g x) = rotate g (T x))
    (hits : ∀ i, T (axis i) ≠ 0) :
    Function.Injective T ∧ LinearMap.range T = E d 1 := by
  have diag (i : Fin d) : T (axis i) = T (axis i) (single i) • ket (single i) := by
    apply line w ne
    rw [joint,Hodge.Splitting.criterion]
    intro k
    rw [← equiv,axis_char,map_smul,phase_single]
  have nz (i : Fin d) : T (axis i) (single i) ≠ 0 := by
    intro e
    have h := diag i
    rw [e,zero_smul] at h
    exact hits i h
  have expand (x : Base d) : T x = ∑ i, x i • T (axis i) := by
    conv => lhs; rw [split x]
    simp [map_sum]
  have eval (x : Base d) (i : Fin d) : T x (single i) = x i * T (axis i) (single i) := by
    rw [expand x,Finset.sum_apply,Finset.sum_eq_single_of_mem i (Finset.mem_univ i)]
    · rfl
    intro k _ ne'
    have h : single i ≠ single k := fun e => ne' (single_inj e.symm)
    rw [diag k]
    simp [ket,h]
  have inj : Function.Injective T := by
    intro x y h
    funext i
    have e := congrFun h (single i)
    rw [eval x i,eval y i] at e
    exact mul_right_cancel₀ (nz i) e
  refine ⟨inj,Submodule.eq_of_le_of_finrank_eq ?_ ?_⟩
  · rintro _ ⟨x,rfl⟩
    rw [expand]
    apply Submodule.sum_mem
    intro i _
    rw [diag i]
    apply Submodule.smul_mem
    apply Submodule.smul_mem
    intro a h
    exact ite_eq_right (show a ≠ single i from fun e => h (e.symm ▸ single_grade i))
  · rw [LinearMap.finrank_range_of_inj inj,finrank_pi,Fintype.card_fin,nextRank]

/-- The two comb channels differ in a single internal edge. Since both
are admissible the four other edges there must all be τ. -/
def Lower (a b : Ch d) : Prop :=
  ∃ u v : List Bool, a.val = u ++ true :: v ∧ b.val = u ++ false :: v

private theorem front (n : ℕ) (xs : List Bool) :
    separated true (List.replicate n true ++ xs) = separated true xs := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,separated,ih]

private theorem relax (xs : List Bool) (v : separated false xs) : separated true xs := by
  cases xs with
  | nil => rfl
  | cons x xs =>
    simp only [separated,Bool.and_eq_true_iff] at v ⊢
    exact ⟨rfl,v.2⟩

theorem type_value (p : Ch d → ℚ) (localGap : ∀ a b, Lower a b → p b = p a - 1)
    (x : Ch d) : p x = p (top d) - (vacua x.val : ℚ) := by
  have go (xs : List Bool) (n : ℕ) (b : Ch d)
      (eq : b.val = List.replicate n true ++ xs) :
      p b = p (top d) - (vacua xs : ℚ) := by
    induction xs generalizing n b with
    | nil =>
      have size := ((mem _).mp b.property).1
      simp [eq] at size
      have bt : b = top d := Subtype.ext (by simpa [top, size] using eq)
      simp [bt,vacua]
    | cons a xs ih =>
      have cat : List.replicate (n+1) true ++ xs = List.replicate n true ++ true :: xs := by
        rw [List.replicate_add,List.append_assoc]
        rfl
      cases a with
      | true => simpa [vacua] using ih (n+1) b (eq.trans cat.symm)
      | false =>
        obtain ⟨size,ha⟩ := (mem _).mp b.property
        rw [eq,front,separated] at ha
        simp only [eq,List.length_append,List.length_cons] at size
        let c : Ch d := ⟨List.replicate n true ++ true :: xs,(mem _).mpr
          ⟨by simpa only [List.length_append,List.length_cons] using size,by rw [front,separated,Bool.and_eq_true_iff]; exact ⟨rfl,relax xs (Bool.and_eq_true_iff.mp ha).2⟩⟩⟩
        have step := localGap c b ⟨_,_,rfl,eq⟩
        rw [step,ih (n+1) c cat.symm]
        simp [vacua]
        ring
  exact go x.val 0 x rfl

theorem ket_expand (x : Fiber d) : x = ∑ a, x a • ket a := by
  funext k
  simp [Finset.sum_apply,ket]

variable {J : Type} [Fintype J]

theorem grades_forced (ne : w.val.val ≠ 1)
    (P : Hodge.Splitting J (Fiber d)) (degree : J → ℚ) (inj : Function.Injective degree)
    (pres : ∀ i j v, rotate (generator w i) (P.proj j v) = P.proj j (rotate (generator w i) v))
    (gap : ∀ a b, Lower a b → ∀ j k, P.proj j (ket a) = ket a → P.proj k (ket b) = ket b →
      degree k = degree j - 1) :
    ∃ first : J, P.proj first (ket (top d)) = ket (top d) ∧
      ∀ j : J, ∀ n : ℕ, degree j = degree first - n → LinearMap.range (P.proj j) = E d n := by
  choose f hf using fun a : Ch d => (one_type w ne a P pres).exists
  have fix (a : Ch d) := hf a _ (ket_joint w a)
  have step (a b : Ch d) (h : Lower a b) := gap a b h _ _ (fix a) (fix b)
  have gr := type_value (fun a => degree (f a)) step
  refine ⟨f (top d),fix _,?_⟩
  intro j n hn
  have criterion (a : Ch d) : f a = j ↔ vacua a.val = n := by
    rw [← inj.eq_iff,gr,hn]
    simp
  apply le_antisymm
  · rintro _ ⟨v,rfl⟩
    rw [ket_expand v,map_sum]
    apply Submodule.sum_mem
    intro a _
    rw [map_smul]
    apply Submodule.smul_mem
    by_cases h : f a = j
    · rw [← h,fix]
      intro b hb
      exact ite_eq_right (show b ≠ a by rintro rfl; exact hb ((criterion _).mp h))
    rw [← fix a,P.disjoint _ _ (Ne.symm h)]
    exact Submodule.zero_mem _
  · intro v hv
    rw [ket_expand v]
    apply Submodule.sum_mem
    intro a _
    by_cases h : vacua a.val = n
    · apply Submodule.smul_mem
      exact ⟨ket a,by rw [← (criterion a).mpr h,fix]⟩
    rw [hv a h,zero_smul]
    exact Submodule.zero_mem _

theorem stabilizer (g : Inertia d) (s : Base d) :
    baseAct g s = s ↔ ∀ i, s i = 0 ∨ g i = 1 := by
  constructor
  · intro h i
    by_cases hi : s i = 0
    · exact Or.inl hi
    right
    apply Subtype.ext
    apply Units.ext
    exact mul_right_cancel₀ hi ((congrFun h i).trans (one_mul _).symm)
  · intro h
    funext i
    rcases h i with e|e <;> simp [baseAct,coeff,e]

theorem chartIso (ne : w.val.val ≠ 1)
    (P : Hodge.Splitting J (Fiber d)) (degree : J → ℚ) (inj : Function.Injective degree)
    (pres : ∀ i j v, rotate (generator w i) (P.proj j v) = P.proj j (rotate (generator w i) v))
    (gap : ∀ a b, Lower a b → ∀ j k, P.proj j (ket a) = ket a → P.proj k (ket b) = ket b →
      degree k = degree j - 1)
    (T : Base d →ₗ[ℂ] Fiber d)
    (equiv : ∀ g x, T (baseAct g x) = rotate g (T x))
    (hits : ∀ i, T (axis i) ≠ 0) (edge : Fin d) :
    ∃ first next : J, degree next = degree first - 1 ∧
      finrank ℂ (LinearMap.range (P.proj first)) = 1 ∧
      ∃ e : Base d ≃ₗ[ℂ] LinearMap.range (P.proj next), ∀ x, (e x).val = T x := by
  obtain ⟨first,ht,h⟩ := grades_forced w ne P degree inj pres gap
  obtain ⟨next,q⟩ := (one_type w ne (single edge) P pres).exists
  have a : Lower (top d) (single edge) := by
    refine ⟨List.replicate edge.val true, List.replicate (d - (edge.val+1)) true,?_,rfl⟩
    change List.replicate d true = _
    rw [← List.replicate_succ,← List.replicate_add]
    congr 1; omega
  have k := gap _ _ a first next ht (q _ (ket_joint w _))
  refine ⟨first,next,k,?_,?_⟩
  · rw [h first 0 (by simp), dimension, combRank,choose]
  · obtain ⟨mono,onto⟩ := differential w ne T equiv hits
    have e : LinearMap.range (P.proj next) = LinearMap.range T :=
      (h next 1 (by simpa using k)).trans onto.symm
    rw [e]
    exact ⟨LinearEquiv.ofInjective T mono,fun _ => rfl⟩


/-- The named-node summand upon allowing precisely edge i to smooth.
No global flat choice of tail lines is used. -/
abbrev partialJoint (a : Ch d) (i : Fin d) :=
  Hodge.Splitting.joint
    (fun k : {k : Fin d // k ≠ i} => rotate (generator w k.val))
    (fun k => phase (generator w k.val) a)

theorem cut (a : Ch d) (i : Fin d) (v : Fiber d) (ne : w.val.val ≠ 1) :
    v ∈ partialJoint w a i ↔
      ∀ b, v b ≠ 0 → ∀ k, k ≠ i → label b k = label a k := by
  rw [partialJoint,Hodge.Splitting.criterion]
  constructor
  · intro h b hb k hk
    have e := congrFun (h ⟨k,hk⟩) b
    change phase (generator w k) b * v b = phase (generator w k) a * v b at e
    have e' := mul_right_cancel₀ hb e
    rw [generator_phase,generator_phase] at e'
    cases p : label b k <;> cases q : label a k <;> simp [p,q,ne,Ne.symm ne] at e' ⊢
  · intro h k
    funext b
    change phase (generator w k.val) b * v b = phase (generator w k.val) a * v b
    by_cases e : v b = 0
    · simp [e]
    rw [generator_phase,generator_phase,h b e k.val k.property]

theorem lowerEdge {a b : Ch d} (step : Lower a b) :
    ∃ i, label a i = true ∧ label b i = false ∧ ∀ k, k ≠ i → label a k = label b k := by
  obtain ⟨u,v,ea,eb⟩ := step
  have ha := ((mem _).mp a.property).1
  rw [ea,List.length_append,List.length_cons] at ha
  let i : Fin d := ⟨u.length,by omega⟩
  have left (k : Fin d) : label a k = (u ++ true :: v)[k.val]'(by simp; omega) := by
    unfold label
    simp [ea]
  have right (k : Fin d) : label b k = (u ++ false :: v)[k.val]'(by simp; omega) := by
    unfold label
    simp [eb]
  refine ⟨i,?_,?_,?_⟩
  · rw [left,List.getElem_append_right (show u.length ≤ i.val from le_rfl)]
    simp [i]
  · rw [right,List.getElem_append_right (show u.length ≤ i.val from le_rfl)]
    simp [i]
  · intro k hk
    rw [left,right]
    rcases lt_or_ge k.val u.length with h|h
    · rw [List.getElem_append_left h,List.getElem_append_left h]
    · rw [List.getElem_append_right h,List.getElem_append_right h]
      have hi : i.val = u.length := rfl
      obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (show k.val - u.length ≠ 0 by omega)
      simp [hn]

theorem pairSpace (ne : w.val.val ≠ 1) {a b : Ch d} {i : Fin d}
    (hi : label a i = true) (lo : label b i = false)
    (agree : ∀ k, k ≠ i → label a k = label b k) (v : Fiber d) :
    v ∈ partialJoint w a i ↔ v = v a • ket a + v b • ket b := by
  have diff : a ≠ b := by intro e; rw [e,lo] at hi; contradiction
  rw [cut w a i v ne]
  constructor
  · intro h
    funext c
    by_cases ca : c = a
    · simp [ca,ket,diff]
    by_cases cb : c = b
    · simp [cb,ket,Ne.symm diff]
    simp only [Pi.add_apply,Pi.smul_apply,ket,ite_eq_right ca,ite_eq_right cb,smul_zero,add_zero]
    by_contra nz
    cases l : label c i with
    | true =>
      apply ca
      apply distinguish
      intro k
      by_cases e : k = i
      · rw [e,l,hi]
      exact h c nz k e
    | false =>
      apply cb
      apply distinguish
      intro k
      by_cases e : k = i
      · rw [e,l,lo]
      exact (h c nz k e).trans (agree k e)
  · intro h c nz k hk
    by_cases ca : c = a
    · rw [ca]
    by_cases cb : c = b
    · rw [cb,agree _ hk]
    exact (nz (by simpa [ket,ca,cb] using congrFun h c)).elim

/-- The two prescribed lines span the entire fixed-node summand, with
no other multiplicity. Its rank refers to the submodule of the full
fusion space, not a formal count of the two completions. -/
theorem movingRank (ne : w.val.val ≠ 1) {a b : Ch d} (step : Lower a b) :
    ∃ i, label a i = true ∧ label b i = false ∧
      (∀ v, v ∈ partialJoint w a i ↔ v = v a • ket a + v b • ket b) ∧
      finrank ℂ (partialJoint w a i) = 2 := by
  obtain ⟨i,hi,lo,agree⟩ := lowerEdge step
  have diff : a ≠ b := by intro e; rw [e,lo] at hi; contradiction
  have h := pairSpace w ne hi lo agree
  refine ⟨i,hi,lo,h,?_⟩
  let read : partialJoint w a i →ₗ[ℂ] ℂ × ℂ :=
    { toFun := fun x => (x.val a,x.val b)
      map_add' := by intros; rfl
      map_smul' := by intros; rfl }
  have bij : Function.Bijective read := by
    constructor
    · intro x y eq
      have ex : x.val a = y.val a := congrArg Prod.fst eq
      have ey : x.val b = y.val b := congrArg Prod.snd eq
      apply Subtype.ext
      exact ((h _).mp x.property).trans (by rw [ex,ey]; exact ((h _).mp y.property).symm)
    · rintro ⟨r,s⟩
      let v : Fiber d := r • ket a + s • ket b
      have va : v a = r := by simp [v,ket,diff]
      have vb : v b = s := by simp [v,ket,Ne.symm diff]
      have hv : v ∈ partialJoint w a i := (h _).mpr (by rw [va,vb])
      exact ⟨⟨v,hv⟩,Prod.ext va vb⟩
  rw [(LinearEquiv.ofBijective read bij).finrank_eq,finrank_prod,finrank_self]

#print axioms cut
#print axioms lowerEdge
#print axioms pairSpace
#print axioms movingRank
#print axioms coarse_invariant
#print axioms total_one
#print axioms total_mul
#print axioms faithful
#print axioms line
#print axioms one_type
#print axioms dimension
#print axioms fiberRanks
#print axioms coarse_orbit
#print axioms stabilizer
#print axioms differential
#print axioms type_value
#print axioms grades_forced
#print axioms chartIso
end Fibers
