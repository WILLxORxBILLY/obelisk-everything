import Obelisk.Recovery
import ObeliskV6.Analysis.Information.OppositePooling.Rigidity
import ObeliskV6.Analysis.Information.OppositePooling.Schedule

/-!
# Stationary monitored transducers
A column is a distribution indexed by a sharp preparation. A causal state
instead predicts all future output words given future input words. The
two recovery problems use different records.
-/

namespace StationaryTransducer
open Obelisk.Readings.Dynamics MonitoredSchedule
open Matrix SaturationRigidity
open Obelisk.Substrate.FiniteInclusionIndex
open ObeliskV6.Analysis.Information.SystemONormalForm
open scoped ComplexOrder
noncomputable section

section Columns
variable {n : ℕ} {A : Type}

-- Simultaneous continuation decoder for a whole future, with no time bound.
theorem infiniteIff (T : ℕ → ChanceTable) (st : ∀ t, Stochastic n (T t))
    (sep : ∀ t, Separated n (T t)) :
    Divisible n T ↔ ∀ t, Recovers (column n (T t))
      (fun x k => column n (T (t+k)) x) := by
  rw [scheduleIff n T st sep]
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h t x y eq
    funext k
    induction k with
    | zero => exact eq
    | succ k ih => exact h (t+k) x y ih
  · intro h t x y eq
    exact congrFun (h t x y eq) 1

def Future (T : List A → ChanceTable) (u : List A) (x : Fin n) :=
  fun v => column n (T (u ++ v)) x

-- Controls are known to the divider. It can depend on the prefix and suffix.
theorem controlledIff (T : List A → ChanceTable) (st : ∀ u, Stochastic n (T u))
    (sep : ∀ u, Separated n (T u)) :
    (∀ u v, DividesFrom n (T u) (T (u ++ v))) ↔
      ∀ u, Recovers (column n (T u)) (Future T u) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h u x y eq
    funext v
    have a := (pairIff n _ _ (st u) (st _) (sep u)).mp (h u v)
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at a
    exact a x y eq
  · intro h u v
    apply (pairIff n _ _ (st u) (st _) (sep u)).mpr
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    exact fun x y eq => congrFun (h u x y eq) v

theorem oneLetterIff (T : List A → ChanceTable) (st : ∀ u, Stochastic n (T u))
    (sep : ∀ u, Separated n (T u)) :
    (∀ u v, DividesFrom n (T u) (T (u ++ v))) ↔
      ∀ u a, Recovers (column n (T u)) (column n (T (u ++ [a]))) := by
  rw [controlledIff T st sep]
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h u a x y e
    exact congrFun (h u x y e) [a]
  · intro h u x y e
    funext v
    unfold Future
    induction v generalizing u with
    | nil => simpa using e
    | cons a v ih =>
      simpa using ih (u ++ [a]) (h u a x y e)

-- Equality of columns alone fails for overlapping unequal laws.
theorem noisyRival :
    Recovers (column 2 (sym2 (1/2))) (column 2 (sym2 1)) ∧
    ¬ DividesFrom 2 (sym2 (1/2)) (sym2 1) := by
  constructor
  · rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    intro x y h
    have a := congrFun h (0 : Fin 2)
    fin_cases x <;> fin_cases y <;> first | rfl | revert a; decide +kernel
  · rw [sym2_divides_iff]
    rintro ⟨c,_,le,e⟩
    linarith
open Obelisk Obelisk.Readings.CellPermanent Obelisk.Readings.ProductChannel
-- Outside the separated regime, solve a stochastic extension problem on
-- one representative of each fibre. The other columns impose only recovery.
def representative (n : ℕ) (a : ChanceTable) (x : Fin n) : Fin n :=
  Classical.choose (show ∃ y, column n a y = column n a x from ⟨x,rfl⟩)

theorem rep_spec (a : ChanceTable) (x : Fin n) :
    column n a (representative n a x) = column n a x :=
  Classical.choose_spec (show ∃ y, column n a y = column n a x from ⟨x,rfl⟩)

theorem rep_constant (a : ChanceTable) (x y : Fin n)
    (e : column n a x = column n a y) :
    representative n a x = representative n a y := by
  let pick (c : Set.range (column n a)) := Classical.choose c.property
  exact congrArg pick (show (⟨_,x,rfl⟩ : Set.range (column n a)) = ⟨_,y,rfl⟩ from
    Subtype.ext e)

def OnReps (n : ℕ) (a b : ChanceTable) :=
  ∃ d, Stochastic n d ∧ ∀ x ∈ Set.range (representative n a),
    column n b x = column n (tmul n d a) x

theorem generalPair (a b : ChanceTable) :
    DividesFrom n a b ↔ Recovers (column n a) (column n b) ∧ OnReps n a b := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨d,hd,h⟩
    refine ⟨?_,d,hd,fun x _ => funext fun i => h _ _ i.isLt x.isLt⟩
    intro x y e
    funext i
    exact (h _ _ i.isLt x.isLt).trans ((joins_equal_columns n d a x y
      (fun j hj => congrFun e ⟨j,hj⟩) i).trans (h _ _ i.isLt y.isLt).symm)
  · rintro ⟨recov,d,hd,h⟩
    refine ⟨d,hd,?_⟩
    intro i x hi hx
    let y : Fin n := ⟨x,hx⟩
    have e := rep_spec a y
    exact (congrFun (recov _ _ e).symm ⟨i,hi⟩).trans
      ((congrFun (h _ ⟨y,rfl⟩) ⟨i,hi⟩).trans
      (joins_equal_columns n d a _ _ (fun j hj => congrFun e ⟨j,hj⟩) i))

theorem generalSchedule (T : List A → ChanceTable) :
    (∀ u v, DividesFrom n (T u) (T (u ++ v))) ↔
      ∀ u a, Recovers (column n (T u)) (column n (T (u ++ [a]))) ∧
        OnReps n (T u) (T (u ++ [a])) := by
  simp_rw [← generalPair]
  constructor
  · exact fun h u a => h u [a]
  intro h u v
  induction v generalizing u with
  | nil =>
    rw [List.append_nil]
    refine ⟨idT,idT_stochastic n,?_⟩
    intro i k hi _
    unfold tmul
    rw [sumTo_single n i _ hi (fun j _ ne => by simp [idT,Ne.symm ne])]
    simp [idT]
  | cons a v ih =>
    obtain ⟨d,hd,ed⟩ := h u a
    obtain ⟨k,hk,ek⟩ := ih (u ++ [a])
    refine ⟨tmul n k d,tmul_stochastic n k d hk hd,?_⟩
    intro i j hi hj
    rw [tmul_assoc]
    have eq := ek i j hi hj
    simp only [List.append_assoc,List.singleton_append] at eq
    rw [eq]
    unfold tmul
    exact sumTo_congr n _ _ (fun l hl => congrArg (k i l * ·) (ed l j hl hj))

end Columns

namespace Switch
-- False = Z, true = X. The idle command returns false and preserves the state.
abbrev State := Bool × Bool
abbrev Cmd := Option Bool
abbrev Letter := Cmd × Bool
def next (s : State) (l : Letter) : State :=
  match l.1 with
  | none => s
  | some a => (a,l.2)

def prob (s : State) (l : Letter) : ℚ :=
  match l.1 with
  | none => if l.2 then 0 else 1
  | some a => if s.1 = a then (if s.2 = l.2 then 1 else 0) else 1/2

def law (s : State) : List Letter → ℚ
  | [] => 1
  | l::w => prob s l * law (next s l) w

theorem prob_one (s t : State) :
    law s [(some t.1,t.2)] = 1 ↔ s = t := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases t with ⟨_|_,_|_⟩ <;> decide +kernel

theorem causal : Function.Injective law := by
  intro s t e
  apply (prob_one s t).mp
  rw [e]
  exact (prob_one t t).mpr rfl

theorem historyIff {Y : Type} (read : State → Y) :
    Recovers read law ↔ Function.Injective read := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => causal (h _ _ e),fun h _ _ e => congrArg law (h e)⟩

theorem exactRepair :
    ¬ Recovers (Prod.snd : State → Bool) law ∧
    Recovers (fun s : State => (s.2,s.1)) law ∧
    ∀ (Y : Type) (f : State → Y), Recovers (fun s => (s.2,f s)) law →
      ∀ y, f (false,y) ≠ f (true,y) := by
  simp only [historyIff]
  refine ⟨fun h => Bool.false_ne_true (congrArg Prod.fst (h
    (show (false,false).2 = (true,false).2 from rfl))),?_,?_⟩
  · exact fun _ _ e => Prod.ext (congrArg Prod.snd e) (congrArg Prod.fst e)
  · intro Y f h y eq
    have a : (false,y) = (true,y) := h (Prod.ext rfl eq)
    exact Bool.false_ne_true (congrArg Prod.fst a)

def idle (m : ℕ) := List.replicate m ((none,false) : Letter)
theorem afterIdle (s : State) (m : ℕ) (w : List Letter) :
    law s (idle m ++ w) = law s w := by
  induction m with
  | zero => rfl
  | succ m ih => simpa [idle,List.replicate_succ,law,next,prob] using ih

theorem noFixedSuffix (m : ℕ) :
    law (false,false) (idle m ++ [(some false,false)]) ≠
    law (true,false) (idle m ++ [(some false,false)]) := by
  rw [afterIdle,afterIdle]
  decide +kernel

def transition (s t : State) : ℚ :=
  (if s=t then 1/2 else 0) + 1/4 * prob s (some t.1,t.2)
theorem stationary (t : State) : (∑ s, (1/4:ℚ)*transition s t) = 1/4 := by
  rcases t with ⟨_|_,_|_⟩ <;> norm_num [Fintype.sum_prod_type,Fintype.sum_bool,transition,prob]
end Switch

namespace Switch
abbrev Mat := Matrix (Fin 2) (Fin 2) ℚ

def P : State → Mat
  | (false,false) => !![1,0;0,0]
  | (false,true) => !![0,0;0,1]
  | (true,false) => !![1/2,1/2;1/2,1/2]
  | (true,true) => !![1/2,-1/2;-1/2,1/2]

def instrument (l : Letter) (M : Mat) : Mat :=
  match l.1 with
  | none => if l.2 then 0 else M
  | some a => P (a,l.2) * M * P (a,l.2)

theorem update (s : State) (l : Letter) :
    instrument l (P s) = prob s l • P (next s l) := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases l with ⟨_|(_|_),_|_⟩ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;> decide +kernel

theorem scale (l : Letter) (M : Mat) (c : ℚ) :
    instrument l (c • M) = c • instrument l M := by
  rcases l with ⟨_|a,_|_⟩ <;> simp [instrument]

def run (M : Mat) : List Letter → Mat
  | [] => M
  | l::w => run (instrument l M) w

def finalState (s : State) : List Letter → State
  | [] => s
  | l::w => finalState (next s l) w

theorem quantumWords (s : State) (w : List Letter) (c : ℚ) :
    run (c • P s) w = (c * law s w) • P (finalState s w) := by
  induction w generalizing c s with
  | nil => simp [law,run,finalState]
  | cons l w ih => rw [run,scale,update,smul_smul,ih,law,finalState,mul_assoc]

theorem agreement (s : State) (w : List Letter) : (run (P s) w).trace = law s w := by
  have h (t : State) : (P t).trace = 1 := by
    rcases t with ⟨_|_,_|_⟩ <;> decide +kernel
  have eq := quantumWords s w 1
  rw [one_smul,one_mul] at eq
  rw [eq,Matrix.trace_smul,h,smul_eq_mul,mul_one]

def avg : Mat := ∑ s, (1/4:ℚ) • P s
theorem unpolarized : avg = (1/2:ℚ) • (1 : Mat) := by
  unfold avg
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_bool]
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem fullRank : avg.rank = 2 := by
  have h : IsUnit avg.det := by
    rw [unpolarized,Matrix.det_fin_two]
    norm_num
  rw [Matrix.rank_of_isUnit _ ((Matrix.isUnit_iff_isUnit_det avg).mpr h)]
  simp

def Cmu := entropy (fun _ : State => (1/4:ℝ))
def Dq := bits avg.rank

theorem memoryGap : Dq = 1 ∧ Cmu = 2 ∧ Dq < Cmu := by
  have d : Dq = 1 := by simp [Dq,fullRank,bits,ln2.ne']
  have c : Cmu = 2 := by
    let q : State → ℝ := fun _ => 1/4
    have tot : ∑ i, q i = 1 := by norm_num [q,State]
    have eq := (kl_zero q (by intro i; norm_num [q]) tot).mpr (by intro i; norm_num [State,q])
    rw [kl_formula q tot,sub_eq_zero] at eq
    change entropy q = 2
    rw [← eq,bits]
    norm_num [State,log_four,ln2.ne']
  exact ⟨d,c,by rw [d,c]; norm_num⟩
-- Read the sign of the last probe, including across idle steps.
def lag : ℕ → State → Bool → ℚ
  | 0, s, y => if y = s.2 then 1 else 0
  | n+1, s, y => ∑ t, transition s t * lag n t y

theorem signLaw (n : ℕ) (s : State) (y : Bool) :
    lag n s y = sym2 (geom (3/4) n) y.toNat s.2.toNat := by
  induction n generalizing s with
  | zero => rcases s with ⟨_|_,_|_⟩ <;> cases y <;> decide +kernel
  | succ n ih =>
    rw [lag]
    simp_rw [ih]
    rcases s with ⟨_|_,_|_⟩ <;> cases y <;>
      norm_num [Fintype.sum_prod_type,Fintype.sum_bool,transition,prob,sym2,geom] <;> ring

theorem divisibleGap :
    (∀ n s y, lag n s y = geomProcess (3/4) n y.toNat s.2.toNat) ∧
    Divisible 2 (geomProcess (3/4)) ∧ Dq < Cmu :=
  ⟨signLaw,geomProcess_divisible _ (by norm_num),memoryGap.2.2⟩
end Switch

-- The time sum is an accounting of repeated cuts, not a joint entropy.
section Windows
open IndexEntropy
variable {J : Type} [Fintype J] [DecidableEq J] [Nonempty J]
variable (κ : J → Type) [∀ j, Fintype (κ j)] [∀ j, DecidableEq (κ j)] [∀ j, Nonempty (κ j)]
variable (w : J → ℝ) (hw : ∀ j, 0 < w j)
variable (ρ : ℕ → ∀ j, Matrix (κ j) (κ j) ℂ) (h : ∀ t j, (ρ t j).PosSemidef)
variable (mass : ∀ t, ∑ j, (ρ t j).trace.re = 1)
local notation "idx" => finiteCompleteIndex (data κ w hw)

include mass in
theorem windowGap (W : Finset ℕ) :
    W.card * bits idx - (∑ t ∈ W, dephasingRelative κ (ρ t) (h t)) =
      ∑ t ∈ W, ∑ j, (ρ t j).trace.re * (bits (idx / (Fintype.card (κ j) : ℝ)) +
        uniformKL (visible (ρ t j)) + conditionalS (h t j)) := by
  rw [← nsmul_eq_mul,← Finset.sum_const,← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun t _ => gap_identity κ w hw (ρ t) (h t) (mass t)

include mass in
theorem windowIff (W : Finset ℕ) :
    (∑ t ∈ W, dephasingRelative κ (ρ t) (h t)) = W.card * bits idx ↔
      ∀ t ∈ W, ∀ j, 0 < (ρ t j).trace.re → Saturates (h t j) idx := by
  have nn (t : ℕ) (_ : t ∈ W) :
      0 ≤ bits idx - dephasingRelative κ (ρ t) (h t) :=
    sub_nonneg.mpr (relative_bound κ w hw (ρ t) (h t) (mass t))
  have eq := Finset.sum_eq_zero_iff_of_nonneg nn
  rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,sub_eq_zero,eq_comm] at eq
  rw [eq]
  exact forall_congr' fun t => forall_congr' fun _ => by
    rw [sub_eq_zero,eq_comm]
    exact saturation_iff κ w hw (ρ t) (h t) (mass t)
end Windows

section Blind
variable {I K : Type} [Fintype I] [DecidableEq I] [Nonempty I] [Fintype K] [Nonempty K]

-- Each cut can have its own realization, including a larger residual algebra.
structure BlindCut (I K : Type) [Fintype I] [DecidableEq I] [Fintype K] where
  E : K → Matrix I I ℂ
  X : K → Matrix I I ℂ
  he : ∀ k, (E k).PosSemidef
  hx : ∀ k, (X k).PosSemidef
  tr : ∀ k, (X k).trace.re = 1
  get : ∀ k, E k * X k = X k
  total : ∑ k, (E k).trace.re = (Fintype.card I : ℝ)
  flat : ∀ k i, (X k i i).re = 1 / (Fintype.card I : ℝ)

def cost (z : BlindCut I K) := ∑ k, (1 / (Fintype.card K : ℝ)) *
  ((IndexEntropy.diagonalEntropy (z.X k) - vnEntropyC (z.hx k).1) / Real.log 2)

theorem lock (z : ℕ → BlindCut I K)
    (cap : ∀ t, cost (z t) ≤ bits (Fintype.card K)) :
    (∀ t, cost (z t) = bits (Fintype.card K)) ∧
      ∀ (r : ℕ → BlindCut I K) (W : Finset ℕ), (∑ t ∈ W, cost (z t)) ≤
        ∑ t ∈ W, cost (r t) := by
  have lb (b : BlindCut I K) : bits (Fintype.card K) ≤ cost b :=
    balanced b.E b.X b.he b.hx b.tr b.get b.total b.flat
  exact ⟨fun t => le_antisymm (cap t) (lb _),
    fun r W => Finset.sum_le_sum (fun t _ => (cap t).trans (lb (r t)))⟩

-- A common display can hide several alternative queries. Give each query
-- its stationary weight. A tight mean forces tightness of every active query.
theorem pooledLock {B : Type} [Fintype B] (p : B → ℝ)
    (pos : ∀ b, 0 < p b) (tot : ∑ b, p b = 1)
    (z : ℕ → B → BlindCut I K) (t : ℕ) :
    bits (Fintype.card K) ≤ ∑ b, p b * cost (z t b) ∧
    ((∑ b, p b * cost (z t b)) = bits (Fintype.card K) ↔
      ∀ b, cost (z t b) = bits (Fintype.card K)) := by
  let r := bits (Fintype.card K)
  have nn (b : B) (_ : b ∈ Finset.univ) : 0 ≤ p b * (cost (z t b) - r) := by
    let c := z t b
    exact mul_nonneg (pos b).le (sub_nonneg.mpr
      (balanced c.E c.X c.he c.hx c.tr c.get c.total c.flat))
  have le := Finset.sum_nonneg nn
  have eq := Finset.sum_eq_zero_iff_of_nonneg nn
  simp only [mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul,tot,one_mul] at le eq
  refine ⟨sub_nonneg.mp le,?_⟩
  rw [← sub_eq_zero,eq]
  simp only [Finset.mem_univ,forall_const,← mul_sub,mul_eq_zero,
    (pos _).ne',false_or,sub_eq_zero,r]
end Blind

theorem persistentUndercut (W : Finset ℕ) (ne : W.Nonempty) :
    (∀ r : ℕ → Contest, W.card * mean expanded ≤ ∑ t ∈ W, mean (r t)) ∧
      W.card * mean expanded < W.card * mean restricted := by
  constructor
  · intro r
    simpa only [Finset.sum_const,nsmul_eq_mul] using
      (Finset.sum_le_sum (s := W) (fun t _ => sharp_undercut.1 (r t)))
  · exact mul_lt_mul_of_pos_left sharp_undercut.2
      (by exact_mod_cast Finset.card_pos.mpr ne)
end
end StationaryTransducer

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms StationaryTransducer.infiniteIff
#print axioms StationaryTransducer.controlledIff
#print axioms StationaryTransducer.oneLetterIff
#print axioms StationaryTransducer.noisyRival
#print axioms StationaryTransducer.rep_spec
#print axioms StationaryTransducer.rep_constant
#print axioms StationaryTransducer.generalPair
#print axioms StationaryTransducer.generalSchedule
#print axioms StationaryTransducer.Switch.prob_one
#print axioms StationaryTransducer.Switch.causal
#print axioms StationaryTransducer.Switch.historyIff
#print axioms StationaryTransducer.Switch.exactRepair
#print axioms StationaryTransducer.Switch.afterIdle
#print axioms StationaryTransducer.Switch.noFixedSuffix
#print axioms StationaryTransducer.Switch.stationary
#print axioms StationaryTransducer.Switch.update
#print axioms StationaryTransducer.Switch.scale
#print axioms StationaryTransducer.Switch.quantumWords
#print axioms StationaryTransducer.Switch.agreement
#print axioms StationaryTransducer.Switch.unpolarized
#print axioms StationaryTransducer.Switch.fullRank
#print axioms StationaryTransducer.Switch.memoryGap
#print axioms StationaryTransducer.Switch.signLaw
#print axioms StationaryTransducer.Switch.divisibleGap
#print axioms StationaryTransducer.windowGap
#print axioms StationaryTransducer.windowIff
#print axioms StationaryTransducer.lock
#print axioms StationaryTransducer.pooledLock
#print axioms StationaryTransducer.persistentUndercut
