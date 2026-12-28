import Mathlib.Tactic.Ring
import Obelisk.Recovery
import ObeliskV6.Bridges.CosetTransport
namespace Cups
open ObeliskV6.Bridges
open QuaternionClass (Q mul x y)
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000

def X (g : Q) := x g == 1
def Y (g : Q) := y g == 1
def inv (g : Q) := mul (mul g g) g
def phase (t e : Bool) (g a : Q) := t && e && X g && X a
theorem multiplier : ∀ t l p e g a, CosetTransport.B t l (p ^^ e) g a % 4 =
    (CosetTransport.B t l p g a + 2 * (phase t e g a).toNat) % 4 := by
  have h : ∀ t e g a, CosetTransport.factor t e g a =
      2 * (phase t e g a).toNat := by decide +kernel
  intro t l p e g a
  rw [CosetTransport.multiplier,h]
def sign (b : Bool) : Int := if b then -1 else 1

def Recover {Y : Type} (r : Bool → Y) :=
  ∃ f : {y // ∃ x, r x = y} → Bool, ∀ x, f ⟨r x,x,rfl⟩ = x
def sumQ (f : Q → Int) := ((List.finRange 8).map f).sum
end Cups
namespace Strip
open Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
-- Two closed inputs. Every possible nearest-neighbour cap kills both.
abbrev Leg := Q × Bool
abbrev Word := Leg × Leg × Leg × Leg
def plain : Word := ((0,false),(1,false),(0,false),(1,false))
def marked : Word := ((0,false),(3,true),(2,false),(1,true))
def good (w : Word) : Prop :=
  let (a,b,c,d) := w
  (Y a.1 ^^ a.2) = (Y b.1 ^^ b.2) ∧ Y b.1 = Y c.1 ∧
  (Y c.1 ^^ c.2) = (Y d.1 ^^ d.2) ∧ Y d.1 = Y a.1 ∧
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a
def block (w : Word) := w.1.2 ^^ w.2.1.2
def phaseTag (w : Word) := block w && (w.2.2.1.2 ^^ w.2.2.2.2)
def shift (w : Word) : Word :=
  let (a,b,c,d) := w
  ((if b.2 then mul 4 a.1 else a.1,a.2),(if a.2 then mul 4 b.1 else b.1,b.2),c,d)
theorem probes : good plain ∧ good marked ∧ block plain = false ∧ block marked = true ∧
    phaseTag plain = false ∧ phaseTag marked = true ∧ shift marked ≠ marked := by
  unfold good
  decide +kernel

-- A term records the scalar of an all-through diagram, or a bottom arch.
inductive Term (K : Type) where
  | through (k : K)
  | arch

variable {K : Type} [Ring K]
def evalTerm (x : Term K) (w z : Word) : K :=
  match x with
  | .through k => if w=z then k else 0
  | .arch => 0
def run (xs : List (Term K)) (w z : Word) := (xs.map fun x => evalTerm x w z).sum
theorem diag (xs : List (Term K)) :
    run xs plain plain = run xs marked marked ∧ run xs marked (shift marked) = 0 := by
  have h : marked ≠ shift marked := Ne.symm probes.2.2.2.2.2.2
  induction xs with
  | nil => simp [run]
  | cons x xs ih =>
    simp only [run,List.map_cons,List.sum_cons] at *
    simp only [ih.1,ih.2]
    cases x <;> simp [evalTerm,h]

theorem noFilter (xs : List (Term K)) (k : K) (hk : k ≠ 0)
    (h : run xs plain plain = 0) : run xs marked marked ≠ k := by
  rw [← (diag xs).1,h]
  exact Ne.symm hk
theorem noTag (xs : List (Term K)) (k : K) (hk : k ≠ -k)
    (h : run xs plain plain = k) : run xs marked marked ≠ -k := by
  rw [← (diag xs).1,h]
  exact hk
theorem noShift (xs : List (Term K)) (k : K) (hk : k ≠ 0) :
    run xs marked (shift marked) ≠ k := by
  rw [(diag xs).2]
  exact Ne.symm hk
end Strip
-- Axiom audit
#print axioms Cups.multiplier
#print axioms Strip.probes
#print axioms Strip.diag
#print axioms Strip.noFilter
#print axioms Strip.noTag
#print axioms Strip.noShift
