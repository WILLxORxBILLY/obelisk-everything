import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem retainedFuture {I : Type} (s t : I → Prop) :
    SameFuture (fun i x : I => x = i) s t ↔ ∀ i, s i ↔ t i := by
  have h : Irredundant (fun i x : I => x = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h s t

-- A record-dependent experiment is permitted to choose a single read per record.
theorem routedRead {X R Q V Y : Type} (old : X → R) (read : Q → X → V)
    (choose : R → Q) (target : X → Y) :
    (∃ d : {w // ∃ x, (old x,read (choose (old x)) x) = w} → Y,
      ∀ x, d ⟨(old x,read (choose (old x)) x),x,rfl⟩ = target x) ↔
    ∀ x y, old x = old y → target x ≠ target y →
      read (choose (old x)) x ≠ read (choose (old x)) y := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (old x,read (choose (old x)) x)) target]
  constructor
  · intro h x y e ne k
    apply ne
    apply h
    apply Prod.ext e
    change read (choose (old x)) x = read (choose (old y)) y
    rw [← e]
    exact k
  · intro h x y e
    have a : old x = old y := congrArg Prod.fst e
    have b : read (choose (old x)) x = read (choose (old y)) y := congrArg Prod.snd e
    rw [← a] at b
    apply Classical.byContradiction
    intro ne
    exact h x y a ne b

#print axioms retainedFuture
#print axioms routedRead

-- A nonzero coefficient times a singleton count is injective.
-- All singleton entries are looked up in the same coherent table.
theorem wholeTable {I R Y : Type} (table : (I → Nat) → R)
    (get : R → I → Nat) (factor : I → Nat)
    (positive : ∀ i, 0 < factor i)
    (coherent : ∀ w i, get (table w) i = factor i * w i)
    (target : (I → Nat) → Y) :
    ∃ d : {r // ∃ w, table w = r} → Y,
      ∀ w, d ⟨table w,w,rfl⟩ = target w := by
  rw [Obelisk.recovery_iff_constant_on_fibres table target]
  intro x y e
  apply congrArg target
  funext i
  apply Nat.eq_of_mul_eq_mul_left (positive i)
  rw [← coherent, ← coherent, e]

#print axioms wholeTable

-- The actuator sees only port r. The decoder still sees r.
-- Include the "skip" choice in Q if the interface permits abstention.
theorem localController {R P Q : Type} (port : R → P) (good : R → Q → Prop) :
    (∃ route : P → Q, ∀ r, good r (route (port r))) ↔
    ∀ p, ∃ q, ∀ r, port r = p → good r q := by
  constructor
  · intro h p
    obtain ⟨route,ok⟩ := h
    refine ⟨route p, ?_⟩
    intro r e
    rw [← e]
    exact ok r
  · intro h
    exact ⟨fun p => Classical.choose (h p),
      fun r => Classical.choose_spec (h (port r)) r rfl⟩

theorem incompatibleCuts {R P Q : Type} (port : R → P) (good : R → Q → Prop)
    (route : P → Q) (ok : ∀ r, good r (route (port r))) (r s : R)
    (incompatible : ∀ q, good r q → good s q → False) : port r ≠ port s := by
  intro eq
  have h := ok r
  rw [eq] at h
  exact incompatible _ h (ok s)

#print axioms localController
#print axioms incompatibleCuts
