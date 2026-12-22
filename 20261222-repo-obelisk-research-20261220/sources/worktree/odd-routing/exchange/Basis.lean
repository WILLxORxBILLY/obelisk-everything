import Obelisk.Recovery
import ObeliskV6.Bridges.QuaternionFourClass
namespace Exchange
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
abbrev V := Fin 4
structure T where
  x : G
  y : G
  z : G
  deriving DecidableEq, Repr

def minus (g : G) := gmul 4 g
def axis (g : G) : V := ⟨g.val % 4, by omega⟩
def active (u v : G) : Bool := axis u != 0 && axis v != 0 && axis u != axis v

def compose (r : Bool) (u v : G) := if r then gmul v u else gmul u v
def mark (b : Bool) (u : G) := if b then minus u else u
abbrev Law := G → G → G
def applyAt (k : Bool) (f : Law) (x u v : G) := compose k x (f u v)
def can (k : Bool) (f : Law) (x u v : G) :=
  active u v && (axis (applyAt k f x u v) != 0 || applyAt k f x u v == 0)
inductive Act where
  | D | F | C | d | f | c
  deriving DecidableEq, Repr
open Act
structure Sites where
  u : G
  a : G
  v : G
  b : G
  deriving DecidableEq, Repr

def initial (u v : G) : Sites := ⟨u,0,v,0⟩
def site (s : Sites) : Act → T
  | D => ⟨s.a,s.u,s.v⟩
  | F => ⟨s.b,s.v,s.u⟩
  | C => ⟨s.a,s.u,s.b⟩
  | d => ⟨s.u,s.a,s.v⟩
  | f => ⟨s.v,s.b,s.u⟩
  | c => ⟨s.u,s.a,s.b⟩
def setAt (s : Sites) (t : Act) (g : G) : Sites :=
  match t with
  | D | C => {s with a := g}
  | F => {s with b := g}
  | d | c => {s with u := g}
  | f => {s with v := g}
def allow (k r : Bool) (s : Sites) (t : Act) :=
  let w := site s t
  can k (compose r) w.x w.y w.z
def update (k r : Bool) (s : Sites) (t : Act) :=
  let w := site s t
  setAt s t (applyAt k (compose r) w.x w.y w.z)
def attempt (k r : Bool) (s : Sites) (t : Act) :=
  if allow k r s t then update k r s t else s
def seat (r : Bool) (u v : G) (ext : Bool) : Sites :=
  ⟨u,mark ext u,v,compose r v u⟩
def extendsNow (s : Sites) := decide (s.a ≠ s.u)
def first (k : Bool) (f : Law) (u v : G) :=
  applyAt k f (f u v) u (f v u)
def retires (k : Bool) (f : Law) (u v : G) :=
  can k f (f v u) v (first k f u v)
def original (k : Bool) (f : Law) (u v : G) :=
  can k f v (f v u) (first k f u v)

def Reads {X Y Z : Type} (r : X → Y) (k : X → Z) :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x,x,rfl⟩ = k x
