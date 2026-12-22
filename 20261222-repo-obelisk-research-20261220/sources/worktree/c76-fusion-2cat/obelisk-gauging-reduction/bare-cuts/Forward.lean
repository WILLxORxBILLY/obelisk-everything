import Mathlib.Basic.Complex.Basic
import Obelisk.Recovery
import ObeliskV6.Bridges.CosetTransport
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace Forward
open ObeliskV6.Bridges.QuaternionClass (Q mul)
def xbit (g : Q) := ObeliskV6.Bridges.QuaternionClass.x g == 1
def ybit (g : Q) := ObeliskV6.Bridges.QuaternionClass.y g == 1
-- Our four compatible draws per required seam. The two coin tosses
-- choose X and the centre. This indexes draws, never a coherent bypass.
def draw (y x z : Bool) : Q :=
  ⟨x.toNat + 2*y.toNat + 4*z.toNat, by cases x <;> cases y <;> cases z <;> decide⟩
theorem fair : (∀ y x z, xbit (draw y x z) = x ∧ ybit (draw y x z) = y) ∧
    (∀ g : Q, ∃! b : Bool × Bool, draw (ybit g) b.1 b.2 = g) := by
  constructor
  · decide +kernel
  · intro g
    refine ⟨(xbit g,decide (4 ≤ g.val)),?_,?_⟩
    · exact (by decide +kernel : ∀ a : Q, draw (ybit a) (xbit a) (decide (4 ≤ a.val)) = a) g
    · exact (by decide +kernel : ∀ (a : Q) (b : Bool × Bool),
        draw (ybit a) b.1 b.2 = a → b = (xbit a,decide (4 ≤ a.val))) g

def exponent (t : Bool) (g : Q) (active : List (Bool × Q)) :=
  active.foldr (fun a e => (t && a.1 && xbit g && xbit a.2) ^^ e) false

theorem zeroPhase (t y z : Bool) (a : List (Bool × Q)) :
    exponent t (draw y false z) a = false := by
  induction a with
  | nil => rfl
  | cons u a ih =>
    simp only [exponent,List.foldr_cons,(fair.1 y false z).1,Bool.and_false,Bool.false_and,
      Bool.false_xor]
    simpa only [exponent,(fair.1 y false z).1,Bool.and_false,Bool.false_and,Bool.false_xor] using ih

-- Arbitrary coherent sum over histories, at fixed common classical transcript.
-- Weight includes support, spectator indices, ordinary phases and final readout.
theorem neutral {A : Type} [AddCommMonoid A] [Neg A] (y z : Bool)
    (hist : List (A × List (Bool × Q))) :
    ∀ t : Bool, (hist.map (fun h =>
      if exponent t (draw y false z) h.2 then -h.1 else h.1)).sum =
      (hist.map Prod.fst).sum := by
  intro t
  simp [zeroPhase]

-- If the Y sectors have masses a,b and rejection c, the two X=0
-- labels per sector together with half of rejection give exactly half.
theorem split (a b c : ℝ) (total : a + b + c = 1) :
    a/4 + a/4 + b/4 + b/4 + c/2 = 1/2 := by linarith

variable {Ω : Type} [Fintype Ω]
abbrev Dist (Ω : Type) := Bool → Ω → ℝ
-- Enlarged adversary. On a charged draw we even grant an oracle.
-- The two charged continuations can be unrelated. Convex mix subsumes
-- private and public feedback on any common instrument outcomes.
inductive Budget (Ω : Type) [Fintype Ω] : ℕ → Dist Ω → Prop
  | stop (n) (q : Ω → ℝ) (pos : ∀ o, 0 ≤ q o) (norm : ∑ o, q o = 1) :
      Budget Ω n (fun _ => q)
  | mix {n} {p q : Dist Ω} (a : ℝ) (ha : 0 ≤ a) (hb : a ≤ 1)
      (l : Budget Ω n p) (r : Budget Ω n q) :
      Budget Ω n (fun t o => a * p t o + (1-a) * q t o)
  | query {n} {p : Dist Ω} (safe : Budget Ω n p) (q : Dist Ω)
      (pos : ∀ t o, 0 ≤ q t o) (norm : ∀ t, ∑ o, q t o = 1) :
      Budget Ω (n+1) (fun t o => (p t o + q t o)/2)

theorem common {n : ℕ} {p : Dist Ω} (h : Budget Ω n p) :
    ∃ r : Ω → ℝ, (∑ o, r o) = (1/2:ℝ)^n ∧ ∀ t o, r o ≤ p t o := by
  induction h with
  | stop n q pos norm =>
    refine ⟨fun o => (1/2:ℝ)^n*q o, ?_, ?_⟩
    · rw [← Finset.mul_sum,norm,mul_one]
    · intro t o
      exact mul_le_of_le_one_left (pos o) (pow_le_one₀ (by norm_num) (by norm_num))
  | mix a ha hb _ _ l r =>
    obtain ⟨u,hu,lu⟩ := l
    obtain ⟨v,hv,lv⟩ := r
    refine ⟨fun o => a*u o + (1-a)*v o, ?_, ?_⟩
    · rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,hu,hv]; ring
    · intro t o
      exact add_le_add (mul_le_mul_of_nonneg_left (lu t o) ha)
        (mul_le_mul_of_nonneg_left (lv t o) (by linarith))
  | query _ q pos _ ih =>
    obtain ⟨u,hu,lu⟩ := ih
    refine ⟨fun o => u o * (1/2), ?_, ?_⟩
    · rw [← Finset.sum_mul,hu,pow_succ]
    · intro t o
      linarith [pos t o,lu t o]

theorem risk {n : ℕ} {p : Dist Ω} (h : Budget Ω n p) (guess : Ω → Bool) :
    (1/2:ℝ)^n ≤ ∑ o, p (!(guess o)) o := by
  obtain ⟨r,hr,le⟩ := common h
  rw [← hr]
  exact Finset.sum_le_sum (fun i _ => le _ i)

theorem collision {n : ℕ} {p : Dist Ω} (h : Budget Ω n p) :
    ∃ o, 0 < p false o ∧ 0 < p true o := by
  obtain ⟨r,hr,le⟩ := common h
  by_contra k
  have a : (∑ o, r o) ≤ 0 := Finset.sum_nonpos (by
    intro i _
    exact le_of_not_gt (fun e => k ⟨i,lt_of_lt_of_le e (le false i),lt_of_lt_of_le e (le true i)⟩))
  rw [hr] at a
  exact (not_le.mpr (by positivity)) a

abbrev Live (p : Dist Ω) := {w : Bool × Ω // 0 < p w.1 w.2}
def read (p : Dist Ω) (w : Live p) := w.val.2
def target (p : Dist Ω) (w : Live p) := w.val.1
theorem allDepth {n : ℕ} {p : Dist Ω} (h : Budget Ω n p) :
    ¬ ∃ f : {y // ∃ w, read p w = y} → Bool,
      ∀ w, f ⟨read p w,w,rfl⟩ = target p w := by
  obtain ⟨o,a,b⟩ := collision h
  intro d
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d
    ⟨(false,o),a⟩ ⟨(true,o),b⟩ rfl)
end Forward

namespace Retry
open Filter
noncomputable def hit (a : ℝ) (t : Bool) := if t then (1-a)/536870912 else a/536870912
noncomputable def rate : ℝ := 1 / 1073741824
theorem balanced (t : Bool) : hit (1/2) t = rate := by cases t <;> norm_num [hit,rate]
theorem optimum (a : ℝ) :
    rate ≤ hit a false ∧ rate ≤ hit a true ↔ a=1/2 := by
  simp only [hit,rate,Bool.false_eq_true,ite_false,ite_true]
  constructor
  · rintro ⟨h,g⟩; linarith
  · rintro rfl; constructor <;> norm_num

noncomputable def pending (n : ℕ) : ℝ := (1-rate)^n
theorem residual (n : ℕ) : 0 < pending n := pow_pos (by norm_num [rate]) n
theorem step (n : ℕ) (t : Bool) :
    pending (n+1) + pending n * hit (1/2) t = pending n := by
  rw [balanced]; unfold pending; rw [pow_succ]; ring
theorem eventual : Tendsto pending atTop (nhds 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num [rate]) (by norm_num [rate])
theorem mean : HasSum pending (1073741824:ℝ) := by
  have h := hasSum_geometric_of_lt_one (r := 1-rate) (by norm_num [rate]) (by norm_num [rate])
  rw [show (1 - (1 - rate))⁻¹ = (1073741824 : ℝ) from by norm_num [rate]] at h
  exact h
end Retry
namespace Calibration
-- All eight forward pulses have the same vacuum eigenvalue z.
noncomputable def alt (z : ℂ) := 64*(z-1)^2
noncomputable def rim (z : ℂ) := 32*(z-1)^3+8*(z-1)^4
noncomputable def central (z : ℂ) := 128*alt z^2 + 256*alt z*rim z
theorem factorization (z : ℂ) :
    central z = 131072*(z-1)^4*(z+1)^2 := by
  unfold central alt rim
  ring
theorem unique (z : ℂ) :
    (central z = 0 ∧ alt z ≠ 0) ↔ z= -1 := by
  rw [factorization]
  simp only [mul_eq_zero, pow_eq_zero_iff (by decide : (4:ℕ)≠0),
    pow_eq_zero_iff (by decide : (2:ℕ)≠0),alt]
  constructor
  · rintro ⟨(h|h)|h,n⟩
    · norm_num at h
    · exact (n (by rw [h]; norm_num)).elim
    · exact eq_neg_of_add_eq_zero_left h
  · rintro rfl
    norm_num
theorem labelledFreeRate :
    (2:ℕ)*8192 + 2*128 + 8192/4 - 2*1024 = 16640 ∧
    8*128^2*33800=(4*16640:ℕ)^2 ∧
    8*128^2*128^2*4229229267081=(4*2056509:ℕ)^2*134217728 := by decide +kernel
end Calibration
-- Axiom audit
#print axioms Forward.fair
#print axioms Forward.zeroPhase
#print axioms Forward.neutral
#print axioms Forward.split
#print axioms Forward.common
#print axioms Forward.risk
#print axioms Forward.collision
#print axioms Forward.allDepth
#print axioms Retry.balanced
#print axioms Retry.optimum
#print axioms Retry.residual
#print axioms Retry.step
#print axioms Retry.eventual
#print axioms Retry.mean
#print axioms Calibration.factorization
#print axioms Calibration.unique
#print axioms Calibration.labelledFreeRate
