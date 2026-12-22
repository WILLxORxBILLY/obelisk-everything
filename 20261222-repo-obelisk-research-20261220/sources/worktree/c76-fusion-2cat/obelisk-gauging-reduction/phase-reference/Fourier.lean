import Obelisk.Recovery
import ObeliskV6.Analysis.Record.Born

namespace Private
noncomputable section
open Complex
set_option maxHeartbeats 1500000
abbrev Key (ι : Type) := ι → Fin 4
def root (k : Fin 4) : ℂ :=
  match k.val with
  | 0 => 1
  | 1 => I
  | 2 => -1
  | _ => -I
theorem circle (k : Fin 4) : root k * star (root k) = 1 := by
  fin_cases k <;> simp [root]
theorem nextRoot (k : Fin 4) : root (k+1) = I * root k := by
  fin_cases k <;> norm_num [root,Fin.add_def]
variable {ι : Type} [DecidableEq ι]
def rot (x : ι) : Equiv (Key ι) (Key ι) where
  toFun p i := if i = x then p i + 1 else p i
  invFun p i := if i = x then p i - 1 else p i
  left_inv p := by funext i; by_cases h : i = x <;> simp [h]
  right_inv p := by funext i; by_cases h : i = x <;> simp [h]
def z (w : ι → ℂ) (p : Key ι) (i : ι) := w i * root (p i)
def edge (w : ι → ℂ) (i j : ι) (p : Key ι) := z w p i * star (z w p j)
theorem moved (w : ι → ℂ) (p : Key ι) (x i j : ι) :
    edge w i j (rot x p) =
      ((if i=x then I else 1)*(if j=x then -I else 1))*edge w i j p := by
  by_cases a : i=x <;> by_cases b : j=x <;> simp [edge,z,rot,a,b,nextRoot] <;> ring_nf; simp [Complex.I_sq]

variable [Fintype ι]
def avg (f : Key ι → ℂ) := (∑ p, f p)/(Fintype.card (Key ι) : ℂ)
theorem vanish (x : ι) (f : Key ι → ℂ) (r : ℂ) (h : r ≠ 1)
    (k : ∀ p, f (rot x p) = r*f p) : avg f = 0 := by
  have e : r*(∑ p, f p) = ∑ p, f p := by
    rw [Finset.mul_sum]
    simp_rw [← k]
    exact Equiv.sum_comp (rot x) f
  have d : (r-1)*(∑ p, f p) = 0 := by rw [sub_mul,one_mul,e,sub_self]
  unfold avg
  rw [(mul_eq_zero.mp d).resolve_left (sub_ne_zero.mpr h),zero_div]
theorem no_first (w : ι → ℂ) {i j : ι} (p : i ≠ j) : avg (edge w i j) = 0 := by
  apply vanish i _ I (by intro e; simpa using congrArg Complex.re e)
  intro u
  simp [moved,p.symm]
theorem no_second (w : ι → ℂ) {i j k l : ι} (a : i ≠ j) (b : i ≠ l) :
    avg (fun p => edge w i j p * edge w k l p) = 0 := by
  apply vanish i _ (I * (if k=i then I else 1))
  · intro e
    have h := congrArg Complex.re e
    by_cases v : k=i <;> norm_num [v] at h
  intro u
  simp [moved,a.symm,b.symm]
  ring_nf; simp [Complex.I_sq]
def UnitPhase (w : ι → ℂ) := ∀ i, w i * star (w i) = 1
omit [DecidableEq ι] [Fintype ι] in
theorem cancel (w : ι → ℂ) (v : UnitPhase w) (i j : ι) (p : Key ι) :
    edge w i j p * edge w j i p = 1 := by
  have a (x : ι) : z w p x * star (z w p x) = 1 := by
    unfold z; rw [star_mul]
    calc
      _ = (w x * star (w x))*(root (p x)*star (root (p x))) := by ring
      _ = 1 := by rw [v,circle,one_mul]
  unfold edge
  calc
    _ = (z w p i * star (z w p i))*(z w p j * star (z w p j)) := by ring
    _ = 1 := by rw [a,a,one_mul]
theorem second (w : ι → ℂ) (v : UnitPhase w) {i j k l : ι} (a : i ≠ j) (b : k ≠ l) :
    avg (fun p => edge w i j p * edge w k l p) = if i=l ∧ j=k then 1 else 0 := by
  by_cases c : i=l
  · by_cases d : j=k
    · subst l; subst k
      unfold avg
      simp_rw [cancel w v]
      rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
      exact div_self (by exact_mod_cast Fintype.card_ne_zero)
    · simp only [d,and_false,↓reduceIte]
      simp_rw [mul_comm (edge w i j _)]
      exact no_second w b (Ne.symm d)
  · rw [ite_eq_right (fun h => c h.1)]
    exact no_second w a c

-- Matrix-entry coefficient of two centered outcomes, with independent
-- private masks and arbitrary unrelated starting phases.
def pair (u v : ι → ℂ) (P : ι → ι) (i j k l : ι) : ℂ :=
  avg (fun p => edge u i j p * edge u k l p) *
  avg (fun p => edge v j i p * edge v (P l) (P k) p)
theorem surviving (u v : ι → ℂ) (a : UnitPhase u) (b : UnitPhase v)
    (P : ι → ι) (h : Function.Injective P) {i j k l : ι} (x : i ≠ j) (y : k ≠ l) :
    pair u v P i j k l =
      if k=j ∧ l=i ∧ P i=i ∧ P j=j then 1 else 0 := by
  unfold pair
  rw [second u a x y,second v b x.symm (h.ne y.symm)]
  by_cases d : k=j
  · subst k
    by_cases f : l=i
    · subst l; simp [eq_comm, and_comm]
    · simp [f,Ne.symm f]
  · simp [d,Ne.symm d]

theorem reset (u : ι → ℂ) {i j : ι} (x : i ≠ j) (V : ℂ) :
    avg (edge u i j) * V = 0 := by rw [no_first u x,zero_mul]

-- The averaged coherence of a reused mask lies entirely within a
-- simultaneous sector. It need not be diagonal on each copy separately.
theorem relative_neutral (u : ι → ℂ) (a : UnitPhase u) (q : ι → Bool)
    {i j k l : ι} (x : i ≠ j) (y : k ≠ l)
    (ne : avg (fun p => edge u i j p * edge u k l p) ≠ 0) :
    (q i ^^ q k) = (q j ^^ q l) := by
  rw [second u a x y] at ne
  split at ne
  · rename_i h
    rw [h.1,h.2,Bool.xor_comm]
  · contradiction

-- An explicit eight-coordinate law for the identity / mixed experiment.
-- Only the reversed edges can survive the source sum. This definition
-- contracts their detector-side moments before doing the two lift sums.
abbrev Tag := Fin 8
def P (i : Tag) : Tag := if i=1 then 5 else if i=5 then 1 else i
def chi (t l : Bool) (i : Tag) :=
  (decide (2 ≤ i.val%4)) && ((t && decide (i.val%2 = 1)) ^^ l)
def weight (t l : Bool) (i j : Tag) : Int :=
  if chi t l i ^^ chi t l j then -1 else 1
theorem involutive : ∀ i, P (P i) = i := by decide +kernel
theorem injective : Function.Injective P := by
  intro x y a
  rw [← involutive x,← involutive y,a]
def signed (t l : Bool) (i j : Tag) : Int :=
  if i=j then 0 else if P i=i ∧ P j=j then weight t l i j else 0
def score (t l : Bool) : Int :=
  ((List.finRange 8).map fun i => ((List.finRange 8).map (signed t l i)).sum).sum
theorem values : ∀ t, score t false + score t true = if t then -4 else 28 :=
  by decide +kernel

structure Ports where
  u : Tag → ℂ
  v : Tag → ℂ
  su : UnitPhase u
  sv : UnitPhase v
def examplePorts : Ports := ⟨fun _ => 1,fun _ => I,by intro i; simp,by intro i; exact circle 1⟩
def rawEntry (p : Ports) (t l : Bool) (i j : Tag) : ℝ :=
  if i=j then 0 else
    (weight t l i j : ℝ) * (pair p.u p.v P i j j i).re
theorem entry (p : Ports) (t l : Bool) (i j : Tag) :
    rawEntry p t l i j = (signed t l i j : ℝ) := by
  by_cases x : i=j
  · simp [rawEntry,signed,x]
  rw [rawEntry,ite_eq_right x,surviving p.u p.v p.su p.sv P injective x (Ne.symm x)]
  by_cases g : P i=i ∧ P j=j <;> simp [g,signed,x]
def moment (p : Ports) (t l : Bool) : ℝ :=
  ((List.finRange 8).map fun i => ((List.finRange 8).map (rawEntry p t l i)).sum).sum
theorem moment_eq (p : Ports) (t l : Bool) : moment p t l = (score t l : ℝ) := by
  have liftSum (xs : List Tag) (f : Tag → Int) :
      (xs.map fun i => (f i : ℝ)).sum = ((xs.map f).sum : ℝ) := by
    induction xs with
    | nil => simp
    | cons x xs ih => simp [ih]
  have e (i : Tag) : ((List.finRange 8).map (rawEntry p t l i)).sum =
      (((List.finRange 8).map (signed t l i)).sum : ℝ) := by
    rw [← liftSum]
    congr 2
    exact funext (entry p t l i)
  unfold moment score
  simp_rw [e]
  exact liftSum _ _
def averaged (p : Ports) (t : Bool) := (moment p t false + moment p t true)/2
theorem average_eq (p : Ports) (t : Bool) :
    averaged p t = if t then -2 else 14 := by
  rw [averaged,moment_eq,moment_eq,← Int.cast_add,values]
  cases t <;> norm_num
-- x and y are the two conditional outcome means. After measuring
-- independent copies the probability of equal outputs is (1+x*y)/2.
theorem agreement (x y : ℝ) :
    (1+x)/2*((1+y)/2)+(1-x)/2*((1-y)/2) = (1+x*y)/2 := by ring
-- g includes the product of the two response strengths, and optionally
-- the probability that both independent memories retain their key.
def rate (p : Ports) (g : ℝ) (t : Bool) := 1/2 + g * averaged p t / (2*8^4)
theorem signal (p : Ports) :
    rate p (1/4) false = 8199/16384 ∧ rate p (1/4) true = 8191/16384 := by
  norm_num [rate,average_eq]
theorem decoder (p : Ports) {g : ℝ} (a : 0 < g) (t : Bool) :
    rate p g t < 1/2 ↔ t = true := by
  rw [rate,average_eq]
  cases t <;> norm_num <;> linarith
abbrev World := Bool × Ports × {g : ℝ // 0 < g ∧ g ≤ 1}
def read (w : World) := rate w.2.1 w.2.2.val w.1
theorem universal :
    ∃ d : {y // ∃ x, read x = y} → Bool, ∀ x, d ⟨read x,x,rfl⟩ = x.1 := by
  apply (Obelisk.recovery_iff_constant_on_fibres read Prod.fst).mpr
  rintro ⟨t,p,g,a,_⟩ ⟨v,u,k,b,_⟩ eq
  change rate p g t = rate u k v at eq
  have e : t = true ↔ v = true := by rw [← decoder p a t,← decoder u b v,eq]
  change t = v
  cases t <;> cases v <;> simp_all
theorem sharp (p : Ports) {g : ℝ} (a : 0 ≤ g) :
    (∃ d : {y // ∃ x, rate p g x = y} → Bool, ∀ x, d ⟨rate p g x,x,rfl⟩ = x) ↔ 0 < g := by
  change (∃ d : {y // ∃ x, rate p g x = y} → Bool, ∀ x, d ⟨rate p g x,x,rfl⟩ = id x) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra! w
    have z := le_antisymm w a
    exact Bool.false_ne_true (h false true (by simp [rate,z]))
  · intro h x y eq
    have e : x = true ↔ y = true := by rw [← decoder p h x,← decoder p h y,eq]
    cases x <;> cases y <;> simp_all

-- Uncontracted two-return expansion. The second copy runs through
-- every ordered edge, before either device is averaged.
def term (p : Ports) (t l : Bool) (i j k m : Tag) : ℝ :=
  if i=j ∨ k=m then 0 else
    (weight t l k m : ℝ) * (pair p.u p.v P i j k m).re
theorem reduceTerm (p : Ports) (t l : Bool) (i j k m : Tag) :
    term p t l i j k m =
      if k=j then (if m=i then rawEntry p t l i j else 0) else 0 := by
  by_cases x : i=j
  · simp [x,term,rawEntry]
  by_cases a : k=j ∧ m=i
  · rcases a with ⟨rfl,rfl⟩
    have w : weight t l k m = weight t l m k := by unfold weight; rw [Bool.xor_comm]
    simp [term,rawEntry,x,Ne.symm x,w]
  have o : term p t l i j k m = 0 := by
    by_cases y : k=m
    · simp [term,y]
    rw [term,ite_eq_right (by simp [x,y]),surviving p.u p.v p.su p.sv P injective x y,
        ite_eq_right (fun z => a ⟨z.1,z.2.1⟩)]
    simp
  rw [o]
  split
  · rename_i h
    rw [ite_eq_right (fun e => a ⟨h,e⟩)]
  · rfl
def full (p : Ports) (t l : Bool) : ℝ :=
  ((List.finRange 8).map fun i => ((List.finRange 8).map fun j =>
    ∑ k, ∑ m, term p t l i j k m).sum).sum
theorem contract (p : Ports) (t l : Bool) : full p t l = moment p t l := by
  have h (i j : Tag) : (∑ k, ∑ m, term p t l i j k m) = rawEntry p t l i j := by
    simp_rw [reduceTerm]
    rw [Finset.sum_eq_single j]
    · simp
    · intro k _ ne; simp [ne]
    · simp
  simp only [full,moment,h]
def observed (p : Ports) (g : ℝ) (t : Bool) :=
  1/2 + g * ((full p t false + full p t true)/2) / (2*8^4)
theorem contracted (p : Ports) (g : ℝ) : observed p g = rate p g := by
  funext t; simp only [observed,contract,rate,averaged]

-- A whole panel of single-use centered means, allowing arbitrary
-- detector coefficients, is still zero after source randomization.
def first (p : Ports) (c : Bool → Tag → Tag → ℂ) (t : Bool) :=
  ∑ i, ∑ j, if i=j then 0 else avg (edge p.u i j) * c t i j
theorem single (p : Ports) (c : Bool → Tag → Tag → ℂ) (t : Bool) : first p c t = 0 := by
  apply Finset.sum_eq_zero; intro i _
  apply Finset.sum_eq_zero; intro j _
  by_cases e : i=j
  · simp [e]
  · simp [e,no_first p.u e]
def singlePanel (p : Ports) (t : Bool) := fun c => first p c t
theorem min_returns (p : Ports) {g : ℝ} (a : 0 < g) :
    (¬ ∃ d : {y // ∃ x, singlePanel p x = y} → Bool,
      ∀ x, d ⟨singlePanel p x,x,rfl⟩ = id x) ∧
    (∃ d : {y // ∃ x, observed p g x = y} → Bool,
      ∀ x, d ⟨observed p g x,x,rfl⟩ = id x) := by
  constructor
  · intro d
    have eq : singlePanel p false = singlePanel p true := by
      funext c; simp [singlePanel,single]
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp d _ _ eq)
  · rw [contracted]; exact (sharp p a.le).mpr a
def mix (p : Ports) (r s : ℝ) (t : Bool) :=
  r*s*observed p (1/4) t + (1-r*s)*(1/2)
theorem retention (p : Ports) {r s : ℝ} (x : 0 ≤ r) (y : 0 ≤ s) :
    (∃ d : {v // ∃ t, mix p r s t = v} → Bool,
      ∀ t, d ⟨mix p r s t,t,rfl⟩ = t) ↔ 0 < r ∧ 0 < s := by
  have e : mix p r s = rate p (r*s/4) := by
    funext t; unfold mix; rw [contracted]; unfold rate; ring
  rw [e,sharp p (by positivity)]
  constructor
  · intro h
    constructor
    · by_contra! z; rw [le_antisymm z x] at h; norm_num at h
    · by_contra! z; rw [le_antisymm z y] at h; norm_num at h
  · rintro ⟨a,b⟩; positivity

end
end Private
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Private.circle
#print axioms Private.nextRoot
#print axioms Private.moved
#print axioms Private.vanish
#print axioms Private.no_first
#print axioms Private.no_second
#print axioms Private.cancel
#print axioms Private.second
#print axioms Private.surviving
#print axioms Private.reset
#print axioms Private.relative_neutral
#print axioms Private.involutive
#print axioms Private.injective
#print axioms Private.values
#print axioms Private.entry
#print axioms Private.moment_eq
#print axioms Private.average_eq
#print axioms Private.agreement
#print axioms Private.signal
#print axioms Private.decoder
#print axioms Private.universal
#print axioms Private.sharp
#print axioms Private.reduceTerm
#print axioms Private.contract
#print axioms Private.contracted
#print axioms Private.single
#print axioms Private.min_returns
#print axioms Private.retention
