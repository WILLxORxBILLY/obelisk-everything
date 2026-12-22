import Bare
import Cube
import Ten
namespace Directions
set_option maxHeartbeats 8000000
set_option maxRecDepth 16384
set_option synthInstance.maxSize 8192
variable {V I : Type} [DecidableEq I] {s : Space V} (f : Frame s I)

theorem tau_original (i : I) : tau s (f.d i) (f.e i) = mate f i := by
  unfold tau
  rw [s.sym,f.dual]
  simp [delta,mate]

theorem fixed_probe_iff (i : I) (t : V) :
    tau s (f.d i) t = t ↔ s.B (f.d i) t = false := by
  unfold tau
  rw [s.sym]
  cases e : s.B (f.d i) t
  · simp
  · simp only [ite_true,Bool.true_eq_false,iff_false]
    intro h
    have j := congrArg (fun u => s.B u (f.e i)) h
    change s.B (s.add t (f.d i)) (f.e i) = s.B t (f.e i) at j
    rw [s.bil,f.dual] at j
    simp [delta] at j

theorem separating_iff_moved (i : I) (b : s.Q (f.d i) = true) (t : V) :
    Recover (fun x : World f i => (read f i x,s.B x.val t)) Subtype.val ↔
      tau s (f.d i) t ≠ t := by
  simp [compare_iff,safe,b,fixed_probe_iff]

theorem invariant_fails (i : I) (b : s.Q (f.d i) = true)
    {Y : Type} (k : V → Y) (h : ∀ x, k (tau s (f.d i) x) = k x) :
    ¬ Recover (fun x : World f i => (read f i x,k x.val)) Subtype.val := by
  rw [exact_repair]
  intro ok
  exact ok b ((congrArg k (tau_original f i)).symm.trans (h _)).symm

/-- A transported probe can be saved as a site. Its scalar answer remains unchanged. -/
theorem transported (i : I) (b : s.Q (f.d i) = true)
    (p : V → V) (h : ∀ x, p (tau s (f.d i) x) = tau s (f.d i) (p x)) :
    (¬ Recover (fun x : World f i => (read f i x,s.B x.val (p x.val))) Subtype.val) ∧
    (Recover (fun x : World f i => (read f i x,p x.val)) Subtype.val ↔
      s.B (f.d i) (p (f.e i)) = true) := by
  constructor
  · apply invariant_fails f i b (fun x => s.B x (p x))
    intro x
    rw [h,tau_B]
  · rw [exact_repair f i p,← tau_original,h]
    simp only [b,true_implies,ne_eq,eq_comm (a:=p (f.e i)),fixed_probe_iff]
    cases s.B (f.d i) (p (f.e i)) <;> decide

def Panel {J : Type} (p : J → V) :=
  (∀ j, s.Q (p j) = true) ∧
  ∀ i, Recover (fun x : World f i => (read f i x,fun j => s.B x.val (p j))) Subtype.val
theorem panel_iff {J : Type} (p : J → V) :
    Panel f p ↔ (∀ j, s.Q (p j) = true) ∧
      ∀ i, s.Q (f.d i) = true → ∃ j, s.B (f.d i) (p j) = true := by
  unfold Panel
  apply and_congr_right
  intro _
  apply forall_congr'
  intro i
  rw [exact_repair f i (fun x j => s.B x (p j))]
  constructor
  · intro k b
    apply Classical.byContradiction
    intro m
    apply k b
    funext j
    have e : s.B (f.d i) (p j) = false := by
      cases v : s.B (f.d i) (p j)
      · rfl
      · exact (m ⟨_,v⟩).elim
    simp only [mate,s.bil,e,Bool.xor_false]
  · intro k b eq
    obtain ⟨j,v⟩ := k b
    have w := congrFun eq j
    simp [mate,s.bil,v] at w

def common (t : V) := s.Q t = true ∧ ∀ i, Recover
  (fun x : World f i => (read f i x,s.B x.val t)) Subtype.val

theorem common_iff (h : blind f) (t : V) :
    common f t ↔ s.Q t = true ∧ ∀ i, s.B (f.d i) t = true := by
  simp [common,compare_iff,safe,h _]

theorem ten_common (t : Vec 10) : common ten t ↔ t = 1023 := by
  rw [common_iff ten ten_norms]
  have test : ∀ j : Fin 1024, (tenQ.Q (BitVec.ofFin j) = true ∧
      ∀ i, tenQ.B (ten.d i) (BitVec.ofFin j) = true) ↔ (BitVec.ofFin j : Vec 10) = 1023 :=
    by decide +kernel
  exact test t.toFin

theorem cube_no_common (t : Vec 8) : ¬ common cube t := by
  rw [common_iff cube cube_norms]
  have test : ∀ j : Fin 256, ¬ (cubeQ.Q (BitVec.ofFin j) = true ∧
      ∀ i, cubeQ.B (cube.d i) (BitVec.ofFin j) = true) := by decide +kernel
  exact test t.toFin

theorem cube_panel : Panel cube (fun b : Bool => if b then 18 else 237) := by
  rw [panel_iff]
  decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms tau_original
#print axioms fixed_probe_iff
#print axioms separating_iff_moved
#print axioms invariant_fails
#print axioms transported
#print axioms panel_iff
#print axioms common_iff
#print axioms ten_common
#print axioms cube_no_common
#print axioms cube_panel
end Directions
