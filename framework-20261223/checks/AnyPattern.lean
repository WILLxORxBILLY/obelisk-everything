/-! # Any pattern of comparisons with a silent set can be carried to any other (steps 74, 76). Lean 4.15.0 core, no Mathlib.
Words used: a *charge plane* is one started other pair with is, isn't, both and neither (F5, F8). A profile is *charged* or *uncharged* (chain step 23). A *silent
set* is a set of uncharged profiles, all silent to each other; it is *full* when no other can be added. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace AnyPattern

/-! ## 1. Patterns. The members are f i, for i in a finite list. The pattern of a profile says which members are other to it.
A relabelling f i ↦ f i + f j changes the pattern only at i, where it adds the bit at j. -/
section Patterns
variable {I : Type} [DecidableEq I]
def toggle (i j : I) (k : I → Bool) : I → Bool := fun n => if n = i then xor (k i) (k j) else k n
inductive Carried : (I → Bool) → (I → Bool) → Prop
  | refl (k) : Carried k k
  | step {k l} (i j : I) (ij : i ≠ j) : Carried k l → Carried k (toggle i j l)

/-- With one member j other to the profile, every other bit can be set as wanted. -/
theorem set_the_others (k m : I → Bool) (j : I) (hj : k j = true) : ∀ l : List I, ∃ n, Carried k n ∧ n j = true ∧
    (∀ i ∈ l, i ≠ j → n i = m i) ∧ ∀ i, i ∉ l → n i = k i
  | [] => ⟨k, .refl k, hj, fun _ h => absurd h (List.not_mem_nil _), fun _ _ => rfl⟩
  | i :: l => by
      obtain ⟨n, c, nj, h1, h2⟩ := set_the_others k m j hj l
      by_cases ij : i = j
      · refine ⟨n, c, nj, fun x hx xj => ?_, fun x hx => h2 x (fun h => hx (List.mem_cons_of_mem _ h))⟩
        rcases List.mem_cons.mp hx with e | e
        · exact absurd (e.trans ij) xj
        · exact h1 x e xj
      · by_cases e : n i = m i
        · refine ⟨n, c, nj, fun x hx xj => ?_, fun x hx => h2 x (fun h => hx (List.mem_cons_of_mem _ h))⟩
          rcases List.mem_cons.mp hx with e' | e'
          · rw [e']; exact e
          · exact h1 x e' xj
        · refine ⟨toggle i j n, .step i j ij c, ?_, fun x hx xj => ?_, fun x hx => ?_⟩
          · unfold toggle; rw [if_neg (fun h => ij h.symm)]; exact nj
          · unfold toggle; by_cases xi : x = i
            · rw [if_pos xi, nj, xi]; revert e; cases n i <;> cases m i <;> simp
            · rw [if_neg xi]
              rcases List.mem_cons.mp hx with e' | e'
              · exact absurd e' xi
              · exact h1 x e' xj
          · have xi : x ≠ i := fun h => hx (by rw [h]; exact List.mem_cons_self _ _)
            unfold toggle; rw [if_neg xi]; exact h2 x (fun h => hx (List.mem_cons_of_mem _ h))

/-- **Any pattern can be carried to any other**, for any number of members. (A pattern is not all silent.) -/
theorem any_pattern_to_any_other (l : List I) (all : ∀ i, i ∈ l) (k m : I → Bool) (hk : ∃ j, k j = true) (hm : ∃ i, m i = true) :
    Carried k m := by
  obtain ⟨j, hj⟩ := hk
  obtain ⟨i, hi⟩ := hm
  obtain ⟨n, c, nj, h1, _⟩ := set_the_others k m j hj l
  by_cases mj : m j = true
  · have : n = m := by
      funext x; by_cases xj : x = j
      · rw [xj, nj, mj]
      · exact h1 x (all x) xj
    rw [← this]; exact c
  · have ij : i ≠ j := fun e => mj (by rw [← e]; exact hi)
    have ni : n i = true := by rw [h1 i (all i) ij]; exact hi
    have : toggle j i n = m := by
      funext x; unfold toggle; by_cases xj : x = j
      · rw [if_pos xj, nj, ni, xj]; cases h : m j
        · rfl
        · exact absurd h mj
      · rw [if_neg xj]; exact h1 x (all x) xj
    rw [← this]; exact .step j i (fun e => ij e.symm) c
end Patterns

/-! ## 2. The relabellings exist, and they do exactly that. -/
section Frame
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
variable (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (Bz : ∀ x, B z x = false)
variable (Bself : ∀ x, B x x = false) (Bsymm : ∀ x y, B x y = B y x)
variable (charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y))
/-- The relabelling of `NoRulePicksIt.lean`: it keeps every comparison and charge when f and h are uncharged and silent to each other. -/
def swapIn (f h x : V) : V := add x (add (if B x h then f else z) (if B x f then h else z))
include Badd Bz in
/-- It adds "is f other to g" at the member k that h picks out, and changes nothing at members silent to h. -/
theorem relabelling_toggles_the_pattern (f h g k : V) (fk : B f k = false) :
    (B h k = true → B (swapIn add z B f h g) k = xor (B g k) (B g f)) ∧ (B h k = false → B (swapIn add z B f h g) k = B g k) := by
  unfold swapIn
  constructor <;> intro hk <;> rw [Badd, Badd] <;> cases B g h <;> cases B g f <;> simp [fk, hk, Bz]
include Badd Bself Bsymm charge in
/-- A profile h that picks out one member k can always be chosen uncharged: if h is charged, h + k is uncharged and picks out the same member. -/
theorem picker_can_be_uncharged (h k : V) (qk : q k = false) (hk : B h k = true) (qh : q h = true) :
    q (add h k) = false ∧ B (add h k) k = true ∧ ∀ m, B k m = false → B (add h k) m = B h m := by
  refine ⟨by rw [charge, qh, qk, hk]; rfl, by rw [Badd, hk, Bself]; rfl, fun m hm => by rw [Badd, hm, Bool.xor_false]⟩

/-! ## 3. Two profiles with the same pattern (step 74). -/
def turn (a x : V) : V := if B a x then add a x else x
include Badd Bself Bsymm charge in
/-- Let g and g' be uncharged, other to each other, with the same comparisons with every member. Then g + g' is charged, its turn leaves every member
alone, and it sends g to g'. -/
theorem same_pattern_is_one_turn_apart (assoc : ∀ a b c, add (add a b) c = add a (add b c)) (comm : ∀ a b, add a b = add b a)
    (self : ∀ a, add a a = z) (zadd : ∀ a, add z a = a) (inSet : V → Prop) (g g' : V) (qg : q g = false) (qg' : q g' = false)
    (o : B g g' = true) (same : ∀ x, inSet x → B g x = B g' x) :
    q (add g g') = true ∧ (∀ x, inSet x → turn add B (add g g') x = x) ∧ turn add B (add g g') g = g' := by
  refine ⟨by rw [charge, qg, qg', o]; rfl, fun x hx => ?_, ?_⟩
  · have : B (add g g') x = false := by rw [Badd, same x hx]; cases B g' x <;> rfl
    unfold turn; rw [this]; rfl
  · have : B (add g g') g = true := by rw [Badd, Bself, Bsymm g' g, o]; rfl
    unfold turn; rw [if_pos this, comm g g', assoc, self, comm, zadd]
end Frame
end AnyPattern
#print axioms AnyPattern.any_pattern_to_any_other
#print axioms AnyPattern.relabelling_toggles_the_pattern
#print axioms AnyPattern.picker_can_be_uncharged
#print axioms AnyPattern.same_pattern_is_one_turn_apart
