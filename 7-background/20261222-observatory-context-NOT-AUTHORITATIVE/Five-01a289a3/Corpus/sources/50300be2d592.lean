import Third
namespace Directions
namespace Positive
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
def bits (i : Fin 28) : Nat := ([3, 5, 9, 17, 33, 65, 129, 6, 10, 18, 34, 66, 130, 12, 20, 36, 68, 132, 24, 40, 72, 136, 48, 80, 144, 96, 160, 192] : List Nat)[i.val]!
def fold (i : Fin 28) : Fin 28 := ([0, 1, 2, 3, 4, 5, 6, 2, 1, 4, 3, 6, 5, 0, 5, 6, 3, 4, 6, 5, 4, 3, 0, 1, 2, 2, 1, 0] : List (Fin 28))[i.val]!
def candidate (i : Fin 6) : Fin 28 := ([7, 2, 3, 4, 5, 6] : List (Fin 28))[i.val]!
def worlds (i : Fin 6) (j : Fin 28) : Fin 28 := (([[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27], [0, 1, 2, 3, 4, 5, 6, 2, 1, 4, 3, 6, 5, 0, 5, 6, 3, 4, 6, 5, 4, 3, 0, 1, 2, 2, 1, 0], [0, 1, 3, 2, 4, 5, 6, 3, 1, 4, 2, 6, 5, 0, 5, 6, 2, 4, 6, 5, 4, 2, 0, 1, 3, 3, 1, 0], [0, 1, 4, 3, 2, 5, 6, 4, 1, 2, 3, 6, 5, 0, 5, 6, 3, 2, 6, 5, 2, 3, 0, 1, 4, 4, 1, 0], [0, 1, 5, 3, 4, 2, 6, 5, 1, 4, 3, 6, 2, 0, 2, 6, 3, 4, 6, 2, 4, 3, 0, 1, 5, 5, 1, 0], [0, 1, 6, 3, 4, 5, 2, 6, 1, 4, 3, 2, 5, 0, 5, 2, 3, 4, 2, 5, 4, 3, 0, 1, 6, 6, 1, 0]] : List (List (Fin 28)))[i.val]!)[j.val]!

def meets (x y : Fin 28) := decide (x ≠ y) && ((bits x &&& bits y) != 0)
def rooted (i : Fin 28) := (bits i &&& 1) == 1

theorem xor_keeps :
    ∀ a b, meets a b = true → meets (fold a) (fold b) = true := by decide +kernel

theorem xor_no_third (a b c : Fin 28) :
    bits (fold a) ^^^ bits (fold b) ≠ bits (fold c) := by
  have odd : ∀ i, bits (fold i) % 2 = 1 := by decide +kernel
  intro eq
  have t := congrArg (fun u : Nat => u % 2) eq
  change (bits (fold a) ^^^ bits (fold b)) % 2 = bits (fold c) % 2 at t
  have even : ∀ i j, (bits (fold i) ^^^ bits (fold j)) % 2 = 0 := by decide +kernel
  rw [even,odd] at t
  contradiction

theorem worlds_valid :
    ∀ i, worlds i 0 = 0 ∧ worlds i 1 = 1 ∧ worlds i 7 = candidate i ∧
    ∀ x y, meets x y = true → meets (worlds i x) (worlds i y) = true := by
  decide +kernel

theorem six_conflict :
    (bits 0 ^^^ bits 1 = bits 7) ∧
    (∀ i j, candidate i = candidate j → i = j) ∧
    ¬ (∃ d : {y // ∃ i, (worlds i 0,worlds i 1) = y} → Fin 28,
       ∀ i, d ⟨(worlds i 0,worlds i 1),i,rfl⟩ = worlds i 7) := by
  refine ⟨by decide,by decide,?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres (fun i => (worlds i 0,worlds i 1)) (fun i => worlds i 7)]
  intro d
  exact (by decide : worlds 0 7 ≠ worlds 1 7) (d 0 1 (by decide))

def fixed (i : Fin 6) :=
  let a := candidate i
  (meets a 2,meets a 3,meets a 4,meets a 5)
def adaptive (i : Fin 6) :=
  let a := candidate i
  let b := meets a 2
  let c := meets a (if b then 22 else 3)
  (b,c,if b then meets a (if c then 3 else 5) else false)

theorem panels_attain :
    (∃ d : {y // ∃ i, fixed i = y} → Fin 6, ∀ i, d ⟨fixed i,i,rfl⟩ = id i) ∧
    (∃ d : {y // ∃ i, adaptive i = y} → Fin 6, ∀ i, d ⟨adaptive i,i,rfl⟩ = id i) := by
  rw [Obelisk.recovery_iff_constant_on_fibres fixed id,
      Obelisk.recovery_iff_constant_on_fibres adaptive id]
  decide +kernel

theorem two_adaptive_fail (q : Fin 6 → Bool × Bool) :
    ¬ ∃ d : {y // ∃ i, q i = y} → Fin 6, ∀ i, d ⟨q i,i,rfl⟩ = id i := by
  rw [Obelisk.recovery_iff_constant_on_fibres q id]
  intro h
  have c := Fintype.card_le_of_injective q (fun _ _ => h _ _)
  simp at c

/-- Every fixed test on the candidates can be oriented to pick out at most two. -/
def small (e : Fin 28) (i : Fin 6) := meets e (candidate i) ^^ rooted e
def load (e : Fin 28) := (small e 0).toNat + (small e 1).toNat + (small e 2).toNat +
  (small e 3).toNat + (small e 4).toNat + (small e 5).toNat

theorem small_columns : ∀ e, load e ≤ 2 := by decide +kernel

/-- Three triangle-internal edges cannot furnish four distinct missing colours. -/
theorem four_block {C : Type} (internal : Fin 3 → C) (extra : Fin 4 → C)
    (k : Function.Injective extra)
    (h : ∀ i, ∃ j, internal j = extra i) : False := by
  choose p hp using h
  have u : Function.Injective p := by
    intro i j e
    apply k
    rw [← hp,← hp,e]
  have b := Fintype.card_le_of_injective p u
  simp at b

def cross (x : Fin 8) (a : Fin 4) := decide (x.val < 3 ∨ x.val = a.val + 3)
theorem internal_slot (a : Fin 4) (p : Fin 8 → Fin 8) (inj : Function.Injective p)
    (cut : ∀ i, cross (p i) a = cross i a) :
    ∃ i : Fin 8, i.val < 3 ∧ (p i).val < 3 := by
  have u := cut 0
  have v := cut 1
  simp [cross] at u v
  by_cases c : (p 0).val < 3
  · exact ⟨0,by decide,c⟩
  by_cases d : (p 1).val < 3
  · exact ⟨1,by decide,d⟩
  have bad : p 0 = p 1 := Fin.ext ((u.resolve_left c).trans (v.resolve_left d).symm)
  exact (show (0 : Fin 8) ≠ 1 by decide) (inj bad) |>.elim

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms xor_keeps
#print axioms xor_no_third
#print axioms worlds_valid
#print axioms six_conflict
#print axioms panels_attain
#print axioms two_adaptive_fail
#print axioms small_columns
#print axioms four_block
#print axioms internal_slot
end Positive
end Directions
