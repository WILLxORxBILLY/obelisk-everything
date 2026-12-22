import Neutral
import Witness
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation Relational OriginInterval
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 600000
set_option maxRecDepth 28000

-- Deleting precisely the guarded write, with no changes to probes, selector or contact.
def muted (s : Seed) (req : Option Bool) (z : Box) :=
  let g := Native.probes s.x s.y req z
  contact s.x s.y (z.1,g.1,z.2.2) g.2.1
def quiet (s : Seed) := muted s none
def ask (s : Seed) (z : Box) (b : Bool) := run (quiet s) 7 (muted s (some b) z)
def controlBox (s : Seed) (w : W) := w.foldl (ask s) (startBox s)
def controlBit (s : Seed) (w : W) := readBox s (controlBox s w)
theorem muting (s : Seed) (req : Option Bool) (p : Ports) :
    muted s req (packAt s p)=
      packAt s (fixed s.x.1 s.y.1 (control s.x.1 s.y.1 req p).1 p) := by
  rw [muted,packAt,probeLaw _ _ _ s.lit s.free]
  exact fired _ _ _ s.lit s.free _ _ _ _
theorem greyCycle (s : Seed) (q : Q) (b : Bool) :
    ask s (embed s (q,false)) b=embed s (Receiver.shift q b,false) := by
  let t := fun i => packAt s (shadow s.x.1 s.y.1 q b i)
  have h : embed s (q,false)=t 0 :=
    congrArg (packAt s) (greyOpen _ _ s.lit.1 s.lit.2.1 s.lit.2.2 q b).symm
  rw [h]
  apply eight (quiet s) (muted s (some b)) t
  intro i
  have g := greyEdges _ _ s.lit.1 s.lit.2.1 s.lit.2.2 q b i
  have step : muted s (if i=0 then some b else none) (t i) =
      if i=7 then embed s (Receiver.shift q b,false) else t (i+1) := by
    unfold t
    rw [muting,g.1,g.2]
    split <;> rfl
  by_cases hi : i=0
  · rw [ite_eq_left hi] at step ⊢;exact step
  · rw [ite_eq_right hi] at step ⊢;exact step
theorem greyWord (s : Seed) (w : W) :
    controlBox s w=embed s (code w,false) := by
  induction w using List.reverseRecOn with
  | nil => exact blank s
  | append_singleton w c ih =>
    have h : controlBox s (w++[c])=ask s (controlBox s w) c := by
      simp only [controlBox,List.foldl_append,List.foldl_cons,List.foldl_nil]
    rw [h,ih,greyCycle,Receiver.multiplication,BoundaryFoundation.join]
    simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]
theorem greyEight (s : Seed) (q : Q) :
    run (quiet s) 8 (embed s (q,false)) =
    embed s (Receiver.shift q (Native.next (q,false)),false) := by
  have k : quiet s (embed s (q,false))=muted s (some (Native.next (q,false))) (embed s (q,false)) := by
    unfold quiet embed
    rw [muting,muting,(oriented s (q,false) false).2]
  rw [show 8=1+7 by decide,Encounter.add]
  change run (quiet s) 7 (quiet s (embed s (q,false)))=_
  rw [k]
  exact greyCycle s q _
theorem returns (s : Seed) : run (quiet s) 64 (startBox s)=startBox s := by
  let f := fun q : Q => Receiver.shift q (Native.next (q,false))
  have a (n : Nat) : run (quiet s) (n*8) (startBox s)=embed s (run f n 0,false) := by
    induction n with
    | zero => exact blank s
    | succ n ih => rw [Nat.succ_mul,Encounter.add,ih,greyEight];rfl
  have ret : run f 8 0=0 := by unfold f; decide +kernel
  have e := a 8
  rw [ret] at e
  exact e.trans (blank s).symm

theorem bareExact (s : Seed) : Exact (controlBit s) := by
  intro u v
  constructor
  · intro h
    have test : ∀ i j : Q, (∀ t : Q,
        output (ObeliskV6.Bridges.QuaternionClass.mul i t,false) =
        output (ObeliskV6.Bridges.QuaternionClass.mul j t,false)) → i=j := by decide +kernel
    apply test
    intro t
    have a := congrFun h (BoundaryFoundation.rep t)
    simp only [Future,controlBit,greyWord,readable,BoundaryFoundation.join,BoundaryFoundation.reps] at a
    exact a
  · intro e
    funext t
    simp only [Future,controlBit,greyWord,BoundaryFoundation.join,e]

theorem contrast (s : Seed) :
    Doubles (controlBit s) ∧ ¬ Break (controlBit s) ∧
    (∀ t, controlBox s (abab++t)=controlBox s (baba++t)) ∧
    run (quiet s) 64 (startBox s)=startBox s ∧
    Regime (answer s) ∧ Break (answer s) :=
  ⟨(triangle.mp (bareExact s)).1,fun b => b ((bareExact s _ _).mpr (by decide +kernel)),
    fun t => by rw [greyWord,greyWord,BoundaryFoundation.join,BoundaryFoundation.join,
      show code abab=code baba by decide +kernel],returns s,(observer s).1,(observer s).2.1⟩

def which (b : Bool) : W := if b then baba else abab
theorem cost (s : Seed) {Y : Type} (tag : Bool → Y) :
    Reads (fun b => (controlBox s (which b),tag b)) (fun b => Future (answer s) (which b))
      ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k e
    have t : controlBox s (which false)=controlBox s (which true) := by
      rw [greyWord,greyWord,show code (which false)=code (which true) by decide +kernel]
    exact (observer s).2.1 (k false true (Prod.ext t e))
  · intro sep i j t
    have a := (Prod.mk.inj t).2
    cases i <;> cases j
    · rfl
    · exact (sep a).elim
    · exact (sep a.symm).elim
    · rfl
end Native
