/-!
# The `witness` word, re-proved (Dec 26, mine). Lean 4.36.0 core only (no Mathlib, nothing from the collection).

The dictionary's row 15: "Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff
`C` attaches to shared port $q$)." (`3-studies/obl-language/fundamental-9d56c052/DICTIONARY.md`, line 127). The record's
theorem is `commring_witness_shared_port_discriminant` (`obl-direction-29580/UnifiedDots.lean`, line 92). The definitions
below restate `Port`, `Excitation`, `bracket`, `form`
(`2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/ExteriorField.lean`, lines 49, 55, 64, 86), `TL`, `el`, `comm`,
`trMul`, `triple` (`.../core/Obelisk/Readings/Games/Triangle.lean`, lines 43 to 60) and `tlSq` (`UnifiedDots.lean`, line 70).
The proofs are mine.
-/
namespace ObeliskWitness
variable {α : Type} [Lean.Grind.CommRing α]

structure Port (α : Type) where
  u : α
  v : α
structure Excitation (α : Type) where
  p : Port α
  q : Port α
def bracket (p q : Port α) : α := p.u * q.v - p.v * q.u
def form (E : Excitation α) (w : Port α) : α := bracket E.p w * bracket E.q w
structure TL (α : Type) where
  a : α
  b : α
  c : α
def el (E : Excitation α) : TL α :=
  ⟨-(E.p.u * E.q.v + E.q.u * E.p.v), 2 * E.p.u * E.q.u, -(2 * E.p.v * E.q.v)⟩
def comm (A B : TL α) : TL α :=
  ⟨A.b * B.c - A.c * B.b, 2 * (A.a * B.b - A.b * B.a), 2 * (A.c * B.a - A.a * B.c)⟩
def trMul (A N : TL α) : α := 2 * A.a * N.a + A.b * N.c + A.c * N.b
def triple (A B C : TL α) : α := trMul A (comm B C)
def tlSq (A : TL α) : α := A.a * A.a + A.b * A.c

/-- An excitation squares to the bracket of its ports: sq(el E) = [p, q]². -/
theorem tlSq_el (E : Excitation α) : tlSq (el E) = bracket E.p E.q * bracket E.p E.q := by
  simp only [tlSq, el, bracket]; grind
/-- The commutator-square identity: sq[X, Y] = tr(XY)² − 4 · sq X · sq Y. -/
theorem comm_sq (X Y : TL α) : tlSq (comm X Y) = trMul X Y * trMul X Y - 4 * tlSq X * tlSq Y := by
  simp only [tlSq, comm, trMul]; grind
/-- Two excitations sharing the port q meet in a junction N with sq N = 0. -/
theorem shared_port_nilpotent (p q s : Port α) : tlSq (comm (el ⟨p, q⟩) (el ⟨q, s⟩)) = 0 := by
  simp only [tlSq, comm, el]; grind
/-- The witness number ω = tr(C N) of a shared-port junction factors as −8 · [p, s] · form(C, q). -/
theorem witness_omega (C : Excitation α) (p q s : Port α) :
    triple (el C) (el ⟨p, q⟩) (el ⟨q, s⟩) = -(8 * bracket p s * form C q) := by
  simp only [triple, trMul, comm, el, form, bracket]; grind
/-- and sq[C, N] = ω², the dictionary's `sq[C,N] = ω²`. -/
theorem witness_sq (C : Excitation α) (p q s : Port α) :
    tlSq (comm (el C) (comm (el ⟨p, q⟩) (el ⟨q, s⟩))) =
      triple (el C) (el ⟨p, q⟩) (el ⟨q, s⟩) * triple (el C) (el ⟨p, q⟩) (el ⟨q, s⟩) := by
  rw [comm_sq, shared_port_nilpotent]; simp only [triple]; grind
/-- Over ℚ: with [p, s] ≠ 0, the witness vanishes exactly when C is wired to the shared port (form C q = 0). -/
theorem witness_zero_iff (C : Excitation Rat) (p q s : Port Rat) (hps : bracket p s ≠ 0) :
    triple (el C) (el ⟨p, q⟩) (el ⟨q, s⟩) = 0 ↔ form C q = 0 := by
  rw [witness_omega]
  constructor
  · intro h; apply Classical.byContradiction; intro hf; exact hf (by grind)
  · intro h; rw [h]; grind
end ObeliskWitness

#print axioms ObeliskWitness.tlSq_el
#print axioms ObeliskWitness.comm_sq
#print axioms ObeliskWitness.shared_port_nilpotent
#print axioms ObeliskWitness.witness_omega
#print axioms ObeliskWitness.witness_sq
#print axioms ObeliskWitness.witness_zero_iff
