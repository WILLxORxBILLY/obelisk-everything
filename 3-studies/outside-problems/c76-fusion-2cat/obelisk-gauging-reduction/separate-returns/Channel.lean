import Obelisk.Recovery
import ObeliskV6.Analysis.Record.Born

namespace Channel
noncomputable section
set_option maxHeartbeats 1500000

-- Four representatives per site and orbit. A return maps one
-- normalized signed line isometrically to the corresponding output line.
abbrev Site := Fin 4
abbrev Vec := Site → ℂ
def Phase (x : Vec) := ∀ i, star (x i) * x i = 1
def flat : Vec := fun _ => 1
theorem flat_ok : Phase flat := by intro i; simp [flat]
def block (x y : Vec) (i j : Site) : ℂ := y i * star (x j) / 4
def mul (k h : Site → Site → ℂ) (i j : Site) := ∑ a, k i a * h a j
def adj (k : Site → Site → ℂ) (i j : Site) := star (k j i)
def eye (i j : Site) : ℂ := if i=j then 1 else 0
theorem compose (x y z : Vec) (hy : Phase y) :
    mul (block y z) (block x y) = block x z := by
  funext i j
  have h (a : Site) :
      block y z i a * block x y a j = z i * star (x j) / 16 := by
    unfold block
    calc
      _ = (star (y a)*y a) * (z i * star (x j) / 16) := by ring
      _ = _ := by rw [hy,one_mul]
  unfold mul
  simp_rw [h]
  simp [Site,block]
  ring
theorem reverse (x y : Vec) : adj (block x y) = block y x := by
  funext i j
  simp [adj,block,mul_comm]
theorem gram (x y : Vec) (hy : Phase y) :
    mul (adj (block x y)) (block x y) = block x x := by
  rw [reverse,compose x y x hy]
def fail (x : Vec) (i j : Site) := eye i j - block x x i j
theorem complete (x y : Vec) (hx : Phase x) (hy : Phase y) (i j : Site) :
    mul (adj (block x y)) (block x y) i j +
    mul (adj (fail x)) (fail x) i j = eye i j := by
  have a : adj (fail x) = fail x := by
    funext r s
    have k := congrFun (congrFun (reverse x x) r) s
    unfold adj at k
    simp only [adj,fail,star_sub,k]
    simp [eye,eq_comm]
  have b (f : Site → Site → ℂ) : mul eye f i j = f i j := by
    simp [mul,eye]
  have c (f : Site → Site → ℂ) : mul f eye i j = f i j := by
    simp [mul,eye]
  have d : mul (fail x) (fail x) i j =
      mul eye eye i j - mul eye (block x x) i j -
      (mul (block x x) eye i j - mul (block x x) (block x x) i j) := by
    simp only [mul,fail,sub_mul,mul_sub,Finset.sum_sub_distrib]
    ring
  rw [gram x y hy,a,d,b,b,c,compose x x x hx]
  ring

-- Changes of local coordinate convention at either endpoint cancel
-- on that device's own wire and contragredient dual.
theorem independent {I : Type} (p q : I → ℂ)
    (hp : ∀ i, star (p i)*p i = 1) (hq : ∀ i, star (q i)*q i = 1)
    (i j : I) (z : ℂ) :
    (p i * star (p i))*z*(star (q j)*q j) = z := by
  rw [mul_comm (p i),hp,hq,one_mul,mul_one]

-- Cleared raw amplitudes are divided by the two wire norms and one
-- site average. Each lift is an ordinary alternative at the probability level.
def rate (a b : ℝ) := ((a/(128*4))^2 + (b/(128*4))^2)/2
theorem signal :
    rate 48 (-16) = 5/1024 ∧ rate 16 16 = 1/1024 ∧
    rate 48 (-16) - rate 16 16 = 1/256 := by norm_num [rate]

-- The environments of the six closing alternatives can also have
-- nonorthogonal states. N,J,K are the sums of the two environment
-- vectors in each group at one environment coordinate.
def normSq (x : ℂ) := x.re^2 + x.im^2
def liftMean (t : Bool) (n j k : ℂ) :=
  let b := if t then -k else k
  (normSq (n+j+b) + normSq (n-j-b))/2
theorem difference (n j k : ℂ) :
    liftMean false n j k - liftMean true n j k =
      4*(j.re*k.re+j.im*k.im) := by
  simp [liftMean,normSq]
  ring
variable {I : Type} [Fintype I]
def observed (n j k : I → ℂ) (t : Bool) :=
  (∑ i, liftMean t (n i) (j i) (k i)) / 4096
def overlap (j k : I → ℂ) := ∑ i, ((j i).re*(k i).re+(j i).im*(k i).im)
theorem contrast (n j k : I → ℂ) :
    observed n j k false - observed n j k true = overlap j k / 1024 := by
  unfold observed overlap
  rw [← sub_div,← Finset.sum_sub_distrib]
  simp_rw [difference]
  rw [← Finset.mul_sum]
  ring
theorem exact (n j k : I → ℂ) :
    (∃ f : {y // ∃ x, observed n j k x = y} → Bool,
      ∀ x, f ⟨observed n j k x,x,rfl⟩ = id x) ↔ overlap j k ≠ 0 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have h : observed n j k false ≠ observed n j k true ↔ overlap j k ≠ 0 := by
    rw [← sub_ne_zero,contrast,div_ne_zero_iff]
    simp
  constructor
  · intro d; exact h.mp fun e => Bool.false_ne_true (d false true e)
  · intro z a b e
    cases a <;> cases b <;> first | rfl | exact (h.mpr z e).elim | exact (h.mpr z e.symm).elim
theorem quadrature :
    overlap (I := Unit) (fun _ => 2) (fun _ => 2*Complex.I) = 0 := by
  simp [overlap]
end
end Channel
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Channel.flat_ok
#print axioms Channel.compose
#print axioms Channel.reverse
#print axioms Channel.gram
#print axioms Channel.complete
#print axioms Channel.independent
#print axioms Channel.signal
#print axioms Channel.difference
#print axioms Channel.contrast
#print axioms Channel.exact
#print axioms Channel.quadrature
