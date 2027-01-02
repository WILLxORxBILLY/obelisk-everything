import Recurrence
set_option autoImplicit false
noncomputable section
namespace Activation
open Otherness.Return Privilege Simulation Recurrence

section Any
variable {S : Type} {D H : S → S} {G : S → Prop}

theorem twoChances (inv : Function.Involutive D)
    (skip : ∀ s, ¬ G s → H s = D s) (s : S) :
    returns G H s ↔ G s ∨ G (D s) := by
  rw [orbit skip]
  constructor
  · rintro ⟨n,hn⟩
    rcases twoCycle (f := D) (s := s) rfl (inv s) n with p|p
    · exact Or.inl (p.1 ▸ hn)
    · exact Or.inr (p.1 ▸ hn)
  · rintro (hs|hs)
    · exact ⟨0,hs⟩
    · exact ⟨1,hs⟩

/-- Failure at the first activation via default motion must take the
system back to an inactive state. One more default step reopens it. -/
theorem interrupted (inv : Function.Involutive D)
    (skip : ∀ s, ¬ G s → H s = D s) (s : S) (off : ¬ G s)
    (soon : returns G H s) :
    G (H s) ∧ D (H s) = s ∧ ¬ G (D (H s)) ∧ G (H (D (H s))) := by
  have next := ((twoChances inv skip s).mp soon).resolve_left off
  rw [skip s off,inv s,skip s off]
  exact ⟨next,rfl,off,next⟩
end Any

abbrev Code := F × F
def advance (p : Code) (both : Bool) : Code :=
  (p.1 + p.2, if both then p.1 else p.2)
def idle (p : Code) := advance p false
def chosen (p : Code) := advance p (decide (p.1 ≠ p.2))
abbrev gap (p : Code) := p.1 ≠ p.2

theorem idleTwice : Function.Involutive idle := by
  rintro ⟨a,b⟩
  exact (by decide +kernel : ∀ i j : F, idle (idle (i,j)) = (i,j)) a b

theorem opportunity (p : Code) (c : Bool) :
    (gap p ∨ gap (advance p c)) ↔ p ≠ (0,0) := by
  obtain ⟨a,b⟩ := p
  exact (by decide +kernel : ∀ i j : F, ∀ k : Bool,
    (gap (i,j) ∨ gap (advance (i,j) k)) ↔ ((i,j) : Code) ≠ (0,0)) a b c

theorem stable (p : Code) (c : Bool) :
    advance p c = (0,0) ↔ p = (0,0) := by
  obtain ⟨a,b⟩ := p
  exact (by decide +kernel : ∀ i j : F, ∀ k : Bool,
    advance (i,j) k = (0,0) ↔ ((i,j) : Code) = (0,0)) a b c

open Classical in
def run (G : Code → Prop) (p : Code) := if G p then chosen p else idle p

theorem bypass (G : Code → Prop) (p : Code) (h : ¬ G p) : run G p = idle p := by
  unfold run
  exact ite_eq_right h

theorem oldGate (p : Code) :
    returns (fun q => q.2 = 0) (run (fun q => q.2 = 0)) p ↔ p.2 = 0 := by
  rw [twoChances idleTwice (bypass _)]
  simp [idle,advance]

/-- Inactive now, active on the next round, then never active again. -/
def once (G : Code → Prop) (p : Code) : Prop :=
  ¬ G p ∧ G (idle p) ∧ ¬ returns G (run G) (chosen (idle p))

theorem classify (G : Code → Prop) (p : Code) :
    once G p ↔
    p = (1,1) ∧ ¬ G (1,1) ∧ G (0,1) ∧ ¬ G (1,0) := by
  unfold once
  rw [twoChances idleTwice (bypass _)]
  obtain ⟨a,b⟩ := p
  rcases binary a with rfl|rfl <;> rcases binary b with rfl|rfl <;>
    simp [chosen,idle,advance,show (1:F)+1 = 0 by decide] <;> tauto

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {x y r : V}
def readings (B : LinearMap.BilinForm F V) (r : V) (s : V × V) : Code :=
  (B s.1 r,B s.2 r)
def act (B : LinearMap.BilinForm F V) (s : V × V) (c : Bool) :=
  if c then fresh B s else leftOnly B s

theorem bridge (a : B.IsAlt) (h : B x y = 1) (r : V) (c : Bool) :
    live B (act B (x,y) c) ∧
    readings B r (act B (x,y) c) = advance (readings B r (x,y)) c := by
  have l : leftOnly B (x,y) = (x+y,y) := Prod.ext (hit h) rfl
  cases c
  · simp [act,l,live,readings,advance,map_add,LinearMap.add_apply,a.self_eq_zero,h]
  · have e := (freshStep a h).2
    simp only [act,ite_true,(freshStep a h).1]
    exact ⟨e,Prod.ext (by simp [readings,advance,map_add,LinearMap.add_apply]) rfl⟩

/-- On a tie even an invariant test of the whole triple cannot tell
the two candidate outcomes apart. -/
theorem blind (a : B.IsAlt) (h : B x y = 1) (eq : B x r = B y r)
    (test : V → V → V → Prop)
    (inv : ∀ q i j k, test (turn B q i) (turn B q j) (turn B q k) ↔ test i j k) :
    test (x+y) x r ↔ test (x+y) y r := by
  have quiet : B r (x+y) = 0 := by
    rw [map_add,Otherness.Return.symm a r x,Otherness.Return.symm a r y,eq]
    exact (by decide +kernel : ∀ i : F, i+i=0) _
  have k : B y (x+y) = 1 := by
    rw [map_add,Otherness.Return.symm a y x,h,a.self_eq_zero,add_zero]
  have e : y+(x+y)=x := by rw [add_comm x y,←add_assoc,double,zero_add]
  have t := inv (x+y) (x+y) y r
  rw [Otherness.Return.self a,hit k,e,miss quiet] at t
  exact t

def signal (B : LinearMap.BilinForm F V) (r x y : V) :=
  let u := turn B r y + y
  turn B (x+y) u + u

theorem difference (q t : V) :
    turn B q t + t = B t q • q := by
  rw [turn,add_comm t,add_assoc,double,add_zero]

theorem pulse (a : B.IsAlt) (r x y : V) :
    signal B r x y = (B y r * (B x r + B y r)) • (x+y) := by
  unfold signal
  dsimp only
  rw [difference,difference,map_smul,LinearMap.smul_apply,smul_eq_mul,
    map_add,Otherness.Return.symm a r x,Otherness.Return.symm a r y]

theorem select (a : B.IsAlt) (h : B x y = 1) (r : V) :
    (x+y,y+signal B r x y) =
      if B x r = 0 ∧ B y r = 1 then fresh B (x,y) else leftOnly B (x,y) := by
  have l : leftOnly B (x,y) = (x+y,y) := Prod.ext (hit h) rfl
  have k : y+(x+y)=x := by rw [add_comm x y,←add_assoc,double,zero_add]
  rw [pulse a,l,(freshStep a h).1]
  rcases binary (B x r) with e|e <;> rcases binary (B y r) with f|f <;>
    simp [e,f,show (1:F)+1=0 by decide,k]

theorem nonaffine : ¬ ∃ u v w : F, ∀ a b : F,
    u + v*a + w*b = b*(a+b) := by decide +kernel

#print axioms pulse
#print axioms select
#print axioms nonaffine
#print axioms twoChances
#print axioms interrupted
#print axioms idleTwice
#print axioms opportunity
#print axioms stable
#print axioms oldGate
#print axioms classify
#print axioms bridge
#print axioms blind
end Activation
