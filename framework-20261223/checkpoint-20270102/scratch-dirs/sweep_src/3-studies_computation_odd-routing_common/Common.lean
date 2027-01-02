import Obelisk.Readings.PortRecovery
import ObeliskV6.Bridges.ReturnRecovery

/-! Fixed blank and chronological active commands. The two live fields supply
PortRecovery.F. Access to every finite command word is a comparison domain.
A model may carry arbitrary extra state. Strong adds the persistence tests. -/
namespace Shared
open ObeliskV6.Bridges.ReturnRecovery
abbrev L := Fin 3
abbrev W := List L
def key (a : L) : V := ⟨a.val+1,by omega⟩
def Decode {I X Y : Type} (r : I → X) (f : I → Y) :=
  ∃ d : {x // ∃ i, r i = x} → Y, ∀ i, d ⟨r i,i,rfl⟩ = f i
def run {X : Type} (s : X → L → X) (x : X) (w : W) := w.foldl s x
def add (x : V) (a : L) := x ^^^ key a
def vis := run add 0

theorem mixed : (∀ a, Obelisk.Readings.PortRecovery.F (key a) (key a) = key a) ∧
    (∀ a, ∃ b c : L, b ≠ c ∧ Obelisk.Readings.PortRecovery.F (key b) (key c) = key a) ∧
    (∀ x a, add x a = Obelisk.Readings.PortRecovery.xor x (key a)) := by decide

structure Device (X : Type) where
  start : X
  showV : X → V
  step : X → L → X
  blank : showV start = 0
  cover : ∀ x a, showV (step x a) = add (showV x) a
  rev : ∀ a, (∀ x y, step x a = step y a → x = y) ∧ ∀ y, ∃ x, step x a = y
variable {X Y : Type}
def read (m : Device X) := run m.step m.start
def Four (s : X → L → X) := ∀ x a, run s x [a,a,a,a] = x
theorem revFour {s : X → L → X} (h : Four s) :
    ∀ a, (∀ x y, s x a = s y a → x = y) ∧ ∀ y, ∃ x, s x a = y := by
  intro a
  constructor
  · intro x y e
    exact (h x a).symm.trans ((congrArg (fun z => run s z [a,a,a]) e).trans (h y a))
  · exact fun y => ⟨run s y [a,a,a], h y a⟩
def flat : Device V := ⟨0,id,add,rfl,fun _ _ => rfl,revFour (by unfold Four; decide)⟩
theorem project (m : Device X) (w : W) : m.showV (read m w) = vis w := by
  suffices ∀ x : X, ∀ u : W, m.showV (run m.step x u) = run add (m.showV x) u by
    simpa only [read,vis,m.blank] using this m.start w
  intro x u
  induction u generalizing x with
  | nil => rfl
  | cons a u ih => exact (ih (m.step x a)).trans (congrArg (fun v => run add v u) (m.cover x a))
theorem liftDecode (m : Device X) {t : W → Y} (h : Decode vis t) : Decode (read m) t := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp h a b
    ((project m a).symm.trans ((congrArg m.showV e).trans (project m b)))
theorem bare (t : W → Y) : (∀ (Z : Type) (m : Device Z), Decode (read m) t) ↔ Decode vis t :=
  ⟨fun h => h _ flat, fun h _ m => liftDecode m h⟩

def Basic (s : X → L → X) := ∀ x a b c, a ≠ b → a ≠ c → b ≠ c →
  run s x [a,a] ≠ x ∧ run s x [a,b,c] ≠ x ∧ run s x [a,b] ≠ run s x [b,a] ∧
  run s x [a,b,a,b] ≠ x
def Apart (s : X → L → X) := ∀ x a b c d, a ≠ b → a ≠ c → b ≠ c →
  run s x [a,b,c] ≠ run s x [d,d]
def Strong (m : Device X) := Four m.step ∧ Basic m.step ∧ Apart m.step

abbrev Cell := V × V
def qstep (x : Cell) (a : L) : Cell := (add x.1 a, model x.1 (add x.1 a) x.2)
def swap (b : Bool) (i : V) : V :=
  if b then (if i = 1 then 2 else if i = 2 then 1 else i) else i
def other (b : Bool) (x : Cell) (a : L) : Cell :=
  let j := add x.1 a
  (j,Rival.table (swap b x.1) (swap b j) x.2)
def spin (x : Fin 3) (a : L) := if a = 2 then x else a + 1 - x
abbrev More := Cell × Fin 3
def enriched (b : Bool) (x : More) (a : L) : More := (other b x.1 a, spin x.2 a)

local instance cellAll (P : Cell → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ i j : V, P (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
set_option maxHeartbeats 20000000
theorem q4 : Four qstep := by unfold Four; decide +kernel
theorem o4 (b : Bool) : Four (other b) := by revert b; unfold Four; decide +kernel
theorem m4 (b : Bool) : Four (enriched b) := by
  intro x a
  exact Prod.ext (o4 b x.1 a) ((show Four spin by unfold Four; decide) x.2 a)
def Q : Device Cell := ⟨(0,0),Prod.fst,qstep,rfl,fun _ _ => rfl,revFour q4⟩
def R (b : Bool) : Device Cell := ⟨(0,0),Prod.fst,other b,rfl,fun _ _ => rfl,revFour (o4 b)⟩
def M (b : Bool) : Device More :=
  ⟨((0,0),0),fun x => x.1.1,enriched b,rfl,fun _ _ => rfl,revFour (m4 b)⟩
theorem qs : Strong Q := by
  refine ⟨q4,?_,?_⟩
  · change Basic qstep; unfold Basic; decide +kernel
  · change Apart qstep; unfold Apart; decide +kernel
theorem rb (b : Bool) : Basic (other b) := by revert b; unfold Basic; decide +kernel
theorem ms (b : Bool) : Strong (M b) := by
  refine ⟨m4 b,?_,?_⟩
  · intro x a d c i j k
    obtain ⟨u,v,w,z⟩ := rb b x.1 a d c i j k
    exact ⟨fun h => u (congrArg Prod.fst h),fun h => v (congrArg Prod.fst h),
      fun h => w (congrArg Prod.fst h),fun h => z (congrArg Prod.fst h)⟩
  · intro x a d c l i j k
    have h : Apart spin := by unfold Apart; decide +kernel
    exact fun e => h x.2 a d c l i j k (congrArg Prod.snd e)
end Shared
