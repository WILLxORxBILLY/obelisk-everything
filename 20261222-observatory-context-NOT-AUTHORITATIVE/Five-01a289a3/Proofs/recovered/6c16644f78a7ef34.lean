import Obelisk.Recovery
import StationaryTransducer

/-!
The control gives a basis and an independent mask. Both transducers measure
then turn the qubit by a quarter turn. Only the announced sign changes.
Barandes tables forget both control fields. Prediction knows the controls.
-/
namespace Reduction
open StationaryTransducer StationaryTransducer.Switch
open Obelisk.Readings.Dynamics MonitoredSchedule
open SaturationRigidity Matrix
open scoped ComplexOrder
noncomputable section

-- A balanced binary lag family divides exactly when absolute contrast never rises.
theorem binaryPair (x y : ℚ) :
    DividesFrom 2 (sym2 x) (sym2 y) ↔ |y| ≤ |x| := by
  rw [sym2_divides_iff]
  constructor
  · rintro ⟨c,lo,hi,rfl⟩
    rw [abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) (abs_le.mpr ⟨lo,hi⟩)
  intro h
  by_cases z : x = 0
  · rw [z,abs_zero,abs_nonpos_iff] at h
    exact ⟨0,by norm_num,by norm_num,by simp [h]⟩
  have b : |y/x| ≤ 1 := by
    rw [abs_div]
    exact (div_le_one (abs_pos.mpr z)).mpr h
  exact ⟨y/x,(abs_le.mp b).1,(abs_le.mp b).2,(div_mul_cancel₀ y z).symm⟩

theorem revivalIff (c : ℕ → ℚ) :
    Indivisible 2 (fun n => sym2 (c n)) ↔ ∃ n, |c n| < |c (n+1)| := by
  unfold Indivisible Divisible
  simp only [binaryPair]
  constructor
  · intro no
    by_contra! h
    have ant : Antitone (fun n => |c n|) := antitone_nat_of_succ_le h
    exact no (fun _ _ le => ant le)
  · rintro ⟨n,h⟩ d
    exact h.not_ge (d n _ (Nat.le_succ n))

-- Readout policy. true reports the raw outcome, false uses the mask.
def code (raw mask y : Bool) : Bool := if raw then y else xor y mask
def turn (s : State) : State := (!s.1,xor s.2 s.1)
def weight (s t : State) : ℚ := prob s (some t.1,t.2)
abbrev Event := Bool × Bool × Bool
def decode (raw : Bool) (e : Event) : State := (e.1,code raw e.2.1 e.2.2)
def words (raw : Bool) (s : State) : List Event → ℚ
  | [] => 1
  | e::w => weight s (decode raw e) * words raw (turn (decode raw e)) w

theorem invert (raw m y : Bool) : code raw m (code raw m y) = y := by
  cases raw <;> cases m <;> cases y <;> rfl

theorem causalFour (raw : Bool) : Function.Injective (words raw) := by
  intro s t h
  have e := congrFun h [(t.1,false,t.2)]
  have a (i : State) :
      words raw i [(t.1,false,t.2)] = law i [(some t.1,t.2)] := by
    cases raw <;> cases t <;> simp [words,law,decode,weight,code]
  rw [a,a] at e
  exact (prob_one s t).mp (e.trans ((prob_one t t).mpr rfl))

theorem stateRepair (raw : Bool) {Y : Type} (f : State → Y) :
    Recovers f (words raw) ↔ Function.Injective f := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => causalFour raw (h _ _ e),fun h _ _ e => congrArg _ (h e)⟩

-- State at a cut is the raw pair just sampled. Physical memory is its turn.
def step (s t : State) : ℚ := weight (turn s) t / 2
theorem rows (s : State) : ∑ t, step s t = 1 := by
  rcases s with ⟨_|_,_|_⟩ <;>
    norm_num [Fintype.sum_prod_type,Fintype.sum_bool,step,turn,weight,prob]

theorem invariant (t : State) : (∑ s, (1/4:ℚ)*step s t) = 1/4 := by
  rcases t with ⟨_|_,_|_⟩ <;>
    norm_num [Fintype.sum_prod_type,Fintype.sum_bool,step,turn,weight,prob]

theorem turnPerm : Function.Bijective turn := by
  apply Finite.injective_iff_bijective.mp
  rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide +kernel

-- Conditional chance of a report now, averaging the independent mask.
def report (raw : Bool) (s : State) (i : ℕ) : ℚ :=
  ((if (code raw false s.2).toNat = i then 1 else 0) +
   (if (code raw true s.2).toNat = i then 1 else 0)) / 2

theorem marginal (raw : Bool) (j : Fin 2) : (∑ s, (1/4:ℚ)*report raw s j) = 1/2 := by
  cases raw <;> fin_cases j <;>
    norm_num [Fintype.sum_prod_type,Fintype.sum_bool,report,code]

def future (raw : Bool) : ℕ → State → ℕ → ℚ
  | 0, s, i => report raw s i
  | k+1, s, i => ∑ t, step s t * future raw k t i

-- Bayes lift is (1/4)/(1/2) times the emission law. At lag zero use the
-- same output event, not two independent samplings of its mask.
def table (raw : Bool) : ℕ → ChanceTable
  | 0 => sym2 1
  | k+1 => fun i j => ∑ s, report raw s j / 2 * future raw (k+1) s i

theorem white (n : ℕ) (s : State) (i : Fin 2) : future false n s i = 1/2 := by
  induction n generalizing s with
  | zero => rcases s with ⟨_,_|_⟩ <;> fin_cases i <;> norm_num [future,report,code]
  | succ n ih =>
    rw [future]
    simp_rw [ih]
    rw [← Finset.sum_mul,rows,one_mul]

theorem masked (n : ℕ) : TEq 2 (table false (n+1)) (sym2 0) := by
  intro i j hi hj
  rw [table]
  simp_rw [white n.succ _ ⟨i,hi⟩]
  have a := marginal false ⟨j,hj⟩
  rw [← Finset.mul_sum] at a
  rw [← Finset.sum_mul,← Finset.sum_div]
  unfold sym2
  split <;> linarith

theorem first : TEq 2 (table true 1) (sym2 0) := by
  have h (i j : Fin 2) : table true 1 i j = sym2 0 i j := by
    fin_cases i <;> fin_cases j <;>
      simp only [table,future,Fintype.sum_prod_type,Fintype.sum_bool] <;> decide +kernel
  exact fun i j hi hj => h ⟨i,hi⟩ ⟨j,hj⟩

theorem echo : TEq 2 (table true 2) (sym2 (-1/4)) := by
  have h (i j : Fin 2) : table true 2 i j = sym2 (-1/4) i j := by
    fin_cases i <;> fin_cases j <;>
      simp only [table,future,Fintype.sum_prod_type,Fintype.sum_bool] <;> decide +kernel
  exact fun i j hi hj => h ⟨i,hi⟩ ⟨j,hj⟩

open Obelisk Obelisk.Readings.CellPermanent Obelisk.Readings.ProductChannel
theorem transport {n : ℕ} {a b c d : ChanceTable} (ha : TEq n a c)
    (hb : TEq n b d) (h : DividesFrom n c d) : DividesFrom n a b := by
  obtain ⟨k,hk,e⟩ := h
  refine ⟨k,hk,?_⟩
  intro i j hi hj
  rw [hb i j hi hj,e i j hi hj]
  unfold tmul
  exact sumTo_congr n _ _ (fun l hl => congrArg (k i l * ·) (ha l j hl hj).symm)

theorem divisible : Divisible 2 (table false) := by
  have h (n : ℕ) : TEq 2 (table false n) (geomProcess 0 n) := by
    cases n with
    | zero => exact fun _ _ _ _ => rfl
    | succ k => simpa [geomProcess,geom] using masked k
  exact fun s t le => transport (h s) (h t) (geomProcess_divisible 0 (by norm_num) s t le)

theorem indivisible : Indivisible 2 (table true) := by
  intro h
  have r := transport (fun i j hi hj => (first i j hi hj).symm)
    (fun i j hi hj => (echo i j hi hj).symm) (h 1 2 (by decide))
  rw [binaryPair] at r
  norm_num at r

def record (b : Bool) := fun i j : Fin 2 => table b 1 i j
def probe (b : Bool) := table b 2 0 0
def target (b : Bool) := Divisible 2 (table b)
theorem collision : record false = record true := by
  funext i j
  exact (masked 0 i j i.isLt j.isLt).trans (first i j i.isLt j.isLt).symm

theorem minimumRepair {Y : Type} (f : Bool → Y) :
    Recovers (fun b => (record b,f b)) target ↔ f false ≠ f true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact indivisible ((h false true (Prod.ext collision e)) ▸ (show target false from divisible) :
      target true)
  · intro h
    rintro (_|_) (_|_) eq <;> try rfl
    · exact False.elim (h (congrArg Prod.snd eq))
    · exact False.elim (h (congrArg Prod.snd eq).symm)

theorem attaining : Recovers (fun b => (record b,probe b)) target := by
  rw [minimumRepair,probe,probe,masked 1 0 0 (by decide) (by decide),
    echo 0 0 (by decide) (by decide)]
  decide +kernel

-- Exact complex realization with both bases flat in the same display.
open IndexEntropy
abbrev M := Matrix (Fin 2) (Fin 2) ℂ
def Q : State → M
  | (false,false) => !![1/2,1/2;1/2,1/2]
  | (false,true) => !![1/2,-1/2;-1/2,1/2]
  | (true,false) => !![1/2,-Complex.I/2;Complex.I/2,1/2]
  | (true,true) => !![1/2,Complex.I/2;-Complex.I/2,1/2]
def U : M := !![1,0;0,Complex.I]

theorem unitaryStep : Uᴴ * U = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [U,Matrix.mul_apply,Fin.sum_univ_two]

theorem rotate (s : State) : U * Q s * Uᴴ = Q (turn s) := by
  rcases s with ⟨_|_,_|_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [U,Q,turn,Matrix.mul_apply,Fin.sum_univ_two,Complex.ext_iff]

theorem complete (a : Bool) : Q (a,false) + Q (a,true) = 1 := by
  cases a <;> ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Q] <;> ring

theorem herm (s : State) : (Q s)ᴴ = Q s := by
  rcases s with ⟨_|_,_|_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> norm_num [Q]

theorem square (s : State) : Q s * Q s = Q s := by
  rcases s with ⟨_|_,_|_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Q,Matrix.mul_apply,Fin.sum_univ_two,Complex.ext_iff]

theorem ps (s : State) : (Q s).PosSemidef := by
  simpa only [herm,square] using Matrix.posSemidef_conjTranspose_mul_self (Q s)

theorem tr (s : State) : (Q s).trace = 1 := by
  rcases s with ⟨_|_,_|_⟩ <;> norm_num [Q,Matrix.trace_fin_two]

theorem flat (s : State) (i : Fin 2) : (Q s i i).re = 1 / (Fintype.card (Fin 2) : ℝ) := by
  rcases s with ⟨_|_,_|_⟩ <;> fin_cases i <;> norm_num [Q]

set_option maxHeartbeats 2800000 in
theorem project (s t : State) :
    Q t * Q s * Q t = (weight s t : ℂ) • Q t := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases t with ⟨_|_,_|_⟩ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [weight,Switch.prob,Q,Matrix.mul_apply,Fin.sum_univ_two,Complex.ext_iff]

def applyEvent (t : State) (X : M) := U * (Q t * X * Q t) * Uᴴ
def simulate (raw : Bool) (X : M) : List Event → M
  | [] => X
  | e::w => simulate raw (applyEvent (decode raw e) X) w

theorem exactWords (raw : Bool) (w : List Event) (s : State) (c : ℂ) :
    (simulate raw (c • Q s) w).trace = c * (words raw s w : ℂ) := by
  induction w generalizing s c with
  | nil => simp [simulate,words,Matrix.trace_smul,tr]
  | cons e w ih =>
    have h (t : State) : applyEvent t (c • Q s) =
        (c * (weight s t : ℂ)) • Q (turn t) := by
      unfold applyEvent
      rw [Matrix.mul_smul,Matrix.smul_mul,project,smul_smul,Matrix.mul_smul,
        Matrix.smul_mul,rotate]
    rw [simulate,h,ih,words,Rat.cast_mul,mul_assoc]

def avgQ : M := ∑ s, (1/4:ℂ) • Q s
theorem average : avgQ = (1/2:ℂ) • (1 : M) := by
  unfold avgQ
  rw [← Finset.smul_sum,Fintype.sum_prod_type]
  simp only [Fintype.sum_bool]
  rw [add_comm (Q (true,true)),add_comm (Q (false,true)),complete,complete,smul_add,
    ← add_smul]
  norm_num

theorem memory : bits avgQ.rank = 1 ∧ Cmu = 2 ∧ bits avgQ.rank < Cmu := by
  have h : IsUnit avgQ.det := by
    rw [average,Matrix.det_fin_two]
    norm_num
  rw [Matrix.rank_of_isUnit _ ((Matrix.isUnit_iff_isUnit_det avgQ).mpr h)]
  simpa only [Dq,fullRank,Fintype.card_fin] using memoryGap

def cut (a : Bool) : BlindCut (Fin 2) Bool where
  X := fun y => Q (a,y)
  E := fun y => Q (a,y)
  hx := fun _ => ps _
  he := fun _ => ps _
  get := fun _ => square _
  tr := fun _ => by rw [tr,Complex.one_re]
  total := by norm_num [Fintype.sum_bool,tr]
  flat := fun _ => flat _

theorem oneBit (a : Bool) : cost (cut a) = 1 := by
  have val (s : State) :
      (diagonalEntropy (Q s) -
       ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC (ps s).1) /
       Real.log 2 = 1 := by
    rw [flat_entropy _ (flat s),entropyZero (ps s) (tr s) (square s)]
    simp [ln2.ne']
  unfold cost
  simp only [cut,val]
  norm_num [Fintype.sum_bool]

theorem least (a : Bool) {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    (z : BlindCut I Bool) : cost (cut a) ≤ cost z := by
  rw [oneBit]
  have h := balanced z.E z.X z.he z.hx z.tr z.get z.total z.flat
  have e : bits (Fintype.card Bool) = 1 := by simp [bits,ln2.ne']
  rw [e] at h
  exact h

open Obelisk.Substrate.FiniteInclusionIndex
theorem oneIndex :
    bits (finiteCompleteIndex (data (fun _ : Unit => Fin 2) (fun _ => 1)
      (fun _ => by norm_num))) = 1 := by
  rw [indexFormula]
  simp [bits,ln2.ne']

-- Once contrast vanishes at lag one, a strictly negative second moment
-- precludes every divider. The converse needs the entire invisible tail.
theorem jointIff (c : ℕ → ℚ) (v : ℚ) (_origin : c 0 = 1)
    (firstLag : c 1 = 0) (squareLag : c 2 = -v)
    (kill : v = 0 → ∀ n, c (n+1) = 0) :
    Indivisible 2 (fun n => sym2 (c n)) ↔ v ≠ 0 := by
  rw [revivalIff]
  constructor
  · rintro ⟨n,h⟩ eq
    rw [kill eq n,abs_zero] at h
    exact (abs_nonneg _).not_gt h
  · intro ne
    refine ⟨1,?_⟩
    rw [firstLag,squareLag,abs_neg,abs_zero]
    exact abs_pos.mpr ne

-- Rational two-coordinate transfer for an arbitrary symmetric moment matrix.
-- The first and second moments receive their probabilistic interpretation
-- from the independent equatorial probe calculation in the report.
abbrev Vec := ℚ × ℚ
def dot2 (u v : Vec) := u.1*v.1 + u.2*v.2
def J (v : Vec) : Vec := (-v.2,v.1)
def mix (a b d : ℚ) (v : Vec) : Vec := (a*v.1+b*v.2,b*v.1+d*v.2)
def response (a b d : ℚ) (v : Vec) : ℕ → Vec
  | 0 => J v
  | n+1 => J (mix a b d (response a b d v n))
def contrast (a b d : ℚ) (v : Vec) : ℕ → ℚ
  | 0 => 1
  | n+1 => dot2 v (response a b d v n)

theorem centroidIff (a b d : ℚ) (v : Vec)
    (strict : ∀ u, u ≠ (0,0) → 0 < dot2 u (mix a b d u)) :
    Indivisible 2 (fun n => sym2 (contrast a b d v n)) ↔ v ≠ (0,0) := by
  have test : dot2 (J v) (mix a b d (J v)) ≠ 0 ↔ v ≠ (0,0) := by
    constructor
    · rintro h rfl
      simp [dot2,J] at h
    · intro h
      apply (strict _ _).ne'
      intro e
      have f := congrArg Prod.fst e
      have g := congrArg Prod.snd e
      exact h (Prod.ext g (neg_eq_zero.mp f))
  rw [← test]
  apply jointIff _ _ rfl
  · simp [contrast,response,dot2,J]
    ring
  · simp [contrast,response,dot2,J]
  · intro h n
    have z := not_ne_iff.mp (mt test.mpr (not_ne_iff.mpr h))
    simp [z,contrast,dot2]

-- A strict deterministic refinement of a masked sign splits at least
-- one of its two fibres. Three attained labels suffice.
def splitRead (u : Bool × Bool) : Option Bool := if u.2 then none else some u.1

theorem splitAttains :
    Recovers splitRead Prod.snd ∧ ¬ Recovers (Prod.snd : State → Bool) splitRead ∧
    Fintype.card (Option Bool) = 3 := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,?_,by decide⟩
  · rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide +kernel
  · exact fun h => Bool.false_ne_true
      (Option.some.inj (h (false,false) (true,false) rfl))

theorem strictMinimum {Y : Type} [Fintype Y] (f : State → Y)
    (keep : Recovers f Prod.snd) (extra : ¬ Recovers (Prod.snd : State → Bool) f) :
    3 ≤ Fintype.card Y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at keep extra
  push Not at extra
  obtain ⟨x,y,e,ne⟩ := extra
  let z := (false,!x.2)
  have hx : f x ≠ f z := by
    intro h
    have a : x.2 = !x.2 := keep x z h
    cases h' : x.2 <;> simp [h'] at a
  have hy : f y ≠ f z := by
    intro h
    have a : x.2 = !x.2 := e.trans (keep y z h)
    cases h' : x.2 <;> simp [h'] at a
  let g : Option Bool → Y := fun i =>
    match i with
    | none => f z
    | some false => f x
    | some true => f y
  have inj : Function.Injective g := by
    rintro (_|(_|_)) (_|(_|_)) <;> simp [g,hx,hy,ne,hx.symm,hy.symm,ne.symm]
  simpa using Fintype.card_le_of_injective g inj

-- Entropy of the within-block uniform axis index alone diverges.
-- Block k has probability 2^(-k-1) and 2^(2^k) orthogonal pairs.
def blockMass (k : ℕ) : ℝ := 1 / 2^(k+1)
def multiplicity (k : ℕ) : ℕ := 2^(2^k)
theorem contribution (k : ℕ) :
    blockMass k * bits (multiplicity k) = 1/2 := by
  unfold blockMass multiplicity bits
  rw [Nat.cast_pow,Nat.cast_ofNat,Real.log_pow,Nat.cast_pow,Nat.cast_ofNat,
    mul_div_cancel_right₀ _ ln2.ne',pow_succ]
  field_simp

theorem unbounded :
    ∀ B : ℝ, ∃ n : ℕ, B < ∑ k ∈ Finset.range n, blockMass k * bits (multiplicity k) := by
  intro B
  obtain ⟨n,h⟩ := exists_nat_gt (2*B)
  refine ⟨n,?_⟩
  simp only [contribution,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  linarith

-- Removing the mask entirely is possible when the state update can change.
-- Measure axis a with outcome y and prepare axis y with sign a.
def exchange (s : State) : State := (s.2,s.1)
def swapWords (s : State) : List State → ℚ
  | [] => 1
  | t::w => weight s t * swapWords (exchange t) w

theorem exchangePerm : Function.Bijective exchange :=
  Function.Involutive.bijective (fun _ => rfl : Function.Involutive exchange)

theorem exchangeCausal : Function.Injective swapWords := by
  intro s t h
  have a : law s [(some t.1,t.2)] = law t [(some t.1,t.2)] := congrFun h [t]
  exact (prob_one s t).mp (a.trans ((prob_one t t).mpr rfl))

def swapRun (X : M) : List State → M
  | [] => X
  | t::w => swapRun ((Q t * X * Q t).trace • Q (exchange t)) w

theorem swapExact (w : List State) (s : State) (c : ℂ) :
    (swapRun (c • Q s) w).trace = c * (swapWords s w : ℂ) := by
  induction w generalizing s c with
  | nil => simp [swapRun,swapWords,Matrix.trace_smul,tr]
  | cons t w ih =>
    rw [swapRun,Matrix.mul_smul,Matrix.smul_mul,project,smul_smul,Matrix.trace_smul,
      tr,smul_eq_mul,mul_one,ih,swapWords,Rat.cast_mul,mul_assoc]

def swapStep (s t : State) : ℚ := weight (exchange s) t / 2
theorem swapInvariant (t : State) : (∑ s, (1/4:ℚ)*swapStep s t) = 1/4 := by
  rcases t with ⟨_|_,_|_⟩ <;>
    norm_num [Fintype.sum_prod_type,Fintype.sum_bool,swapStep,exchange,weight,Switch.prob]

theorem swapRows (s : State) : ∑ t, swapStep s t = 1 := by
  rcases s with ⟨_|_,_|_⟩ <;>
    norm_num [Fintype.sum_prod_type,Fintype.sum_bool,swapStep,exchange,weight,Switch.prob]

def swapFuture : ℕ → State → ℕ → ℚ
  | 0, s, i => report true s i
  | k+1, s, i => ∑ t, swapStep s t * swapFuture k t i

def swapTable : ℕ → ChanceTable
  | 0 => sym2 1
  | k+1 => fun i j => ∑ s, report true s j / 2 * swapFuture (k+1) s i

theorem forget (n : ℕ) (s : State) (i : Fin 2) : swapFuture (n+2) s i = 1/2 := by
  induction n generalizing s with
  | zero =>
    rcases s with ⟨_|_,_|_⟩ <;> fin_cases i <;>
      simp only [swapFuture,Fintype.sum_prod_type,Fintype.sum_bool] <;> decide +kernel
  | succ n ih =>
    rw [swapFuture]
    simp_rw [ih]
    rw [← Finset.sum_mul,swapRows,one_mul]

theorem swapMatches (n : ℕ) : TEq 2 (swapTable n) (table false n) := by
  match n with
  | 0 => exact fun _ _ _ _ => rfl
  | 1 =>
    have h (i j : Fin 2) : swapTable 1 i j = sym2 0 i j := by
      fin_cases i <;> fin_cases j <;>
        simp only [swapTable,swapFuture,Fintype.sum_prod_type,Fintype.sum_bool] <;>
        decide +kernel
    exact fun i j hi hj => (h ⟨i,hi⟩ ⟨j,hj⟩).trans (masked 0 i j hi hj).symm
  | k+2 =>
    intro i j hi hj
    rw [masked (k+1) i j hi hj,swapTable]
    simp_rw [forget k _ ⟨i,hi⟩]
    have a := marginal true ⟨j,hj⟩
    rw [← Finset.mul_sum] at a
    rw [← Finset.sum_mul,← Finset.sum_div]
    unfold sym2
    split <;> linarith

theorem noMaskPair :
    Function.Injective swapWords ∧ (∀ b, Function.Injective (words b)) ∧
    TEq 2 (swapTable 1) (table true 1) ∧ Divisible 2 swapTable ∧
    Indivisible 2 (table true) :=
  ⟨exchangeCausal,causalFour,fun i j hi hj => (swapMatches 1 i j hi hj).trans
    (congrFun (congrFun collision ⟨i,hi⟩) ⟨j,hj⟩),
    fun s t le => transport (swapMatches s) (swapMatches t) (divisible s t le),indivisible⟩

theorem collidingPair :
    (∀ b, Function.Injective (words b)) ∧
    (bits avgQ.rank = 1 ∧ Cmu = 2 ∧ bits avgQ.rank < Cmu) ∧
    (∀ a, cost (cut a) = 1) ∧ record false = record true ∧
    Divisible 2 (table false) ∧ Indivisible 2 (table true) ∧
    Recovers (fun b => (record b,probe b)) target :=
  ⟨causalFour,memory,oneBit,collision,divisible,indivisible,attaining⟩

end
end Reduction

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Reduction.binaryPair
#print axioms Reduction.revivalIff
#print axioms Reduction.invert
#print axioms Reduction.causalFour
#print axioms Reduction.stateRepair
#print axioms Reduction.rows
#print axioms Reduction.invariant
#print axioms Reduction.turnPerm
#print axioms Reduction.marginal
#print axioms Reduction.white
#print axioms Reduction.masked
#print axioms Reduction.first
#print axioms Reduction.echo
#print axioms Reduction.transport
#print axioms Reduction.divisible
#print axioms Reduction.indivisible
#print axioms Reduction.collision
#print axioms Reduction.minimumRepair
#print axioms Reduction.attaining
#print axioms Reduction.unitaryStep
#print axioms Reduction.rotate
#print axioms Reduction.complete
#print axioms Reduction.herm
#print axioms Reduction.square
#print axioms Reduction.ps
#print axioms Reduction.tr
#print axioms Reduction.flat
#print axioms Reduction.project
#print axioms Reduction.exactWords
#print axioms Reduction.average
#print axioms Reduction.memory
#print axioms Reduction.oneBit
#print axioms Reduction.least
#print axioms Reduction.oneIndex
#print axioms Reduction.jointIff
#print axioms Reduction.centroidIff
#print axioms Reduction.splitAttains
#print axioms Reduction.strictMinimum
#print axioms Reduction.contribution
#print axioms Reduction.unbounded
#print axioms Reduction.exchangePerm
#print axioms Reduction.exchangeCausal
#print axioms Reduction.swapExact
#print axioms Reduction.swapInvariant
#print axioms Reduction.swapRows
#print axioms Reduction.forget
#print axioms Reduction.swapMatches
#print axioms Reduction.noMaskPair
#print axioms Reduction.collidingPair
