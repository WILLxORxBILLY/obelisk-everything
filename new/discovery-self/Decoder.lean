import Chain
open ObeliskChain
namespace Relative
variable {V S : Type} (C : Comparison V)
def Lift (a : V) (s : V × Bool) : V × Bool :=
  (C.add s.1 a, xor s.2 (C.B s.1 a))

theorem invol (a : V) (s : V × Bool) : Lift C a (Lift C a s) = s := by
  rcases s with ⟨x,c⟩
  simp [Lift,C.B_add_left,C.B_self,C.add_assoc,C.add_self,C.add_zero, Bool.xor_assoc]

theorem compose (x a b : V) (c : Bool) :
    Lift C b (Lift C a (x,c)) =
    Lift C (C.add a b) (x,xor c (C.B a b)) := by
  simp only [Lift,C.add_assoc,C.B_add_left,C.B_add_right]
  cases c <;> cases C.B x a <;> cases C.B x b <;> cases C.B a b <;> rfl

theorem loop (x a b : V) (c : Bool) (hit : C.B a b = true) :
    Lift C (C.add a b) (Lift C b (Lift C a (x,c))) = (x,!c) := by
  rw [compose C x a b c,invol,hit]; simp

-- The one-letter history x literally realizes its comparison query at every probe.
theorem literal (x a : V) :
    (Lift C a (Lift C x (C.zero,false))).2 = C.B x a := by
  simp [Lift,C.B_zero_left,C.add_comm C.zero,C.add_zero]

theorem distinct (sep : ∀ x, (∀ a, C.B a x = false) → x = C.zero)
    (s t : V × Bool) (h : s.2=t.2)
    (eq : ∀ a, (Lift C a s).2 = (Lift C a t).2) : s=t := by
  have z : C.add s.1 t.1 = C.zero := by
    apply sep
    intro a
    have e := eq a
    simp only [Lift,h] at e
    rw [C.B_add_right,C.B_symm a s.1,C.B_symm a t.1]
    cases d : t.2 <;> cases i : C.B s.1 a <;> cases j : C.B t.1 a <;> simp_all
  have p := C.add_cancel_left s.1 t.1
  rw [z,C.add_zero] at p
  exact Prod.ext p h

def Flexible (g : Bool → Bool → Bool) (v : Bool) := g v false ≠ g v true

theorem grammar (g : Bool → Bool → Bool)
    (flex : ∀ b, Flexible g b) :
    (∀ c d, g c d = xor (g false false) d) ∨
    (∀ c d, g c d = xor (g false false) (xor c d)) := by
  have hf := flex false
  have ht := flex true
  unfold Flexible at hf ht
  by_cases e : g false false = g true false
  · left; intro c d
    cases c <;> cases d <;> cases a : g false false <;>
      cases b : g true false <;> cases k : g false true <;> cases l : g true true <;> simp_all
  · right; intro c d
    cases c <;> cases d <;> cases a : g false false <;>
      cases b : g true false <;> cases k : g false true <;> cases l : g true true <;> simp_all

variable (state : S → V) (view : S → Bool) (act : S → V → S)
   (g : Bool → Bool → Bool)
   (reports : ∀ s a, g (view s) (view (act s a)) = C.B (state s) a)
   (advance : ∀ s a, state (act s a) = C.add (state s) a)
include reports advance
theorem rows (p q : V) (hit : C.B p q = true) (s : S) (hs : state s = p) :
    ∀ b, Flexible g b := by
  have free : ∀ t a, C.B (state t) a = true → Flexible g (view t) := by
    intro t a pos
    have u := reports t C.zero
    have v := reports t a
    rw [C.B_zero_right] at u
    rw [pos] at v
    unfold Flexible
    cases i : view (act t C.zero) <;> cases j : view (act t a) <;> simp_all
  have i := reports s C.zero
  have j := reports s q
  rw [C.B_zero_right] at i
  rw [hs,hit] at j
  have d : view (act s C.zero) ≠ view (act s q) := by intro e; rw [e,j] at i; contradiction
  have f := free (act s C.zero) q (by rw [advance,hs,C.add_zero,hit])
  have k := free (act s q) q (by rw [advance,hs,C.B_add_left,hit,C.B_self];rfl)
  intro b
  cases a : view (act s C.zero) <;> cases l : view (act s q) <;> cases b <;> simp_all

theorem decoder (p q : V) (hit : C.B p q = true) (s : S) (hs : state s = p)
    (onto : ∀ y, ∃ x, act x C.zero = y) :
    ∀ c d, g c d = xor (g false false) (xor c d) := by
  rcases grammar g (rows C state view act g reports advance p q hit s hs) with f|f
  · have silent : ∀ t, xor (g false false) (view t) = false := by
      intro t
      obtain ⟨u,rfl⟩ := onto t
      rw [← f (view u),reports,C.B_zero_right]
    have e := reports s q
    rw [f,silent,hs,hit] at e
    contradiction
  · exact f
end Relative
#print axioms Relative.loop
#print axioms Relative.literal
#print axioms Relative.distinct
#print axioms Relative.decoder
