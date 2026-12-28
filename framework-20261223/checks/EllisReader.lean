import Mathlib
/-! # Who reads? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
Part 1: a reader inside the world. V = meanings, B = comparison (F8), T a = the turn by a (F18). An inside reading lets a trace of turns act on an item p and then compares. Any frame, any size. -/
namespace Reader
section inside
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def T (a x : V) : V := x + B a x • a
/-- **1. Who was first is seen inside.** x and y are other. Let x act on p and then y, or y first and then x. The maker x compares the two results otherwise exactly when it was other to p, and so does y. So any item that is other to one of the makers tells their order. -/
theorem who_was_first (self : ∀ a, B a a = 0) (sym : ∀ a b, B a b = B b a) (x y p : V) (o : B x y = 1) :
    B x (T B y (T B x p)) - B x (T B x (T B y p)) = B x p ∧ B y (T B y (T B x p)) - B y (T B x (T B y p)) = B y p := by
  have o' : B y x = 1 := by rw [sym]; exact o
  constructor <;> simp only [T, map_add, map_smul, smul_eq_mul, self, o, o', mul_zero, mul_one, add_zero] <;>
    (generalize B x p = s; generalize B y p = t; revert s t; decide)
/-- if x and y are silent, there is no order to see -/
theorem silent_makers (sym : ∀ a b, B a b = B b a) (x y p : V) (o : B x y = 0) : T B y (T B x p) = T B x (T B y p) := by
  have o' : B y x = 0 := by rw [sym]; exact o
  simp only [T, map_add, map_smul, smul_eq_mul, o, o', mul_zero, add_zero]; abel
/-- a trace of turns, first actor first (F20) -/
def act (h : List V) (p : V) : V := h.foldl (fun q a => T B a q) p
theorem twice (self : ∀ a, B a a = 0) (a x : V) : T B a (T B a x) = x := by
  simp only [T, map_add, map_smul, smul_eq_mul, self, mul_zero, add_zero, add_assoc, ← add_smul]
  have : B a x + B a x = 0 := by generalize B a x = s; revert s; decide
  rw [this, zero_smul, add_zero]
theorem act_onto (self : ∀ a, B a a = 0) (h : List V) : Function.Surjective (act B h) := by
  induction h with
  | nil => intro q; exact ⟨q, rfl⟩
  | cons a h ih => intro q; obtain ⟨r, hr⟩ := ih q
                   exact ⟨T B a r, by show act B h (T B a (T B a r)) = q; rw [twice B self]; exact hr⟩
/-- **2. Every turn is a step, without end.** State = what a trace does to all items (F21, F22). If anything is other to a, one more turn by a changes the state, after every trace. This also holds when there are finitely many states. -/
theorem every_turn_is_a_step (self : ∀ a, B a a = 0) (a q : V) (o : B a q = 1) (h : List V) : act B (h ++ [a]) ≠ act B h := by
  intro e; obtain ⟨p, hp⟩ := act_onto B self h q
  have := congrFun e p
  simp only [act, List.foldl_append, List.foldl_cons, List.foldl_nil] at this
  change T B a (act B h p) = act B h p at this
  rw [hp] at this; unfold T at this; rw [o, one_smul] at this
  have z : a = 0 := add_right_eq_self.mp this
  rw [z] at o; simp at o
theorem finitely_many_states [Finite V] : (Set.range (act B)).Finite := Set.toFinite _
end inside
/-! Part 2: the minus. G = any group of signed words, m = its minus, which swaps freely with everything. -/
section minus
variable {G : Type*} [Group G] (m : G)
def Silent (a b : G) : Prop := a * b = b * a
def Other (a b : G) : Prop := a * b = m * (b * a)
/-- all that comparisons can say of a word: do anything reversible to it that keeps products and the minus (turns are of this kind), and compare with any word -/
def table (w : G) : {φ : G ≃* G // φ m = m} → G → Prop × Prop := fun φ g => (Silent (φ.1 w) g, Other m (φ.1 w) g)
/-- **3. No comparison sees the minus,** whatever is done first. -/
theorem no_comparison_sees_the_minus (z : ∀ g, m * g = g * m) (w : G) : table m (m * w) = table m w := by
  funext ⟨φ, h⟩ g
  have s : ∀ a, (m * a) * g = m * (a * g) ∧ g * (m * a) = m * (g * a) := fun a => ⟨mul_assoc _ _ _, by rw [← mul_assoc, ← z g, mul_assoc]⟩
  simp only [table, Silent, Other, map_mul, h, Prod.mk.injEq, eq_iff_iff]
  rw [(s _).1, (s _).2]; exact ⟨mul_right_inj m, mul_right_inj m⟩
/-- **4. Nor does any function of comparisons,** linear or not. -/
theorem no_function_sees_it {A : Type*} (z : ∀ g, m * g = g * m) (F : ({φ : G ≃* G // φ m = m} → G → Prop × Prop) → A) (w : G) : F (table m (m * w)) = F (table m w) := by
  rw [no_comparison_sees_the_minus m z]
/-- **5. Passing it on does not help.** Let readers r1, r2, ... take the word over, one after the other. The last one carries the minus, and its comparisons still do not see it. -/
theorem passing_on (z : ∀ g, m * g = g * m) (rs : List G) (w : G) :
    rs.foldl (fun a r => r * a) (m * w) = m * rs.foldl (fun a r => r * a) w ∧ table m (rs.foldl (fun a r => r * a) (m * w)) = table m (rs.foldl (fun a r => r * a) w) := by
  have h : ∀ (rs : List G) (w : G), rs.foldl (fun a r => r * a) (m * w) = m * rs.foldl (fun a r => r * a) w := by
    intro rs; induction rs with
    | nil => intro w; rfl
    | cons r rs ih => intro w; simp only [List.foldl_cons]; rw [← mul_assoc, ← z r, mul_assoc, ih]
  exact ⟨h rs w, by rw [h, no_comparison_sees_the_minus m z]⟩
/-- **6. Plus and minus are mirror images.** What one word c does by going round w turns w into minus w when they are other, and this keeps every comparison. So which of the two is "plus" is no fact inside. -/
theorem mirror (c w : G) (o : Other m c w) : c * w * c⁻¹ = m * w := by
  unfold Other at o; rw [o, mul_assoc, mul_assoc, mul_inv_cancel, mul_one]
/-- **7. Where one stops reading does not matter.** χ = the answers of the record, plus or minus, which multiply (step 64). If the readers r stand at plus, the last one has the answer of w itself. -/
theorem the_cut_can_be_moved (χ : G →* ℤˣ) (rs : List G) (ready : ∀ r ∈ rs, χ r = 1) (w : G) : χ (rs.foldl (fun a r => r * a) w) = χ w := by
  induction rs generalizing w with
  | nil => rfl
  | cons r rs ih => simp only [List.foldl_cons]
                    rw [ih (fun q hq => ready q (List.mem_cons_of_mem r hq)), map_mul, ready r (List.mem_cons_self r rs), one_mul]
end minus
end Reader
#print axioms Reader.who_was_first
#print axioms Reader.silent_makers
#print axioms Reader.every_turn_is_a_step
#print axioms Reader.no_comparison_sees_the_minus
#print axioms Reader.no_function_sees_it
#print axioms Reader.passing_on
#print axioms Reader.the_cut_can_be_moved
