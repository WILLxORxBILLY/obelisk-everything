namespace Correlation
open Native Coordinates Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
-- The complete internal record of a pair up to simultaneous relabelling.
def profile (H : Op P) (a b : P) (r : {f : P → P → Prop // blind H f}) := r.val a b
theorem anonymous (H : Op P) : blind H (profile H) := by
  intro u v a b;funext r;exact r.property u v a b

def localPair (H : Op P) (a b c : P) (n : ℕ) :=
  (profile H a b,profile H c (far H a b c n))
def comparison (H : Op P) (a b c d : P) (n : ℕ) := far H a b c n = d
theorem invariant (h : Axiom H) (u v a b c d : P) :
    comparison H (s H u v a) (s H u v b) (s H u v c) (s H u v d) =
      comparison H a b c d := by
  funext n;apply propext
  unfold comparison far
  rw [covariant h]
  exact (show Function.Involutive (s H u v) from ((axiom_iff _).mp h).twice u v).injective.eq_iff
def globalPair (H : Op P) (a b c : P) (n : ℕ) := comparison H a b c (far H a b c n)

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc
theorem indist (n m : ℕ) : localPair H a b c n = localPair H a b c m := by
  have l (i) : c ≠ far H a b c i := (disjoint h ab ac bc i).2.2.2.2.2
  exact Prod.ext rfl (diagonal h (of_triple ab ac bc) (anonymous H) _ _ _ _ (iff_of_false (l n) (l m)))

theorem spike (n m : ℕ) : globalPair H a b c n m ↔ m=n :=
  (farInjective h ab ac bc).eq_iff
theorem distinguishes : Function.Injective (globalPair H a b c) := by
  intro n m e
  have k : globalPair H a b c n n := rfl
  rw [e] at k
  exact (spike h ab ac bc m n).mp k
theorem genuine :
    ¬Return.solve (localPair H a b c) (globalPair H a b c) ∧
    ∀ n, four a b c (far H a b c n) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g => (by decide : (0:ℕ) ≠ 1)
    (distinguishes h ab ac bc (g _ _ (indist h ab ac bc 0 1))),disjoint h ab ac bc⟩

theorem exactTag {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (localPair H a b c (f i),tag i))
        (fun i => globalPair H a b c (f i)) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨fun k i l e => j (distinguishes h ab ac bc
    (k i l (Prod.ext (indist h ab ac bc _ _) e))),?_⟩
  intro k i l e
  exact congrArg (fun t => globalPair H a b c (f t)) (k (Prod.mk.inj e).2)

theorem minimum {n : ℕ} {Y : Type} [Fintype Y] (tag : Fin n → Y)
    (k : Return.solve (fun i => (localPair H a b c i.val,tag i))
      (fun i => globalPair H a b c i.val)) : n ≤ Fintype.card Y := by
  simpa using Fintype.card_le_of_injective tag
    ((exactTag h ab ac bc Fin.val Fin.val_injective tag).mp k)

theorem attains (n : ℕ) :
    Return.solve (fun i : Fin n => (localPair H a b c i.val,i))
      (fun i => globalPair H a b c i.val) :=
  (exactTag h ab ac bc Fin.val Fin.val_injective id).mpr Function.injective_id

theorem unbounded {Y : Type} [Finite Y] (tag : ℕ → Y) :
    ¬Return.solve (fun i => (localPair H a b c i,tag i)) (globalPair H a b c) := by
  intro k
  have j : Function.Injective tag := (exactTag h ab ac bc id Function.injective_id tag).mp k
  have : Finite ℕ := Finite.of_injective tag j
  exact not_finite ℕ

theorem countable :
    Return.solve (fun i => (localPair H a b c i,i)) (globalPair H a b c) :=
  (exactTag h ab ac bc id Function.injective_id id).mpr Function.injective_id

-- Relaying further isolated invariant outputs cannot refine an equal pair of local profiles.
theorem noMessage {Y : Type} (read : ℕ → Y)
    (k : Return.solve (localPair H a b c) read) :
    ¬Return.solve read (globalPair H a b c) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  intro j
  exact (by decide : (0:ℕ) ≠ 1)
    (distinguishes h ab ac bc (j _ _ (k _ _ (indist h ab ac bc 0 1))))

end
end Correlation
