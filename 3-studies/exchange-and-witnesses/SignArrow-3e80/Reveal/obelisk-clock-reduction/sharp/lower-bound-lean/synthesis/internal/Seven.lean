import Ports
open Module ConfinementClock ConfinementClock.ClockDevice Fabric Monitor SwitchRecord
open scoped InnerProductSpace
noncomputable section
namespace Seven
abbrev Q := Fin 7
def step7 (s : Q) (b : Bool) : Q :=
  if b then ![2,3,2,6,5,5,3] s else ![1,1,4,5,6,5,4] s
def read7 (s : Q) : Bool := decide (s ≠ 5)
def code (b : Bool) (s : State) : Q :=
  match s with
  | (true,true) => if b then 2 else 1
  | (true,false) => if b then 3 else 4
  | (false,true) => 6
  | (false,false) => 5
def live (l : List Bool) := l.foldl step7 0
theorem quotient : ∀ b c s, step7 (code b s) c = code c (update s (c != b)) := by decide +kernel
lemma simulation (b : Bool) (s : State) (l : List Bool) :
    read7 (l.foldl step7 (code b s)) = read (run s (changes b l)) := by
  induction l generalizing b s with
  | nil => exact (by decide +kernel : ∀ b s, read7 (code b s) = read s) b s
  | cons c l ih =>
    rw [List.foldl_cons,quotient,changes]
    exact ih _ _
theorem online (l : List Bool) : read7 (live l) = read (run init (signals l)) := by
  cases l with
  | nil => rfl
  | cons b l =>
    change read7 (l.foldl step7 (step7 0 b)) = _
    rw [(by decide +kernel : ∀ b, step7 0 b = code b init) b]
    exact simulation b init l
theorem monitor (l : List Bool) : read7 (live l) = true ↔ covered l := by
  rw [online,visibility]
def words : Q → List Bool :=
  ![[],[false],[true],[false,true],[true,false],[false,true,false],[false,true,true]]
theorem reached : ∀ s, live (words s) = s := by decide +kernel
def tails : Fin 5 → List Bool := ![[],[false],[true],[false,true],[true,false]]
def answers (s : Q) (i : Fin 5) := read7 ((tails i).foldl step7 s)
lemma distinguish : ∀ s t : Q, s ≠ t → ∃ i, answers s i ≠ answers t i := by
  decide +kernel
theorem repair {R : Type} (tag : Q → R) :
    (∃ decode : {y // ∃ x, tag x = y} → (Fin 5 → Bool),
      ∀ x, decode ⟨tag x,x,rfl⟩ = answers x) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,fun h x y e => congrArg answers (h e)⟩
  intro h s t e
  by_contra a
  obtain ⟨i,f⟩ := distinguish s t a
  exact f (congrFun (h s t e) i)
theorem onDevice {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
    [FiniteDimensional ℂ X] {d : ℕ} (M : ClockDevice X d) (n : ℕ) :
    Exact M n (Monitor.path M : Word n → Op X) (fun v => !(read7 (live (List.ofFn v)))) := by
  simp only [online]
  exact attain M n
variable {Y Z : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
variable {I T K : Type} [Fintype I] [Fintype K]
-- A mixed memory is given by an ensemble of subnormalised vectors.
-- Each suffix pulls back to two linear branches, including any extra environment.
structure Readable (g : I → T → Bool) (rho : I → K → Y) (D : T → Bool → Y →ₗ[ℂ] Z) : Prop where
  unit : ∀ s, (∑ k, ‖rho s k‖^2) = 1
  iso : ∀ t x y, ⟪D t false x,D t false y⟫_ℂ + ⟪D t true x,D t true y⟫_ℂ = ⟪x,y⟫_ℂ
  exactBit : ∀ s t, (∑ k, ‖D t (!(g s t)) (rho s k)‖^2) = 0
theorem dimension [FiniteDimensional ℂ Y] {g : I → T → Bool} {rho : I → K → Y}
    {D : T → Bool → Y →ₗ[ℂ] Z} (h : Readable g rho D)
    (dist : ∀ i j, i ≠ j → ∃ t, g i t ≠ g j t) :
    Fintype.card I ≤ finrank ℂ Y := by
  have nz (i : I) : ∃ k, rho i k ≠ 0 := by
    by_contra! e
    have f := h.unit i
    simp [e] at f
  choose k hk using nz
  have z (i : I) (t : T) : D t (!(g i t)) (rho i (k i)) = 0 := by
    have e := (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp (h.exactBit i t)
    simpa using e (k i) (Finset.mem_univ _)
  have ort : Pairwise (fun i j => ⟪rho i (k i),rho j (k j)⟫_ℂ = 0) := by
    intro i j ne
    obtain ⟨t,e⟩ := dist i j ne
    have a := z i t
    have b := z j t
    rw [← h.iso t]
    cases hi : g i t <;> cases hj : g j t <;> simp [hi,hj] at e a b <;> simp [a,b]
  exact (linearIndependent_of_ne_zero_of_inner_eq_zero hk ort).fintype_card_le_finrank
theorem seven [FiniteDimensional ℂ Y] {rho : Q → K → Y} {D : Fin 5 → Bool → Y →ₗ[ℂ] Z}
    (h : Readable answers rho D) : 7 ≤ finrank ℂ Y := by
  simpa [Q] using dimension h distinguish
def mask (g : I → T → Bool) (t : T) (b : Bool) :
    EuclideanSpace ℂ I →ₗ[ℂ] EuclideanSpace ℂ I where
  toFun x := WithLp.toLp 2 fun i => if g i t = b then x i else 0
  map_add' x y := by
    ext i
    change (if g i t = b then x i + y i else 0) =
      (if g i t = b then x i else 0) + (if g i t = b then y i else 0)
    split <;> simp
  map_smul' r x := by
    ext i
    change (if g i t = b then r * x i else 0) = r * (if g i t = b then x i else 0)
    split <;> simp
def basis [DecidableEq I] (i : I) (_ : Unit) : EuclideanSpace ℂ I := EuclideanSpace.single i 1
theorem attains [DecidableEq I] (g : I → T → Bool) : Readable g basis (mask g) := by
  constructor
  · intro i;simp [basis]
  · intro t x y
    simp only [PiLp.inner_apply,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    cases e : g i t <;> simp [mask,e]
  · intro s t
    have z (k : Unit) : mask g t (!(g s t)) (basis s k) = 0 := by
      ext i
      by_cases h : i = s
      · subst i;cases e : g s t <;> simp [mask,e]
      · simp [mask,basis,h]
    simp [z]
theorem minimum :
    (Readable answers basis (mask answers) ∧ finrank ℂ (EuclideanSpace ℂ Q) = 7) ∧
    (∀ (Y : Type) [NormedAddCommGroup Y] [InnerProductSpace ℂ Y] [FiniteDimensional ℂ Y]
      (Z : Type) [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
      (K : Type) [Fintype K] (rho : Q → K → Y) (D : Fin 5 → Bool → Y →ₗ[ℂ] Z),
      Readable answers rho D → 7 ≤ finrank ℂ Y) := by
  exact ⟨⟨attains _,by simp [Q]⟩, fun _ _ _ _ _ _ _ _ _ _ _ => seven⟩
def switchTests (s : State) (j : Fin 3) :=
  ![(SwitchRecord.tests s).1,(SwitchRecord.tests s).2.1,(SwitchRecord.tests s).2.2] j
theorem switches [FiniteDimensional ℂ Y] {rho : State → K → Y}
    {D : Fin 3 → Bool → Y →ₗ[ℂ] Z} (h : Readable switchTests rho D) : 4 ≤ finrank ℂ Y := by
  have d : ∀ i j, i ≠ j → ∃ t, switchTests i t ≠ switchTests j t := by decide +kernel
  simpa [State] using dimension h d
#print axioms quotient
#print axioms simulation
#print axioms online
#print axioms monitor
#print axioms reached
#print axioms distinguish
#print axioms repair
#print axioms onDevice
#print axioms dimension
#print axioms seven
#print axioms attains
#print axioms minimum
#print axioms switches
