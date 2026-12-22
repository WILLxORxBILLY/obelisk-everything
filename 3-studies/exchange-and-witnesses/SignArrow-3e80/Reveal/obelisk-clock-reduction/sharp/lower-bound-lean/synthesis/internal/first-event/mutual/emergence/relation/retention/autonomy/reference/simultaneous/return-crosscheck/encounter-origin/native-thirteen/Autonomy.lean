import Crossing
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver BoundaryFoundation
open ObeliskV6.Bridges.QuaternionClass (Q)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

def observe (marked sign side : Bool) :=
  if marked then !sign else sign || side
def readBox (s : Seed) (z : Box) :=
  observe (z.1.e.1 != 0) (z.2.2.1 != 0) (checkL z.1.v (put z.2.1.c s.x s.y) z.2.1.work).2
def output (z : Point) := observe z.2 (decide (4≤z.1.val)) (z.1.val.testBit 1)
theorem readable (s : Seed) (z : Point) : readBox s (embed s z)=output z := by
  have f : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
      let p := face x y (q,m)
      observe (p.2.2 != 0) (p.2.1 != 0) (mask p.1 (F x y) != 0)=output (q,m) := by
    decide +kernel
  simp only [readBox,embed,packAt,pack,leftOK _ _ _ s.free.2.2.2.2.2.2]
  simp only [put,push,s.free.1,Pulse.zero]
  exact f _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2

abbrev N := Fin 13
def node (i : N) : Point := match i.val with
  | 0 => (0,false) | 1 => (2,false) | 2 => (7,false) | 3 => (1,false)
  | 4 => (4,false) | 5 => (6,true) | 6 => (0,true) | 7 => (1,true)
  | 8 => (3,true) | 9 => (2,true) | 10 => (4,true) | 11 => (5,true)
  | _ => (7,true)
def tick13 (i : N) : N := if i=12 then 5 else i+1
def age (n : Nat) : N := run tick13 n 0
def closed (s : Seed) (n : Nat) := run (freeStep s) (n*8) (startBox s)
def stream (s : Seed) (n t : Nat) := readBox s (closed s (n+t))
def window (i : N) (t : Fin 4) := output (node (run tick13 t.val i))
theorem link : ∀ i : N, move first (node i) (Native.next (node i))=node (tick13 i) :=
  by decide +kernel
theorem ages : ∀ i : N, age i.val=i := by decide +kernel
theorem period : (∀ i : N, tick13 i ≠ 0) ∧ (∀ i : N, (run tick13 8 i=i ↔ 5≤i.val)) ∧
    (∀ i : N, ∀ t : Fin 8, 0 < t.val → run tick13 t.val i ≠ i) ∧
    age 13=5 := by decide +kernel
theorem orbit (s : Seed) (n : Nat) : closed s n=embed s (node (age n)) := by
  induction n with
  | zero => exact blank s
  | succ n ih =>
    unfold closed at ih ⊢
    rw [Nat.succ_mul,Encounter.add,ih,autoEq,link]
    rfl
theorem sample (s : Seed) (n t : Nat) :
    stream s n t=output (node (run tick13 t (age n))) := by
  rw [stream,orbit,readable,age,Encounter.add]
  rfl
theorem four : ∀ i j : N, (∀ t : Fin 4, window i t=window j t) → i=j := by decide +kernel
def packet (s : Seed) (n : Nat) (t : Fin 4) := stream s n t.val
theorem parse (s : Seed) (u v : Nat) : packet s u=packet s v ↔ age u=age v := by
  constructor
  · intro eq
    apply four
    intro t
    have j:=congrFun eq t
    simp only [packet,sample] at j
    exact j
  · intro eq
    funext t
    rw [packet,packet,sample,sample,eq]
theorem streams (s : Seed) (u v : Nat) : stream s u=stream s v ↔ age u=age v := by
  constructor
  · intro h
    exact (parse s u v).mp (funext fun t => congrFun h t.val)
  · intro k
    funext t
    rw [sample,sample,k]
theorem distinct (s : Seed) (u v : Nat) : closed s u=closed s v ↔ age u=age v := by
  rw [orbit,orbit]
  exact ⟨fun e => (by decide +kernel : ∀ i j : N, node i=node j → i=j) _ _
    (faithful s e),congrArg (fun i => embed s (node i))⟩
theorem precision (s : Seed) :
    Reads (packet s) (stream s) ∧
    ∀ {Y : Type} (tag : Nat → Y), Reads tag (stream s) →
      Function.Injective (fun i : N => tag i.val) := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun u v e => (streams s u v).mpr ((parse s u v).mp e)
  · intro Y tag k
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    intro i j eq
    exact (ages i).symm.trans (((streams s _ _).mp (k i.val j.val eq)).trans (ages j))
end Native

