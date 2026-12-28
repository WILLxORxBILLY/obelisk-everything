import Obelisk
import Reconstruction
set_option autoImplicit false
namespace AvailabilityAudit
open Reconstruction
variable {V : Type} [DecidableEq V] {G : Graph V}

def moved (e : Move G) : Graph V where
  edge := turn G.edge e
  loop x := by simp [turn]
  symm x y := by
    by_cases h : x=y
    · subst y; rfl
    by_cases a : x=e.dst
    · subst x
      simp [turn,h,Ne.symm h,G.symm y e.dst]
    by_cases b : y=e.dst
    · subst y
      simp [turn,h,Ne.symm h,G.symm x e.dst]
    simp [turn,h,Ne.symm h,a,b,G.symm x y]

def again (e : Move G) : Move (moved e) :=
  ⟨e.src,e.dst,by simp [moved,turn,distinct e,G.loop,e.ok]⟩

theorem undo (e : Move G) : moved (again e)=G := by
  have h : (moved (again e)).edge=G.edge := by
    funext x y
    by_cases d : x=y
    · subst y; rw [Graph.loop,Graph.loop]
    by_cases a : x=e.dst
    · subst x
      simp [moved,turn,again,d,Ne.symm d,distinct e]
      by_cases k : e.src=y <;> simp [k,G.loop]
    by_cases b : y=e.dst
    · subst y
      simp [moved,turn,again,d,distinct e]
      by_cases k : e.src=x <;> simp [k,G.loop]
    simp [moved,turn,again,d,a,b]
  exact (show ∀ A B : Graph V, A.edge=B.edge → A=B from by
    rintro ⟨a,_,_⟩ ⟨b,_,_⟩ k
    cases k
    rfl) _ _ h

-- All ordered legal turns, no added vertices. Preserve the actual word.
inductive Walk : Graph V → List (V × V) → Graph V → Prop
  | stay (g : Graph V) : Walk g [] g
  | step {g h : Graph V} {w : List (V × V)} (e : Move g)
    (rest : Walk (moved e) w h) : Walk g ((e.src,e.dst)::w) h

theorem append {g h : Graph V} {w : List (V × V)}
    (p : Walk g w h) (e : Move h) : Walk g (w ++ [(e.src,e.dst)]) (moved e) := by
  induction p with
  | stay => exact .step e (.stay _)
  | step f _ ih => exact .step f (ih e)

theorem reversal {g h : Graph V} {w : List (V × V)}
    (p : Walk g w h) : Walk h w.reverse g := by
  induction p with
  | stay => exact .stay _
  | step e _ ih =>
    have k := append ih (again e)
    rw [undo] at k
    rw [List.reverse_cons]
    exact k

-- The guarded relay provides two histories with the same read and unequal next reads.
open ObeliskV6.Bridges.LiveRelay
open ObeliskV6.Bridges.ExchangeSelectors.Return
def now (p : X) (b : Bool) := (Participation.after b p).2
def later (p : X) (b : Bool) := (Overlap.tick (Participation.after b p)).2.1
theorem minimum (p : X) {M : Type} (tag : Bool → M) :
    ObeliskV6.Bridges.ExchangeSelectors.Return.Reads (fun b => (now p b,tag b)) (later p) ↔ tag false ≠ tag true := by
  have witness := Participation.intervene p
  constructor
  · intro h eq
    exact witness.2.2.2.2.2.2
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext witness.2.1 eq))
  · intro d
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b k
    have eq : tag a = tag b := congrArg Prod.snd k
    cases a <;> cases b
    · rfl
    · exact (d eq).elim
    · exact (d eq.symm).elim
    · rfl

theorem attained (p : X) : ObeliskV6.Bridges.ExchangeSelectors.Return.Reads (fun b => (now p b,b)) (later p) :=
  (minimum p id).mpr (by decide)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms undo
#print axioms append
#print axioms reversal
#print axioms minimum
#print axioms attained
end AvailabilityAudit

namespace AvailabilityAudit
open Reconstruction
abbrev Node := Fin 7
def bits : List Nat := [12,80,97,97,98,92,62]
def adj (i j : Node) : Bool := (bits[i.val]?.getD 0).testBit j.val
def net : Graph Node := ⟨adj,by decide +kernel,by decide +kernel⟩
def action (b : Bool) : Move net :=
  ⟨5,if b then 3 else 4,by cases b <;> decide +kernel⟩
def nodes : List Node := [0,1,2,3,4,5,6]
def row (g : Graph Node) (a : Node) := nodes.map (g.edge a)
def roles (g : Graph Node) := (nodes.map (row g)).eraseDups.length
def degree (g : Graph Node) (a : Node) := ((row g a).filter id).length
def volume (g : Graph Node) := (nodes.map (degree g)).sum
def result (b : Bool) := moved (action b)
def coarse (b : Bool) := (action b |>.src,degree net (action b).dst,volume net,volume (result b))
def target (b : Bool) := roles (result b)
def shared (b : Bool) := nodes.any fun i =>
  i != (action b).dst && row net i == row net (action b).dst

set_option maxHeartbeats 3000000 in
theorem seven : roles net = 6 ∧ coarse false = (5,3,22,24) ∧ coarse true = coarse false ∧
    target true = 7 ∧ target false = 5 ∧ shared true = true ∧ shared false = false := by
  decide +kernel

theorem exact {M : Type} (tag : Bool → M) :
    ObeliskV6.Bridges.ExchangeSelectors.Return.Reads (fun b => (coarse b,tag b)) target ↔
    tag true ≠ tag false := by
  constructor
  · intro h eq
    have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false
      (Prod.ext seven.2.2.1 eq)
    rw [seven.2.2.2.1,seven.2.2.2.2.1] at k
    contradiction
  · intro ne
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    have eq : tag i = tag j := congrArg Prod.snd h
    cases i <;> cases j
    · rfl
    · exact (ne eq.symm).elim
    · exact (ne eq).elim
    · rfl

theorem repaired :
    ObeliskV6.Bridges.ExchangeSelectors.Return.Reads (fun b => (coarse b,shared b)) target :=
  (exact shared).mpr (by rw [seven.2.2.2.2.2.1,seven.2.2.2.2.2.2]; decide)

#print axioms seven
#print axioms exact
#print axioms repaired
end AvailabilityAudit

namespace AvailabilityAudit
open Reconstruction
def countAt (g : Graph Node) (a b : Node) : Nat :=
  if h : g.edge a b = true then volume (moved (⟨a,b,h⟩ : Move g)) else 0
def two (g : Graph Node) := (nodes.map fun a => (nodes.map (countAt g a)).sum).sum
def degrees (g : Graph Node) := nodes.map (degree g)
set_option maxHeartbeats 12000000 in
theorem nextChoices :
    degrees (result true) = [2,2,4,4,4,4,4] ∧
    degrees (result false) = degrees (result true) ∧
    two (result true)=560 ∧ two (result false)=608 := by decide +kernel

theorem future_min {M : Type} (tag : Bool → M) :
    ObeliskV6.Bridges.ExchangeSelectors.Return.Reads
      (fun b => ((coarse b,degrees (result b)),tag b)) (fun b => two (result b)) ↔
      tag true ≠ tag false := by
  constructor
  · intro h eq
    have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false
      (Prod.ext (Prod.ext seven.2.2.1 nextChoices.2.1.symm) eq)
    change two (result true)=two (result false) at k
    rw [nextChoices.2.2.1,nextChoices.2.2.2] at k
    contradiction
  · intro ne
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    have eq : tag i = tag j := congrArg Prod.snd h
    cases i <;> cases j
    · rfl
    · exact (ne eq.symm).elim
    · exact (ne eq).elim
    · rfl

theorem future_repaired :
    ObeliskV6.Bridges.ExchangeSelectors.Return.Reads
      (fun b => ((coarse b,degrees (result b)),shared b)) (fun b => two (result b)) :=
  (future_min shared).mpr (by rw [seven.2.2.2.2.2.1,seven.2.2.2.2.2.2]; decide)
#print axioms nextChoices
#print axioms future_min
#print axioms future_repaired
end AvailabilityAudit
