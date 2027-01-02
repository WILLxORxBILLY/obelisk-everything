import DepthSign

/-! Three reversals at the initial depth. The treatment applies to both tables and does not use product closure of the interface. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}
variable {k : Bool} {i : Fin 4}


def CheckAt (f : Depth) (u v : Path) :=
  f (u ++ v) = f [] ↔ f (v ++ u) = f []

def ThreeChecks (f : Depth) :=
  CheckAt f [0] [1] ∧ CheckAt f [1] [2] ∧ CheckAt f [2] [0]

def AllChecks (f : Depth) := ∀ u v, CheckAt f u v
def AtOrigin (c : Kit) (f : Depth) := ∀ w, f w = f [] ↔ Equivalent c w []

theorem six (t : Bool) (a b c : E) (ab : prod t a b ≠ prod t b a)
    (bc : prod t b c ≠ prod t c b) (ca : prod t c a ≠ prod t a c) (x : E) :
    x = 0 ∨ x = 2 ∨ x = prod t a b ∨ x = prod t b a ∨ x = prod t b c ∨
      x = prod t c b ∨ x = prod t c a ∨ x = prod t a c := by
  revert t a b c x; decide +kernel

theorem singleton (p : Models c t s) (o : allOrders c) (b : ByClass t s f)
    (sign : ∀ u v, away t s v = flip t (away t s u) → f u ≠ f v)
    (ck : ThreeChecks f) : AtOrigin c f := by
  have pair (i j : Key) (q : splitOrder c i j) (a : CheckAt f [i] [j]) :
      prod t (s i) (s j) ≠ prod t (s j) (s i) ∧
      (∀ w, f w = f [] → away t s w ≠ prod t (s i) (s j) ∧
        away t s w ≠ prod t (s j) (s i)) := by
    have ij (i j : Key) : away t s [i,j] = prod t (s i) (s j) := by
      simp only [away,(unitE _ _).2.1]
    have n : prod t (s i) (s j) ≠ prod t (s j) (s i) := by
      rw [← ij,← ij]; exact mt (p _ _).mpr q
    have z := sign [i,j] [j,i] (by
      rw [ij,ij]
      exact (by decide +kernel : ∀ t x y, prod t x y ≠ prod t y x →
        prod t y x = flip t (prod t x y)) _ _ _ n)
    change f [i,j] = f [] ↔ f [j,i] = f [] at a
    refine ⟨n,fun w g => ⟨fun h => ?_,fun h => ?_⟩⟩
    · have l := (b _ w ((ij i j).trans h.symm)).trans g
      exact z (l.trans (a.mp l).symm)
    · have l := (b _ w ((ij j i).trans h.symm)).trans g
      exact z ((a.mpr l).trans l.symm)
  have d := pair 0 1 o.1 ck.1
  have e := pair 1 2 o.2.1 ck.2.1
  have g := pair 2 0 o.2.2 ck.2.2
  intro w; rw [p]
  refine ⟨fun l => ?_,b _ _⟩
  rcases six t _ _ _ d.1 e.1 g.1 (away t s w) with h|h|h|h|h|h|h|h
  · exact h
  · exact False.elim (sign [] w (by rw [h,away,Joint.flip,(unitE _ _).2.1]) l.symm)
  · exact False.elim ((d.2 w l).1 h)
  · exact False.elim ((d.2 w l).2 h)
  · exact False.elim ((e.2 w l).1 h)
  · exact False.elim ((e.2 w l).2 h)
  · exact False.elim ((g.2 w l).1 h)
  · exact False.elim ((g.2 w l).2 h)

#print axioms six
#print axioms singleton
end TwistStudy.Memory.React.Formation.Handoff.Meridian
