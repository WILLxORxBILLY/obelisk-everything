import Replies

/-!
A fixed-probe counterexample. Inputs are subsets of four letters under
symmetric difference. A nonempty probe partitions the inputs into pairs
{a, a * p}. The seven nonzero labels are the colors of the triples
{a, p, a * p} of distinct nonempty subsets. Each color covers every
nonempty subset exactly once among its five triples.
-/
namespace Obelisk.Grouping.Colors
open Obelisk.Grouping.Replies

structure X where
  bits : BitVec 4
  deriving DecidableEq

instance : CommGroup X where
  mul x y := ⟨x.bits ^^^ y.bits⟩
  one := ⟨0⟩
  inv := id
  inv_mul_cancel a := congrArg X.mk (BitVec.xor_self (x := a.bits))
  mul_assoc a b c := congrArg X.mk (BitVec.xor_assoc a.bits b.bits c.bits)
  mul_comm a b := congrArg X.mk (BitVec.xor_comm a.bits b.bits)
  mul_one a := congrArg X.mk (BitVec.xor_zero (x := a.bits))
  one_mul a := congrArg X.mk (BitVec.zero_xor (x := a.bits))

theorem square (a : X) : a*a = 1 := congrArg X.mk (BitVec.xor_self (x := a.bits))

private def rows : Vector (Vector (Fin 8) 16) 16 := #v[
  #v[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  #v[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7],
  #v[0,1,0,1,6,7,6,7,2,3,2,3,4,5,4,5],
  #v[0,1,1,0,5,4,4,5,7,6,6,7,3,2,2,3],
  #v[0,2,6,5,0,2,6,5,1,7,3,4,1,7,3,4],
  #v[0,2,7,4,2,0,4,7,3,5,1,6,5,3,6,1],
  #v[0,3,6,4,6,4,0,3,5,2,7,1,7,1,5,2],
  #v[0,3,7,5,5,7,3,0,6,1,4,2,2,4,1,6],
  #v[0,4,2,7,1,3,5,6,0,4,2,7,1,3,5,6],
  #v[0,4,3,6,7,5,2,1,4,0,6,3,5,7,1,2],
  #v[0,5,2,6,3,1,7,4,2,6,0,5,7,4,3,1],
  #v[0,5,3,7,4,6,1,2,7,3,5,0,2,1,6,4],
  #v[0,6,4,3,1,5,7,2,1,5,7,2,0,6,4,3],
  #v[0,6,5,2,7,3,1,4,3,7,4,1,6,0,2,5],
  #v[0,7,4,2,3,6,5,1,5,1,3,6,4,2,0,7],
  #v[0,7,5,3,4,1,2,6,6,2,1,4,3,5,7,0]]

def K (a p : X) : Fin 8 := (rows.get p.bits.toFin).get a.bits.toFin

theorem symmetric (a p : X) : K a p = K p a := by
  have test : ∀ i j : BitVec 4, K ⟨i⟩ ⟨j⟩ = K ⟨j⟩ ⟨i⟩ := by decide +kernel
  exact test a.bits p.bits

theorem onto {p : X} (hp : p ≠ 1) : Function.Surjective (fun a => K a p) := by
  have test : ∀ i : BitVec 4, (⟨i⟩ : X) ≠ 1 → ∀ x : Fin 8, ∃ a : BitVec 4, K ⟨a⟩ ⟨i⟩ = x := by
    decide +kernel
  intro x
  obtain ⟨a,h⟩ := test p.bits hp x
  exact ⟨⟨a⟩, h⟩

theorem packed : Packed K :=
  pack (onto (p := ⟨1⟩) (by decide))

set_option maxHeartbeats 5000000 in
theorem fibers (a b p : X) : K a p = K b p ↔ p = 1 ∨ a = b ∨ a = b*p := by
  have test : ∀ i j k : BitVec 4, K ⟨i⟩ ⟨k⟩ = K ⟨j⟩ ⟨k⟩ ↔
      (⟨k⟩ : X) = 1 ∨ (⟨i⟩ : X) = ⟨j⟩ ∨ (⟨i⟩ : X) = ⟨j⟩ * ⟨k⟩ := by decide +kernel
  exact test a.bits b.bits p.bits

theorem separated (a b : X) (h : ∀ p, K a p = K b p) : a = b := by
  have test : ∀ i j : BitVec 4,
      (∀ k : BitVec 4, K ⟨i⟩ ⟨k⟩ = K ⟨j⟩ ⟨k⟩) → i = j := by decide +kernel
  exact congrArg X.mk (test a.bits b.bits (fun k => h ⟨k⟩))

theorem empty (p : X) : K 1 p = 0 := by
  have test : ∀ i : BitVec 4, K 1 ⟨i⟩ = 0 := by decide +kernel
  exact test p.bits

theorem diagonal (a : X) : K a a = 0 := by
  rw [← empty a, fibers]
  exact Or.inr (Or.inr (one_mul a).symm)

theorem swap (a b p q : X) (h : K a p = K b q) : K p a = K q b := by
  rw [symmetric p, symmetric q, h]

theorem stable (a b c p : X) (h : K a p = K b p) : K (a*c) p = K (b*c) p := by
  rw [fibers] at h ⊢
  rcases h with e | e | e
  · exact Or.inl e
  · exact Or.inr (Or.inl (by rw [e]))
  · exact Or.inr (Or.inr (by rw [e, mul_right_comm]))

theorem stable_left (a b c p : X) (h : K a p = K b p) : K (c*a) p = K (c*b) p := by
  rw [mul_comm c, mul_comm c]
  exact stable a b c p h

theorem tests : Tests K 0 := by
  have back (a b : X) : K (b*a) a = K b a := (fibers _ _ _).mpr (.inr (.inr rfl))
  exact ⟨diagonal,fun a b => by rw [mul_comm, back],back,
    fun a b => by rw [symmetric, mul_comm, back, symmetric],
    fun a b => by rw [symmetric, back, symmetric],
    fun a b c p => by rw [mul_assoc]⟩

/-- Every pair closes precisely when the two colors coincide. -/
theorem binary_iff (a b p : X) : K (a*b) p = 0 ↔ K a p = K b p := by
  constructor
  · intro h
    have r := stable _ _ b p (h.trans (empty p).symm)
    rwa [mul_assoc, square, mul_one, one_mul] at r
  · intro h
    have r := stable _ _ b p h
    rwa [square, empty] at r

theorem binary (a b p c d q : X) (ac : K a p = K c q) (bd : K b p = K d q) :
    K (a*b) p = 0 ↔ K (c*d) q = 0 := by
  rw [binary_iff, binary_iff, ac, bd]

theorem closes (a p : X) : ∃ c, K (a*c) p = 0 := ⟨a,(binary_iff _ _ _).mpr rfl⟩

theorem separates (p a b c : X) (ac : K (a*c) p = 0) (bc : K (b*c) p = 0) :
    K a p = K b p :=
  ((binary_iff _ _ _).mp ac).trans ((binary_iff _ _ _).mp bc).symm

/-- Probes 1 and 8 (bit patterns) both report colors 1 and 2.
The same combined input, pattern 6, receives colors 3 and 5. -/
theorem fails : ¬ Determines K := by
  intro h
  have bad := h ⟨2⟩ ⟨4⟩ ⟨1⟩ ⟨4⟩ ⟨2⟩ ⟨8⟩ rfl rfl
  exact (by decide : (3 : Fin 8) ≠ 5) bad

/-- The third blocks both have color 3. Only the first triple closes. -/
theorem fails_triple : ¬ (∀ a b c p d e f q,
    K a p = K d q → K b p = K e q → K c p = K f q →
    K ((a*b)*c) p = 0 → K ((d*e)*f) q = 0) := by
  intro h
  have bad := h ⟨2⟩ ⟨4⟩ ⟨6⟩ ⟨1⟩ ⟨4⟩ ⟨2⟩ ⟨5⟩ ⟨8⟩ rfl rfl rfl rfl
  exact (by decide : (7 : Fin 8) ≠ 0) bad

end Obelisk.Grouping.Colors
#print axioms Obelisk.Grouping.Colors.packed
#print axioms Obelisk.Grouping.Colors.tests
#print axioms Obelisk.Grouping.Colors.stable
#print axioms Obelisk.Grouping.Colors.binary
#print axioms Obelisk.Grouping.Colors.fails
#print axioms Obelisk.Grouping.Colors.fails_triple
