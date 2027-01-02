import Mathlib.Algebra.BigOperators.Group.List
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.List.Nodup
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic
/-! # Who acts first makes no difference. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 466)
Start things, and which two of them are silent. A beat: each start thing acts once, one after the other, in some order, a list.
Two orders are the same motion (`Same`) if one comes from the other by letting two neighbours in the order that are silent change places, and by letting the first one act last instead: that only says where one beat ends and the next begins.
1. `grown`      a start without rounds: put there one by one, each new thing other to at most one that is there.
2. `one_motion` then any two orders are the same motion. Nobody has to say who acts first.
3. `turned_round` and the same motion means: what one beat does in the one order is what it does in the other, seen with other names. The names are changed by acts of the start things themselves. So whatever counts without names is equal: the time to come back, the energies, all odds.
4. `a_turn`     if what each thing does can be undone, so can a beat. With 1 + w, and w w = -1, it can, up to size: (1 + w)(1 - w) = 2. With two alike it is (1 + 2 w)(1 - 2 w) = 5. -/
namespace OneMotion
variable {α : Type*} (silent : α → α → Prop)
inductive Same : List α → List α → Prop
  | refl (l) : Same l l
  | symm {l m} : Same l m → Same m l
  | trans {l m n} : Same l m → Same m n → Same l n
  | swap (l₁ l₂ : List α) {a b : α} : silent a b → Same (l₁ ++ a :: b :: l₂) (l₁ ++ b :: a :: l₂)
  | rot (a : α) (l : List α) : Same (a :: l) (l ++ [a])
/-- a start without rounds, put there one by one -/
inductive Grown : List α → Prop
  | none : Grown []
  | alone {x : α} {l : List α} : Grown l → x ∉ l → (∀ z ∈ l, silent x z) → Grown (x :: l)
  | leaf {x y : α} {l : List α} : Grown l → x ∉ l → y ∈ l → (∀ z ∈ l, z ≠ y → silent x z) → Grown (x :: l)
variable {silent}
theorem perm {l m : List α} (h : Same silent l m) : l.Perm m := by
  induction h with
  | refl => exact .refl _
  | symm _ ih => exact ih.symm
  | trans _ _ a b => exact a.trans b
  | swap l₁ l₂ _ => exact List.Perm.append_left _ (.swap _ _ _)
  | rot a l => exact (List.perm_append_singleton a l).symm
/-- x goes past things that are silent to it -/
theorem past (sy : ∀ a b, silent a b → silent b a) (x : α) (p q : List α) : ∀ r : List α, (∀ z ∈ r, silent x z) → Same silent (p ++ x :: (r ++ q)) (p ++ (r ++ x :: q))
  | [], _ => .refl _
  | z :: r, h => by
    have h1 : Same silent (p ++ x :: z :: (r ++ q)) (p ++ z :: x :: (r ++ q)) := .swap p (r ++ q) (h z (List.mem_cons_self _ _))
    have h2 := past sy x (p ++ [z]) q r fun w hw => h w (List.mem_cons_of_mem _ hw)
    simp only [List.append_assoc, List.singleton_append] at h2
    exact h1.trans h2
/-- the two things that are needed of x and the others: not there twice, and silent to all but y -/
def Ok (x y : α) (m : List α) : Prop := m.Nodup ∧ ∀ z ∈ m, z ≠ y → silent x z
theorem ok_perm {x y : α} {l m : List α} (p : l.Perm m) (h : Ok (silent := silent) x y l) : Ok (silent := silent) x y m := ⟨p.nodup_iff.1 h.1, fun z hz => h.2 z (p.mem_iff.2 hz)⟩
/-- wherever x stands, it may as well stand first -/
theorem to_front (sy : ∀ a b, silent a b → silent b a) {x y : α} (l₁ l₂ : List α) (h : Ok (silent := silent) x y (l₁ ++ l₂)) : Same silent (l₁ ++ x :: l₂) (x :: (l₁ ++ l₂)) := by
  by_cases hy : y ∈ l₁
  · have n : ∀ z ∈ l₂, silent x z := fun z hz => h.2 z (List.mem_append_right _ hz) fun e => (List.disjoint_of_nodup_append h.1) hy (e ▸ hz)
    have a := past sy x l₁ [] l₂ n
    simp only [List.append_nil] at a
    have b : Same silent (x :: (l₁ ++ l₂)) ((l₁ ++ l₂) ++ [x]) := .rot x _
    rw [List.append_assoc] at b
    exact a.trans b.symm
  · have n : ∀ z ∈ l₁, silent x z := fun z hz => h.2 z (List.mem_append_left _ hz) fun e => hy (e ▸ hz)
    exact (past sy x [] l₂ l₁ n).symm
theorem with_front (sy : ∀ a b, silent a b → silent b a) {x y : α} {l m : List α} (s : Same silent l m) : Ok (silent := silent) x y l → Same silent (x :: l) (x :: m) := by
  induction s with
  | refl => exact fun _ => .refl _
  | symm s ih => exact fun h => (ih (ok_perm (perm s).symm h)).symm
  | trans s _ a b => exact fun h => (a h).trans (b (ok_perm (perm s) h))
  | swap l₁ l₂ ab => exact fun _ => .swap (x :: l₁) l₂ ab
  | rot a l =>
    intro h
    have r1 : Same silent (x :: a :: l) ((a :: l) ++ [x]) := .rot x _
    have r2 : Same silent (a :: (l ++ [x])) ((l ++ [x]) ++ [a]) := .rot a _
    rw [List.append_assoc, List.singleton_append] at r2
    have o : Ok (silent := silent) x y (l ++ [a]) := ok_perm (List.perm_append_singleton a l).symm h
    exact (r1.trans r2).trans (to_front sy l [a] o)
theorem one_motion [DecidableEq α] (sy : ∀ a b, silent a b → silent b a) {l : List α} (g : Grown silent l) : ∀ m : List α, m.Perm l → Same silent m l := by
  have nd : ∀ {l : List α}, Grown silent l → l.Nodup := fun g => by
    induction g with
    | none => exact List.nodup_nil
    | alone _ n _ ih => exact List.nodup_cons.2 ⟨n, ih⟩
    | leaf _ n _ _ ih => exact List.nodup_cons.2 ⟨n, ih⟩
  have step : ∀ (x y : α) (l : List α), Ok (silent := silent) x y l → x ∉ l → (∀ m : List α, m.Perm l → Same silent m l) → ∀ m : List α, m.Perm (x :: l) → Same silent m (x :: l) := fun x y l ok _ ih m p => by
    obtain ⟨l₁, l₂, rfl⟩ := List.append_of_mem (p.mem_iff.2 (List.mem_cons_self x l))
    have q : (l₁ ++ l₂).Perm l := (List.perm_middle.symm.trans p).cons_inv
    exact (to_front sy l₁ l₂ (ok_perm q.symm ok)).trans (with_front sy (ih _ q) (ok_perm q.symm ok))
  induction g with
  | none => intro m p; rw [List.perm_nil.1 p]; exact .refl _
  | @alone x l g n h ih => exact step x x l ⟨nd g, fun z hz _ => h z hz⟩ n ih
  | @leaf x y l g n _ h ih => exact step x y l ⟨nd g, h⟩ n ih
theorem turned_round {M : Type*} [Monoid M] (act : α → Mˣ) (comm : ∀ a b, silent a b → act a * act b = act b * act a) {l m : List α} (s : Same silent l m) : ∃ u ∈ Subgroup.closure (Set.range act), (m.map act).prod = u⁻¹ * (l.map act).prod * u := by
  induction s with
  | refl => exact ⟨1, Subgroup.one_mem _, by simp⟩
  | symm _ ih => obtain ⟨u, hu, e⟩ := ih; exact ⟨u⁻¹, Subgroup.inv_mem _ hu, by rw [e]; group⟩
  | trans _ _ a b => obtain ⟨u, hu, e⟩ := a; obtain ⟨v, hv, f⟩ := b; exact ⟨u * v, Subgroup.mul_mem _ hu hv, by rw [f, e]; group⟩
  | swap l₁ l₂ ab => exact ⟨1, Subgroup.one_mem _, by simp only [List.map_append, List.map_cons, List.prod_append, List.prod_cons, inv_one, one_mul, mul_one]; rw [← mul_assoc (act _) (act _), ← comm _ _ ab, mul_assoc]⟩
  | rot a l => exact ⟨act a, Subgroup.subset_closure ⟨a, rfl⟩, by simp only [List.map_append, List.map_cons, List.map_nil, List.prod_append, List.prod_cons, List.prod_nil, mul_one]; group⟩
theorem a_turn {R : Type*} [Ring R] (w : R) (ww : w * w = -1) : (1 + w) * (1 - w) = 2 ∧ (1 + 2 * w) * (1 - 2 * w) = 5 := by
  have t : w * 2 = 2 * w := by rw [two_mul, mul_two]
  constructor
  · rw [show (1 + w) * (1 - w) = 1 - w * w by noncomm_ring, ww]; norm_num
  · rw [show (1 + 2 * w) * (1 - 2 * w) = 1 - 2 * (w * 2) * w by noncomm_ring, t, show (1 : R) - 2 * (2 * w) * w = 1 - 4 * (w * w) by noncomm_ring, ww]; norm_num
end OneMotion
#print axioms OneMotion.one_motion
#print axioms OneMotion.turned_round
#print axioms OneMotion.a_turn
