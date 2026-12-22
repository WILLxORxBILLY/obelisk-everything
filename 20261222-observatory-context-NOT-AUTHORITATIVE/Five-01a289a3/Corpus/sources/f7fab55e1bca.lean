import PhaseAction

/-! The seven writes and arbitrary visible filters act on the entire
persistent register. Allow finite incoherent mixtures after coherent
path sums. Test the proposed comparison on every pure input. -/
namespace Halfway
open Junction (Obj Arrow halfTurn)
open Cross
open Obelisk.Readings.MixedWrites.Persistent (State)
open Erasure (Amp active orbit high offset lap)
open Erasure.Access (Paths translate restrict commutes)
variable {a b : I} (h : State)
def port (v : Amp) : Amp := fun s => (v s + v (lap (lap s))) * (1/2)
def input (a b : I) (h : State) (i : I) := port (Erasure.atom (orbit a b h i))
def proj (a b : I) (h : State) (i : I) (s : Obelisk.Readings.MixedWrites.Persistent.S) :=
  (Erasure.atom (orbit a b h i) s + translate (Erasure.atom (orbit a b h i)) s) * (1/2)

theorem nativePort : Paths port := by
  have l : Paths (fun v s => v (lap s)) := .walk _
  have g := Paths.chain (Paths.add (Paths.walk []) (Paths.chain l l))
    (Paths.filter (fun _ => 1/2))
  have u : (fun (v : Amp) s => 1/2 * (v s + v (lap (lap s)))) = port := by
    funext v s
    unfold port
    grind
  rw [← u]
  exact g

theorem source (k : active a b) (i : I) : input a b h i = proj a b h i := by
  have z : lap (lap (orbit a b h i)) = offset high (orbit a b h i) := by
    rw [Erasure.rotates k,Erasure.rotates k,
      show i+1+1=i+2 from (by decide : ∀ j : I, j+1+1=j+2) i,Erasure.half k]
  have u : lap (lap (offset high (orbit a b h i))) = orbit a b h i := by
    rw [Erasure.lapShift,Erasure.lapShift,z,(Erasure.quarter _).1]
  funext s
  have m : lap (lap s) = orbit a b h i ↔ offset high s = orbit a b h i := by
    constructor
    · intro e
      have c : s = offset high (orbit a b h i) :=
        Erasure.cancel _ _ _ (Erasure.cancel _ _ _ (e.trans u.symm))
      rw [c,(Erasure.quarter _).1]
    · intro e
      have c := congrArg (offset high) e
      rw [(Erasure.quarter _).1] at c
      rw [c,u]
  simp only [input,port,proj,translate,Erasure.atom,m]

theorem initialized (k : active a b) (i : I) :
    translate (input a b h i) = input a b h i ∧
    restrict a b h (input a b h i) = evenPort (atom i) := by
  rw [source h k]
  constructor
  · funext s
    simp only [translate,proj,(Erasure.quarter _).1]
    grind
  · funext j
    have e (x : I) : orbit a b h x = orbit a b h i ↔ x = i :=
      ⟨Erasure.fourDifferent k h _ _,congrArg _⟩
    simp only [restrict,proj,translate,← Erasure.half k,Erasure.atom,e,evenPort,flip,atom,halfTurn]
    rfl

inductive Output (a b : I) (h : State) : (Amp → PairVec) → Prop
| path {f} : Paths f → Output a b h (fun v => outer (restrict a b h (f v)))
| mix {f g} : Output a b h f → Output a b h g →
    Output a b h (fun v x y => f v x y + g v x y)

def attainable (a b : I) (h : State) (p : Arrow) :=
  Output a b h (fun v => fringe p (outer (restrict a b h v)))

theorem silent (k : active a b) {f} (m : Output a b h f) {v : Amp}
    (u : translate v = v) (i : I) : dark (f v) i = 0 := by
  induction m with
  | @path g c =>
    have y : translate (g v) = g v := by rw [← commutes c,u]
    have d : restrict a b h (g v) (halfTurn i) = restrict a b h (g v) i := by
      unfold restrict halfTurn
      rw [Erasure.half k]
      exact congrFun y _
    simp only [dark,power,contrast,outer,d]
    grind
  | mix _ _ ih jh =>
    simp only [dark,power,contrast] at ih jh ⊢
    grind

def select (a : I) (d : Bool) (s : State) : Rat := if (s.1 == a) = d then 1 else 0
def channel (a : I) (d : Bool) (v : Amp) : Amp := fun s => select a d (Erasure.view s) * v s

theorem slit (k : active a b) (v : Amp) (i : I) (d : Bool) :
    restrict a b h (channel a d v) i =
      if (parity i == 0) = d then restrict a b h v i else 0 := by
  have w : (parity i = 0) ↔ ¬ i.val % 2 = 1 :=
    (by unfold parity; decide : ∀ i : I, parity i = 0 ↔ ¬ i.val%2 = 1) i
  have g := Ne.symm k.2.2
  unfold restrict channel select
  rw [Erasure.swappedView k]
  cases d <;> by_cases e : i.val%2=1 <;> simp [e,g,beq_iff_eq,w] <;> grind

theorem simulate (k : active a b) {F : Obj} {p : Arrow} (e : Hom F F p) :
    attainable a b h p ↔ ¬ odd p := by
  constructor
  · intro m o
    obtain ⟨u,y⟩ := initialized h k 0
    have d := silent h k m u 0
    have z := readout e 0
    simp only [o,ite_true,Prod.mk.injEq] at z
    change dark (fringe p (outer (restrict a b h (input a b h 0)))) 0 = 0 at d
    rw [y,z.2] at d
    grind
  · intro n
    unfold attainable
    rw [null e n]
    have u (d) : Paths (channel a d) := .filter _
    have m := Output.mix (a:=a) (b:=b) (h:=h) (.path (u true)) (.path (u false))
    have w : (fun v x y => outer (restrict a b h (channel a true v)) x y +
         outer (restrict a b h (channel a false v)) x y) =
         (fun v => coincide (outer (restrict a b h v))) := by
      funext v x y
      have t : ∀ j : Fin 2, j = 0 ∨ j = 1 := by decide
      simp only [outer,slit h k,coincide]
      rcases t (parity x) with i|i <;> rcases t (parity y) with j|j <;>
        simp [i,j] <;> grind
    rw [← w]
    exact m
end Halfway
#print axioms Halfway.nativePort
#print axioms Halfway.source
#print axioms Halfway.initialized
#print axioms Halfway.silent
#print axioms Halfway.slit
#print axioms Halfway.simulate
