import Half
import Orbit

/-! Can the same binary row be a reciprocal history probe and the
linearly observed target of an actor which becomes active later? -/
namespace Bridge
open Half
set_option autoImplicit false
variable {A V : Type} {v : List A → Bool} {s : List A}

/-- No identification of the nonzero displacement with the initial
history's displacement is assumed. Reciprocity supplies it. -/
theorem thin_of_one (r : Reciprocal v) (d : List A → Bool)
    (one : ∀ x, ∃ b : Bool, ∀ t,
       (v (x ++ s ++ t) ^^ v (x ++ t)) = (b && d t))
    (active : ∃ x, bit v s x = true) : Thin v s := by
  obtain ⟨a,ha⟩ := active
  obtain ⟨b,hb⟩ := one []
  have e (t : List A) : bit v s t = (b && d t) := by
    simpa only [rotate r,List.append_nil] using hb t
  have yes := (Bool.and_eq_true _ _ |>.mp ((e a).symm.trans ha)).1
  refine ⟨⟨a,ha⟩,fun x => ?_⟩
  obtain ⟨c,hc⟩ := one x
  exact ⟨c,fun t => by rw [hc,e,yes,Bool.true_and]⟩

open Orbit
variable [Add V] [Zero V] (f : Form V)

/-- A single actor a, one history x and one continuation u suffice.
No global spanning, choice law or word for every profile is required. -/
theorem no_activation (r : Reciprocal v)
    (z : List A → V) (a : V)
    (acts : ∀ w, z (w ++ s) = turn f a (z w))
    (read : ∀ w t, v (w ++ t) = f.B (z w) (z t))
    (x u : List A) (off : f.B (z x) a = false)
    (on : f.B (z (x ++ u)) a = true)
    (visible : ∃ t, f.B a (z t) = true) : False := by
  have step (w t : List A) :
      (v (w ++ s ++ t) ^^ v (w ++ t)) = (f.B (z w) a && f.B a (z t)) := by
    rw [read,read,acts]
    cases e : f.B (z w) a <;> simp [turn,e,f.linear,Bool.xor_comm,
      Bool.xor_left_comm]
  obtain ⟨t,ht⟩ := visible
  have active := step (x ++ u) t
  rw [on,ht,rotate r] at active
  have h : Thin v s := thin_of_one r (fun y => f.B a (z y))
    (fun w => ⟨_,step w⟩) ⟨_,active⟩
  have no := step x []
  rw [rotate r,List.nil_append,off] at no
  have fail := step (x ++ u) t
  rw [disappears r h x no u t,Bool.xor_self,on,ht] at fail
  cases fail

#print axioms thin_of_one
#print axioms no_activation
end Bridge
