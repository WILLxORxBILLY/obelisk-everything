import Obelisk
import Power
import Star
open Finset
noncomputable section
namespace Prefix
section

variable {I J S : Type} [Fintype I] [Nonempty I] [Fintype J]

-- x is the list of squared eigenvalues divided by the squared peak.
theorem pressure (A : Menu I S) (b t : ℝ) (ht : 0 < t)
    (small : (2+5*t)*defect A ≤ t*t^2)
    (ub : ∀ u, av (fun i => |A.m u i|) ≤ b)
    (att : ∃ s, ∀ u, score A t u ≤ score A t s)
    (s : S) (x : J → ℝ) (M r : ℕ) (hr : 1 ≤ r) (hm : 1 ≤ M)
    (dim : Fintype.card J = 2^M) (pos : ∀ j, 0 ≤ x j) (peak : ∃ j, x j = 1)
    (eq : signed A s * (∑ j, x j^(M*r)) = b^2 * ∑ j, x j^(M*r+1)) :
    negative A s ≤ t+b^2/r/2 := by
  apply noCancellation A b t (b^2/r) ht small ub att
  obtain ⟨j,hj⟩ := peak
  have big : 0 < ∑ i, x i^(M*r) :=
    sum_pos' (fun i _ => pow_nonneg (pos i) (M*r)) ⟨j,mem_univ _,by simp [hj]⟩
  apply le_of_mul_le_mul_right _ big
  rw [eq,show b^2-b^2/r=b^2*(1-1/(r:ℝ)) by ring,mul_assoc]
  exact mul_le_mul_of_nonneg_left (lower x M r hr hm dim pos ⟨j,hj⟩) (sq_nonneg b)

theorem farSandwich (A : Menu I S) (s : S) (far : I → I → Prop)
    [DecidableRel far] :
    let v := av (fun i => av (fun j => if far i j then |A.c s i j| else 0))
    let w := av (fun i => av (fun j => if far i j then A.c s i j else 0))
    w ≤ v ∧ v-w ≤ 2*negative A s := by
  dsimp only
  constructor
  · exact mono fun i => mono fun j => by
      split
      · exact le_abs_self _
      · exact le_rfl
  · rw [splitMass]
    unfold mass signed
    rw [← minus]
    simp only [← minus]
    exact mono fun i => mono fun j => by
      split
      · exact le_rfl
      · simpa using sub_nonneg.mpr (le_abs_self (A.c s i j))

theorem pressureMean (w x : J → ℝ) (b : ℝ) (hb : 0 < b)
    (norm : ∑ j, w j = 1) (hw : ∀ j, 0 ≤ w j) (hx : ∀ j, 0 ≤ x j)
    (cap : ∀ j, x j ≤ b) (d : ℝ) (p : b^2-b*d ≤ ∑ j, w j*x j^2) :
    ∑ j, w j*(b-x j) ≤ d := by
  have e : ∑ j, w j*x j^2 ≤ b * ∑ j, w j*x j := by
    rw [mul_sum]
    exact sum_le_sum fun i _ => by
      have a := mul_le_mul_of_nonneg_left (cap i) (mul_nonneg (hw i) (hx i))
      linarith only [a]
  simp only [mul_sub,sum_sub_distrib,← sum_mul,norm,one_mul]
  apply le_of_mul_le_mul_left _ hb
  linarith only [e,p]

-- A telescope for the conditional measurement and total variation errors.
theorem sample (d : ℝ) (res tv : ℕ → ℝ) (zero : res 0 = 0) (start : tv 0 = 0)
    (drift : ∀ n, res (n+1) ≤ res n + 2*d)
    (coin : ∀ n, tv (n+1) ≤ tv n + res n/2) (n : ℕ) :
    res n ≤ 2*n*d ∧ tv n ≤ n*((n:ℝ)-1)*d/2 := by
  induction n with
  | zero => simp [zero,start]
  | succ n ih =>
    push_cast
    constructor
    · linarith only [drift n,ih.1]
    · linarith only [coin n,ih.1,ih.2]

-- The coin with majority + and the same number of - observations swapped.
theorem majority (p q : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : q ≤ p)
    (a b : ℕ) (ab : b ≤ a) : p^b*q^a ≤ p^a*q^b := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le ab
  rw [pow_add,pow_add]
  have u := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hq h t)
    (mul_nonneg (pow_nonneg hp b) (pow_nonneg hq b))
  linarith only [u]


end


-- Two compatible signs. Before reading a sign the common bit is fair.
-- The first bit of a state specifies the parity of the two outputs.
abbrev Toy := Bool × Option Bool
def base (a : Bool) (i : Bool) : ℝ := if a && i then -1 else 1
def latent (s : Toy) : ℝ := match s.2 with
  | none => 0
  | some b => if b then 1 else -1
def response (s : Toy) (i : Bool) := latent s * base s.1 i
def prob (s : Toy) (i : Bool) := (response s i + 1)/2
def pair (s : Toy) (i j : Bool) := base s.1 i * base s.1 j
def branch (s : Toy) (i z : Bool) : Toy := (s.1,some (xor z (s.1 && i)))

theorem latentCases (s : Toy) : latent s = 0 ∨ latent s = 1 ∨ latent s = -1 := by
  rcases s with ⟨a,_|b⟩
  · exact Or.inl rfl
  · cases b <;> simp [latent]

theorem pm (s : Toy) (i : Bool) : 0 ≤ prob s i ∧ prob s i ≤ 1 := by
  unfold prob response
  rcases latentCases s with h|h|h <;> rw [h] <;> unfold base <;> split <;> norm_num

theorem axis (s : Toy) (i j : Bool) :
    response (branch s i true) j = pair s i j ∧
    response (branch s i false) j = -pair s i j := by
  rcases s with ⟨a,t⟩
  cases a <;> cases i <;> cases j <;> norm_num [response,branch,latent,pair,base]

def binaryMenu : Menu Bool Toy where
  m := response
  c := pair
  bad := fun _ _ => 0
  p := prob
  hi := fun s i => branch s i true
  lo := fun s i => branch s i false
  pos := fun s i => (pm s i).1
  sub := fun s i => (pm s i).2
  marg := by intros; unfold prob; ring
  bound := by
    intro s i j
    unfold pair base
    split <;> split <;> norm_num
  err := by intros; exact le_rfl
  update := by
    intro s i j
    right
    rw [(axis s i j).1,(axis s i j).2]
    have t : base s.1 i ^ 2 = 1 := by unfold base; split <;> norm_num
    unfold prob response pair
    constructor
    · linear_combination latent s * base s.1 j * t
    · ring
  keep := by
    intro s i j l
    change |pair s j l| - 0 - 0 ≤ prob s i * |pair s j l| + (1-prob s i)*|pair s j l|
    exact le_of_eq (by ring)

theorem collision :
    binaryMenu.m (false,none) = binaryMenu.m (true,none) ∧
    binaryMenu.c (false,none) false true ≠ binaryMenu.c (true,none) false true := by
  constructor
  · funext i
    simp [binaryMenu,response,latent]
  · norm_num [binaryMenu,pair,base]

def hidden (a : Bool) := binaryMenu.c (a,none) false true

theorem oneBit {Y : Type} (read : Bool → Y) :
    (∃ dec : {y // ∃ a, read a = y} → ℝ, ∀ a, dec ⟨read a,a,rfl⟩ = hidden a) ↔
    read false ≠ read true := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => collision.2 (h false true e)
  · intro ne a b e
    cases a <;> cases b <;> first | rfl | contradiction | exact False.elim (ne e.symm)

-- Prefix sector tilt. Pair readings are unaltered by a symmetry-odd tilt.
theorem tilt (b q z : ℝ) (hb : 0 < b) (h : z*b = q)
    (r : ℝ) (lowerBound : (1-1/r)*b^2 ≤ q) (upperBound : q ≤ b^2) :
    (1-1/r)*b ≤ z ∧ z ≤ b ∧ q-z^2 = z*(b-z) := by
  refine ⟨le_of_mul_le_mul_right ?_ hb,le_of_mul_le_mul_right ?_ hb,?_⟩
  · linarith only [lowerBound,h]
  · linarith only [upperBound,h]
  · linear_combination -h

-- The star comparison after conditioning on exterior spins.
theorem starResidual {D : Type} [DecidableEq D] (s : Finset D) (n : ℕ)
    (hn : s.card = n+1) (x y : D → ℝ) (h : ∀ i, x i^2 + y i^2 ≤ 1)
    (z a e : ℝ) (ha : |a| ≤ 1)
    (err : |z-a*(∑ i ∈ s, y i * ∏ j ∈ s.erase i, x j)| ≤ e) :
    |z| ≤ Real.sqrt (((n:ℝ)+1)*(1-1/((n:ℝ)+1))^n) + e := by
  let u := ∑ i ∈ s, y i * ∏ j ∈ s.erase i, x j
  have bound : |u| ≤ Real.sqrt (((n:ℝ)+1)*(1-1/((n:ℝ)+1))^n) :=
    Real.le_sqrt_of_sq_le (by rw [sq_abs]; exact Star.envelope s n hn x y h)
  calc
    _ = |a*u+(z-a*u)| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add (by
      rw [abs_mul]; exact (mul_le_of_le_one_left (abs_nonneg _) ha).trans bound) err)


-- r times the loss from ignoring the signs of any chosen pair subset.
theorem scaledLoss (r b t d u v n : ℝ) (hr : 1 ≤ r)
    (ht : t * r^2 = 1) (hb : r*b^2 ≤ 3)
    (hd : d = b^2/r) (hn : n ≤ t+d/2) (hs : u-v ≤ 2*n) :
    r*(u-v) ≤ 5/r := by
  have hp : 0 < r := by linarith
  have h : d*r=b^2 := by rw [hd,div_mul_cancel₀ _ hp.ne']
  rw [le_div_iff₀ hp]
  linarith only [mul_le_mul_of_nonneg_right hs (sq_nonneg r),
    mul_le_mul_of_nonneg_right hn (sq_nonneg r),ht,hb,congrArg (r * ·) h]

theorem explicitSmall (r M delta : ℝ) (hr : 1 ≤ r) (hm : 0 < M)
    (size : 14*r^7 ≤ M) (density : delta ≤ 2*r/M) :
    (2+5*(1/r^2))*delta ≤ (1/r^2)*(1/r^2)^2 := by
  have hp : 0 < r := by linarith
  have u : 1/r^2 ≤ 1 := (div_le_iff₀ (by positivity)).mpr (by nlinarith)
  have a : 2+5*(1/r^2) ≤ 7 := by linarith
  apply (mul_le_mul_of_nonneg_left density (by positivity : 0 ≤ 2+5*(1/r^2))).trans
  apply (mul_le_mul_of_nonneg_right a (by positivity : 0 ≤ 2*r/M)).trans
  field_simp
  linarith only [size]

theorem observed : (4302592140 / 12069579293 : ℚ) > 1/4 ∧
    (14714159104 / 253461165153 : ℚ) < 1/4 := by norm_num

theorem flatInterval :
    let x : ℚ := 129634614548641535033423882549328 / 356438667278862708474496591317755
    let e : ℚ := 4 * 7440 * (80 * 32768 / 2^54) / 1280
    363694024/1000000000 < x-e ∧ x+e < 363694032/1000000000 := by norm_num

-- Incidence loads across the site set. Each pair of distinct stars
-- sharing a site is counted twice in the ordered second factorial moment.
theorem crowd {I : Type} [Fintype I] [Nonempty I] (z : I → ℝ)
    (a r d : ℝ) (ha : 0 < a) (hr : 0 < r)
    (first : av z = a*r)
    (second : av (fun i => z i^2 - z i) ≤ 2*a*d) :
    a ≤ 1/r + 2*d/r^2 := by
  rw [minus,first] at second
  have h := meanSq z
  rw [first] at h
  field_simp
  apply le_of_mul_le_mul_left _ ha
  nlinarith only [second,h]

-- One exterior block, in the small-distance regime.
theorem cosineLoss (m d x : ℝ) (w : d^2*m^2 ≤ 1)
    (h : d^2*m^2/8-9*d^4*m^4/384 ≤ 1-x) :
    x ≤ 1-d^2*m^2/10 := by
  have q : 0 ≤ d^2*m^2 := by positivity
  linarith only [h,q,mul_le_mul_of_nonneg_left w q]

-- Count all excesses above r^(-1/2) by selecting stars with the
-- largest surplus. The sum of j^(-1/2) is bounded by 2 sqrt(n).
theorem rootStep (x y : ℝ) (hx : 0 < x) (h : x^2 = y^2+1) :
    1/x ≤ 2*(x-y) := by
  rw [div_le_iff₀ hx]
  nlinarith only [h,sq_nonneg (x-y)]

theorem sampleControl (u v delta : ℝ) (n : ℕ)
    (first : u ≤ n*((n:ℝ)-1)*delta/2)
    (retry : v ≤ u + n*((n:ℝ)-1)*delta/2) :
    v ≤ n*((n:ℝ)-1)*delta := by linarith

end Prefix
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Prefix.mono
#print axioms Prefix.const
#print axioms Prefix.plus
#print axioms Prefix.minus
#print axioms Prefix.left
#print axioms Prefix.right
#print axioms Prefix.meanSq
#print axioms Prefix.unit
#print axioms Prefix.cap
#print axioms Prefix.binary
#print axioms Prefix.gain
#print axioms Prefix.gainAll
#print axioms Prefix.retain
#print axioms Prefix.massCap
#print axioms Prefix.decorrelate
#print axioms Prefix.absolutePairs
#print axioms Prefix.splitMass
#print axioms Prefix.noCancellation
#print axioms Prefix.tangent
#print axioms Prefix.cutoff
#print axioms Prefix.lower
#print axioms Prefix.varianceSplit
#print axioms Prefix.pressure
#print axioms Prefix.farSandwich
#print axioms Prefix.pressureMean
#print axioms Prefix.sample
#print axioms Prefix.majority
#print axioms Prefix.latentCases
#print axioms Prefix.pm
#print axioms Prefix.axis
#print axioms Prefix.collision
#print axioms Prefix.oneBit
#print axioms Prefix.tilt
#print axioms Prefix.starResidual
#print axioms Prefix.scaledLoss
#print axioms Prefix.explicitSmall
#print axioms Prefix.observed
#print axioms Prefix.flatInterval
#print axioms Prefix.crowd
#print axioms Prefix.cosineLoss
#print axioms Prefix.rootStep
#print axioms Prefix.sampleControl
