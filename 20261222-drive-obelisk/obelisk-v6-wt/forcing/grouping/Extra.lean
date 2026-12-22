import Colors
namespace Obelisk.Grouping.Colors
open Obelisk.Grouping.Replies
namespace Extra
/-- Split the non-null replies of one alternating Boolean form using a
second form. The null tests can see only the first. -/
def det (i : Nat) (a p : X) : Bool :=
  (a.bits[0] && p.bits.getLsbD i) ^^ (p.bits[0] && a.bits.getLsbD i)

def reply (a p : X) : Fin 3 := if det 1 a p then (if det 2 a p then 2 else 1) else 0

theorem onto : Function.Surjective (fun a => reply a ⟨1⟩) := by
  have test : ∀ x : Fin 3, ∃ a : BitVec 4, reply ⟨a⟩ ⟨1⟩ = x := by decide +kernel
  intro x
  obtain ⟨a,h⟩ := test x
  exact ⟨⟨a⟩,h⟩

theorem symmetric (a p : X) : reply a p = reply p a := by
  have test : ∀ i j : BitVec 4, reply ⟨i⟩ ⟨j⟩ = reply ⟨j⟩ ⟨i⟩ := by decide +kernel
  exact test a.bits p.bits

theorem empty (p : X) : reply 1 p = 0 := by
  have test : ∀ i : BitVec 4, reply 1 ⟨i⟩ = 0 := by decide +kernel
  exact test p.bits

theorem tests : Tests reply 0 := by
  have back (p a : X) : reply (a*p) p = reply a p := by
    have test : ∀ i j : BitVec 4, reply (⟨j⟩ * ⟨i⟩) ⟨i⟩ = reply ⟨j⟩ ⟨i⟩ := by decide +kernel
    exact test p.bits a.bits
  have diagonal (p : X) : reply p p = 0 := by simpa using (back p 1).trans (empty p)
  exact ⟨diagonal,fun a b => by rw [mul_comm, back],back,
    fun a b => by rw [symmetric, mul_comm, back, symmetric],
    fun a b => by rw [symmetric, back, symmetric],
    fun a b c p => by rw [mul_assoc]⟩

theorem silent (a p : X) : reply a p = 0 ↔ det 1 a p = false := by
  unfold reply
  cases det 1 a p <;> cases det 2 a p <;> decide

theorem coarse {a b p q : X} (h : reply a p = reply b q) : det 1 a p = det 1 b q := by
  have t : det 1 a p = false ↔ det 1 b q = false := by rw [← silent, ← silent, h]
  exact Bool.eq_iff_iff.mpr (by simpa using not_congr t)

theorem split (a b p : X) : det 1 (a*b) p = (det 1 a p ^^ det 1 b p) := by
  have bit (i : Nat) : (a*b).bits.getLsbD i = (a.bits.getLsbD i ^^ b.bits.getLsbD i) :=
    BitVec.getLsbD_xor
  have low : (a*b).bits[0] = (a.bits[0] ^^ b.bits[0]) := BitVec.getElem_xor (by decide)
  unfold det
  rw [low, bit]
  cases a.bits[0] <;> cases b.bits[0] <;> cases p.bits[0] <;>
    cases a.bits.getLsbD 1 <;> cases b.bits.getLsbD 1 <;> cases p.bits.getLsbD 1 <;> rfl

theorem triple (a b c p d e f q : X)
    (ad : reply a p = reply d q) (be : reply b p = reply e q) (cf : reply c p = reply f q) :
    reply ((a*b)*c) p = 0 ↔ reply ((d*e)*f) q = 0 := by
  rw [silent, silent, split, split, split, split, coarse ad, coarse be, coarse cf]

theorem fails_separation : ∃ a b c : X,
    reply (a*c) ⟨1⟩ = 0 ∧ reply (b*c) ⟨1⟩ = 0 ∧ reply a ⟨1⟩ ≠ reply b ⟨1⟩ :=
  ⟨⟨2⟩,⟨6⟩,⟨2⟩,rfl,rfl,by decide⟩

theorem fails : ¬ Determines reply := by
  intro h
  have bad := h ⟨4⟩ ⟨2⟩ ⟨1⟩ 1 ⟨2⟩ ⟨1⟩ rfl rfl
  exact (by decide : (2 : Fin 3) ≠ 1) bad

end Extra

end Obelisk.Grouping.Colors
#print axioms Obelisk.Grouping.Colors.Extra.triple
