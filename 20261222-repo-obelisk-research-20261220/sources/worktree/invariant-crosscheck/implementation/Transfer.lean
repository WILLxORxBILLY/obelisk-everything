import Residue
open Obelisk.One Residue

namespace Transfer
variable {P : Type} {H : Op P}

-- If a control is evaluated as a term and its old inputs then forgotten,
-- the expression below appears to be a reset using only the ternary symbol.
theorem expression (h : Axiom H) (a c x : P) (ac : a ≠ c) (ax : a ≠ x) :
    s H a (s H x c a) x = c := by
  by_cases e : x = c
  · simp [e]
  exact (h.fourth x c a e ax.symm ac.symm).2.2.2.2.1

-- The same two evaluations as actual register exchanges.
inductive Cell where
  | ref | dest | value | work
  deriving DecidableEq
open Cell
def cells (a c x u : P) : State Cell P
  | ref => a | dest => c | value => x | work => u
def two : List (Gate Cell) := [⟨value,dest,work⟩,⟨ref,work,value⟩]

theorem stored (h : Axiom H) (a c x : P) (ac : a ≠ c) (ax : a ≠ x) :
    run H two (cells a c x a) = cells a c c (s H x c a) := by
  funext i
  cases i <;> simp [two,run,fire,cells,expression h a c x ac ax]

theorem readBack (h : Axiom H) (a c x : P) (ac : a ≠ c) (ax : a ≠ x) :
    s H a (s H x c a) c = x := by
  have e := congrArg (s H a (s H x c a)) (expression h a c x ac ax)
  rwa [((axiom_iff H).mp h).twice,eq_comm] at e

theorem compare (h : Axiom H) (a c x : P) (ac : a ≠ c) (ax : a ≠ x) :
    s H x c a = a ↔ x = c := by
  constructor
  · intro e
    have t := readBack h a c x ac ax
    rw [e,diag,id_eq] at t
    exact t.symm
  · intro e
    simp [e]

-- A visible loss on two starts. The two initially equal work and reference
-- values must become distinguishable exactly when the old input differed.
def seed (a c z : P) (i : Bool) := cells a c (if i then z else c) a
noncomputable def out (H : Op P) (a c z : P) (i : Bool) := run H two (seed a c z i)
def visible (r : State Cell P) := (r ref,r dest,r value)
noncomputable def mark (r : State Cell P) : Bool := by
  classical
  exact if r work = r ref then false else true

theorem bit (h : Axiom H) (a c z : P) (ac : a ≠ c) (az : a ≠ z) (cz : c ≠ z) :
    ¬ Rec (fun i => visible (out H a c z i)) id ∧
    Rec (fun i => (visible (out H a c z i),mark (out H a c z i))) id := by
  have v : out H a c z false = cells a c c a := by
    change run H two (cells a c c a) = _
    rw [stored h a c c ac ac,diag,id_eq]
  have w : out H a c z true = cells a c c (s H z c a) := stored h a c z ac az
  have test : ∀ i, mark (out H a c z i) = i := by
    intro i
    cases i
    · simp [v,mark,cells]
    · simp [w,mark,cells,mt (compare h a c z ac az).mp cz.symm]
  constructor
  · intro ok
    have u : false = true := (Obelisk.recovery_iff_constant_on_fibres _ id).mp ok false true
      (by rw [v,w]; rfl)
    contradiction
  · apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
    intro i j eq
    have e := congrArg Prod.snd eq
    simpa only [test,id] using e

-- With an unrecorded equality-controlled choice the input can instead
-- select the empty word or a single gate. The controller is an extra rule.
def branch [DecidableEq P] (r : State Cell P) : List (Gate Cell) :=
  if r value = r dest then [] else [⟨ref,work,value⟩]

theorem choice [DecidableEq P] (h : Axiom H) (a b c : P)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let d := s H a b c
    let x := cells a c c b
    let y := cells a c d b
    x ≠ y ∧ route H branch x = x ∧ route H branch y = x ∧
    ¬ Rec (route H (branch (P := P))) id ∧ Rec (fun r => (route H branch r,decide (r value = r dest))) id := by
  obtain ⟨_,_,dc,t,_⟩ := h.fourth a b c ab ac bc
  let x := cells a c c b
  let y := cells a c (s H a b c) b
  have ne : x ≠ y := fun eq => dc (congrFun eq.symm value)
  have fx : route H branch x = x := by simp [route,branch,x,cells,run]
  have fy : route H branch y = x := by
    funext i
    cases i <;> simp [route,branch,y,x,cells,dc,run,fire,t]
  refine ⟨ne,fx,fy,?_,?_⟩
  · intro ok
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ id).mp ok x y (fx.trans fy.symm))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
    intro r s eq
    have f := congrArg Prod.fst eq
    have w := congrArg Prod.snd eq
    change run H (branch r) r = run H (branch s) s at f
    have be : branch r = branch s := by
      by_cases u : r value = r dest <;> by_cases v : s value = s dest <;>
        simp [u,v,branch] at w ⊢
    rw [be] at f
    exact run_injective h (of_triple ab ac bc) _ f

#print axioms expression
#print axioms stored
#print axioms readBack
#print axioms compare
#print axioms bit
#print axioms choice
end Transfer
