import Converge
/- The actual comb germ on the repository's graded Fibonacci fiber.
g is the constant per-vacuum normalization, not a choice of series. -/
noncomputable section
set_option autoImplicit false
namespace CombLine
open Fibers Grading Filter Topology Radial
variable {d : ℕ}

def path : Bool → List Bool → ℕ → Bool
  | a, _, 0 => !a
  | _, [], _+1 => false
  | _, b::xs, n+1 => path b xs n

theorem valid (a : Bool) (xs : List Bool) (h : Grading.separated a xs = true) :
    Radial.separated (path a xs) xs.length := by
  induction xs generalizing a with
  | nil =>
    intro n hn
    have e : n = 0 := by simpa using hn
    simp [e,path]
  | cons b xs ih =>
    simp only [Grading.separated,Bool.and_eq_true] at h
    intro n hn
    cases n with
    | zero => cases a <;> cases b <;> simp_all [path]
    | succ n => exact ih b h.2 n (Nat.le_of_succ_le_succ hn)

def bits (a : Ch d) := path true a.val
theorem legal (a : Ch d) : Radial.separated (bits a) d := by
  obtain ⟨l,h⟩ := (Fibers.mem _).mp a.property
  have p := valid _ _ h
  rw [l] at p
  exact p
theorem start (a : Ch d) : bits a 0 = false := by simp [bits,path]

theorem readPath (a : Bool) (xs : List Bool) (j : ℕ) :
    path a xs (j+1) = !(xs[j]?).getD true := by
  induction xs generalizing a j with
  | nil => simp [path]
  | cons b xs ih =>
    cases j with
    | zero => simp [path]
    | succ j => simpa [path] using ih b j

theorem labelAt (a : Ch d) (i : Fin d) : bits a (i.val+1) = !label a i := by
  have e : i.val < a.val.length := by rw [((Fibers.mem _).mp a.property).1]; exact i.isLt
  simp [bits,readPath,List.getElem?_eq_getElem e,label]
theorem finish (a : Ch d) : bits a (d+1) = false := by
  simp [bits,readPath,List.getElem?_eq_none (((Fibers.mem _).mp a.property).1.le)]

def regular (a : Ch d) : Series d :=
  Classical.choose (solution (bits a) (legal a)).exists

theorem equations (a : Ch d) :
    regular a 0 = 1 ∧ ∀ i m, L (bits a) 0 i (regular a) m = 0 :=
  Classical.choose_spec (solution (bits a) (legal a)).exists

theorem allSites (a : Ch d) :
    (∀ i, A (bits a) 0 i (regular a) = 0) ∧
    nullTwo (bits a) (regular a) = 0 ∧ nullThree (bits a) (regular a) = 0 := by
  have g (i : Site d) : A (bits a) 0 i (regular a) = 0 := by
    funext m
    simp [A,legalAction _ (start a) (legal a),(equations a).2]
  exact ⟨g,origin _ (start a) (legal a) _ g⟩

theorem controlled (a : Ch d) : Capped (regular a) :=
  coefficient (bits a) _ (equations a).1 (equations a).2

def F (g : ℂ) (x : Base d) : Fiber d :=
  fun a => g ^ vacua a.val * (series (regular a)).sum x
def vector (g : ℂ) (s : Base d) : Fiber d := Primary.value (F g) s
def chart (g : ℂ) (s : Base d) : Fiber d := (vector g s (top d))⁻¹ • vector g s

theorem equiv (g : ℂ) (s : Base d) (u : Inertia d) :
    rotate u (vector g s) = vector g (baseAct u s) := Primary.equiv _ _ _

theorem hol (g : ℂ) (s : Base d) (h : (rate d:ℝ)*‖coarse s‖ < 1) :
    AnalyticAt ℂ (vector g) s := by
  apply Primary.hol
  apply AnalyticAt.pi
  intro a
  exact analyticAt_const.mul (evaluate (controlled a) _ h).1

theorem active (d : ℕ) : vacua (top d).val = 0 := by
  change vacua (List.replicate d true) = 0
  induction d with
  | zero => rfl
  | succ d ih => simp [List.replicate_succ,vacua,ih]

theorem first (g : ℂ) : vector g (0 : Base d) = ket (top d) := by
  apply Primary.first
  have z : vacua (top d).val = 0 := active d
  simp [F,atZero (controlled _),z,(equations _).1]

theorem equivChart (g : ℂ) (s : Base d) (u : Inertia d) :
    rotate u (chart g s) = chart g (baseAct u s) := by
  unfold chart
  rw [map_smul,← equiv]
  have t : rotate u (vector g s) (top d) = vector g s (top d) := by
    change phase u (top d) * _ = _
    rw [phase_top,one_mul]
  rw [t]

def normalize (v : Base d → Fiber d) (s : Base d) := (v s (top d))⁻¹ • v s

theorem normalizeHol (v : Base d → Fiber d) (h : AnalyticAt ℂ v 0)
    (b : v 0 (top d) ≠ 0) : AnalyticAt ℂ (normalize v) 0 := by
  have p := (ContinuousLinearMap.proj (R := ℂ)
    (φ := fun _ : Ch d => ℂ) (top d)).analyticAt (v 0)
  have k : AnalyticAt ℂ (fun s : Base d => v s (top d)) 0 := p.comp h
  exact (k.inv b).smul h

theorem positive (v : Base d → Fiber d) (c : AnalyticAt ℂ v 0)
    (z : v 0 = ket (top d)) :
    ∀ᶠ s in 𝓝 (0 : Base d), 0 < (Polar.H (v s) (v s)).re := by
  have cont := Complex.continuous_re.comp (Germ.formCont (d := d))
  have comp := cont.continuousAt (x := (v 0,v 0))
  have a : ContinuousAt (fun s => (Polar.H (v s) (v s)).re) 0 :=
    comp.comp (f := fun x => (v x,v x)) (c.continuousAt.prodMk c.continuousAt)
  have u : 0 < (Polar.H (v 0) (v 0)).re := by
    rw [z,Polar.eval]
    simp [Polar.sign,active,ket]
  exact a.eventually (lt_mem_nhds u)

theorem localLine (v : Base d → Fiber d) (h : AnalyticAt ℂ v 0)
    (z : v 0 = ket (top d)) :
    ∀ᶠ s in 𝓝 (0 : Base d), AnalyticAt ℂ (normalize v) s ∧ normalize v s (top d) = 1 ∧
      0 < (Polar.H (normalize v s) (normalize v s)).re := by
  have b : v 0 (top d) ≠ 0 := by simp [z,ket]
  have c := normalizeHol v h b
  have y : normalize v 0 = ket (top d) := by
    unfold normalize
    rw [z,show ket (top d) (top d) = 1 by simp [ket],inv_one,one_smul]
  have k : ContinuousAt (fun s => v s (top d)) 0 :=
    (continuous_apply (top d)).continuousAt.comp h.continuousAt
  filter_upwards [c.eventually_analyticAt,k.eventually_ne b,positive _ c y] with s ha hb hc
  exact ⟨ha,inv_mul_cancel₀ hb,hc⟩

theorem line (d : ℕ) (g : ℂ) :
    ∀ᶠ s in 𝓝 (0 : Base d), AnalyticAt ℂ (chart g) s ∧ chart g s (top d) = 1 ∧
      0 < (Polar.H (chart g s) (chart g s)).re := by
  exact localLine (vector g) (hol g 0 (by simp [show coarse (0 : Base d) = 0 by ext; simp [coarse]]))
    (first g)

#print axioms legal
#print axioms labelAt
#print axioms allSites
#print axioms hol
#print axioms first
#print axioms equivChart
#print axioms line
end CombLine
