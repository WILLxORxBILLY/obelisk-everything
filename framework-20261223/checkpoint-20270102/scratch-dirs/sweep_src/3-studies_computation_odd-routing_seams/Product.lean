import Launch
namespace Moving
open Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G gmul pq)
open Obelisk.Readings.MixedWrites.Persistent (F V)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 24000000
set_option maxRecDepth 12000

def axis (g : G) : V := ⟨g.val % 4, by omega⟩
def active (u v : G) : Bool := axis u != 0 && axis v != 0 && axis u != axis v

-- true locates the left vacancy. u is the surviving participant on its field.
def seat (i : Bool) (x u v : G) : T := if i then ⟨x,u,v⟩ else ⟨u,x,v⟩
def hole (i : Bool) (u v : G) := seat i 0 u v
def compose (r : Bool) (u v : G) := if r then gmul v u else gmul u v
def fill (r i : Bool) (u v : G) := seat i (compose r u v) u v
def read (r : Bool) (s : T) : Bool := yes s ^^ r
def erase (r : Bool) (s : T) : T :=
  if read r s then ⟨0,s.y,s.z⟩ else ⟨s.x,0,s.z⟩

theorem pairTable : ∀ u v, active u v → ∀ r i,
    axis (compose r u v) = F (axis u) (axis v) ∧
    ok (fill r i u v) ∧ odd (fill r i u v) = false ∧
    total (fill r i u v) = (if i ^^ r then 4 else 0) ∧
    read r (fill r i u v) = i ∧ erase r (fill r i u v) = hole i u v ∧
    compose r (compose r u v) v = minus u ∧
    active (compose r u v) v := by decide +kernel

def shift (s : T) : List (Fin 3) → T
  | [] => s
  | k :: w => shift (slide s k) w

theorem preserved (s : T) (a : ok s) (w : List (Fin 3)) :
    ok (shift s w) ∧ total (shift s w) = total s := by
  induction w generalizing s with
  | nil => exact ⟨a,rfl⟩
  | cons k w ih =>
    obtain ⟨g,h,_⟩ := (valid s.x s.y s.z a).1 k
    have d := ih (slide s k) g
    exact ⟨d.1,d.2.trans h⟩

theorem address (r i : Bool) (u v : G) (a : active u v) (w : List (Fin 3)) :
    read r (shift (fill r i u v) w) = i := by
  have h := (pairTable u v a r i).2
  have e := (preserved _ h.1 w).2
  unfold read yes;rw [e]
  exact h.2.2.2.1

theorem undo (s : T) (a : ok s) (w : List (Fin 3)) :
    shift (shift s w) (w.reverse.flatMap fun k => [k,k,k]) = s := by
  have app (x : T) (p q : List (Fin 3)) : shift x (p ++ q) = shift (shift x p) q := by
    induction p generalizing x with
    | nil => rfl
    | cons k p ih => exact ih (slide x k)
  induction w generalizing s with
  | nil => rfl
  | cons k w ih =>
    obtain ⟨g,_,h⟩ := (valid s.x s.y s.z a).1 k
    rw [shift,List.reverse_cons,List.flatMap_append,app,ih _ g]
    exact h

structure Arrival where
  i : Bool
  u : G
  v : G
  live : active u v
  w : List (Fin 3)
def endAt (r : Bool) (e : Arrival) := shift (fill r e.i e.u e.v) e.w

theorem free (r : Bool) : Reads (fun e => total (endAt r e)) Arrival.i := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro e f h
  have d (b : Arrival) : read r (endAt r b) = b.i := address r b.i b.u b.v b.live b.w
  rw [← d e,← d f]
  unfold read yes;rw [h]
