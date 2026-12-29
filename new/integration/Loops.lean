import Readout
import Relations

namespace Integration
open Orbit Envelope Symmetry
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V] {f : Form V} {s : A → V}
    {l m : V → Bool} {r : V}

theorem return_bit (c : Connected f s) (span : Spans s) (cover : Covers f s r)
    (g : Extra f s l) (w : List A) (x : V)
    (loop : profile f s x = profile f s (run f s w x)) :
    hits f s l w x = false ↔ H f s (x + run f s w x) := by
  rw [accounting g.1, ← g.1]
  exact Relations.extra_kernel c span g cover ((profile_iff f span _ _).mp loop)

theorem common (c : Connected f s) (span : Spans s) (cover : Covers f s r)
    (g : Extra f s l) (h : Extra f s m) (w : List A) (x : V)
    (loop : profile f s x = profile f s (run f s w x)) :
    hits f s l w x = hits f s m w x := by
  rw [accounting g.1,accounting h.1,← g.1,← h.1]
  exact Relations.same c span cover g h ((profile_iff f span _ _).mp loop)

theorem attained_zero (c : Connected f s) (span : Spans s) (cover : Covers f s r)
    (g : Extra f s l) (w : List A) {x : V} (a : S f s x)
    (loop : profile f s x = profile f s (run f s w x)) :
    hits f s l w x = false :=
  (return_bit c span cover g w x loop).mpr
    ((profile_fibre c span a _).mp ⟨stable w a,loop⟩)

#print axioms return_bit
#print axioms common
#print axioms attained_zero
end Integration
