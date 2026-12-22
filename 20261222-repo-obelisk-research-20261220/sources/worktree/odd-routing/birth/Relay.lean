import Transfer
namespace Birth
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
open ObeliskV6.Bridges.LiveRelay
-- The receiver is an arbitrary existing participant. The diagnostic expressions
-- flags / command are absent from the executed word.
def send (k : Law) (x : Quad X) (y : X) :=
  let (u,z) := visits k (run k route x) y
  (run k (undo route) u,z)

theorem transfer (k : Law) (x : Quad X) (y : X) (h : full (view x)) :
    let c := command (scan route (view x))
    send k x y = (x,once k y c) ∧ (send k x y).2.1 ≠ y.1 := by
  have a := oneVacancy k x h
  have t := select k _ y a.1
  simp only [send,t.1,projected,a.2]
  have u := t.2
  rw [t.1,projected] at u
  exact ⟨trivial,u⟩

-- Choose the other order of the echo to undo the induced receiver action.
def opposite (k : Law) (w a b c y : X) : X × X :=
  let m := F a.1 b.1
  let u := k.add w m
  let t := thrice k y (F u.1 c.1)
  let v := thrice k u m
  (v,k.add t (F v.1 c.1))
theorem oppositeBlock (k : Law) (w a b c y : X) :
    let (u,z) := block k w a b c y
    opposite k u a b c z = (w,y) := by
  simp only [block,opposite,thrice,k.cancel]

def unvisit (k : Law) (x : Quad X) (y : X) : Quad X × X :=
  let (a,b,c,d) := x
  let (d,t) := opposite k d c a b y
  let (c,u) := opposite k c d a b t
  let (b,v) := opposite k b a c d u
  let (a,z) := opposite k a b c d v
  ((a,b,c,d),z)
theorem undoAll (k : Law) (x : Quad X) (y : X) :
    unvisit k (visits k x y).1 (visits k x y).2 = (x,y) := by
  obtain ⟨a,b,c,d⟩ := x
  simp only [unvisit,visits,block,opposite,thrice,k.cancel]

def repay (k : Law) (x : Quad X) (y : X) : Quad X × X :=
  let (u,z) := unvisit k (run k route x) y
  (run k (undo route) u,z)

theorem repaid (k : Law) (x : Quad X) (y : X) :
    repay k (send k x y).1 (send k x y).2 = (x,y) := by
  have keep (z : Quad X) : (visits k z y).1 = z := by
    obtain ⟨a,b,c,d⟩ := z
    simp only [visits,block,thrice,k.cancel]
  have r := undoAll k (run k route x) y
  rw [keep] at r
  simp only [send,repay,keep,back,r]

-- Concrete guarded persistent law.
theorem rivalTransfer (x : Quad X) (y : X) (h : full (view x)) :
    let k : Law := ⟨Autonomous.put,Autonomous.vis,Autonomous.four⟩
    (send k x y).2.1 ≠ y.1 ∧ repay k (send k x y).1 (send k x y).2 = (x,y) :=
  ⟨(transfer _ x y h).2,repaid _ x y⟩
