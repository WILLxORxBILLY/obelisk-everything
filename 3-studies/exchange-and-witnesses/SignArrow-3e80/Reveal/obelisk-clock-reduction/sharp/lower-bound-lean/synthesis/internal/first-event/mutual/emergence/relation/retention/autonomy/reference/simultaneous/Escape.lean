namespace Escape
open Pulse RefFrame RationalPorts Obelisk.One Synchrony
noncomputable section

def next (x : ℚ) := (5*x-12)/(5-2*x)
def value : ℕ → ℚ
  | 0 => 0
  | n+1 => next (value n)
theorem compute (x : ℚ) (d : 5-2*x ≠ 0) : p.val (some x) = some (next x) := by
  rw [applyP,Unlabelled.arithmetic (some 2)]
  have n : 2*x-2-3 ≠ 0 := by intro z;apply d;linarith
  simp [Unlabelled.turn,n,affine,next]
  rw [show 2*x-2-3 = -(5-2*x) by ring]
  field_simp
  ring

theorem below (n : ℕ) : value n ≤ 0 := by
  induction n with
  | zero => exact le_refl _
  | succ n h =>
    rw [value,next]
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
theorem inc {x y : ℚ} (u : x<y) (v : y≤0) : next x < next y := by
  unfold next
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith
theorem descent : StrictAnti value := by
  apply strictAnti_nat_of_succ_lt
  intro n
  induction n with
  | zero => norm_num [value,next]
  | succ n h => exact inc h (below _)

-- Powers here move along equal-reading chains, not along the physical evolution.
def run : ℕ → motion
  | 0 => identity op
  | n+1 => Orbit.act p (run n)
theorem step (n : ℕ) (x : Pt) : (run (n+1)).val x=p.val ((run n).val x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n h => exact h (p.val x)
theorem atZero (n : ℕ) : (run n).val (some 0)=some (value n) := by
  induction n with
  | zero => rfl
  | succ n h => rw [step,h,compute _ (by linarith [below n])];rfl
theorem injective : Function.Injective run := by
  intro a b k
  have e := atZero a
  rw [k,atZero] at e
  exact descent.injective (Option.some.inj e.symm)
theorem links (e : motion) (n : ℕ) : Orbit.Chain menu e (join (run n) e) := by
  induction n with
  | zero =>
    have k : join (run 0) e=e := RefFrame.ext fun _ => rfl
    rw [k];exact .stay _
  | succ n ih =>
    have k : join (run (n+1)) e=Orbit.act p (join (run n) e) := RefFrame.ext fun _ => rfl
    rw [k];exact ih.glue (Orbit.edge _ _)

theorem noFinite {Y : Type} [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => (Orbit.cls menu e,tag e)) id := by
  rw [Orbit.price]
  intro d
  let z := fun n => join (run n) (identity op)
  have i : Function.Injective (tag ∘ z) :=
    fun a b k => injective ((Tandem.cancel _).mp
      (d _ _ ((links _ a).back.glue (links _ b)) k))
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ
theorem precise :
    (∀ (Y : Type) [Finite Y] (tag : motion → Y),
      ¬Return.solve (fun e => (Orbit.cls menu e,tag e)) id) ∧
    ∃ tag : motion → ℕ, Return.solve (fun e => (Orbit.cls menu e,tag e)) id :=
  ⟨fun _ _ tag => noFinite tag, Orbit.countable _⟩

theorem noRoot (x : ℚ) : x^2 ≠ 6 := by
  intro h
  have y : (x.num:ℚ)^2=6*(x.den:ℚ)^2 := by
    have e : (x.den:ℚ) ≠ 0 := by exact_mod_cast x.den_ne_zero
    have l : ((x.num:ℚ)/x.den)^2=6 := by rw [Rat.num_div_den,h]
    rw [div_pow] at l
    exact (div_eq_iff (pow_ne_zero _ e)).mp l
  have j : x.num^2=6*(x.den:ℤ)^2 := by exact_mod_cast y
  have w : x.num.natAbs^2=6*x.den^2 := by
    simpa [Int.natAbs_pow,Int.natAbs_mul] using congrArg Int.natAbs j
  have a : 2 ∣ x.num.natAbs := Nat.prime_two.dvd_of_dvd_pow (n:=2) (by omega)
  obtain ⟨m,u⟩ := a
  rw [u] at w
  have g : 4*m^2=6*x.den^2 := by rw [← w];ring
  have b : 2 ∣ x.den := Nat.prime_two.dvd_of_dvd_pow (n:=2) (by omega)
  exact Nat.not_coprime_of_dvd_of_dvd (d:=2) (by decide) ⟨m,u⟩ b x.reduced

theorem noPoint (x : Pt) : ¬shared menu x := by
  rw [menu,Orbit.options,Spectrum.common]
  intro t
  cases x with
  | none =>
    have w : p.val none = some (-5/2) := by
      rw [applyP,Unlabelled.arithmetic (some 2)]
      norm_num [Unlabelled.turn,affine]
    rw [w] at t;contradiction
  | some x =>
    by_cases d : 5-2*x=0
    · have e : x=5/2 := by linarith
      subst x
      rw [applyP,Unlabelled.arithmetic (some 2)] at t
      norm_num [Unlabelled.turn,pole] at t
    · rw [compute _ d] at t
      have k := (div_eq_iff d).mp (Option.some.inj t)
      exact noRoot x (by nlinarith)
end
end Escape
