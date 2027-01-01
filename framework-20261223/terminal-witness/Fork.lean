import Mathlib.LinearAlgebra.Dual
import Mathlib.LinearAlgebra.LinearIndependent
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # When does a closed product test something? Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 298)
Signed things are a group G, z the opposite sign. The past of a thing: it is a start thing i, or it was made by an act u from two things, p times q, or p times q undone. An overwritten place, a retained birth and a place used again are all this: a new thing with two things before it. f u = 1 says: at act u a sign was put in by stealth. A closed product is a product of things that are held (or undone) whose meanings add up to nothing.
1. `reads`            a closed product is what the plain calculation gives, times the signs put in at just those acts that stand an odd number of times in the pasts of its things.
   `only_calculated`  if each act stands there an even number of times, the product is the calculation, whatever happened.
   `a_test`           if an act stands there an odd number of times, the product tells its sign.
2. `start_drops_out`  if the start things are independent in meaning, each start thing stands in every closed product an even number of times: so its sign is never read.
3. `no_fork`          a thing that comes from start i is in no closed product, unless another thing held comes from i as well. The line of i must have forked.
   `before_the_fork`  an act that stands in every past that start i stands in is never read: the fork must come before the act.
   `a_fork_tests`     a kept birth from a thing, and later the thing itself: the product tells each act between, once.
   `stale`            the thing as it was before, put in the place of the later one, passes whatever happened.
4. `hidden_iff`       with n things held, a pattern of signs escapes all closed products just when it is a linear function of the meanings.
   `price`            to tell k independent patterns, at least k more things must be held than the rank. 
5. `two_hits_turn`    a hit by a charged thing, twice, brings the target back with the other sign. -/
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace Fork
variable {G : Type*} [Group G] {z : G}
structure Sign (z : G) : Prop where
  two : z * z = 1
  mid : ∀ g, g * z = z * g
  ne : z ≠ 1
/-- 0 is no sign, 1 is the opposite sign -/
def sg (z : G) (a : ZMod 2) : G := if a = 0 then 1 else z
theorem sg_zero : sg z 0 = 1 := if_pos rfl
theorem sg_one : sg z 1 = z := if_neg (by decide)
theorem sg_add (S : Sign z) : ∀ a b : ZMod 2, sg z (a + b) = sg z a * sg z b := by
  have h : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
  intro a b; rcases h a with rfl | rfl <;> rcases h b with rfl | rfl
  · rw [zero_add, sg_zero, one_mul]
  · rw [zero_add, sg_zero, one_mul]
  · rw [add_zero, sg_zero, mul_one]
  · rw [show (1:ZMod 2) + 1 = 0 by decide, sg_zero, sg_one, S.two]
theorem sg_mid (S : Sign z) (a : ZMod 2) (g : G) : g * sg z a = sg z a * g := by unfold sg; split_ifs; rw [mul_one, one_mul]; exact S.mid g
theorem sg_inv (S : Sign z) (a : ZMod 2) : (sg z a)⁻¹ = sg z a := by unfold sg; split_ifs; exact inv_one; exact inv_eq_of_mul_eq_one_right S.two
theorem sg_inj (S : Sign z) {a : ZMod 2} (h : sg z a = 1) : a = 0 := by by_contra n; rw [sg, if_neg n] at h; exact S.ne h

/-! ## 1. Pasts -/
inductive Past (ι ε : Type*) | start (i : ι) | made (u : ε) (undo : Bool) (p q : Past ι ε)
variable {ι ε : Type*} [DecidableEq ι] [DecidableEq ε]
def dir (b : Bool) (g : G) : G := if b then g⁻¹ else g
/-- the signed thing, if the start things are `base` and the signs f are put in -/
def val (z : G) (base : ι → G) (f : ε → ZMod 2) : Past ι ε → G
  | .start i => base i
  | .made u b p q => sg z (f u) * (val z base f p * dir b (val z base f q))
/-- how often act u stands in the past, by twos -/
def acts (u : ε) : Past ι ε → ZMod 2 | .start _ => 0 | .made v _ p q => (if u = v then 1 else 0) + acts u p + acts u q
/-- how often start thing i stands in the past, by twos -/
def starts (i : ι) : Past ι ε → ZMod 2 | .start j => if i = j then 1 else 0 | .made _ _ p q => starts i p + starts i q
theorem dir_sg (S : Sign z) (b : Bool) (a : ZMod 2) (g : G) : dir b (sg z a * g) = sg z a * dir b g := by
  unfold dir; split_ifs; rw [mul_inv_rev, sg_inv S, sg_mid S]; rfl
theorem pull (S : Sign z) (a b : ZMod 2) (g h : G) : sg z a * g * (sg z b * h) = sg z (a + b) * (g * h) := by
  rw [sg_add S, mul_assoc, ← mul_assoc g, sg_mid S b g]; simp only [mul_assoc]
variable [Fintype ε] [Fintype ι]
theorem val_reads (S : Sign z) (base : ι → G) (f : ε → ZMod 2) : ∀ p : Past ι ε, val z base f p = sg z (∑ u, f u * acts u p) * val z base 0 p
  | .start i => by simp [val, acts, sg_zero]
  | .made v b p q => by
    have e : ∑ u, f u * acts u (.made v b p q) = f v + (∑ u, f u * acts u p + ∑ u, f u * acts u q) := by
      simp only [acts, mul_add, Finset.sum_add_distrib, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true, add_assoc]
    rw [e]; show sg z (f v) * (val z base f p * dir b (val z base f q)) = _ * (sg z (0:ZMod 2) * (val z base 0 p * dir b (val z base 0 q)))
    rw [val_reads S base f p, val_reads S base f q, dir_sg S, pull S, sg_zero, one_mul, ← mul_assoc, ← sg_add S]
/-- the product of a list of things, some of them undone -/
def prod (z : G) (base : ι → G) (f : ε → ZMod 2) (l : List (Bool × Past ι ε)) : G := (l.map fun x => dir x.1 (val z base f x.2)).prod
def tally (c : Past ι ε → ZMod 2) (l : List (Bool × Past ι ε)) : ZMod 2 := (l.map fun x => c x.2).sum
/-- **What a product reads** -/
theorem reads (S : Sign z) (base : ι → G) (f : ε → ZMod 2) (l : List (Bool × Past ι ε)) : prod z base f l = sg z (∑ u, f u * tally (acts u) l) * prod z base 0 l := by
  induction l with
  | nil => simp [prod, tally, sg_zero]
  | cons x l ih =>
    have e : ∑ u, f u * tally (acts u) (x :: l) = ∑ u, f u * acts u x.2 + ∑ u, f u * tally (acts u) l := by
      simp only [tally, List.map_cons, List.sum_cons, mul_add, Finset.sum_add_distrib]
    show dir x.1 (val z base f x.2) * prod z base f l = _ * (dir x.1 (val z base 0 x.2) * prod z base 0 l)
    rw [ih, val_reads S, dir_sg S, pull S, e]
/-- **Only the calculation** -/
theorem only_calculated (S : Sign z) (base : ι → G) (f : ε → ZMod 2) (l : List (Bool × Past ι ε)) (even : ∀ u, f u ≠ 0 → tally (acts u) l = 0) : prod z base f l = prod z base 0 l := by
  rw [reads S, Finset.sum_eq_zero, sg_zero, one_mul]
  intro u _; by_cases h : f u = 0
  · rw [h, zero_mul]
  · rw [even u h, mul_zero]
/-- **A test** -/
theorem a_test (S : Sign z) (base : ι → G) (u : ε) (l : List (Bool × Past ι ε)) (odd : tally (acts u) l = 1) : prod z base (Pi.single u 1) l = z * prod z base 0 l := by
  rw [reads S, Finset.sum_eq_single u (fun v _ h => by rw [Pi.single_eq_of_ne h, zero_mul]) (fun h => absurd (Finset.mem_univ u) h), Pi.single_eq_same, odd, one_mul, sg_one]

/-! ## 2. The start -/
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]
def mean (g : ι → V) : Past ι ε → V | .start i => g i | .made _ _ p q => mean g p + mean g q
theorem mean_is (g : ι → V) : ∀ p : Past ι ε, mean g p = ∑ i, starts i p • g i
  | .start j => by simp [mean, starts, ite_smul]
  | .made _ _ p q => by show mean g p + mean g q = _; rw [mean_is g p, mean_is g q, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => (add_smul _ _ _).symm
def Closed (g : ι → V) (l : List (Bool × Past ι ε)) : Prop := (l.map fun x => mean g x.2).sum = 0
/-- **The start drops out** -/
theorem start_drops_out (g : ι → V) (free : LinearIndependent (ZMod 2) g) (l : List (Bool × Past ι ε)) (c : Closed g l) (i : ι) : tally (starts i) l = 0 := by
  have e : ∀ l : List (Bool × Past ι ε), (l.map fun x => mean g x.2).sum = ∑ i, tally (starts i) l • g i := by
    intro l; induction l with
    | nil => simp [tally]
    | cons x l ih => rw [List.map_cons, List.sum_cons, ih, mean_is, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by rw [← add_smul]; rfl
  exact Fintype.linearIndependent_iff.1 free (fun i => tally (starts i) l) (by rw [← e]; exact c) i

/-! ## 3. The fork -/
theorem tally_cons (c : Past ι ε → ZMod 2) (x : Bool × Past ι ε) (l : List (Bool × Past ι ε)) : tally c (x :: l) = c x.2 + tally c l := by simp [tally]
theorem tally_zero (c : Past ι ε → ZMod 2) (l : List (Bool × Past ι ε)) (h : ∀ x ∈ l, c x.2 = 0) : tally c l = 0 := by
  induction l with
  | nil => rfl
  | cons x l ih => rw [tally_cons, h x (List.mem_cons_self _ _), ih fun y hy => h y (List.mem_cons_of_mem _ hy), add_zero]
/-- **No fork, no product** -/
theorem no_fork (g : ι → V) (free : LinearIndependent (ZMod 2) g) (i : ι) (x : Bool × Past ι ε) (rest : List (Bool × Past ι ε)) (line : starts i x.2 = 1) (alone : ∀ y ∈ rest, starts i y.2 = 0) : ¬Closed g (x :: rest) := fun c => by
  have h := start_drops_out g free _ c i
  rw [tally_cons, line, tally_zero _ rest alone] at h; exact absurd h (by decide)
/-- **Nothing before the fork is read** -/
theorem before_the_fork (S : Sign z) (base : ι → G) (g : ι → V) (free : LinearIndependent (ZMod 2) g) (i : ι) (u : ε) (l : List (Bool × Past ι ε)) (c : Closed g l) (same : ∀ x ∈ l, acts u x.2 = starts i x.2) : prod z base (Pi.single u 1) l = prod z base 0 l := by
  refine only_calculated S base _ l fun v hv => ?_
  by_cases h : v = u
  · subst h
    have : tally (acts v) l = tally (starts i) l := by unfold tally; congr 1; exact List.map_congr_left fun x hx => same x hx
    rw [this]; exact start_drops_out g free l c i
  · exact absurd (Pi.single_eq_of_ne h _) hv
/-- a line of acts on one place: each new thing is the old one times an actor -/
def line (x : Past ι ε) : List (ε × Bool × Past ι ε) → Past ι ε | [] => x | (u, b, a) :: l => .made u b (line x l) a
/-- **A fork tests.** w was made from x and a, and kept; then the acts of l went over x. The product of w undone, the last thing, and a tells a sign put in at any one act of the line, if that act is in no other past -/
theorem a_fork_tests (S : Sign z) (base : ι → G) (x a : Past ι ε) (w u : ε) (l : List (ε × Bool × Past ι ε)) (once : (l.map fun y => if u = y.1 then (1 : ZMod 2) else 0).sum = 1) (uw : u ≠ w) (ux : acts u x = 0) (ua : acts u a = 0) (ul : ∀ y ∈ l, acts u y.2.2 = 0) :
    prod z base (Pi.single u 1) [(true, .made w false x a), (false, line x l), (false, a)] = z * prod z base 0 [(true, .made w false x a), (false, line x l), (false, a)] := by
  refine a_test S base u _ ?_
  have e : ∀ l : List (ε × Bool × Past ι ε), (∀ y ∈ l, acts u y.2.2 = 0) → acts u (line x l) = (l.map fun y => if u = y.1 then (1 : ZMod 2) else 0).sum := by
    intro l; induction l with
    | nil => intro _; exact ux
    | cons y l ih =>
      intro h; obtain ⟨v, b, q⟩ := y
      show (if u = v then 1 else 0) + acts u (line x l) + acts u q = _
      rw [ih fun y hy => h y (List.mem_cons_of_mem _ hy), h (v, b, q) (List.mem_cons_self _ _), add_zero, List.map_cons, List.sum_cons]
  rw [tally_cons, tally_cons, tally_cons]
  show ((if u = w then 1 else 0) + acts u x + acts u a) + (acts u (line x l) + (acts u a + 0)) = 1
  rw [if_neg uw, ux, ua, e l ul, once]; decide
/-- **A stale thing passes.** x itself in the place of what came of it: the product is the same, whatever was put in later -/
theorem stale (S : Sign z) (base : ι → G) (x a : Past ι ε) (w : ε) (f : ε → ZMod 2) (fw : f w = 0) : prod z base f [(true, .made w false x a), (false, x), (false, a)] = 1 := by
  simp only [prod, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, dir, val, if_true, fw, sg_zero, one_mul, mul_one]; simp [mul_assoc]

/-! ## 4. The price -/
open Module
variable {n : ℕ}
/-- the meaning of a selection of the things held -/
noncomputable def select (g : Fin n → V) : (Fin n → ZMod 2) →ₗ[ZMod 2] V := Fintype.linearCombination (ZMod 2) (ZMod 2) g
/-- **What stays hidden.** A pattern of signs on the things held escapes every closed product just when it is a linear function of the meanings -/
theorem hidden_iff (g : Fin n → V) (φ : Dual (ZMod 2) (Fin n → ZMod 2)) : (∀ s, select g s = 0 → φ s = 0) ↔ ∃ c : Dual (ZMod 2) V, ∀ s, φ s = c (select g s) := by
  have h := LinearMap.range_dualMap_eq_dualAnnihilator_ker (select g)
  constructor
  · intro hφ
    have : φ ∈ LinearMap.range (select g).dualMap := by rw [h, Submodule.mem_dualAnnihilator]; exact fun s hs => hφ s (LinearMap.mem_ker.1 hs)
    obtain ⟨c, hc⟩ := this; exact ⟨c, fun s => by rw [← hc]; rfl⟩
  · rintro ⟨c, hc⟩ s hs; rw [hc, hs, map_zero]
/-- **The price.** If closed products tell every pattern of E from no sign at all, then n is at least the rank and the size of E together -/
theorem price [FiniteDimensional (ZMod 2) V] (g : Fin n → V) (E : Submodule (ZMod 2) (Dual (ZMod 2) (Fin n → ZMod 2))) (told : ∀ φ ∈ E, (∀ s, select g s = 0 → φ s = 0) → φ = 0) : finrank (ZMod 2) (LinearMap.range (select g)) + finrank (ZMod 2) E ≤ n := by
  have d : Disjoint (LinearMap.range (select g).dualMap) E := by
    rw [Submodule.disjoint_def]; rintro φ ⟨c, hc⟩ hE; exact told φ hE ((hidden_iff g φ).2 ⟨c, fun s => by rw [← hc]; rfl⟩)
  have a := Submodule.finrank_add_finrank_le_of_disjoint d
  rwa [LinearMap.finrank_range_dualMap_eq_finrank_range, Subspace.dual_finrank_eq, finrank_fin_fun] at a

/-! ## 5. Turning a minus back -/
/-- **Two hits turn.** r is charged (its square is the opposite sign) and other to x. Then it can hit x, and hit again, and x is back with the other sign. Which of its two signs r has does not count -/
theorem two_hits_turn (S : Sign z) (x r : G) (charged : r * r = z) (other : x * r = z * (r * x)) : (x * r) * r = z * (r * (x * r)) ∧ x * r * r = z * x := by
  constructor
  · conv_lhs => rw [other]
    simp only [mul_assoc]
  · rw [mul_assoc, charged, S.mid]
end Fork
#print axioms Fork.reads
#print axioms Fork.only_calculated
#print axioms Fork.a_test
#print axioms Fork.start_drops_out
#print axioms Fork.no_fork
#print axioms Fork.before_the_fork
#print axioms Fork.a_fork_tests
#print axioms Fork.stale
#print axioms Fork.hidden_iff
#print axioms Fork.price
#print axioms Fork.two_hits_turn
