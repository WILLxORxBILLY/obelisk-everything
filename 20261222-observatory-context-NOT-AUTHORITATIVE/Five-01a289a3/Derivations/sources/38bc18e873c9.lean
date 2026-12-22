import Obelisk
open ObeliskSearch
namespace Restart

-- A letter specifies a command and one report. Fresh and reached are
-- compared by the probabilities of all subsequent report words.
variable {H S A V : Type}
theorem extend (step : H → A → H) (run : S → A → S) (fresh : H → S)
    (prob : S → A → V → V)
    (word : S → List A → V → V)
    (nil : ∀ s n, word s [] n = n)
    (cons : ∀ s a w n, word s (a::w) n = prob s a (word (run s a) w n))
    (renew : ∀ h a w n, word (run (fresh h) a) w n = word (fresh (step h a)) w n)
    (ideal : H → List A → V → V)
    (base : ∀ h n, ideal h [] n = n)
    (rule : ∀ h a w n, ideal h (a::w) n = prob (fresh h) a (ideal (step h a) w n))
    (w : List A) (h : H) (n : V) :
    word (fresh h) w n = ideal h w n := by
  induction w generalizing h with
  | nil => rw [nil, base]
  | cons a w ih => rw [cons, renew, ih, rule]

-- A boolean route flag is recoverable from the two exact probability laws.
theorem diagnostic {Y : Type} (law : Bool → Y) :
    (∃ d : {y // ∃ b, law b = y} → Bool, ∀ b, d ⟨law b,b,rfl⟩ = id b) ↔
      law false ≠ law true := by
  rw [Obelisk.recovery_iff_constant_on_fibres law id]
  constructor
  · intro h e
    have q : false = true := h false true e
    cases q
  · intro h x y e
    cases x <;> cases y <;> simp_all

theorem cut {I : Type} (E : I → H → Prop) (h : Irredundant E) (s t : H → Prop)
    (i : I) (hit : Hit (E i) s) (miss : ¬ Hit (E i) t) : ¬ SameFuture E s t := by
  intro eq
  exact miss (((memory_iff h s t).mp eq i).mp hit)

theorem size (d n k : Nat)
    (capacity : min k n + 2 + d ≤ d*d + 1) (late : n ≤ k) : n + d + 1 ≤ d*d := by
  omega

end Restart
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Restart.extend
#print axioms Restart.diagnostic
#print axioms Restart.cut
#print axioms Restart.size
