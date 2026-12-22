import Obelisk
import Separate
namespace Birth
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
set_option maxHeartbeats 16000000
abbrev Quad (α : Type) := α × α × α × α
def map {A B : Type} (f : A → B) (x : Quad A) : Quad B := (f x.1,f x.2.1,f x.2.2.1,f x.2.2.2)
def view (x : Quad X) := map Prod.fst x
def full (x : Quad V) := x.1 ≠ 0 ∧ x.2.1 ≠ 0 ∧ x.2.2.1 ≠ 0 ∧ x.2.2.2 ≠ 0
def zeros (x : Quad V) : Nat :=
  (x.1 == 0).toNat + (x.2.1 == 0).toNat + (x.2.2.1 == 0).toNat + (x.2.2.2 == 0).toNat

-- Sites a,b on one field, c,d on the other. Each code selects only
-- an opposite pair and a distinct third destination.
inductive Wire where
  | bac | dac | bad | cad | abc | dbc | abd | cbd
  deriving DecidableEq, Repr
open Wire
def gate {A : Type} (see : A → V) (put : A → V → A) (g : Wire) (x : Quad A) : Quad A :=
  let (a,b,c,d) := x
  match g with
  | bac => (a,put b (F (see a) (see c)),c,d)
  | dac => (a,b,c,put d (F (see a) (see c)))
  | bad => (a,put b (F (see a) (see d)),c,d)
  | cad => (a,b,put c (F (see a) (see d)),d)
  | abc => (put a (F (see b) (see c)),b,c,d)
  | dbc => (a,b,c,put d (F (see b) (see c)))
  | abd => (put a (F (see b) (see d)),b,c,d)
  | cbd => (a,b,put c (F (see b) (see d)),d)
def hit (k : Law) := gate Prod.fst k.add
def face := gate id xor
def run (k : Law) (w : List Wire) (s : Quad X) := w.foldl (fun x g => hit k g x) s
def scan (w : List Wire) (s : Quad V) := w.foldl (fun x g => face g x) s
def undo : List Wire → List Wire
 | [] => []
 | g::gs => undo gs ++ [g,g,g]
def route : List Wire := [dac,abc,cad,abc,dac,abc,cad,dac,bac]

theorem projected (k : Law) (w : List Wire) (s : Quad X) :
    view (run k w s) = scan w (view s) := by
  induction w generalizing s with
  | nil => rfl
  | cons g gs ih =>
    change view (run k gs (hit k g s)) = scan gs (face g (view s))
    rw [ih]
    congr 1
    obtain ⟨a,b,c,d⟩ := s
    cases g <;> simp [view,map,hit,gate,k.showAdd,face]

theorem back (k : Law) (w : List Wire) (s : Quad X) :
    run k (undo w) (run k w s) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons g gs ih =>
    change run k (undo gs ++ [g,g,g]) (run k gs (hit k g s)) = _
    have e (x : Quad X) : run k (undo gs ++ [g,g,g]) x = run k [g,g,g] (run k (undo gs) x) := by
      simp [run,List.foldl_append]
    rw [e,ih]
    obtain ⟨a,b,c,d⟩ := s
    cases g <;> simp [run,hit,gate,k.cancel]

theorem shapes : ∀ a b c d : V, a ≠ 0 → b ≠ 0 → c ≠ 0 → d ≠ 0 →
    zeros (scan route (a,b,c,d)) = 1 := by decide +kernel

theorem oneVacancy (k : Law) (s : Quad X) (h : full (view s)) :
    zeros (view (run k route s)) = 1 ∧ run k (undo route) (run k route s) = s := by
  refine ⟨?_,back k route s⟩
  rw [projected]
  exact shapes _ _ _ _ h.1 h.2.1 h.2.2.1 h.2.2.2
