import Obelisk.Recovery
import ObeliskV6.Analysis.Record.Born

namespace Channels
noncomputable section
open Pooled FromOtherness
set_option maxHeartbeats 1800000

def Decodes {X Y : Type} (f : X → Y) (t : X → Bool) :=
  ∃ d : {y // ∃ x, f x = y} → Bool, ∀ x, d ⟨f x,x,rfl⟩ = t x
theorem two {Y : Type} (f : Bool → Y) :
    Decodes f id ↔ f false ≠ f true := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true e)
  · intro h a b e
    cases a <;> cases b <;> first | rfl | exact (h e).elim | exact (h e.symm).elim

-- Doubled index (i,j) carries the relative charge of a density entry.
variable {I : Type}
abbrev Op (I : Type) := I → I → ℂ
def odd (q : I → Bool) (i j : I) := q i ^^ q j
def Block (q : I → Bool) (A : Op I) :=
  ∀ i j, odd q i j = true → A i j = 0

-- An environment may have either charge. Taking a partial trace uses one
-- common environment label, while preparation and effect use different ones.
def gram {L : Type} [Fintype L] (A : L → I → ℂ) : Op I :=
  fun i j => ∑ l, A l i * star (A l j)
theorem discard {L : Type} [Fintype L] (q : I → Bool) (A : L → I → ℂ)
    (s : L → Bool) (g : ∀ l i, A l i ≠ 0 → q i = s l) :
    Block q (gram A) := by
  intro i j h
  apply Finset.sum_eq_zero
  intro l _
  by_cases a : A l i = 0
  · simp [a]
  by_cases b : A l j = 0
  · simp [b]
  simp [odd,g l i a,g l j b] at h

-- A step can include a word (r = its rotation bit), or a noise branch
-- (r = false). Only conservation of the doubled index is required.
structure Step (q : I → Bool) where
  r : Bool
  F : I → I → I → I → ℂ
  keep : ∀ i j x y, F i j x y ≠ 0 → odd q i j = odd q x y

def instrument {L : Type} [Fintype L] {q : I → Bool}
    (K : L → Op I) (s : L → Bool)
    (h : ∀ l i x, K l i x ≠ 0 → q i = (q x ^^ s l)) : Step q where
  r := false
  F i j x y := ∑ l, K l i x * star (K l j y)
  keep := by
    intro i j x y v
    by_contra bad
    apply v
    apply Finset.sum_eq_zero
    intro l _
    by_cases a : K l i x = 0
    · simp [a]
    by_cases b : K l j y = 0
    · simp [b]
    apply False.elim
    apply bad
    unfold odd
    rw [h l i x a,h l j y b]
    exact (by decide +kernel : ∀ a b d : Bool, ((a ^^ d) ^^ (b ^^ d)) = (a ^^ b)) _ _ _

variable {q : I → Bool}
def sg (r : Bool) : ℂ := if r then -1 else 1
theorem sg_add (a b : Bool) : sg (a ^^ b) = sg a * sg b := by
  cases a <;> cases b <;> simp [sg]
def flip (q : I → Bool) (r : Bool) (A : Op I) : Op I :=
  fun i j => sg (r && odd q i j) * A i j
theorem flip_zero (q : I → Bool) (A : Op I) : flip q false A = A := by
  funext i j; simp [flip,sg]
theorem flip_add (q : I → Bool) (a b : Bool) (A : Op I) :
    flip q a (flip q b A) = flip q (a ^^ b) A := by
  funext i j
  unfold flip
  rw [← mul_assoc,← sg_add]
  cases odd q i j <;> simp

variable [Fintype I]
def applyStep (k : Step q) (A : Op I) : Op I :=
  fun i j => ∑ x, ∑ y, k.F i j x y * A x y
theorem transport (k : Step q) (A : Op I) (r : Bool) :
    applyStep k (flip q r A) = flip q r (applyStep k A) := by
  funext i j
  simp only [applyStep,flip,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro y _
  by_cases z : k.F i j x y = 0
  · simp [z]
  rw [k.keep i j x y z,mul_left_comm]
theorem preserves (k : Step q) (A : Op I) (a : Block q A) :
    Block q (applyStep k A) := by
  intro i j h
  apply Finset.sum_eq_zero
  intro x _
  apply Finset.sum_eq_zero
  intro y _
  by_cases z : k.F i j x y = 0
  · simp [z]
  rw [a x y ((k.keep i j x y z).symm.trans h),mul_zero]

def parity : List (Step q) → Bool
  | [] => false
  | k::ks => k.r ^^ parity ks
def run (t : Bool) (A : Op I) : List (Step q) → Op I
  | [] => A
  | k::ks => flip q (t && k.r) (applyStep k (run t A ks))
theorem all_depth (A : Op I) (ks : List (Step q)) :
    run true A ks = flip q (parity ks) (run false A ks) := by
  induction ks with
  | nil => exact (flip_zero q A).symm
  | cons k ks ih =>
    simp only [run,parity,Bool.true_and,Bool.false_and,flip_zero,ih,transport,flip_add]
theorem generated (A : Op I) (a : Block q A) (ks : List (Step q)) :
    Block q (run false A ks) := by
  induction ks with
  | nil => exact a
  | cons k ks ih =>
    simp only [run,Bool.false_and,flip_zero]
    exact preserves k _ ih

def bornRead (E A : Op I) : ℝ := ∑ i, ∑ j, (E j i * A i j).re
def cross (q : I → Bool) (E A : Op I) : ℝ :=
  ∑ i, ∑ j, if odd q i j then (E j i * A i j).re else 0
def readout (A E : Op I) (ks : List (Step q)) (t : Bool) :=
  bornRead E (run t A ks)
theorem gap (A E : Op I) (ks : List (Step q)) :
    readout A E ks false - readout A E ks true =
      if parity ks then 2 * cross q E (run false A ks) else 0 := by
  unfold readout
  rw [all_depth]
  cases parity ks
  · simp [flip_zero]
  simp only [bornRead,cross,← Finset.sum_sub_distrib,Finset.mul_sum,↓reduceIte]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  cases h : odd q i j <;> simp [flip,sg,h]; ring
theorem criterion (A E : Op I) (ks : List (Step q)) :
    Decodes (readout A E ks) id ↔
      parity ks = true ∧ cross q E (run false A ks) ≠ 0 := by
  rw [two,← sub_ne_zero,gap]
  cases parity ks <;> simp
theorem one_missing (A E : Op I) (ks : List (Step q))
    (h : Block q A ∨ Block q E) : readout A E ks false = readout A E ks true := by
  have z : cross q E (run false A ks) = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    apply Finset.sum_eq_zero
    intro j _
    cases e : odd q i j
    · simp
    rcases h with h|h
    · simp [generated A h ks i j e]
    · have v : odd q j i = true := by unfold odd at *; rw [Bool.xor_comm,e]
      simp [h j i v]
  rw [← sub_eq_zero,gap,z]; simp
def record (q : I → Bool) (A E : Op I) (t : Bool) :=
  fun ks : List (Step q) => readout A E ks t
theorem impossible (A E : Op I) (h : Block q A ∨ Block q E) :
    ¬ Decodes (record q A E) id := by
  rw [two]
  exact fun k => k (funext fun ks => one_missing A E ks h)

-- A single arbitrary twist-independent device anywhere between two
-- mode-preserving circuits is insufficient if both ends are generated.
theorem fixed_state (A : Op I) (h : Block q A) (ks : List (Step q)) :
    run true A ks = run false A ks := by
  rw [all_depth]
  funext i j
  cases v : odd q i j
  · simp [flip,sg,v]
  · simp [flip,generated A h ks i j v]
theorem one_device (A E : Op I) (a : Block q A) (e : Block q E)
    (pre post : List (Step q)) (device : Op I → Op I) :
    readout (device (run false A pre)) E post false =
      readout (device (run true A pre)) E post true := by
  rw [fixed_state A a pre]
  exact one_missing _ _ _ (Or.inr e)

-- An independent mixed preparation and a binary effect on J+, K+.
-- The two Bloch vectors need not match. Complement is the antipode.
def changed (r : Bool) (s : Ball) : Ball :=
  ⟨if r then -s.x else s.x,if r then -s.y else s.y,s.z,s.r,s.lo,s.hi,
    by cases r <;> simp [s.norm]⟩
def antipode (s : Ball) : Ball :=
  ⟨-s.x,-s.y,-s.z,s.r,s.lo,s.hi,by simp [s.norm]⟩
def response (s e : Ball) (r : Bool) :=
  ((rho (changed r s) * rho e).trace).re
def xy (s e : Ball) := s.x*e.x + s.y*e.y
theorem formula (s e : Ball) (r : Bool) :
    response s e r = (1+s.z*e.z+(if r then -xy s e else xy s e))/2 := by
  unfold response
  rw [FromOtherness.trace_rule,Complex.ofReal_re]
  cases r <;> simp [changed,xy] <;> ring
theorem total (s e : Ball) (r : Bool) :
    response s e r + response s (antipode e) r = 1 := by
  rw [formula,formula]
  cases r <;> simp [xy,antipode] <;> ring
theorem physical (s e : Ball) (r : Bool) :
    0 ≤ response s e r ∧ response s e r ≤ 1 := by
  unfold response
  rw [FromOtherness.trace_rule,Complex.ofReal_re]
  let x := changed r s
  change 0 ≤ (1+x.x*e.x+x.y*e.y+x.z*e.z)/2 ∧ (1+x.x*e.x+x.y*e.y+x.z*e.z)/2 ≤ 1
  have a : x.x^2+x.y^2+x.z^2 ≤ 1 := by rw [← x.norm]; nlinarith [x.lo,x.hi]
  have b : e.x^2+e.y^2+e.z^2 ≤ 1 := by rw [← e.norm]; nlinarith [e.lo,e.hi]
  constructor
  · nlinarith [sq_nonneg (x.x+e.x),sq_nonneg (x.y+e.y),sq_nonneg (x.z+e.z)]
  · nlinarith [sq_nonneg (x.x-e.x),sq_nonneg (x.y-e.y),sq_nonneg (x.z-e.z)]
theorem contrast (s e : Ball) :
    response s e false - response s e true = xy s e := by
  rw [formula,formula]; simp; ring
theorem calibrated (s e : Ball) :
    Decodes (response s e) id ↔ xy s e ≠ 0 := by
  rw [two,← sub_ne_zero,contrast]
def along (x : ℝ) (h : |x| ≤ 1) : Ball :=
  ⟨x,0,0,|x|,abs_nonneg _,h,by simp⟩
def source := along (1/2) (by norm_num)
def effect := along (1/3) (by norm_num)
def erased := along 0 (by norm_num)
def orthogonal : Ball := ⟨0,1/3,0,1/3,by norm_num,by norm_num,by norm_num⟩
theorem noisy_example :
    source.r < 1 ∧ effect.r < 1 ∧ source.r ≠ effect.r ∧
    response source effect false = 7/12 ∧ response source effect true = 5/12 ∧
    Decodes (response source effect) id := by
  rw [formula,formula,calibrated]
  norm_num [source,effect,along,xy]
theorem quadrature : effect.r = orthogonal.r ∧
    response source orthogonal false = response source orthogonal true := by
  rw [formula,formula]
  norm_num [effect,orthogonal,source,along,xy]

-- Unknown devices. Only the symmetric exchange pair is used. No
-- promise on the relative phase beyond nonzero real overlap.
abbrev Live := Bool × {z : Ball × Ball // xy z.1 z.2 ≠ 0}
def setting (r : Bool) (x : Live) :=
  response x.2.val.1 x.2.val.2 (x.1 && r)
def both (x : Live) := (setting false x, setting true x)
theorem compare (x : Live) : (both x).1 = (both x).2 ↔ x.1 = false := by
  rcases x with ⟨t,⟨s,e⟩,p⟩
  cases t
  · exact iff_of_true rfl rfl
  · exact iff_of_false ((two _).mp ((calibrated s e).mpr p)) (by simp)
theorem two_settings : Decodes both Prod.fst := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  have k : x.1 = false ↔ y.1 = false := by rw [← compare,← compare,h]
  change x.1 = y.1
  cases a : x.1 <;> cases b : y.1 <;> simp_all
def known : {z : Ball × Ball // xy z.1 z.2 ≠ 0} :=
  ⟨(source,effect),by norm_num [source,effect,along,xy]⟩
def opposite : {z : Ball × Ball // xy z.1 z.2 ≠ 0} :=
  ⟨(source,antipode effect),by norm_num [source,effect,along,antipode,xy]⟩
theorem single_fails (r : Bool) : ¬ Decodes (setting r) Prod.fst := by
  intro h
  let x : Live := (false,known)
  let y : Live := (true,if r then opposite else known)
  have k : setting r x = setting r y := by
    cases r
    · rfl
    · change response source effect false = response source (antipode effect) true
      rw [formula,formula]
      norm_num [source,effect,antipode,along,xy]
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y k)

-- Explicit generators for the sharp two-use repair. The input and final
-- flag are diagonal. Reset and measure are independent external channels.
abbrev Bit := Fin 2
def charge (i : Bit) := decide (i = 1)
def eye (i j : Bit) : ℂ := if i = j then 1 else 0
def diag0 (i j : Bit) : ℂ := if i = 0 ∧ j = 0 then 1 else 0
def turn : Step charge where
  r := true
  F i j x y := if i = x ∧ j = y then 1 else 0
  keep := by
    intro i j x y ne
    by_cases a : i = x ∧ j = y
    · rw [a.1,a.2]
    · simp [a] at ne
theorem idle (A : Op Bit) : applyStep turn A = A := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [applyStep,turn,Fin.sum_univ_two]
def mat (s : Ball) : Op Bit := fun i j => rho s i j
theorem represented (s : Ball) (t : Bool) :
    run t (mat s) [turn] = mat (changed t s) := by
  simp only [run,idle]
  funext i j
  fin_cases i <;> fin_cases j <;> cases t <;>
    simp [mat,flip,sg,turn,odd,charge,rho,changed] <;> ring
def prepare (s : Ball) (A : Op Bit) : Op Bit := fun i j => (A 0 0 + A 1 1) * mat s i j
def measure (e : Ball) (A : Op Bit) : Op Bit :=
  fun i j => if i = j then
    if i = 0 then (bornRead (mat e) A : ℂ) else (bornRead (mat (antipode e)) A : ℂ)
    else 0
theorem trace_eq (s e : Ball) (r : Bool) :
    bornRead (mat e) (mat (changed r s)) = response s e r := by
  simp [bornRead,mat,response,Matrix.trace,Matrix.diag,Matrix.mul_apply,Fin.sum_univ_two]
  ring
theorem initial : Block charge diag0 := by
  intro i j a
  fin_cases i <;> fin_cases j <;> simp_all [charge,odd,diag0]
def experiment (s e : Ball) (t : Bool) :=
  bornRead diag0 (measure e (run t (prepare s diag0) [turn]))
theorem implements (s e : Ball) (t : Bool) : experiment s e t = response s e t := by
  have a : prepare s diag0 = mat s := by funext i j; simp [prepare,diag0]
  unfold experiment
  rw [a,represented,← trace_eq]
  have z : ∀ A : Op Bit, bornRead diag0 (measure e A) = bornRead (mat e) A := by
    intro A
    change (∑ i, ∑ j, (diag0 j i * measure e A i j).re) = _
    simp [Fin.sum_univ_two,diag0,measure]
  exact z _
theorem minimum_two :
    (∀ (device : Op Bit → Op Bit) (pre post : List (Step charge)),
     readout (device (run false diag0 pre)) diag0 post false =
      readout (device (run true diag0 pre)) diag0 post true) ∧
    Decodes (experiment source effect) id := by
  refine ⟨fun f a b => one_device _ _ initial initial a b f,?_⟩
  rw [show experiment source effect = response source effect from funext (implements _ _)]
  exact noisy_example.2.2.2.2.2

-- Independent sign errors in two otherwise oppositely coherent ports.
-- x, y are probabilities of reversing each intended sign.
def agree (x y : ℝ) := (1-x)*(1-y)+x*y
theorem physical_coins (x y : ℝ) (a : |1-2*x| ≤ 1) (b : |1-2*y| ≤ 1) (t : Bool) :
    experiment (along (1-2*x) a) (along (1-2*y) b) t =
      if t then 1-agree x y else agree x y := by
  rw [implements,formula]
  cases t <;> simp [along,xy,agree] <;> ring
theorem coins_iff (x y : ℝ) (a : |1-2*x| ≤ 1) (b : |1-2*y| ≤ 1) :
    Decodes (experiment (along (1-2*x) a) (along (1-2*y) b)) id ↔
    x ≠ 1/2 ∧ y ≠ 1/2 := by
  rw [two,physical_coins,physical_coins]
  simp only [Bool.false_eq_true,↓reduceIte]
  rw [← sub_ne_zero,show agree x y - (1-agree x y) = (1-2*x)*(1-2*y) by unfold agree; ring,
    mul_ne_zero_iff]
  constructor
  · rintro ⟨u,v⟩; constructor <;> intro h <;> first | exact u (by linarith) | exact v (by linarith)
  · rintro ⟨u,v⟩; constructor <;> intro h <;> first | exact u (by linarith) | exact v (by linarith)

-- Local half-turn averaging, exact below any independent U(1) average.
-- The charge operator acts on all active registers, including memory.
def project (q : I → Bool) (A : Op I) : Op I :=
  fun i j => (A i j + flip q true A i j)/2
omit [Fintype I] in
theorem projected (q : I → Bool) (A : Op I) : Block q (project q A) := by
  intro i j h
  simp [project,flip,sg,h]
omit [Fintype I] in
theorem invariant_block (q : I → Bool) (A : Op I) (e : flip q true A = A) :
    Block q A := by
  intro i j h
  have v := congrFun (congrFun e i) j
  simp [flip,sg,h] at v
  linear_combination (norm := ring) -v / 2

-- Any operation with an unknown, freshly averaged frame. Frame
-- conjugation acts on both its input and its output, including outcomes.
def privateStep (q : I → Bool) (F : I → I → I → I → ℂ) : Step q where
  r := false
  F i j x y := (F i j x y +
    sg (odd q i j) * sg (odd q x y) * F i j x y)/2
  keep := by
    intro i j x y h
    cases a : odd q i j <;> cases b : odd q x y <;> simp_all [sg]

theorem fresh_no_reference (q : I → Bool) (A E : Op I) :
    ¬ Decodes (record q (project q A) E) id ∧
    ¬ Decodes (record q A (project q E)) id :=
  ⟨impossible _ _ (Or.inl (projected q A)),impossible _ _ (Or.inr (projected q E))⟩
theorem private_no_signal (q : I → Bool) (A E : Op I)
    (pre post : List (Step q)) (F : I → I → I → I → ℂ) :
    readout (project q A) E (pre ++ privateStep q F :: post) false =
      readout (project q A) E (pre ++ privateStep q F :: post) true :=
  one_missing _ _ _ (Or.inl (projected q A))

-- Even a perfectly correlated reference in one closure is allowed.
def joint {L : Type} (q : I → Bool) (d : L → Bool) (a : I × L) := q a.1 ^^ d a.2
def swapEntries [DecidableEq I] (h : I → I → ℂ) : Op (I × I) :=
  fun x y => if x.1 = y.2 ∧ x.2 = y.1 then h x.1 x.2 else 0
omit [Fintype I] in
theorem relational [DecidableEq I] (q : I → Bool) (h : I → I → ℂ) :
    Block (joint q q) (swapEntries h) := by
  rintro ⟨i,j⟩ ⟨k,l⟩ p
  simp only [swapEntries]
  split
  · rename_i a
    rcases a with ⟨rfl,rfl⟩
    simp [odd,joint,Bool.xor_comm] at p
  · rfl
theorem coherent_inside [DecidableEq I] (q : I → Bool) (h : I → I → ℂ) (E : Op (I × I)) :
    ¬ Decodes (record (joint q q) (swapEntries h) E) id :=
  impossible _ _ (Or.inl (relational q h))

-- Every independent repeat of a blind one-return record has equal branch
-- probabilities, even if choices depend on earlier outcomes.
def strategy (q : I → Bool) (A E : Op I) (t : Bool) (next : List Bool → List (Step q)) :
    List Bool → List Bool → ℝ
  | _, [] => 1
  | hist, x::xs =>
    (if x then record q A E t (next hist) else 1-record q A E t (next hist)) *
      strategy q A E t next (x::hist) xs
theorem fresh_adaptive (q : I → Bool) (A E : Op I) (z : Block q A ∨ Block q E)
    (next : List Bool → List (Step q)) (hist xs : List Bool) :
    strategy q A E false next hist xs = strategy q A E true next hist xs := by
  induction xs generalizing hist with
  | nil => rfl
  | cons a xs ih =>
    simp only [strategy,record,one_missing A E _ z]
    rw [ih]
-- Axiom audit
end
end Channels
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms FromOtherness.trace_rule
#print axioms Channels.two
#print axioms Channels.discard
#print axioms Channels.sg_add
#print axioms Channels.flip_zero
#print axioms Channels.flip_add
#print axioms Channels.transport
#print axioms Channels.preserves
#print axioms Channels.all_depth
#print axioms Channels.generated
#print axioms Channels.gap
#print axioms Channels.criterion
#print axioms Channels.one_missing
#print axioms Channels.impossible
#print axioms Channels.fixed_state
#print axioms Channels.one_device
#print axioms Channels.formula
#print axioms Channels.total
#print axioms Channels.physical
#print axioms Channels.contrast
#print axioms Channels.calibrated
#print axioms Channels.noisy_example
#print axioms Channels.quadrature
#print axioms Channels.compare
#print axioms Channels.two_settings
#print axioms Channels.single_fails
#print axioms Channels.idle
#print axioms Channels.represented
#print axioms Channels.trace_eq
#print axioms Channels.initial
#print axioms Channels.implements
#print axioms Channels.minimum_two
#print axioms Channels.physical_coins
#print axioms Channels.coins_iff
#print axioms Channels.projected
#print axioms Channels.invariant_block
#print axioms Channels.fresh_no_reference
#print axioms Channels.private_no_signal
#print axioms Channels.relational
#print axioms Channels.coherent_inside
#print axioms Channels.fresh_adaptive
