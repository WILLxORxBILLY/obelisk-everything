/- Agent-written, 2026-12-30. Whether the amounts of step 23's table are the least (DERIVATION step 23; "Not done here").
Step 23: a forced answer crosses with one message; a free question, whole, with one full link and two message bits; a link to
a third side with two links and two message bits. Here the message bits are shown to be the least, whatever links are spent,
over any ordered field, on the table model: a shared state is any table on side 1's cases × side 2's cases (so it holds any
links and extra ends); side 1's steps for its input are any maps on its own cases, one per message, that together keep the
weight; side 2's reading given the message is any set of directions that takes at most a fixed multiple of the weight.
- messages_count: if side 2's right answer always carries all the weight, there are at least as many messages as inputs.
  The reason is sovereignty: summed over the messages, side 1's steps change nothing side 2 can read. So k bits tell at most
  2^k values: a forced answer (two values) needs one bit.
- carry_count: if side 1's steps leave side 2 holding a table placed on its own cases with right angles and sizes kept, then
  carrying apart states every two at right angles takes as many messages as states (bessel: Bessel's inequality).
- free_needs_two_bits: side 1 puts one of the four charges of step 20 on its wire, shared with a wire R of side 2; the four,
  as tables, are every two at right angles (bell_orth). A protocol that carries side 1's wire whole leaves side 2 holding the
  charge, so it needs four messages: two bits. With side 2 taken as the two sides that end up linked, the same holds for a link
  to a third side.
least_checks.py checks that the usual way, one full link and four messages, meets these hypotheses, so four is met. That one
full link, and two links, are the least is not shown here. -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.deprecated false
namespace Least
variable {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]
theorem sq_nn (x : F) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
/-- A sum over a list -/
def S {ι : Type} : List ι → (ι → F) → F
  | [], _ => 0
  | i :: l, g => g i + S l g
theorem S_add {ι : Type} (l : List ι) (g h : ι → F) : S l (fun i => g i + h i) = S l g + S l h := by
  induction l with
  | nil => show (0 : F) = 0 + 0; grind
  | cons i l ih => simp only [S, ih]; grind
theorem S_mul {ι : Type} (l : List ι) (c : F) (g : ι → F) : S l (fun i => c * g i) = c * S l g := by
  induction l with
  | nil => show (0 : F) = c * 0; grind
  | cons i l ih => simp only [S, ih]; grind
theorem S_congr {ι : Type} (l : List ι) (g h : ι → F) (e : ∀ i, i ∈ l → g i = h i) : S l g = S l h := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [S]; rw [e i List.mem_cons_self, ih (fun j hj => e j (List.mem_cons_of_mem i hj))]
theorem S_comm {ι κ : Type} (l : List ι) (l' : List κ) (g : ι → κ → F) :
    S l (fun i => S l' (fun j => g i j)) = S l' (fun j => S l (fun i => g i j)) := by
  induction l with
  | nil =>
    simp only [S]
    induction l' with
    | nil => rfl
    | cons j l' ih => simp only [S, ← ih]; grind
  | cons i l ih => simp only [S]; rw [ih, ← S_add]
theorem S_nonneg {ι : Type} (l : List ι) (g : ι → F) (h : ∀ i, i ∈ l → 0 ≤ g i) : 0 ≤ S l g := by
  induction l with
  | nil => simp [S]
  | cons i l ih => simp only [S]; have := h i List.mem_cons_self; have := ih (fun j hj => h j (List.mem_cons_of_mem i hj)); grind
theorem S_le {ι : Type} (l : List ι) (g h : ι → F) (e : ∀ i, i ∈ l → g i ≤ h i) : S l g ≤ S l h := by
  induction l with
  | nil => simp [S]
  | cons i l ih => simp only [S]; have := e i List.mem_cons_self; have := ih (fun j hj => e j (List.mem_cons_of_mem i hj)); grind
/-- One term is at most the sum, when all are at least zero -/
theorem S_term {ι : Type} (l : List ι) (g : ι → F) (h : ∀ i, i ∈ l → 0 ≤ g i) (i : ι) (hi : i ∈ l) : g i ≤ S l g := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    simp only [S]
    rcases List.mem_cons.1 hi with e | e
    · subst e; have := S_nonneg l g (fun k hk => h k (List.mem_cons_of_mem _ hk)); grind
    · have := ih (fun k hk => h k (List.mem_cons_of_mem j hk)) e; have := h j List.mem_cons_self; grind
/-- In a sum over a list without repeats, a term the condition picks out is the sum of the terms that agree with it -/
theorem S_only {ι : Type} [DecidableEq ι] (l : List ι) (hl : l.Nodup) (g : ι → F) (x : ι) (hx : x ∈ l)
    (z : ∀ y, y ∈ l → y ≠ x → g y = 0) : S l g = g x := by
  induction l with
  | nil => simp at hx
  | cons j l ih =>
    simp only [S]
    have hl' := List.nodup_cons.1 hl
    by_cases e : j = x
    · subst e
      rw [S_congr l g (fun _ => 0) (fun y hy => z y (List.mem_cons_of_mem _ hy) (fun h => hl'.1 (h ▸ hy)))]
      have : S l (fun _ => (0 : F)) = 0 := by
        clear ih hx z hl hl'
        induction l with
        | nil => rfl
        | cons _ _ ih2 => simp only [S, ih2]; grind
      rw [this]; grind
    · rw [z j List.mem_cons_self e, ih hl'.2 ((List.mem_cons.1 hx).resolve_left (Ne.symm e)) (fun y hy => z y (List.mem_cons_of_mem _ hy))]
      grind
theorem len_le {ι κ : Type} (c : F) (hc : 0 < c) : ∀ (l : List ι) (l' : List κ), S l (fun _ => c) ≤ S l' (fun _ => c) → l.length ≤ l'.length
  | [], _, _ => Nat.zero_le _
  | _ :: l, [], h => by
    exfalso; simp only [S] at h
    have := S_nonneg l (fun _ => c) (fun _ _ => Std.le_of_lt hc); grind
  | _ :: l, _ :: l', h => by
    simp only [S] at h
    have := len_le c hc l l' (by grind)
    simp only [List.length_cons]; omega
/-! The setting. Side 1 has cases α, side 2 cases β; a shared state is a table f on α × β, so it holds any links. Side 1's
input x picks a set of steps on side 1 alone, one map L x m on α for each message m, that together keep the total weight
(up to one factor κ): this covers questions, turns, extra ends and any branching. Side 2, given m, reads with a complete set
of directions V m y on β, one list for each value y it may answer. -/
variable {α β ι μ : Type}
/-- The table after side 1's map for input x and message m -/
def Lf (aL : List α) (L : ι → μ → α → α → F) (f : α → β → F) (x : ι) (m : μ) (a : α) (b : β) : F :=
  S aL (fun a' => L x m a a' * f a' b)
/-- The weight with which side 2, reading as for message m', answers y, when side 1's input is x and its message m -/
def d (aL : List α) (bL : List β) (L : ι → μ → α → α → F) (f : α → β → F) (V : μ → ι → List (β → F))
    (x : ι) (m' : μ) (m : μ) (y : ι) : F :=
  S (V m' y) (fun v => S aL (fun a => S bL (fun b => v b * Lf aL L f x m a b) * S bL (fun b => v b * Lf aL L f x m a b)))
/-- **Messages count** (messages_count). Side 1 has an input x, from a list without repeats. Whatever the shared state (any
links), whatever side 1 does on its own cases, and however side 2 reads given the message (a reading that takes, over its
answers, at most ρ times the weight of what it reads): if side 2's right answer always carries ρ times all the weight, there
are at least as many messages as inputs. So k message bits tell at most 2^k values. -/
theorem messages_count (aL : List α) (bL : List β) (xs : List ι) (ms : List μ)
    (f : α → β → F) (hN : 0 < S aL (fun a => S bL (fun b => f a b * f a b)))
    (L : ι → μ → α → α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ x, x ∈ xs → ∀ g : α → F,
      S ms (fun m => S aL (fun a => S aL (fun a' => L x m a a' * g a') * S aL (fun a' => L x m a a' * g a'))) =
        κ * S aL (fun a => g a * g a))
    (V : μ → ι → List (β → F)) (ρ : F) (hρ : 0 < ρ)
    (hB : ∀ m, m ∈ ms → ∀ h : β → F,
      S xs (fun y => S (V m y) (fun v => S bL (fun b => v b * h b) * S bL (fun b => v b * h b))) ≤ ρ * S bL (fun b => h b * h b))
    (right : ∀ x, x ∈ xs → S ms (fun m => d aL bL L f V x m m x) = ρ * (κ * S aL (fun a => S bL (fun b => f a b * f a b)))) :
    xs.length ≤ ms.length := by
  let N := S aL (fun a => S bL (fun b => f a b * f a b))
  let e : μ → ι → F := fun m' y =>
    S (V m' y) (fun v => S aL (fun a => S bL (fun b => v b * f a b) * S bL (fun b => v b * f a b)))
  have inner : ∀ x m (v : β → F) a, S bL (fun b => v b * Lf aL L f x m a b) = S aL (fun a' => L x m a a' * S bL (fun b => v b * f a' b)) := by
    intro x m v a
    simp only [Lf]
    rw [S_congr bL _ (fun b => S aL (fun a' => v b * (L x m a a' * f a' b))) (fun b _ => by rw [← S_mul]), S_comm]
    apply S_congr; intro a' _; rw [← S_mul]; apply S_congr; intro b _; grind
  -- no signaling: summed over the messages, side 1's steps change nothing side 2 can read
  have nosig : ∀ x, x ∈ xs → ∀ m' y, S ms (fun m => d aL bL L f V x m' m y) = κ * e m' y := by
    intro x hx m' y
    simp only [d, inner]
    rw [S_comm]
    simp only [e]; rw [← S_mul]
    apply S_congr; intro v _
    exact hA x hx _
  -- side 2's reading takes at most ρ times the weight
  have whole : ∀ m', m' ∈ ms → S xs (fun y => e m' y) ≤ ρ * N := by
    intro m' hm'
    simp only [e]
    rw [S_congr xs _ (fun y => S aL (fun a => S (V m' y) (fun v => S bL (fun b => v b * f a b) * S bL (fun b => v b * f a b))))
      (fun y _ => S_comm _ _ _), S_comm]
    simp only [N]; rw [← S_mul]
    apply S_le; intro a _; exact hB m' hm' (f a)
  have dnn : ∀ x m' m y, 0 ≤ d aL bL L f V x m' m y := fun x m' m y =>
    S_nonneg _ _ (fun v _ => S_nonneg _ _ (fun a _ => sq_nn _))
  have le : ∀ x, x ∈ xs → ρ * (κ * N) ≤ S ms (fun m => κ * e m x) := by
    intro x hx
    rw [← right x hx]
    apply S_le; intro m hm
    rw [← nosig x hx m x]
    exact S_term ms (fun m' => d aL bL L f V x m m' x) (fun m' _ => dnn x m m' x) m hm
  have sum1 : S xs (fun _ => ρ * (κ * N)) ≤ S xs (fun x => S ms (fun m => κ * e m x)) := S_le _ _ _ le
  rw [S_comm] at sum1
  have sum2 : S ms (fun m => S xs (fun x => κ * e m x)) ≤ S ms (fun _ => ρ * (κ * N)) := by
    apply S_le; intro m hm; rw [S_mul]
    have := whole m hm
    have : κ * S xs (fun x => e m x) ≤ κ * (ρ * N) := OrderedRing.mul_le_mul_of_nonneg_left this (Std.le_of_lt hκ)
    grind
  have pos : 0 < ρ * (κ * N) := OrderedRing.mul_pos hρ (OrderedRing.mul_pos hκ hN)
  exact len_le _ pos xs ms (by grind)
/-! A free question carried whole. -/
theorem S_prod {ι κ : Type} (l : List ι) (l' : List κ) (g : ι → F) (h : κ → F) :
    S l g * S l' h = S l (fun i => S l' (fun j => g i * h j)) := by
  induction l with
  | nil => show (0 : F) * _ = 0; grind
  | cons i l ih => simp only [S]; rw [S_mul, ← ih]; grind
theorem cancel_pos (a b c : F) (hc : 0 < c) (h : c * a ≤ c * b) : a ≤ b := by
  apply Classical.byContradiction; intro hn
  have h1 : b < a := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h1 hc
  grind
/-- Bessel's inequality for a family of directions every two at right angles, each of size ρ -/
theorem bessel {γ : Type} (bL : List β) (ys : List γ) [DecidableEq γ] (hy : ys.Nodup) (u : γ → β → F) (ρ : F) (hρ : 0 < ρ)
    (orth : ∀ y y', y ∈ ys → y' ∈ ys → S bL (fun b => u y b * u y' b) = if y = y' then ρ else 0) (h : β → F) :
    S ys (fun y => S bL (fun b => u y b * h b) * S bL (fun b => u y b * h b)) ≤ ρ * S bL (fun b => h b * h b) := by
  let c : γ → F := fun y => S bL (fun b => u y b * h b)
  let B : β → F := fun b => S ys (fun y => c y * u y b)
  have AB : S bL (fun b => h b * B b) = S ys (fun y => c y * c y) := by
    simp only [B]
    rw [S_congr bL _ (fun b => S ys (fun y => c y * (u y b * h b))) (fun b _ => by rw [← S_mul]; apply S_congr; intro y _; grind), S_comm]
    apply S_congr; intro y _; rw [S_mul]
  have BB : S bL (fun b => B b * B b) = ρ * S ys (fun y => c y * c y) := by
    simp only [B]
    rw [S_congr bL _ (fun b => S ys (fun y => S ys (fun y' => c y * c y' * (u y b * u y' b))))
      (fun b _ => by
        rw [S_prod]; apply S_congr; intro y _; apply S_congr; intro y' _; grind)]
    rw [S_comm, ← S_mul]; apply S_congr; intro y hy'
    rw [S_comm, S_congr ys _ (fun y' => c y * c y' * (if y = y' then ρ else 0)) (fun y' hy2 => by rw [S_mul, orth y y' hy' hy2])]
    rw [S_only ys hy _ y hy' (fun y' _ hne => by rw [if_neg (Ne.symm hne)]; grind)]
    simp only [ite_true]; grind
  have nn : 0 ≤ S bL (fun b => (ρ * h b - B b) * (ρ * h b - B b)) := S_nonneg _ _ (fun b _ => sq_nn _)
  have ex : S bL (fun b => (ρ * h b - B b) * (ρ * h b - B b)) =
      ρ * ρ * S bL (fun b => h b * h b) - (ρ + ρ) * S bL (fun b => h b * B b) + S bL (fun b => B b * B b) := by
    rw [← S_mul, ← S_mul]
    have e1 : ∀ (P Q R : β → F), S bL (fun b => P b - Q b + R b) = S bL P - S bL Q + S bL R := by
      intro P Q R
      have := S_add bL (fun b => P b - Q b) R
      have h2 := S_add bL (fun b => P b - Q b) Q
      have : S bL (fun b => P b - Q b + Q b) = S bL P := by apply S_congr; intro b _; grind
      grind
    rw [← e1]; apply S_congr; intro b _; grind
  rw [ex, AB, BB] at nn
  have : ρ * S ys (fun y => c y * c y) ≤ ρ * (ρ * S bL (fun b => h b * h b)) := by grind
  exact cancel_pos _ _ _ hρ this
/-- **Carrying whole takes as many messages as the states it carries apart** (carry_count). Side 1's steps for input x, with
message m, leave side 2 holding the table g x of side 1's wire and a wire R of side 2, placed on its own cases by E m, which
keeps the right angles and sizes of the g x (and any weight c on side 1's cases). If the g x are every two at right angles,
each of size ρ, there are at least as many messages as inputs -/
theorem carry_count {γ : Type} [DecidableEq ι] (aL : List α) (bL : List β) (gL : List γ) (xs : List ι) (hxs : xs.Nodup)
    (ms : List μ) (f : α → β → F) (hN : 0 < S aL (fun a => S bL (fun b => f a b * f a b)))
    (L : ι → μ → α → α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ x, x ∈ xs → ∀ g : α → F,
      S ms (fun m => S aL (fun a => S aL (fun a' => L x m a a' * g a') * S aL (fun a' => L x m a a' * g a'))) =
        κ * S aL (fun a => g a * g a))
    (g : ι → γ → F) (ρ : F) (hρ : 0 < ρ)
    (orth : ∀ x y, x ∈ xs → y ∈ xs → S gL (fun k => g x k * g y k) = if x = y then ρ else 0)
    (E : μ → (γ → F) → (β → F))
    (hE : ∀ m, m ∈ ms → ∀ x y, x ∈ xs → y ∈ xs → S bL (fun b => E m (g x) b * E m (g y) b) = S gL (fun k => g x k * g y k))
    (c : ι → μ → α → F)
    (carry : ∀ x, x ∈ xs → ∀ m, m ∈ ms → ∀ a b, Lf aL L f x m a b = c x m a * E m (g x) b) :
    xs.length ≤ ms.length := by
  let V : μ → ι → List (β → F) := fun m y => [E m (g y)]
  have one : ∀ {δ : Type} (u : δ → F) (v : δ), S [v] u = u v := fun u v => by show u v + 0 = u v; grind
  have total : ∀ x, x ∈ xs → S ms (fun m => S aL (fun a => S bL (fun b => Lf aL L f x m a b * Lf aL L f x m a b))) =
      κ * S aL (fun a => S bL (fun b => f a b * f a b)) := by
    intro x hx
    rw [S_congr ms _ (fun m => S bL (fun b => S aL (fun a => Lf aL L f x m a b * Lf aL L f x m a b))) (fun m _ => S_comm _ _ _), S_comm]
    rw [S_comm aL bL, ← S_mul]
    apply S_congr; intro b _; simp only [Lf]; exact hA x hx (fun a' => f a' b)
  refine messages_count aL bL xs ms f hN L κ hκ hA V ρ hρ (fun m hm h => ?_) (fun x hx => ?_)
  · simp only [V, one]
    exact bessel bL xs hxs (fun y => E m (g y)) ρ hρ (fun y y' hy hy' => by rw [hE m hm y y' hy hy', orth y y' hy hy']) h
  · simp only [d, V, one]
    rw [← total x hx, ← S_mul]
    apply S_congr; intro m hm
    rw [← S_mul]; apply S_congr; intro a _
    have rd : S bL (fun b => E m (g x) b * Lf aL L f x m a b) = c x m a * ρ := by
      rw [S_congr bL _ (fun b => c x m a * (E m (g x) b * E m (g x) b)) (fun b _ => by rw [carry x hx m hm a b]; grind), S_mul,
        hE m hm x x hx hx, orth x x hx hx]; simp
    have wt : S bL (fun b => Lf aL L f x m a b * Lf aL L f x m a b) = c x m a * c x m a * ρ := by
      rw [S_congr bL _ (fun b => c x m a * c x m a * (E m (g x) b * E m (g x) b)) (fun b _ => by rw [carry x hx m hm a b]; grind),
        S_mul, hE m hm x x hx hx, orth x x hx hx]; simp
    rw [rd, wt]; grind
/-! The four charges of step 20's shared state, as tables on two wires: every two at right angles, each of size 2. -/
def bell (x : Fin 4) (k : Bool × Bool) : F :=
  match x, k with
  | 0, (false, false) => 1 | 0, (true, true) => 1
  | 1, (false, false) => 1 | 1, (true, true) => -1
  | 2, (false, true) => 1 | 2, (true, false) => 1
  | 3, (false, true) => 1 | 3, (true, false) => -1
  | _, _ => 0
def cells : List (Bool × Bool) := [(false, false), (false, true), (true, false), (true, true)]
theorem bell_orth (x y : Fin 4) : S cells (fun k => bell (F := F) x k * bell y k) = if x = y then 2 else 0 := by
  have four : ∀ x : Fin 4, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by decide
  rcases four x with rfl | rfl | rfl | rfl <;> rcases four y with rfl | rfl | rfl | rfl <;>
    simp [S, cells, bell] <;> grind
/-- **A free question carried whole needs two message bits** (free_needs_two_bits). Side 1 puts one of the four charges on its
wire, which a wire R of side 2 shares with it (step 20); any protocol that then carries side 1's wire whole leaves side 2
holding that charge on its new wire and R. So, whatever links are spent, it needs at least four messages. The same holds for a
link to a third side, with side 2 taken as the two sides that end up linked -/
theorem free_needs_two_bits (aL : List α) (bL : List β) (ms : List μ) (f : α → β → F)
    (hN : 0 < S aL (fun a => S bL (fun b => f a b * f a b)))
    (L : Fin 4 → μ → α → α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ x, x ∈ [0, 1, 2, 3] → ∀ g : α → F,
      S ms (fun m => S aL (fun a => S aL (fun a' => L x m a a' * g a') * S aL (fun a' => L x m a a' * g a'))) =
        κ * S aL (fun a => g a * g a))
    (E : μ → (Bool × Bool → F) → (β → F))
    (hE : ∀ m, m ∈ ms → ∀ x y : Fin 4, S bL (fun b => E m (bell x) b * E m (bell y) b) = S cells (fun k => bell x k * bell y k))
    (c : Fin 4 → μ → α → F)
    (carry : ∀ x : Fin 4, ∀ m, m ∈ ms → ∀ a b, Lf aL L f x m a b = c x m a * E m (bell x) b) :
    4 ≤ ms.length := by
  have two : (0 : F) < 2 := by have := OrderedRing.zero_lt_one (R := F); grind
  have := carry_count aL bL cells [0, 1, 2, 3] (by decide) ms f hN L κ hκ hA bell 2 two
    (fun x y _ _ => bell_orth x y) E (fun m hm x y _ _ => hE m hm x y) c (fun x _ m hm a b => carry x m hm a b)
  simpa using this
end Least
#print axioms Least.messages_count
#print axioms Least.bessel
#print axioms Least.carry_count
#print axioms Least.bell_orth
#print axioms Least.free_needs_two_bits
