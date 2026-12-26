/-! # Steps 74 and 76 for every size: any kind of question can be carried to any other, and the left-over witness reaches every
question of one kind. Lean 4.15.0 core, no Mathlib. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace AnyQuestion

/-! ## 1. Kinds of question. The held facts are f i, for i in a finite list. The kind of a question is which facts are other to it.
A relabelling f i ↦ f i + f j changes the kind only at i, where it adds the bit at j. -/
section Kinds
variable {I : Type} [DecidableEq I]
def toggle (i j : I) (k : I → Bool) : I → Bool := fun n => if n = i then xor (k i) (k j) else k n
inductive Carried : (I → Bool) → (I → Bool) → Prop
  | refl (k) : Carried k k
  | step {k l} (i j : I) (ij : i ≠ j) : Carried k l → Carried k (toggle i j l)

/-- With one fact j other to the question, every other bit can be set as wanted. -/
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

/-- **Any kind of question can be carried to any other**, for any number of facts. (A kind is not all silent: then the answer would
follow from the facts, or be free.) -/
theorem any_kind_to_any_other (l : List I) (all : ∀ i, i ∈ l) (k m : I → Bool) (hk : ∃ j, k j = true) (hm : ∃ i, m i = true) :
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
end Kinds

/-! ## 2. The relabellings exist, and they do exactly that. -/
section World
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
variable (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (Bz : ∀ x, B z x = false)
variable (Bself : ∀ x, B x x = false) (Bsymm : ∀ x y, B x y = B y x)
variable (charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y))
/-- The relabelling of `WhoAsks.lean`: it keeps every comparison and charge when f and h can be read and are silent. -/
def swapIn (f h x : V) : V := add x (add (if B x h then f else z) (if B x f then h else z))
include Badd Bz in
/-- It adds "is f other to the question" at the fact k that h picks out, and changes nothing at facts silent to h. -/
theorem relabelling_toggles_the_kind (f h g k : V) (fk : B f k = false) :
    (B h k = true → B (swapIn add z B f h g) k = xor (B g k) (B g f)) ∧ (B h k = false → B (swapIn add z B f h g) k = B g k) := by
  unfold swapIn
  constructor <;> intro hk <;> rw [Badd, Badd] <;> cases B g h <;> cases B g f <;> simp [fk, hk, Bz]
include Badd Bself Bsymm charge in
/-- A word h that picks out one fact k can always be chosen readable: if it acts, h + k can be read and picks out the same fact. -/
theorem picker_can_be_read (h k : V) (qk : q k = false) (hk : B h k = true) (qh : q h = true) :
    q (add h k) = false ∧ B (add h k) k = true ∧ ∀ m, B k m = false → B (add h k) m = B h m := by
  refine ⟨by rw [charge, qh, qk, hk]; rfl, by rw [Badd, hk, Bself]; rfl, fun m hm => by rw [Badd, hm, Bool.xor_false]⟩

/-! ## 3. Two questions of the same kind (step 74). -/
def turn (a x : V) : V := if B a x then add a x else x
include Badd Bself Bsymm charge in
/-- **The left-over witness reaches every question of one kind.** Let g and g' be questions with the same comparisons with every held
fact, other to each other. Then g + g' acts, leaves every held fact alone, and turns g into g'. -/
theorem same_kind_is_one_act_apart (assoc : ∀ a b c, add (add a b) c = add a (add b c)) (comm : ∀ a b, add a b = add b a)
    (self : ∀ a, add a a = z) (zadd : ∀ a, add z a = a) (held : V → Prop) (g g' : V) (qg : q g = false) (qg' : q g' = false)
    (o : B g g' = true) (same : ∀ x, held x → B g x = B g' x) :
    q (add g g') = true ∧ (∀ x, held x → turn add B (add g g') x = x) ∧ turn add B (add g g') g = g' := by
  refine ⟨by rw [charge, qg, qg', o]; rfl, fun x hx => ?_, ?_⟩
  · have : B (add g g') x = false := by rw [Badd, same x hx]; cases B g' x <;> rfl
    unfold turn; rw [this]; rfl
  · have : B (add g g') g = true := by rw [Badd, Bself, Bsymm g' g, o]; rfl
    unfold turn; rw [if_pos this, comm g g', assoc, self, comm, zadd]
end World
end AnyQuestion
#print axioms AnyQuestion.any_kind_to_any_other
#print axioms AnyQuestion.relabelling_toggles_the_kind
#print axioms AnyQuestion.picker_can_be_read
#print axioms AnyQuestion.same_kind_is_one_act_apart
