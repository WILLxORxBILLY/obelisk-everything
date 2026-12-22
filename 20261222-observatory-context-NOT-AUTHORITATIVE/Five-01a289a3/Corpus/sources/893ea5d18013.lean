import PairProgram

/-! Two endpoints can be bra and ket of one real state. Use the
registered closed-line scalar on that pair. The operation preserves
the two diagonal site blocks and removes their mutual coherence.
No selected lift, high-bit readout or independent input copy is used. -/
namespace Halfway
open Junction Cross
open Erasure.Access (Vec)
instance (p : Arrow) : Decidable (odd p) := inferInstanceAs (Decidable (Cross.measure p = 8))
def outer (v : Vec) : PairVec := fun x y => v x * v y
def atom (i : I) : Vec := fun j => if j = i then 1 else 0
def flip (v : Vec) : Vec := fun i => v (halfTurn i)
def evenPort (v : Vec) : Vec := fun i => (v i + flip v i) * (1/2)
def oddPort (v : Vec) : Vec := fun i => (v i - flip v i) * (1/2)
def sector (a : Fin 2) (v : Vec) : Vec := fun i => if parity i = a then v i else 0
def factor (p : Arrow) (x : I) : Rat :=
  if p x (halfTurn x) % 16 = 8 ∧ 2 ≤ x.val then -1 else 1
def arm (p : Arrow) (a : Fin 2) (v : Vec) : Vec := fun i => factor p i * sector a v i
def power (w : PairVec) (i : I) := w i i + w (halfTurn i) (halfTurn i)
def contrast (w : PairVec) (i : I) := w i (halfTurn i) + w (halfTurn i) i
def bright (w : PairVec) (i : I) := (power w i + contrast w i) * (1/2)
def dark (w : PairVec) (i : I) := (power w i - contrast w i) * (1/2)

variable {F : Obj} {p : Arrow}
theorem factorLaw (e : Hom F F p) (x : I) :
    factor p (halfTurn x) = if odd p then -factor p x else factor p x := by
  have u (i) : p i (halfTurn i) % 16 = 8 ↔ odd p := by
    have z := central e i
    unfold Cross.Zero at z
    unfold odd Cross.measure
    omega
  simp only [factor,u]
  by_cases h : odd p
  · simp only [h,true_and,ite_true]
    have r : ∀ i : I, (2 ≤ (halfTurn i).val) ↔ ¬ 2 ≤ i.val := by decide
    simp only [r]
    split <;> grind
  · simp [h]

theorem onBlock (e : Hom F F p) (w : PairVec) (x y : I) :
    fringe p w x y = if parity x = parity y then factor p x * factor p y * w x y else 0 := by
  have s (i : I) : factor p i = 1 ∨ factor p i = -1 := by unfold factor; split <;> simp
  by_cases h : parity x = parity y
  · simp only [fringe,h,ite_true]
    rw [equalSites e x y h]
    rcases (alternatives _ _).mp h with u | u
    · subst y
      have a := s x
      simp <;> grind
    · subst y
      have a := s x
      rw [factorLaw e]
      have b := Ne.symm (changes x).1
      simp only [b,ite_false,odd]
      split <;> grind
  · simp [fringe,h]

theorem realization (e : Hom F F p) (v : Vec) (x y : I) :
    fringe p (outer v) x y = outer (arm p 0 v) x y + outer (arm p 1 v) x y := by
  rw [onBlock e]
  have s : ∀ i : Fin 2, i = 0 ∨ i = 1 := by decide
  rcases s (parity x) with a|a <;> rcases s (parity y) with b|b <;>
    simp [outer,arm,sector,a,b] <;> grind

theorem conserved (e : Hom F F p) (w : PairVec) (x : I) :
    fringe p w x x = w x x := by
  have u := equalSites e x x rfl
  simp at u
  simp [fringe,u]

theorem crossTerm (e : Hom F F p) (w : PairVec) (x : I) :
    fringe p w x (halfTurn x) = if odd p then -w x (halfTurn x) else w x (halfTurn x) := by
  have z := central e x
  unfold Cross.Zero at z
  have a : parity x = parity (halfTurn x) := (alternatives _ _).mpr (.inr rfl)
  have u : p x (halfTurn x) % 16 = measure p := by unfold Cross.measure; omega
  simp only [fringe,u,a,ite_true,odd]
  split <;> grind

theorem portLaw (e : Hom F F p) (w : PairVec) (i : I) :
    (bright (fringe p w) i,dark (fringe p w) i) =
    if odd p then (dark w i,bright w i) else (bright w i,dark w i) := by
  have q := crossTerm e w (halfTurn i)
  rw [(changes i).2] at q
  simp only [bright,dark,power,contrast,conserved e,crossTerm e,q]
  split <;> grind

theorem amplitude (v : Vec) (i : I) :
    bright (outer v) i = 2 * (evenPort v i * evenPort v i) ∧
    dark (outer v) i = 2 * (oddPort v i * oddPort v i) := by
  simp only [bright,dark,power,contrast,outer,evenPort,oddPort,flip]
  constructor <;> grind

theorem prepared (i : I) :
    bright (outer (evenPort (atom i))) i = 1/2 ∧ dark (outer (evenPort (atom i))) i = 0 := by
  have z := (changes i).1
  simp [bright,dark,power,contrast,outer,evenPort,flip,atom,z,(changes i).2] <;> grind

theorem readout (e : Hom F F p) (i : I) :
    let w := fringe p (outer (evenPort (atom i)))
    (bright w i,dark w i) = if odd p then (0,1/2) else (1/2,0) := by
  simp only [portLaw e,(prepared i).1,(prepared i).2]

theorem noBasisRead (e : Hom F F p) (i : I) :
    fringe p (outer (atom i)) = outer (atom i) := by
  funext x y
  by_cases a : x = y
  · subst y; exact conserved e _ x
  unfold fringe outer atom
  by_cases b : x = i
  · have z : y ≠ i := by grind
    simp [z] <;> grind
  · simp [b] <;> grind
end Halfway
#print axioms Halfway.factorLaw
#print axioms Halfway.onBlock
#print axioms Halfway.realization
#print axioms Halfway.conserved
#print axioms Halfway.crossTerm
#print axioms Halfway.portLaw
#print axioms Halfway.amplitude
#print axioms Halfway.prepared
#print axioms Halfway.readout
#print axioms Halfway.noBasisRead
