import Obelisk
import Delivery

namespace Succession
open ReturnClock AutonomousReturn ReturnClock.Gate
open Obelisk.Readings.PortRecovery (Rec slip slip_law)
set_option maxHeartbeats 60000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
abbrev Port := Fin 15
def act (a : Port) (s : Z) : Z :=
  let ((x,r,d),h) := s
  match a.val with
  | 0 => put s xrd | 1 => put s xry | 2 => put s rxd | 3 => put s rxy
  | 4 => put s dxy | 5 => put s dry | 6 => put s xhd | 7 => put s rhd
  | 8 => put s hxd | 9 => put s hxy | 10 => put s hrd | 11 => put s hry
  | 12 => z (x ^^^ pop h 1) r d h
  | 13 => z x (r ^^^ pop h 1) d h
  | _ => z x r (d ^^^ pop h 1) h

theorem reversal : ∀ a x r d h, act a (act a (z x r d h)) = z x r d h := by
  decide +kernel

def edgeBit (s : Z) (a b : Port) : Bool := decide (act b (act a s) ≠ act a (act b s))
def pairView (s : Z) (a b : Port) : Rec := (edgeBit s a b,edgeBit s b a)

/-- The fixed incident row theorem. Applies to arbitrary involutions. -/
theorem fixedRow {X : Type} (a b : X → X) (ha : ∀ s, a (a s) = s)
    (hb : ∀ s, b (b s) = s) (s : X) :
    b (a (a s)) = a (b (a s)) ↔ b (a s) = a (b s) := by
  rw [ha,← commutator a b ha hb]
  constructor
  · intro e
    rw [← e, hb]
  · intro e
    have h := congrArg b e
    rw [hb] at h
    exact h.symm

theorem still (a : Port) (s : Z) : edgeBit (act a s) a = edgeBit s a := by
  have inv (g : Port) (t : Z) : act g (act g t) = t := reversal g t.1.1 t.1.2.1 t.1.2.2 t.2
  funext b
  unfold edgeBit
  simp only [Ne, fixedRow (act a) (act b) (inv a) (inv b)]

theorem stationarySlip (s : Z) (a b : Port) :
    slip (false,false) (pairView s a b) (pairView (act a s) a b) := by
  have symm (t : Z) : edgeBit t b a = edgeBit t a b := by
    unfold edgeBit
    exact decide_eq_decide.mpr ne_comm
  apply (slip_law _ _ _).mpr
  unfold pairView
  rw [symm, symm s,still]
  cases edgeBit s a b <;> rfl

theorem rebound (pick : Z → Port) (accept : Port → (Port → Bool) → Prop)
    (law : ∀ t a, pick t = a ↔ accept a (edgeBit t a)) (s : Z) :
    let t := act (pick s) s
    act (pick t) t = s := by
  let a := pick s
  have k : pick (act a s) = a := (law _ _).mpr (by
    rw [still]
    exact (law s a).mp rfl)
  change act (pick (act a s)) (act a s) = s
  rw [k]
  exact reversal a s.1.1 s.1.2.1 s.1.2.2 s.2

def exchangePort (a : Port) : Port :=
  ([2,3,0,1,5,4,7,6,10,11,8,9,13,12,14] : List Port)[a.val]?.getD 14
def root := z 2 3 1 0
def rename (a : L) : L := if a == 2 then 3 else if a == 3 then 2 else a
def reflect (s : Z) := z (rename s.1.2.1) (rename s.1.1) (rename s.1.2.2) (rename s.2)

/-- A productive answer cannot respect every symmetry, even as a physical output. -/
theorem quietSymmetry :
    reflect root = root ∧ (∀ a b, edgeBit root (exchangePort a) (exchangePort b) =
      edgeBit root a b) ∧ (∀ a, act (exchangePort a) root = reflect (act a root)) ∧
    (∀ a, reflect (act a root) = act a root → act a root = root) := by decide +kernel

/-- Both old pulse exits are forced to the same intermediate state. -/
def oldAt (b : Bool) := dock (actual (if b then 24 else 20))
def destination (b : Bool) := dock (actual (if b then 25 else 21))
def checkpoint (s : Z) := allScenes.any (fun i => dock (actual i) == s)
def exitOK (b : Bool) (t : Z) : Prop :=
  t ≠ oldAt b ∧ (t = destination b ∨ checkpoint t = false)
instance (b : Bool) (t : Z) : Decidable (exitOK b t) := by unfold exitOK; infer_instance
def merge := z 2 3 1 1

theorem forcedExit : (∀ b a, exitOK b (act a (oldAt b)) → act a (oldAt b) = merge) ∧
    (∀ b, ∃ a, exitOK b (act a (oldAt b))) ∧ checkpoint merge = false := by decide +kernel

theorem lostExit (choose : Bool → Port)
    (valid : ∀ b, exitOK b (act (choose b) (oldAt b))) :
    let u := fun b => act (choose b) (oldAt b)
    ¬ Recover u destination ∧ Recover (fun b => (u b,b)) destination ∧
    ∀ {Y : Type} (k : Bool → Y), Recover (fun b => (u b,k b)) destination →
      k false ≠ k true := by
  let u := fun b => act (choose b) (oldAt b)
  have e : u false = u true := (forcedExit.1 false _ (valid false)).trans
    (forcedExit.1 true _ (valid true)).symm
  have ne : destination false ≠ destination true := by decide +kernel
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b he
    exact congrArg destination (congrArg Prod.snd he)
  · intro Y k h he
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext e he))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms reversal
#print axioms fixedRow
#print axioms still
#print axioms stationarySlip
#print axioms rebound
#print axioms quietSymmetry
#print axioms forcedExit
#print axioms lostExit
end Succession
