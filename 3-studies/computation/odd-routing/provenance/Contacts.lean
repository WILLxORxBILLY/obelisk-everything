import Handoff

namespace Provenance
open Compatibility Continuing
open Moving (axis active compose shift)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
set_option maxHeartbeats 60000000
set_option maxRecDepth 12000

-- Three contacts. Upper case is the direction used in production.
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
def act (k r : Bool) (s : Sites) (p : List Act) :=
  p.foldl (attempt k r) s
def validPath (k r : Bool) (s : Sites) : List Act → Bool
  | [] => true
  | t :: ts => allow k r s t && validPath k r (update k r s t) ts
def launch (rev : Bool) := if rev then [F,C,D] else [D,F,C]
def seat (r : Bool) (u v : G) (ext : Bool) : Sites :=
  ⟨u,mark ext u,v,compose r v u⟩
def extendsNow (s : Sites) := decide (s.a ≠ s.u)
def redistribution (s : Sites) : Prop :=
  ∃ w, shift ⟨s.b,s.v,s.u⟩ w = ⟨s.b,s.v,s.a⟩

-- With the two other factors held fixed, equality is necessary even
-- when the prior division can move arbitrarily many times.
theorem cut (s : Sites) (h : ok ⟨s.b,s.v,s.u⟩) :
    redistribution s ↔ extendsNow s = false := by
  have canc : ∀ a x y : G, gmul a x = gmul a y → x = y := by decide +kernel
  simp [extendsNow]
  constructor
  · rintro ⟨w,t⟩
    have m := (Moving.preserved _ h w).2
    rw [t] at m
    exact canc _ _ _ m
  · intro e
    refine ⟨[],?_⟩
    rw [e];rfl

theorem prepare : ∀ u v, active u v → ∀ k r rev,
    validPath k r (initial u v) (launch rev) = true ∧
    act k r (initial u v) (launch rev) = seat r u v ((k == r) ^^ rev) := by
  decide +kernel

theorem label : ∀ u v, active u v → ∀ r e,
    let s := seat r u v e
    ok ⟨s.b,s.v,s.u⟩ ∧ extendsNow s = e ∧ axis s.a = axis s.u := by decide +kernel
