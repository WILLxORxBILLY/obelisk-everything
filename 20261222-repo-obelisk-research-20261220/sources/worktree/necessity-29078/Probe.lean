import Obelisk.Readings.BinaryRigidity
open Obelisk.Readings.BinaryRigidity
open Obelisk.Readings.BinaryRigidity.BinarySpace
namespace Necessity
variable {V : Type} [BinarySpace V] {B : V → V → Bool}
def viable (B : V → V → Bool) (S : V → Prop) (a : V) :=
  ∀ x, S x → B x a = true ∧ S (x+a)
def hidden (B : V → V → Bool) (S : V → Prop) (d : V) :=
  ∀ x, S x → B x d = false ∧ S (x+d)
theorem ambiguity (h : Pairing B) (S : V → Prop) (a d : V) (ok : viable B S a) :
    viable B S (a+d) ↔ hidden B S d := by
  constructor
  · intro g x hx
    obtain ⟨q,s⟩ := ok x hx
    have k := (g x hx).1
    rw [h.second,q] at k
    have m := (g (x+a) s).2
    rw [assoc, cancel] at m
    exact ⟨by cases e : B x d <;> simp_all, m⟩
  · intro g x hx
    obtain ⟨q,s⟩ := ok x hx
    exact ⟨by rw [h.second,q,(g x hx).1]; rfl, by rw [← assoc]; exact (g (x+a) s).2⟩
theorem uniq (h : Pairing B) (S : V → Prop) (a : V) (ok : viable B S a) :
    (∀ t, viable B S t → t = a) ↔ (∀ d, hidden B S d → d = 0) := by
  constructor
  · intro k d hd
    have e := k _ ((ambiguity h S a d ok).mpr hd)
    rw [← cancel a d,e,twice]
  · intro k t ht
    have e := k (a+t) ((ambiguity h S a (a+t) ok).mp (by rw [cancel]; exact ht))
    exact (sum_zero.mp e).symm
theorem direct (h : Pairing B) (x y q : V) (hitq : B x q = true)
    (closed : turn B q x = x ∨ turn B q x = y) : q = x+y := by
  have e : turn B q x = y := closed.resolve_left (by rw [fixed h]; simp [hitq])
  rw [hit hitq] at e
  rw [← e,cancel]
theorem crosses (h : Pairing B) (x y a : V) (pos : B x a = true) :
    B x (y+a) = !(B x y) := by rw [h.second,pos]; cases B x y <;> rfl
theorem lost :
    ¬ ∃ decode : {y // ∃ x : Bool × Bool, x.1 = y} → Bool,
      ∀ x : Bool × Bool, decode ⟨x.1,x,rfl⟩ = (x.1 ^^ x.2) := by
  intro d
  have e := (Obelisk.recovery_iff_constant_on_fibres (fun x : Bool × Bool => x.1)
    (fun x => x.1 ^^ x.2)).mp d (false,false) (false,true) rfl
  contradiction
#print axioms ambiguity
#print axioms uniq
#print axioms direct
#print axioms crosses
#print axioms lost
end Necessity
namespace Necessity
open Obelisk.Readings.BinaryRigidity
variable {V : Type} [BinarySpace V] {B : V → V → Bool}
theorem complement (h : Pairing B) (S : V → Prop) (a : V) (ok : viable B S a)
    (x z : V) (hx : S x) (hz : S z) :
    B z (turn B a x) = !(B z x) := by
  rw [hit (ok x hx).1]
  exact crosses h z x a (ok z hz).1
theorem boundary (h : Pairing B) (S : V → Prop) (a t : V)
    (ha : viable B S a) (ht : viable B S t) (x z : V) (hx : S x) (hz : S z) :
    B z (turn B a x) = B z (turn B t x) := by
  rw [complement h S a ha x z hx hz,complement h S t ht x z hx hz]
#print axioms complement
#print axioms boundary
end Necessity
