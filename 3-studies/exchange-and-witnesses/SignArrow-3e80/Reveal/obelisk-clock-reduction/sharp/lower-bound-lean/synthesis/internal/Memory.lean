import Fabric
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric SwitchRecord
open scoped InnerProductSpace
noncomputable section
namespace Monitor
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
lemma ports (b : Bool) (x y : X) : ⟪M.T b x,M.T (!b) y⟫_ℂ = 0 := by
  rw [← M.sum x,← M.sum y,map_sum,map_sum,sum_inner]
  apply Finset.sum_eq_zero
  intro i _
  rw [inner_sum]
  apply Finset.sum_eq_zero
  intro j _
  have l : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  have r : M.P j (M.P j y) = M.P j y := by simp [M.orth]
  by_cases u : i = j
  · exact M.orthLoc (M.loc l b) (M.loc r (!b))
      ((by decide +kernel : ∀ i j b, i = j → step i b ≠ step j (!b)) i j b u)
  obtain ⟨a,ha,ea,za⟩ := M.liftMove l b
  obtain ⟨c,hc,ec,zc⟩ := M.liftMove r (!b)
  have q := (M.iso a c).trans (M.orthLoc ha hc u)
  rwa [M.split b a,M.split (!b) c,za,zc,add_zero,add_zero,ea,ec] at q
lemma singleStep (x y : X) :
    ⟪M.T true x,M.T true y⟫_ℂ + ⟪M.T false x,M.T false y⟫_ℂ = ⟪x,y⟫_ℂ := by
  have q := M.iso x y
  rw [M.split true x,M.split true y,inner_add_left,inner_add_right,inner_add_right,
    ports M true x y,add_zero] at q
  have h : ⟪M.T false x,M.T true y⟫_ℂ = 0 := ports M false x y
  simpa only [Bool.not_true,h,zero_add] using q
def path (v : Word n) := M.K (List.ofFn v)
def escape (v : Word n) := !(read (run init (signals (List.ofFn v))))
lemma reads (v : Word n) : escape v = true ↔ ¬covered (List.ofFn v) := by
  simp [escape,← visibility]
lemma generated (v : Word n) (b : Bool) (x : X) :
    M.K (List.ofFn v ++ [b]) x = M.T b (path M v x) := M.appendMove _ _ _
lemma isometry (n : ℕ) (x y : X) :
    ∑ w : Word n, ⟪path M w x,path M w y⟫_ℂ = ⟪x,y⟫_ℂ := by
  induction n generalizing x y with
  | zero => simp [Word,path,K]
  | succ n ih =>
    rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (n+1) => Bool)),Fintype.sum_prod_type]
    have h (b : Bool) (v : Word n) :
        List.ofFn ((Fin.consEquiv (fun _ : Fin (n+1) => Bool)) (b,v)) = b :: List.ofFn v := by
      rw [List.ofFn_succ];simp [Fin.consEquiv]
    simp only [path,h,cons]
    unfold path at ih
    simp only [ih,Fintype.sum_bool]
    exact singleStep M x y
variable {J : Type} [Fintype J]
def gram (B : J → Op X) (x p y q : X) : ℂ :=
  ∑ j, ⟪⟪p,B j x⟫_ℂ,⟪q,B j y⟫_ℂ⟫_ℂ
def select (B : J → Op X) (tag : J → Bool) (accept : Bool → Bool) (j : J) : Op X :=
  if accept (tag j) then B j else 0
structure Exact (n : ℕ) (B : J → Op X) (tag : J → Bool) : Prop where
  pure : ∀ x y, ∑ j, ⟪B j x,B j y⟫_ℂ = ⟪x,y⟫_ℂ
  future : ∀ (accept : Bool → Bool) (x p y q : X),
    gram (select B tag accept) x p y q =
      gram (select (path M : Word n → Op X) escape accept) x p y q
theorem attain (n : ℕ) : Exact M n (path M : Word n → Op X) escape :=
  ⟨isometry M n,fun _ _ _ _ _ => rfl⟩
theorem nativeEffect (n : ℕ) :
    ∑ v : Word n, star (select (path M) escape (_root_.id) v) * select (path M) escape (_root_.id) v =
      M.effect n covered := by
  classical
  unfold effect ClockDevice.tests
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro w _
  by_cases h : escape w = true
  · simp [select,h,path,(reads w).mp h]
  · have c : covered (List.ofFn w) := by by_contra e;exact h ((reads w).mpr e)
    simp [select,h,c]
theorem ignore {B : J → Op X} {tag : J → Bool} (h : Exact M n B tag) (x p y q : X) :
    gram B x p y q = gram (path M : Word n → Op X) x p y q := by
  simpa [gram,select] using h.future (fun _ => true) x p y q
theorem continuation {B : J → Op X} {tag : J → Bool} (h : Exact M n B tag)
    (f : Bool → Bool) (A : Op X) (x p y q : X) :
    gram (fun j => A * select B tag f j) x p y q =
      gram (fun w : Word n => A * select (path M) escape f w) x p y q := by
  simpa only [gram,mul_apply_eq_comp,adjoint_inner_left] using
    h.future f x (A.adjoint p) y (A.adjoint q)
lemma count {n : ℕ} (z : Word n → EuclideanSpace ℂ J)
    (h : ∀ w v, ⟪z w,z v⟫_ℂ = if w = v then 1 else 0) :
    2^n ≤ Fintype.card J := by
  have nz (w : Word n) : z w ≠ 0 := by
    intro e
    have t := h w w
    simp [e] at t
  have li : LinearIndependent ℂ z :=
    linearIndependent_of_ne_zero_of_inner_eq_zero nz (fun i j e => by dsimp only;rw [h,ite_eq_right e])
  simpa [Word,Fintype.card_fun] using li.fintype_card_le_finrank
lemma basisGram (w v : Word n) :
    (∑ t : Word n, ⟪(if w = t then 1 else 0 : ℂ),(if v = t then 1 else 0 : ℂ)⟫_ℂ) =
      if w = v then 1 else 0 := by
  rw [Finset.sum_eq_single w]
  · by_cases h : w = v <;> simp [h,Ne.symm]
  · intro b _ ne;simp [Ne.symm ne]
  · simp
theorem forced {B : J → Op (H n)} {tag : J → Bool} (h : Exact (model n) n B tag) :
    2^n ≤ Fintype.card J := by
  let z : Word n → EuclideanSpace ℂ J := fun w =>
    WithLp.toLp 2 fun j => ⟪ket (finish w),B j (ket (start w))⟫_ℂ
  apply count z
  intro w v
  rw [PiLp.inner_apply]
  change gram B (ket (start w)) (ket (finish w)) (ket (start v)) (ket (finish v)) = _
  rw [ignore _ h]
  simp only [gram,path,delta]
  exact basisGram w v
theorem sharp (n : ℕ) :
    (∀ (X : Type) [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
        (d : ℕ) (M : ClockDevice X d),
      ∃ (B : Word n → Op X) (tag : Word n → Bool), Exact M n B tag ∧
        Fintype.card (Word n) = 2^n) ∧
    (∀ (J : Type) [Fintype J] (B : J → Op (H n)) (tag : J → Bool),
      Exact (model n) n B tag → 2^n ≤ Fintype.card J) := by
  constructor
  · intro X _ _ _ d M
    exact ⟨path M,escape,attain M n,by simp [Word]⟩
  · intro J _ B tag h;exact forced h
#print axioms ports
#print axioms singleStep
#print axioms reads
#print axioms generated
#print axioms isometry
#print axioms attain
#print axioms nativeEffect
#print axioms ignore
#print axioms continuation
#print axioms count
#print axioms basisGram
#print axioms forced
#print axioms sharp
