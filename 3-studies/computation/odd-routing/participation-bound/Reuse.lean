import Native
/-! A report is an ordinary visible label in a reachable port. Execute a
reversible program, write from that port and one active opposite-field
source to the designated output, then undo the program. The source
need not have a known label. No second copy of the preparation. -/
namespace Participation
open Shared Spare Joint ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X I : Type}

theorem sendFour (m : Device X) (h : Four m.step) (v : V) (x : X) :
    send m (send m (send m (send m x v) v) v) v = x := by
  by_cases e : v = 0
  · simp [send,e]
  · simp only [send,e]; exact h x _

variable [DecidableEq I]
theorem gateFour (m : Device X) (h : Four m.step) (w : Wire I) (x : I → X) :
    gate m (gate m (gate m (gate m x w) w) w) w = x := by
  funext i
  by_cases e : i = w.d
  · simp only [gate,e,ite_true,Ne.symm w.dl,Ne.symm w.dr,ite_false]
    exact sendFour m h _ _
  · simp only [gate,e,ite_false]

def execute (m : Device X) (x : I → X) (p : List (Wire I)) := p.foldl (gate m) x
def reverse : List (Wire I) → List (Wire I)
  | [] => []
  | g::p => reverse p ++ [g,g,g]
theorem clean (m : Device X) (h : Four m.step) (x : I → X) (p : List (Wire I)) :
    execute m (execute m x p) (reverse p) = x := by
  induction p generalizing x with
  | nil => rfl
  | cons g p ih =>
    rw [reverse]
    exact List.foldl_append.trans ((congrArg (fun z => execute m z [g,g,g])
      (ih (gate m x g))).trans (gateFour m h g x))

structure Probe (X : Type) where
  act : X → X
  undo : X → X
  back : ∀ x, undo (act x) = x
  port : X → V

def probe (m : Device X) (h : Four m.step) (p : List (Wire I)) (i : I) : Probe (I → X) :=
  ⟨fun x => execute m x p,fun x => execute m x (reverse p),fun x => clean m h x p,
    fun x => m.showV (x i)⟩

variable {B : Type}
def answer (a : Probe B) (x : B) := a.port (a.act x)
-- These three components are the working system, the source, and the output.
def report (m : Device X) (a : Probe B) (z : B × X × X) : B × X × X :=
  let y := a.act z.1
  (a.undo y,z.2.1,send m z.2.2 (F (a.port y) (m.showV z.2.1)))

theorem cleanReport (m : Device X) (a : Probe B) (x : B) (s d : X) :
    report m a (x,s,d) = (x,s,send m d (F (answer a x) (m.showV s))) := by
  simp only [report,answer,a.back]
theorem reportFour (m : Device X) (h : Four m.step) (a : Probe B) (z : B × X × X) :
    report m a (report m a (report m a (report m a z))) = z := by
  obtain ⟨x,s,d⟩ := z
  simp only [cleanReport,sendFour m h]

theorem copyLabel (m : Device X) (a : Probe B) (x : B) (s : X) (live : m.showV s ≠ 0) :
    F (m.showV (report m a (x,s,m.start)).2.2) (m.showV s) = answer a x := by
  rw [cleanReport]
  change F (m.showV (send m m.start _)) _ = _
  rw [sent,m.blank]
  exact (show ∀ u v : V, v ≠ 0 → F (0 ^^^ F u v) v = u by decide) _ _ live

def flag (v : V) := decide (v ≠ 0)
def compare (m : Device X) (a b : Probe B) (x : B) (s : X) :=
  report m b (report m a (x,s,m.start))
theorem compareClean (m : Device X) (a b : Probe B) (x : B) (s : X) :
    (compare m a b x s).1 = x ∧ (compare m a b x s).2.1 = s := by
  simp [compare,cleanReport]
theorem compareVisible (m : Device X) (a b : Probe B) (x : B) (s : X) (l : m.showV s ≠ 0) :
    flag (m.showV (compare m a b x s).2.2) = decide (answer a x ≠ answer b x) := by
  unfold compare
  rw [cleanReport,cleanReport]
  change flag (m.showV (send m (send m m.start _) _)) = _
  rw [sent,sent,m.blank]
  exact (show ∀ u v t : V, t ≠ 0 →
    flag ((0 ^^^ F u t) ^^^ F v t) = decide (u ≠ v) by decide) _ _ _ l

def bitPort (b : Bool) : V := if b then 1 else 0
theorem parityGate (m : Device X) (a b : Probe B) (x : B) (s : X) (l : m.showV s ≠ 0)
    (u v : Bool) (ha : answer a x = bitPort u) (hb : answer b x = bitPort v) :
    flag (m.showV (compare m a b x s).2.2) = (u ^^ v) := by
  rw [compareVisible _ _ _ _ _ l,ha,hb]
  exact (show ∀ i j, decide (bitPort i ≠ bitPort j) = (i ^^ j) by decide) u v

theorem parityCost (m : Device X) (a b : Probe B) (s : X) (l : m.showV s ≠ 0)
    (x : Input → B) (ha : ∀ i, answer a (x i) = bitPort (bit1 i))
    (hb : ∀ i, answer b (x i) = bitPort (bit2 i)) :
    Decode (fun i => m.showV (compare m a b (x i) s).2.2) parityOf := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  have p (k : Input) : flag (m.showV (compare m a b (x k) s).2.2) = parityOf k :=
    (parityGate m a b _ s l _ _ (ha k) (hb k)).trans (twoAnswers k.1 k.2)
  exact (p i).symm.trans ((congrArg flag e).trans (p j))
end Participation
