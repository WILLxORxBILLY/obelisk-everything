import Std
set_option autoImplicit false
namespace ObserverGeometry
def A : Rat := 4/147
def D : Rat := 6/7
def T : Rat := 16/21
def R (u v : Rat) : Rat :=
  3*((D+A*u)^2 + A*(1-v))^2 - 64*A*(1-v)
def avg (u v : Rat) : Rat := (R u (u^2+4*v) + R (-u) (u^2+4*v))/2
def K (x : Rat) := 4*A*(64-6*T+6*A*(1-A)*x)
def B (x : Rat) := (12*D^2*A^2+6*T*A^2+A*(64-6*T))*x +3*A^2*(1-A)^2*x^2
theorem gap (u v : Rat) :
    avg u v = B (u^2) + K (u^2)*v +48*A^2*v^2 := by
  unfold avg R B K A D T
  grind
theorem kBound (u : Rat) : K (u^2) ≥ 182*(48*A^2) := by
  unfold K A T
  have h : 0 ≤ u^2 := by
    rcases Rat.nonneg_total u with a | a
    · exact Rat.pow_nonneg a
    · have b : (0:Rat) ≤ (-u)^2 := Rat.pow_nonneg a
      have e : (-u)^2 = u^2 := by grind
      exact e ▸ b
  grind

def V (p m : Rat) := p*(p*m⁻¹-p)
def term (p m : Rat) :=
  let u := 1-2*p
  (avg u (V p m)-avg u 0) * (K (u^2)*p)⁻¹
def ideal (p m : Rat) := p*m⁻¹-p
theorem vp {p m : Rat} (hp : 0 < p) (hpm : p ≤ m) (hm : m ≤ 1) :
    0 ≤ V p m ∧ V p m ≤ p := by
  have h0 : 0 < m := by grind
  have mi := Rat.inv_pos.mpr h0
  have a : m*m⁻¹ = 1 := Rat.mul_inv_cancel _ (by grind)
  have b := Rat.mul_le_mul_of_nonneg_right hpm (Rat.le_of_lt mi)
  have c := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt mi)
  have e : 1 ≤ m⁻¹ := by grind
  have d := Rat.mul_le_mul_of_nonneg_left e (Rat.le_of_lt hp)
  unfold V
  exact ⟨Rat.mul_nonneg (Rat.le_of_lt hp) (by grind),
    by have t := Rat.mul_le_mul_of_nonneg_left (show p*m⁻¹-p ≤ 1 by grind) (Rat.le_of_lt hp)
       grind⟩
theorem atom {p m : Rat} (hp : 0 < p) (hpm : p ≤ m) (hm : m ≤ 1) :
    ideal p m ≤ term p m ∧ term p m ≤ ideal p m + p/182 := by
  let u := 1-2*p
  let k := K (u^2)
  let v := V p m
  let y := ideal p m
  have hk : 182*(48*A^2) ≤ k := kBound _
  have ha : 0 < 48*A^2 := by unfold A;grind
  have hk0 : 0 < k := by grind
  have e := Rat.mul_pos hk0 hp
  have f : k*p*(k*p)⁻¹ = 1 := Rat.mul_inv_cancel _ (by grind)
  have h : 0 ≤ v ∧ v ≤ p := vp hp hpm hm
  have hv : v = p*y := by rfl
  have z : k*p*(term p m - y) = 48*A^2*v^2 := by
    change k*p*((avg u v - avg u 0)*(k*p)⁻¹-y) = _
    rw [gap, gap]
    change k*p*((B (u^2)+k*v+48*A^2*v^2-(B (u^2)+k*0+48*A^2*0^2))*(k*p)⁻¹-y) = _
    have cancel : ∀ z : Rat, k*p*(z*(k*p)⁻¹-y) = z*(k*p*(k*p)⁻¹)-k*p*y := by intro;grind
    rw [cancel, f]
    grind
  have h1 := Rat.mul_nonneg (Rat.le_of_lt ha) (Rat.pow_nonneg (n:=2) h.1)
  have a := Rat.mul_le_mul_of_nonneg_right h.2 h.1
  have b := Rat.mul_le_mul_of_nonneg_left h.2 (Rat.le_of_lt hp)
  have c : v^2 ≤ p^2 := by grind
  have d := Rat.mul_le_mul_of_nonneg_left c (Rat.le_of_lt ha)
  have n := Rat.mul_le_mul_of_nonneg_right hk (Rat.pow_nonneg (n:=2) (Rat.le_of_lt hp))
  have h2 : 48*A^2*v^2 ≤ k*p*(p/182) := by grind
  exact ⟨by have := Rat.le_of_mul_le_mul_left (show k*p*0 ≤ k*p*(term p m-y) by grind) e
            change y ≤ _
            grind,
         by have := Rat.le_of_mul_le_mul_left (show k*p*(term p m-y) ≤ k*p*(p/182) by grind) e
            change _ ≤ y + _
            grind⟩

/-- Group masses by the actual deterministic cut, one nonempty list per label. -/
def sumOn {X : Type} (f : X → Rat) : List X → Rat
  | [] => 0
  | x :: xs => f x + sumOn f xs
abbrev mass := sumOn (fun x : Rat => x)
def regular (ps : List Rat) : Prop :=
  0 < mass ps ∧ mass ps ≤ 1 ∧ ∀ p ∈ ps, 0 < p ∧ p ≤ mass ps

theorem listBound (m : Rat) (ps : List Rat) (hm : m ≤ 1)
    (h : ∀ p ∈ ps, 0 < p ∧ p ≤ m) :
    sumOn (fun p => ideal p m) ps = mass ps * m⁻¹ - mass ps ∧
    sumOn (fun p => ideal p m) ps ≤ sumOn (fun p => term p m) ps ∧
    sumOn (fun p => term p m) ps ≤ sumOn (fun p => ideal p m) ps + mass ps/182 := by
  induction ps with
  | nil => simp [mass,sumOn]; grind
  | cons p ps ih =>
    have t := ih (fun q e => h q (List.mem_cons_of_mem _ e))
    have hp := h p (by simp)
    have e := atom hp.1 hp.2 hm
    have f : ideal p m = p*m⁻¹ - p := rfl
    simp only [mass, sumOn] at t ⊢
    grind

def idem (ps : List Rat) := sumOn (fun p => ideal p (mass ps)) ps
def score (ps : List Rat) := sumOn (fun p => term p (mass ps)) ps

theorem cell {ps : List Rat} (h : regular ps) :
    idem ps = 1 - mass ps ∧ idem ps ≤ score ps ∧ score ps ≤ idem ps + mass ps/182 := by
  have t := listBound _ _ h.2.1 h.2.2
  have a : mass ps * (mass ps)⁻¹ = 1 := Rat.mul_inv_cancel _ (by have u := h.1; grind)
  unfold idem score
  rw [a] at t
  exact t

theorem cells {P : List (List Rat)} (h : ∀ ps ∈ P, regular ps) :
    sumOn idem P = (P.length : Rat) - sumOn mass P ∧
    sumOn idem P ≤ sumOn score P ∧ sumOn score P ≤ sumOn idem P + sumOn mass P/182 := by
  induction P with
  | nil => simp [sumOn]; grind
  | cons ps P ih =>
    have a := ih (fun qs e => h qs (List.mem_cons_of_mem _ e))
    have b := cell (h ps (by simp))
    simp only [sumOn,List.length_cons]
    grind

/-- The area count is exact. The calibrated crossing sum, without
subtracting its curvature term, misses by less than half a count. -/
theorem count {P : List (List Rat)} (h : ∀ ps ∈ P, regular ps) (hn : sumOn mass P = 1) :
    sumOn idem P + 1 = (P.length : Rat) ∧
    (P.length : Rat) ≤ sumOn score P + 1 ∧
    sumOn score P + 1 ≤ (P.length : Rat) + 1/182 ∧
    sumOn score P + 1 < (P.length : Rat) + 1/2 := by
  have t := cells h
  grind


/-- Opposite orientations share the conditional second moment. -/
def asym (u v : Rat) :=
  R (-u) (u^2+4*v) - R u (u^2+4*v) - (R (-u) (u^2) - R u (u^2))
theorem differential (u v : Rat) : asym u v = 96*D*A^2*u*v := by
  unfold asym R A D
  grind

def differentialScore (ps : List Rat) :=
  sumOn (fun p => asym (1-2*p) (V p (mass ps)) * (96*D*A^2*(1-2*p)*p)⁻¹) ps

theorem atomExact (p m : Rat) (hp : 0 < p) (hne : 1-2*p ≠ 0) :
    asym (1-2*p) (V p m) * (96*D*A^2*(1-2*p)*p)⁻¹ = ideal p m := by
  let c := 96*D*A^2*(1-2*p)
  have ha : 96*D*A^2 ≠ 0 := by unfold A D;grind
  have nz : c*p ≠ 0 := by unfold c;grind
  have a := Rat.mul_inv_cancel _ nz
  rw [differential]
  change c*(p*ideal p m)*(c*p)⁻¹ = ideal p m
  have e : c*(p*ideal p m)*(c*p)⁻¹ = ideal p m*(c*p*(c*p)⁻¹) := by grind
  rw [e,a];grind

theorem sumExt {X : Type} (xs : List X) (f g : X → Rat) (h : ∀ x ∈ xs, f x = g x) :
    sumOn f xs = sumOn g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have a := h x (by simp)
    have t := ih (fun y m => h y (List.mem_cons_of_mem _ m))
    simp only [sumOn,a,t]

theorem exactCount {P : List (List Rat)} (h : ∀ ps ∈ P, regular ps)
    (hn : sumOn mass P = 1) (hne : ∀ ps ∈ P, ∀ p ∈ ps, 1-2*p ≠ 0) :
    sumOn differentialScore P + 1 = (P.length : Rat) := by
  have e : sumOn differentialScore P = sumOn idem P := by
    apply sumExt
    intro ps m
    apply sumExt
    intro p i
    exact atomExact _ _ ((h ps m).2.2 p i).1 (hne ps m p i)
  rw [e]
  exact (count h hn).1

theorem junction :
    R 0 0 = 0 ∧ R 0 1 = 3888/2401 ∧ asym 0 (1/4) = 0 := by
  unfold asym R A D
  grind

#print axioms gap
#print axioms kBound
#print axioms vp
#print axioms atom
#print axioms listBound
#print axioms cell
#print axioms cells
#print axioms count
#print axioms differential
#print axioms atomExact
#print axioms sumExt
#print axioms exactCount
#print axioms junction
end ObserverGeometry
