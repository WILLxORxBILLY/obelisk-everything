import Obelisk
import Peak
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]
def deep (v : Ket D) : Prop :=
  ∀ f : X D → X D, blockState v f → ∀ i j, f i = f j
def twins (w : Law D) : Set ℝ :=
  {x | ∃ v : Ket D, ‖v‖ = 1 ∧ deep v ∧ deep (dual v) ∧ payoff w v = x}

theorem twinMax [Nonempty D] (odd : Odd (Fintype.card D)) (w : Law D) :
    sSup (twins w) = g w := by
  have sub : chosen w ⊆ twins w := by
    rintro _ ⟨v,hv,h,rfl⟩
    refine ⟨_,hv,fun f => primal _ hv h f,?_,rfl⟩
    exact fun f => depth _ h _ ((dualNorm odd v).trans hv) true (dualReads odd v) f
  have bound : BddAbove (twins w) := by
    refine ⟨g w,?_⟩
    rintro _ ⟨v,hv,_,_,rfl⟩
    exact valueBound _ v hv
  obtain ⟨a⟩ := ‹Nonempty D›
  obtain ⟨u,_,hu,_⟩ := axes (D := D)
  obtain ⟨v,hv,c,_⟩ := clean a w u hu (payoff w u - 1) (by linarith)
  have m : (chosen w).Nonempty := ⟨_,v,hv,c,rfl⟩
  refine le_antisymm (csSup_le (m.mono sub) ?_) ?_
  · rintro _ ⟨x,hx,_,_,rfl⟩
    exact valueBound _ _ hx
  · rw [← unchanged]
    exact csSup_le_csSup bound m sub

theorem twinShell [Nonempty D] (odd : Odd (Fintype.card D)) :
    sInf (Set.range (fun w : Law D => sSup (twins w))) = G₂ D := by
  simp only [twinMax odd,G₂]

theorem winningCost (n : ℕ) (s : ℝ) (hs : 0 < s) (size : 2*scale n ≤ s^2)
    (odd : Odd (Fintype.card (Dim n))) (L : ℝ) (hL : 1 ≤ L)
    (cheap : scale n * Real.log L < threshold s)
    (gap : productValue n+3*s < root n * optimum n) :
    ∃ v : Ket (Dim n), ‖v‖ = 1 ∧ deep v ∧ deep (dual v) ∧ ¬fits L v ∧
      productValue n + 3*s < root n * payoff (edges (Dim n)) v := by
  have hr : 0 < root n := by unfold root; positivity
  have e := gap.trans_le (bracket n).2.1
  rw [mul_comm (root n),← div_lt_iff₀ hr] at e
  change _ < g (edges (Dim n)) at e
  rw [← twinMax odd] at e
  let S := twins (edges (Dim n))
  have ne : S.Nonempty := by
    by_contra z
    unfold S at z
    rw [Set.not_nonempty_iff_eq_empty.mp z,Real.sSup_empty] at e
    have h : 0 ≤ productValue n := by unfold productValue; positivity
    exact (not_lt_of_ge (by positivity)) e
  obtain ⟨_,⟨v,hv,d,q,rfl⟩,b⟩ := exists_lt_of_lt_csSup ne e
  rw [div_lt_iff₀ hr,mul_comm _ (root n)] at b
  refine ⟨v,hv,d,q,?_,b⟩
  rintro ⟨A,inst,u,a,hu,mix,m⟩
  have h := barrier n v hv u hu a mix s hs size b.le
  have p : 0 < ∑ i, ‖a i‖ := by
    by_contra! z
    have t : (∑ i, ‖a i‖) = 0 := le_antisymm z (sum_nonneg fun _ _ => norm_nonneg _)
    rw [t,Real.log_zero,mul_zero] at h
    exact not_lt_of_ge h (thresholdPos s hs)
  have _ : 0 < L := by linarith
  exact not_lt_of_ge (h.trans (mul_le_mul_of_nonneg_left (Real.log_le_log p m)
    (scalePos _).le)) cheap

theorem missedPhase : ¬ (∃ decode : {y : Unit // ∃ _x : Bool, () = y} → Bool,
    ∀ x : Bool, decode ⟨(),x,rfl⟩ = x) := by
  intro hd
  have h := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp hd
  exact Bool.false_ne_true (h false true rfl)
theorem repair : ∃ decode : Bool → Bool, ∀ x : Bool, decode x = x := ⟨id,fun _ => rfl⟩

open Filter Topology
def targetCost (n : ℕ) (s : ℝ) := Real.exp (threshold s / (2*scale n))
def escape (n : ℕ) (s : ℝ) : Prop :=
  ∃ v : Ket (Dim n), ‖v‖ = 1 ∧ deep v ∧ deep (dual v) ∧ ¬fits (targetCost n s) v ∧
    productValue n + 3*s < root n * payoff (edges (Dim n)) v

theorem exactTest :
    Tendsto (fun n => root n * signedG (Dim n)) atTop (𝓝 benchmark) ↔
    ∀ s : ℝ, 0 < s → ∀ᶠ n in atTop, Even n → ¬ escape n s := by
  rw [oddSuffices]
  have lim : Tendsto productValue atTop (𝓝 benchmark) := productLimit
  constructor
  · intro h s hs
    filter_upwards [h (benchmark+s) (by linarith),
      lim.eventually (lt_mem_nhds (show benchmark-s < benchmark by linarith))] with n a b
    rintro e ⟨v,hv,_,_,_,z⟩
    have p : root n*payoff (edges (Dim n)) v ≤ root n*uniform n :=
      mul_le_mul_of_nonneg_left (valueBound _ _ hv) (by unfold root; positivity)
    change benchmark-s < productValue n at b
    linarith only [p,z,b,a e,hs]
  · intro h a ha
    let s := (a-benchmark)/7
    have hs : 0 < s := by unfold s; linarith
    have t : Tendsto (fun n => 2*scale n) atTop (𝓝 0) := by simpa using scaleZero.const_mul 2
    filter_upwards [h s hs,t.eventually (gt_mem_nhds (pow_pos hs 2)),
      lim.eventually (gt_mem_nhds (show benchmark < benchmark+s by linarith)),
      gapLimit.eventually (gt_mem_nhds hs)] with n no sm lp g
    intro ev
    by_contra! big
    have e : Odd (Fintype.card (Dim n)) := by simpa [Dim] using ev.add_one
    have z := scalePos n
    have p := thresholdPos s hs
    apply no ev
    apply winningCost _ _ hs (le_of_lt sm) e
    · unfold targetCost
      exact Real.one_le_exp_iff.mpr (by positivity)
    · rw [targetCost,Real.log_exp]
      have y : scale n * (threshold s / (2*scale n)) = threshold s / 2 := by field_simp
      rw [y]; linarith
    · change productValue n < benchmark+s at lp
      change root n*(uniform n-optimum n) < s at g
      change a ≤ root n*uniform n at big
      linarith only [g,lp,big,hs,show 7*s = a-benchmark by unfold s; ring]

-- Scalar replay
theorem case0 : 3*((5322336447/10736475460:ℚ)^2) > ((2:ℚ)/3)^2 := by norm_num
theorem case1 : 3*((87038361/348549980:ℚ)^2) < ((2:ℚ)/3)^2 := by norm_num
theorem case2 : 5*((1856055505392250753942065564781521750479925255485099296314227783698468117010821958253562761558682638312842878138890977828462758385827562310265420260813194185453200/6480902383213098164723440915823989065761986676035271328373085191532764702638578987364218189952220952320940729128842436796197386531887140395905076559865048568811397:ℚ)^2) > ((4:ℚ)/5)^4 := by norm_num
theorem case3 : 5*((1854081474727092139241595116653042625857077214407548813318329079642312288363405640610908177611408595441677056376117175710921025550672987006140829739186805814546800/6481922212406155761631637972541160911865460994237865044878825228832444610778562124317520565955047876296522745824944393858929863125882586471770704690134951431188603:ℚ)^2) < ((4:ℚ)/5)^4 := by norm_num

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cube.finiteComparison
#print axioms Cube.Both.commute
#print axioms Cube.Both.contP
#print axioms Cube.Both.contCorr
#print axioms Cube.Both.contPay
#print axioms Cube.Both.center
#print axioms Cube.Both.perturb
#print axioms Cube.Both.fill
#print axioms Cube.Both.payScale
#print axioms Cube.Both.clean
#print axioms Cube.Both.unchanged
#print axioms Cube.Both.fullShell
#print axioms Cube.Both.thresholdPos
#print axioms Cube.Both.scalePos
#print axioms Cube.Both.scaleZero
#print axioms Cube.Both.pBound
#print axioms Cube.Both.round
#print axioms Cube.Both.barrier
#print axioms Cube.Both.eventualBound
#print axioms Cube.Both.zSplit
#print axioms Cube.Both.depth
#print axioms Cube.Both.primal
#print axioms Cube.Both.powerBound
#print axioms Cube.Both.factor
#print axioms Cube.Both.control
#print axioms Cube.Both.exponentialCost
#print axioms Cube.Both.single
#print axioms Cube.Both.admissibleProduct
#print axioms Cube.Both.pureSeeds
#print axioms Cube.Both.pureAxes
#print axioms Cube.Both.blockIntegral
#print axioms Cube.Both.blockRest
#print axioms Cube.Both.productEvery
#print axioms Cube.Both.sharpCoherent
#print axioms Cube.Both.exactReduction
#print axioms Cube.Both.inside
#print axioms Cube.Both.adjacent
#print axioms Cube.Both.degClose
#print axioms Cube.Both.off
#print axioms Cube.Both.unitSpin
#print axioms Cube.Both.spinCS
#print axioms Cube.Both.gateTens
#print axioms Cube.Both.track
#print axioms Cube.Both.independent
#print axioms Cube.Both.consChain
#print axioms Cube.Both.foldPower
#print axioms Cube.Both.second
#print axioms Cube.Both.dyadic
#print axioms Cube.Both.concentration
#print axioms Cube.Both.coherent
#print axioms Cube.Both.phaseBool
#print axioms Cube.Both.phaseSq
#print axioms Cube.Both.planeOdd
#print axioms Cube.Both.tagSq
#print axioms Cube.Both.tagShift
#print axioms Cube.Both.tagInv
#print axioms Cube.Both.twiceRev
#print axioms Cube.Both.anti
#print axioms Cube.Both.revIsom
#print axioms Cube.Both.revAdd
#print axioms Cube.Both.revScale
#print axioms Cube.Both.pAdd
#print axioms Cube.Both.pScale
#print axioms Cube.Both.pp
#print axioms Cube.Both.pNeg
#print axioms Cube.Both.revNeg
#print axioms Cube.Both.revNorm
#print axioms Cube.Both.splitPay
#print axioms Cube.Both.signSector
#print axioms Cube.Both.signedBound
#print axioms Cube.Both.attained
#print axioms Cube.Both.peakEigen
#print axioms Cube.Both.peakOverlap
#print axioms Cube.Both.twinMax
#print axioms Cube.Both.twinShell
#print axioms Cube.Both.winningCost
#print axioms Cube.Both.missedPhase
#print axioms Cube.Both.repair
#print axioms Cube.Both.exactTest
#print axioms Cube.Both.case0
#print axioms Cube.Both.case1
#print axioms Cube.Both.case2
#print axioms Cube.Both.case3
#print axioms Cube.Both.tollpos
#print axioms Cube.Both.sweepPair
#print axioms Cube.Both.sweepSum
#print axioms Cube.Both.wordBound
#print axioms Cube.Both.total
#print axioms Cube.Both.gateHerm
#print axioms Cube.Both.herm
#print axioms Cube.Both.align
#print axioms Cube.Both.primalBranch
#print axioms Cube.Both.branchBound
#print axioms Cube.Both.cutIns
#print axioms Cube.Both.insCut
#print axioms Cube.Both.insFlip
#print axioms Cube.Both.zeroFlip
#print axioms Cube.Both.insInj
#print axioms Cube.Both.nearIns
#print axioms Cube.Both.bitSign
#print axioms Cube.Both.shiftMask
#print axioms Cube.Both.packZero
#print axioms Cube.Both.packOne
#print axioms Cube.Both.packShift
#print axioms Cube.Both.sliceDot
#print axioms Cube.Both.mass
#print axioms Cube.Both.alignedSlice
#print axioms Cube.Both.normalized
#print axioms Cube.Both.sectionBound
#print axioms Cube.Both.drop
#print axioms Cube.Both.adjacentDimensions
#print axioms Cube.Both.oddSuffices
#print axioms Cube.Both.evenCross
#print axioms Cube.Both.toggle
#print axioms Cube.Both.kernelShift
#print axioms Cube.Both.kernelSym
#print axioms Cube.Both.kReal
#print axioms Cube.Both.kSq
#print axioms Cube.Both.deltaK
#print axioms Cube.Both.rawApply
#print axioms Cube.Both.rawSym
#print axioms Cube.Both.rawSquare
#print axioms Cube.Both.dualInner
#print axioms Cube.Both.dualLeft
#print axioms Cube.Both.dualRight
#print axioms Cube.Both.dualNorm
#print axioms Cube.Both.dualReads
#print axioms Cube.Both.turnTwo
#print axioms Cube.Both.dualGate
#print axioms Cube.Both.dualBranch
end Cube.Both
