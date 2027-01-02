/-
Five.lean -- which sizes of mutually other sets are complete, and when is it five?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace Five

/-! ## All sizes: an even mutually other set always gains one more item by free XOR; an odd one never does. -/
section AllSizes
variable {V : Type} (add : V → V → V) (zero : V) (B : V → V → Bool)

/-- free XOR of a list -/
def total : List V → V
  | [] => zero
  | x :: l => add x (total l)

/-- parity of a length: `true` when odd -/
def odd : List V → Bool
  | [] => false
  | _ :: l => !(odd l)

variable (h0 : ∀ x, B x zero = false) (hadd : ∀ x y z, B x (add y z) = xor (B x y) (B x z))
include h0 hadd

/-- an item other to every member of `l` compares with their XOR as the parity of `l` -/
theorem all_other (x : V) : ∀ l : List V, (∀ y ∈ l, B x y = true) → B x (total add zero l) = odd l
  | [], _ => by simp [total, odd, h0]
  | y :: l, h => by
      have h1 : B x y = true := h y (List.mem_cons_self _ _)
      have h2 := all_other x l (fun z hz => h z (List.mem_cons_of_mem _ hz))
      simp [total, odd, hadd, h1, h2]

/-- Split the set at a member `x`: `l₁ ++ x :: l₂`. The XOR of the whole set is other to `x`
exactly when the REST is odd, that is, when the whole set is even. -/
theorem member_vs_total (hself : ∀ x, B x x = false) (x : V) (l₂ : List V) :
    ∀ l₁ : List V, (∀ y ∈ l₁, B x y = true) → (∀ y ∈ l₂, B x y = true) →
      B x (total add zero (l₁ ++ x :: l₂)) = !(odd (l₁ ++ x :: l₂))
  | [], _, h2 => by
      have := all_other add zero B h0 hadd x l₂ h2
      simp [total, odd, hadd, hself, this]
  | y :: l₁, h1, h2 => by
      have hy : B x y = true := h1 y (List.mem_cons_self _ _)
      have ih := member_vs_total hself x l₂ l₁ (fun z hz => h1 z (List.mem_cons_of_mem _ hz)) h2
      simp [total, odd, hadd, hy, ih]

/-- If the XOR of an odd set is neither (zero), no item in ANY frame is other to all of it. -/
theorem complete (x : V) (l : List V) (hodd : odd l = true) (hz : total add zero l = zero) :
    ¬ ∀ y ∈ l, B x y = true := by
  intro h
  have := all_other add zero B h0 hadd x l h
  rw [hz, h0, hodd] at this
  cases this
end AllSizes

/-! ## Two other pairs: profiles are 0..15, bits 0,1 = first pair, bits 2,3 = second pair. -/
def bit (w i : Nat) : Nat := (w >>> i) % 2
def B2 (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1

/-- One pair: any two mutually other profiles have exactly one further partner, their XOR. -/
theorem one_pair_stops_at_three : ∀ a b v : Fin 4, B2 a b = true →
    ((B2 v a = true ∧ B2 v b = true) ↔ v.val = a.val ^^^ b.val) := by decide

/-- Two pairs: four mutually other profiles FORCE a fifth, and it is their free XOR. -/
theorem four_force_the_fifth : ∀ a b : Fin 16, B2 a b = true → ∀ c : Fin 16, B2 a c = true → B2 b c = true →
    ∀ d : Fin 16, B2 a d = true → B2 b d = true → B2 c d = true → ∀ v : Fin 16,
    ((B2 v a = true ∧ B2 v b = true ∧ B2 v c = true ∧ B2 v d = true) ↔
      v.val = a.val ^^^ b.val ^^^ c.val ^^^ d.val) := by decide

/-- `v` lies inside one pair (it is nonzero and silent to the whole other pair). -/
def inside (v : Nat) : Bool := (v % 4 == 0) != (v / 4 == 0)
def cnt (l : List Nat) : Nat := (l.filter inside).length

/-- Every complete five-set on two pairs has exactly 2 members inside one pair and 3 joint ones. -/
theorem split_is_two_plus_three : ∀ a b : Fin 16, B2 a b = true → ∀ c : Fin 16, B2 a c = true → B2 b c = true →
    ∀ d : Fin 16, B2 a d = true → B2 b d = true → B2 c d = true →
    cnt [a.val, b.val, c.val, d.val, a.val ^^^ b.val ^^^ c.val ^^^ d.val] = 2 := by decide

/-- Performing positive comparisons (free XOR) never leaves the first pair. -/
theorem first_pair_is_closed : ∀ a b : Fin 16, a.val < 4 → b.val < 4 → a.val ^^^ b.val < 4 := by decide

#print axioms member_vs_total
#print axioms complete
#print axioms one_pair_stops_at_three
#print axioms four_force_the_fifth
#print axioms split_is_two_plus_three
#print axioms first_pair_is_closed
end Five
