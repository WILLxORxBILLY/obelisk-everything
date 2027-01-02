import Outside
namespace Compatibility
open Succession
open ObeliskV6.Bridges.QuaternionFourClass (G gmul pq aa)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X state name Reads)
set_option maxHeartbeats 30000000
set_option maxRecDepth 16000
structure T where
  x : G
  y : G
  z : G
  deriving DecidableEq, Repr

def pack (s : Meet) : T := ⟨name s.l,name s.r,name s.b⟩
def unpack (t : T) : Meet := ⟨state t.x,state t.y,state t.z⟩
def ok (s : T) : Bool :=
  let a := s.x.val % 4
  let b := s.y.val % 4
  let c := s.z.val % 4
  a != 0 && b != 0 && c != 0 && a != b && a != c && b != c
def total (s : T) := gmul (gmul s.x s.y) s.z
def yes (s : T) : Bool := decide (pq (total s) = 4)
def odd (s : T) : Bool := decide (aa (total s) = 1)
def swap (s : T) : T := ⟨s.y,s.x,s.z⟩
def minus (g : G) := gmul 4 g
def flip (s : T) (i : Bool) : T :=
  if i then ⟨minus s.x,s.y,s.z⟩ else ⟨s.x,minus s.y,s.z⟩
def gen (x : G) : G := ⟨8+x.val%4,by omega⟩
def slide (s : T) (k : Fin 3) : T :=
  if k = 0 then
    let a := gen s.z
    ⟨gmul s.x a,gmul (minus a) s.y,s.z⟩
  else if k = 1 then
    let a := gen s.x
    ⟨s.x,gmul s.y a,gmul (minus a) s.z⟩
  else
    let a := gen s.y
    ⟨gmul (minus a) s.x,s.y,gmul s.z a⟩
def base (b : Bool) : T := ⟨1,2,if b then 11 else 3⟩
def canonical (s : T) := if yes s then base (odd s) else swap (base (odd s))
def Choice := T → Bool
def Anonymous (p : T → Bool) := ∀ s, ok s → p (swap s) = !(p s)
def Steady (p : T → Bool) := ∀ s, ok s → ∀ i, p (flip s i) = !(p s)
def Slides (p : T → Bool) := ∀ s, ok s → ∀ k, p (slide s k) = p s
def rule (bits : Bool → Bool) (s : T) :=
  if yes s then bits (odd s) else !(bits (odd s))

theorem valid : ∀ x y z : G, ok ⟨x,y,z⟩ →
    (∀ k, ok (slide ⟨x,y,z⟩ k) ∧ total (slide ⟨x,y,z⟩ k) = total ⟨x,y,z⟩ ∧
      slide (slide (slide (slide ⟨x,y,z⟩ k) k) k) k = ⟨x,y,z⟩) ∧
    yes ⟨x,y,z⟩ = hand (unpack ⟨x,y,z⟩) ∧
    yes (swap ⟨x,y,z⟩) = !(yes ⟨x,y,z⟩) ∧ odd (swap ⟨x,y,z⟩) = odd ⟨x,y,z⟩ ∧
    (∀ i, yes (flip ⟨x,y,z⟩ i) = !(yes ⟨x,y,z⟩) ∧ odd (flip ⟨x,y,z⟩ i) = odd ⟨x,y,z⟩) :=
  by decide +kernel
