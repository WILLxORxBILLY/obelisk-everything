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
- The links. A link is measured by how much of a state's weight one product direction (a direction of side 1 times one of
  side 2) can catch: a full link, at most half. Side 1's own steps never let a product direction catch more (link_monotone,
  with Cauchy–Schwarz summed, cs_sum, and inner products kept, bil_keep). A full link times anything is at most half caught
  (branch_half). So carrying a free question whole (side 1's wire starting fully linked with a reference side 1 keeps) needs a
  shared state that no product direction catches more than half of: at least one full link (link_needed). No link fails this
  (no_link_fails), and so does one link that is not full (partial_fails). For a link to a third side, the same theorem across
  each of the two cuts asks both links to be full.
least_checks.py checks that the usual way, one full link and four messages, meets these hypotheses, so both bounds are met. -/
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
/-! The links: how much of a state's weight one product direction can catch. -/
theorem sq_pos (x : F) (h : x ≠ 0) : 0 < x * x := by
  have t : x < 0 ∨ 0 < x := by
    rcases (Std.le_total (a := x) (b := 0)) with h1 | h1
    · left; grind
    · right; grind
  rcases t with h | h
  · have : 0 < -x := by grind
    have := OrderedRing.mul_pos this this; grind
  · exact OrderedRing.mul_pos h h
/-- Cauchy–Schwarz summed (cs_sum): if each X i squared is at most α i times β i, the square of the sum of the X is at most
the sum of the α times the sum of the β -/
theorem cs_sum {ι : Type} (l : List ι) (X α' β' : ι → F) (ha : ∀ i, i ∈ l → 0 ≤ α' i) (hb : ∀ i, i ∈ l → 0 ≤ β' i)
    (h : ∀ i, i ∈ l → X i * X i ≤ α' i * β' i) : S l X * S l X ≤ S l α' * S l β' := by
  have term : ∀ s t, ∀ i, i ∈ l → 0 ≤ α' i * s * s + (X i + X i) * s * t + β' i * t * t := by
    intro s t i hi
    have a0 := ha i hi; have b0 := hb i hi; have hx := h i hi
    by_cases az : α' i = 0
    · have x0 : X i = 0 := by
        apply Classical.byContradiction; intro hn
        have := sq_pos (X i) hn; rw [az] at hx; grind
      rw [az, x0]; have := sq_nn t; have := OrderedRing.mul_nonneg b0 this; grind
    · have ap : 0 < α' i := by grind
      have k : α' i * (α' i * s * s + (X i + X i) * s * t + β' i * t * t) =
          (α' i * s + X i * t) * (α' i * s + X i * t) + (α' i * β' i - X i * X i) * (t * t) := by grind
      have r : 0 ≤ (α' i * s + X i * t) * (α' i * s + X i * t) + (α' i * β' i - X i * X i) * (t * t) := by
        have := sq_nn (α' i * s + X i * t); have := OrderedRing.mul_nonneg (show 0 ≤ α' i * β' i - X i * X i by grind) (sq_nn t)
        grind
      rw [← k] at r
      apply Classical.byContradiction; intro hn
      have : α' i * (α' i * s * s + (X i + X i) * s * t + β' i * t * t) < 0 := OrderedRing.mul_neg_of_pos_of_neg ap (by grind)
      grind
  have tot : ∀ s t, 0 ≤ S l α' * s * s + (S l X + S l X) * s * t + S l β' * t * t := by
    intro s t
    have := S_nonneg l (fun i => α' i * s * s + (X i + X i) * s * t + β' i * t * t) (term s t)
    have e : S l (fun i => α' i * s * s + (X i + X i) * s * t + β' i * t * t) =
        S l α' * s * s + (S l X + S l X) * s * t + S l β' * t * t := by
      rw [S_add, S_add]
      have e1 : S l (fun i => α' i * s * s) = S l α' * s * s := by
        rw [S_congr l _ (fun i => (s * s) * α' i) (fun i _ => by grind), S_mul]; grind
      have e2 : S l (fun i => (X i + X i) * s * t) = (S l X + S l X) * s * t := by
        rw [S_congr l _ (fun i => (s * t + s * t) * X i) (fun i _ => by grind), S_mul]; grind
      have e3 : S l (fun i => β' i * t * t) = S l β' * t * t := by
        rw [S_congr l _ (fun i => (t * t) * β' i) (fun i _ => by grind), S_mul]; grind
      rw [e1, e2, e3]
    rw [e] at this; exact this
  have A0 : 0 ≤ S l α' := S_nonneg l α' ha
  have B0 : 0 ≤ S l β' := S_nonneg l β' hb
  by_cases az : S l α' = 0
  · have y0 : S l X = 0 := by
      apply Classical.byContradiction; intro hn
      have := tot (-(S l β' + 1)) (S l X)
      rw [az] at this
      have p := sq_pos (S l X) hn
      have : 0 ≤ -((S l β' + 1 + 1) * (S l X * S l X)) := by grind
      have := OrderedRing.mul_pos (show (0 : F) < S l β' + 1 + 1 by have := OrderedRing.zero_lt_one (R := F); grind) p
      grind
    rw [y0, az]; grind
  · have ap : 0 < S l α' := by grind
    have := tot (S l X) (-(S l α'))
    have k : S l α' * S l X * S l X + (S l X + S l X) * S l X * -S l α' + S l β' * -S l α' * -S l α' =
        S l α' * (S l α' * S l β' - S l X * S l X) := by grind
    rw [k] at this
    apply Classical.byContradiction; intro hn
    have : S l α' * (S l α' * S l β' - S l X * S l X) < 0 := OrderedRing.mul_neg_of_pos_of_neg ap (by grind)
    grind
/-- How much of a table G the product direction u ⊗ v catches -/
def ov (aL : List α) (bL : List β) (u : α → F) (v : β → F) (G : α → β → F) : F := S aL (fun a => S bL (fun b => u a * v b * G a b))
def nrm {δ : Type} (l : List δ) (u : δ → F) : F := S l (fun i => u i * u i)
def nrm2 (aL : List α) (bL : List β) (G : α → β → F) : F := S aL (fun a => S bL (fun b => G a b * G a b))
theorem two_pos : (0 : F) < 2 := by have := OrderedRing.zero_lt_one (R := F); grind
/-- Side 1's maps keep inner products as well as weights -/
theorem bil_keep (aL : List α) (ms : List μ) (K : μ → α → α → F) (κ : F)
    (hA : ∀ g : α → F, S ms (fun m => S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * g a'))) =
      κ * S aL (fun a => g a * g a)) (g h : α → F) :
    S ms (fun m => S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * h a'))) = κ * S aL (fun a => g a * h a) := by
  have lin : ∀ m a, S aL (fun a' => K m a a' * (g a' + h a')) = S aL (fun a' => K m a a' * g a') + S aL (fun a' => K m a a' * h a') := by
    intro m a; rw [← S_add]; apply S_congr; intro a' _; grind
  have e := hA (fun a => g a + h a)
  rw [S_congr ms _ (fun m => S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * g a')) +
      (S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * h a')) +
       S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * h a'))) +
      S aL (fun a => S aL (fun a' => K m a a' * h a') * S aL (fun a' => K m a a' * h a')))
    (fun m _ => by
      rw [← S_add, ← S_add, ← S_add]; apply S_congr; intro a _; rw [lin]; grind)] at e
  rw [S_add, S_add, S_add, hA g, hA h] at e
  have e2 : S aL (fun a => (g a + h a) * (g a + h a)) = S aL (fun a => g a * g a) + (S aL (fun a => g a * h a) + S aL (fun a => g a * h a)) + S aL (fun a => h a * h a) := by
    rw [← S_add, ← S_add, ← S_add]; apply S_congr; intro a _; grind
  rw [e2] at e
  have : (2 : F) * S ms (fun m => S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * h a'))) =
      2 * (κ * S aL (fun a => g a * h a)) := by grind
  have h2 : (2 : F) ≠ 0 := by have := two_pos (F := F); grind
  generalize hAeq : S ms (fun m => S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * h a'))) = A at this ⊢
  have le1 : A ≤ κ * S aL (fun a => g a * h a) := cancel_pos _ _ 2 (two_pos (F := F)) (by rw [this]; grind)
  have le2 : κ * S aL (fun a => g a * h a) ≤ A := cancel_pos _ _ 2 (two_pos (F := F)) (by rw [this]; grind)
  exact Std.le_antisymm le1 le2
/-- **Side 1's own steps do not let a product direction catch more** (link_monotone). If in every branch no product direction
catches more than half the weight, the same holds for the state before -/
theorem link_monotone (aL : List α) (bL : List β) (ms : List μ) (K : μ → α → α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ g : α → F, S ms (fun m => S aL (fun a => S aL (fun a' => K m a a' * g a') * S aL (fun a' => K m a a' * g a'))) =
      κ * S aL (fun a => g a * g a))
    (Fs : α → β → F)
    (half : ∀ m, m ∈ ms → ∀ (u : α → F) (v : β → F),
      2 * (ov aL bL u v (fun a b => S aL (fun a' => K m a a' * Fs a' b)) * ov aL bL u v (fun a b => S aL (fun a' => K m a a' * Fs a' b))) ≤
        nrm aL u * nrm bL v * nrm2 aL bL (fun a b => S aL (fun a' => K m a a' * Fs a' b)))
    (u : α → F) (v : β → F) : 2 * (ov aL bL u v Fs * ov aL bL u v Fs) ≤ nrm aL u * nrm bL v * nrm2 aL bL Fs := by
  let Ku : μ → α → F := fun m a => S aL (fun a' => K m a a' * u a')
  let G : μ → α → β → F := fun m a b => S aL (fun a' => K m a a' * Fs a' b)
  let X : μ → F := fun m => ov aL bL (Ku m) v (G m)
  -- the catch of the state before is the sum of the catches of the branches, along side 1's maps of u
  have sumX : S ms X = κ * ov aL bL u v Fs := by
    have w : ∀ m a, S bL (fun b => v b * G m a b) = S aL (fun a' => K m a a' * S bL (fun b => v b * Fs a' b)) := by
      intro m a
      simp only [G]
      rw [S_congr bL _ (fun b => S aL (fun a' => v b * (K m a a' * Fs a' b))) (fun b _ => by rw [← S_mul]), S_comm]
      apply S_congr; intro a' _; rw [← S_mul]; apply S_congr; intro b _; grind
    have ovX : ∀ m, X m = S aL (fun a => Ku m a * S aL (fun a' => K m a a' * S bL (fun b => v b * Fs a' b))) := by
      intro m; simp only [X, ov]; apply S_congr; intro a _
      rw [← w, ← S_mul]; apply S_congr; intro b _; grind
    rw [S_congr ms X _ (fun m _ => ovX m)]
    simp only [Ku]
    rw [bil_keep aL ms K κ hA u (fun a' => S bL (fun b => v b * Fs a' b))]
    simp only [ov]; congr 1; apply S_congr; intro a _; rw [← S_mul]; apply S_congr; intro b _; grind
  have nKu : S ms (fun m => nrm aL (Ku m)) = κ * nrm aL u := hA u
  have nG : S ms (fun m => nrm2 aL bL (G m)) = κ * nrm2 aL bL Fs := by
    simp only [nrm2, G]
    rw [S_congr ms _ (fun m => S bL (fun b => S aL (fun a => S aL (fun a' => K m a a' * Fs a' b) * S aL (fun a' => K m a a' * Fs a' b))))
      (fun m _ => S_comm _ _ _), S_comm, S_comm aL bL, ← S_mul]
    apply S_congr; intro b _; exact hA (fun a' => Fs a' b)
  -- Cauchy–Schwarz over the branches, with 2 X for X
  have cs := cs_sum ms (fun m => X m + X m) (fun m => nrm aL (Ku m) * nrm bL v + nrm aL (Ku m) * nrm bL v) (fun m => nrm2 aL bL (G m))
    (fun m _ => by have := OrderedRing.mul_nonneg (S_nonneg aL _ (fun a _ => sq_nn (Ku m a))) (S_nonneg bL _ (fun b _ => sq_nn (v b))); simp only [nrm]; grind)
    (fun m _ => S_nonneg _ _ (fun a _ => S_nonneg _ _ (fun b _ => sq_nn _)))
    (fun m hm => by have := half m hm (Ku m) v; simp only [X, G] at this ⊢; grind)
  rw [S_add, sumX, S_add, nG] at cs
  have e1 : S ms (fun m => nrm aL (Ku m) * nrm bL v) = κ * nrm aL u * nrm bL v := by
    rw [S_congr ms _ (fun m => nrm bL v * nrm aL (Ku m)) (fun m _ => by grind), S_mul, nKu]; grind
  rw [e1] at cs
  have : κ * κ * (2 * (ov aL bL u v Fs * ov aL bL u v Fs)) ≤ κ * κ * (nrm aL u * nrm bL v * nrm2 aL bL Fs) := by grind
  exact cancel_pos _ _ _ (OrderedRing.mul_pos hκ hκ) this
/-- **A full link, times anything, is at most half caught** (branch_half): a table that is the sum over two values j of P j on
side 1 times Q j on side 2, with the Q every two at right angles and of size 1, and the P every two at right angles and of
one size ρ, catches at most half its weight in any product direction -/
theorem branch_half (aL : List α) (bL : List β) (P : Bool → α → F) (Q : Bool → β → F) (ρ : F) (hρ : 0 < ρ)
    (hP : ∀ j j', S aL (fun a => P j a * P j' a) = if j = j' then ρ else 0)
    (hQ : ∀ j j', S bL (fun b => Q j b * Q j' b) = if j = j' then 1 else 0) (u : α → F) (v : β → F) :
    let G : α → β → F := fun a b => S [false, true] (fun j => P j a * Q j b)
    2 * (ov aL bL u v G * ov aL bL u v G) ≤ nrm aL u * nrm bL v * nrm2 aL bL G := by
  intro G
  let js : List Bool := [false, true]
  let pu : Bool → F := fun j => S aL (fun a => P j a * u a)
  let qv : Bool → F := fun j => S bL (fun b => Q j b * v b)
  have hov : ov aL bL u v G = S js (fun j => pu j * qv j) := by
    simp only [ov, G, pu, qv]
    rw [S_congr aL _ (fun a => S js (fun j => S bL (fun b => u a * P j a * (v b * Q j b))))
      (fun a _ => by
        rw [S_congr bL _ (fun b => S js (fun j => u a * P j a * (v b * Q j b))) (fun b _ => by rw [← S_mul]; apply S_congr; intro j _; grind)]
        exact S_comm _ _ _)]
    rw [S_comm]; apply S_congr; intro j _
    rw [S_prod]; apply S_congr; intro a _; apply S_congr; intro b _; grind
  have hG : nrm2 aL bL G = ρ + ρ := by
    simp only [nrm2, G]
    have e : ∀ a b, S js (fun j => P j a * Q j b) * S js (fun j => P j a * Q j b) =
        S js (fun j => S js (fun j' => P j a * P j' a * (Q j b * Q j' b))) := by
      intro a b; rw [S_prod]; apply S_congr; intro j _; apply S_congr; intro j' _; grind
    rw [S_congr aL _ (fun a => S bL (fun b => S js (fun j => S js (fun j' => P j a * P j' a * (Q j b * Q j' b)))))
      (fun a _ => S_congr bL _ _ (fun b _ => e a b))]
    rw [S_congr aL _ (fun a => S js (fun j => S js (fun j' => S bL (fun b => P j a * P j' a * (Q j b * Q j' b)))))
      (fun a _ => by rw [S_comm]; apply S_congr; intro j _; rw [S_comm])]
    rw [S_comm]
    rw [S_congr js _ (fun j => S js (fun j' => (if j = j' then ρ else 0) * (if j = j' then 1 else 0)))
      (fun j _ => by
        rw [S_comm]; apply S_congr; intro j' _
        rw [S_congr aL _ (fun a => P j a * P j' a * S bL (fun b => Q j b * Q j' b)) (fun a _ => by rw [S_mul]),
          S_congr aL _ (fun a => S bL (fun b => Q j b * Q j' b) * (P j a * P j' a)) (fun a _ => by grind), S_mul, hQ, hP]; grind)]
    simp [js, S]; grind
  have bu := bessel aL js (by decide) P ρ hρ (fun j j' _ _ => hP j j') u
  have bv := bessel bL js (by decide) Q 1 (OrderedRing.zero_lt_one) (fun j j' _ _ => hQ j j') v
  have cs := cs_sum js (fun j => pu j * qv j) (fun j => pu j * pu j) (fun j => qv j * qv j)
    (fun j _ => sq_nn _) (fun j _ => sq_nn _) (fun j _ => by grind)
  simp only [pu, qv] at cs bu bv
  rw [hov, hG]
  have : S js (fun j => pu j * qv j) * S js (fun j => pu j * qv j) ≤ (ρ * nrm aL u) * nrm bL v := by
    have h1 : S js (fun j => pu j * pu j) ≤ ρ * nrm aL u := by
      simp only [pu, nrm]; rw [S_congr js _ (fun j => S aL (fun a => P j a * u a) * S aL (fun a => P j a * u a)) (fun j _ => rfl)]; exact bu
    have h2 : S js (fun j => qv j * qv j) ≤ 1 * nrm bL v := by
      simp only [qv, nrm]; exact bv
    have n1 : 0 ≤ S js (fun j => pu j * pu j) := S_nonneg _ _ (fun j _ => sq_nn _)
    have n2 : 0 ≤ S js (fun j => qv j * qv j) := S_nonneg _ _ (fun j _ => sq_nn _)
    have c2 : S js (fun j => pu j * pu j) * S js (fun j => qv j * qv j) ≤ (ρ * nrm aL u) * (1 * nrm bL v) := by
      have := OrderedRing.mul_le_mul_of_nonneg_right h1 n2
      have := OrderedRing.mul_le_mul_of_nonneg_left h2 (show 0 ≤ ρ * nrm aL u by
        have := S_nonneg aL (fun a => u a * u a) (fun a _ => sq_nn _); simp only [nrm]; exact OrderedRing.mul_nonneg (Std.le_of_lt hρ) this)
      grind
    grind
  grind
@[simp] theorem S_zero {ι : Type} (l : List ι) : S l (fun _ => (0 : F)) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [S, ih]; grind
/-- Side 1's cases: its wire q and its reference R' (a cell), with its part α of the shared state -/
def cellsA (aL : List α) : List ((Bool × Bool) × α) := cells.flatMap (fun qr => aL.map (fun a => (qr, a)))
theorem S_cellsA (aL : List α) (g : (Bool × Bool) × α → F) : S (cellsA aL) g = S cells (fun qr => S aL (fun a => g (qr, a))) := by
  have : ∀ (cl : List (Bool × Bool)), S (cl.flatMap (fun qr => aL.map (fun a => (qr, a)))) g = S cl (fun qr => S aL (fun a => g (qr, a))) := by
    intro cl; induction cl with
    | nil => rfl
    | cons qr cl ih =>
      simp only [List.flatMap_cons]
      have app : ∀ (l1 l2 : List ((Bool × Bool) × α)), S (l1 ++ l2) g = S l1 g + S l2 g := by
        intro l1 l2; induction l1 with
        | nil => show S l2 g = 0 + S l2 g; grind
        | cons x l1 ih2 => simp only [List.cons_append, S]; rw [ih2]; grind
      have mp : ∀ (l : List α), S (l.map (fun a => (qr, a))) g = S l (fun a => g (qr, a)) := by
        intro l; induction l with
        | nil => rfl
        | cons a l ih3 => simp only [List.map_cons, S]; rw [ih3]
      rw [app, mp, ih]; rfl
  exact this cells
/-- **Carrying a free question whole needs a full link** (link_needed). Side 1's wire q starts fully linked with a reference
R' that side 1 keeps; the rest is the shared state f. If side 1's steps (maps on its cases, keeping the weight together)
leave, in every branch, a full link between side 1 and side 2 times anything (as carrying q whole to side 2 does), then no
product direction catches more than half the weight of f: f is at least as linked as one full link -/
theorem link_needed (aL : List α) (bL : List β) (ms : List μ) (f : α → β → F)
    (K : μ → (Bool × Bool) × α → (Bool × Bool) × α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ g : (Bool × Bool) × α → F, S ms (fun m => S (cellsA aL) (fun a => S (cellsA aL) (fun a' => K m a a' * g a') *
      S (cellsA aL) (fun a' => K m a a' * g a'))) = κ * S (cellsA aL) (fun a => g a * g a))
    (P : μ → Bool → (Bool × Bool) × α → F) (Q : μ → Bool → β → F) (ρ : μ → F) (hρ : ∀ m, 0 < ρ m)
    (hP : ∀ m j j', S (cellsA aL) (fun a => P m j a * P m j' a) = if j = j' then ρ m else 0)
    (hQ : ∀ m j j', S bL (fun b => Q m j b * Q m j' b) = if j = j' then 1 else 0)
    (carry : ∀ m, m ∈ ms → ∀ a b, S (cellsA aL) (fun a' => K m a a' * ((if a'.1.1 = a'.1.2 then 1 else 0) * f a'.2 b)) =
      S [false, true] (fun j => P m j a * Q m j b))
    (u : α → F) (v : β → F) :
    2 * (ov aL bL u v f * ov aL bL u v f) ≤ nrm aL u * nrm bL v * nrm2 aL bL f := by
  let Fs : (Bool × Bool) × α → β → F := fun a b => (if a.1.1 = a.1.2 then 1 else 0) * f a.2 b
  let U : (Bool × Bool) × α → F := fun a => (if a.1.1 = a.1.2 then 1 else 0) * u a.2
  have mono := link_monotone (cellsA aL) bL ms K κ hκ hA Fs (fun m hm u' v' => by
    have := branch_half (cellsA aL) bL (P m) (Q m) (ρ m) (hρ m) (hP m) (hQ m) u' v'
    simp only at this
    have e : (fun a b => S (cellsA aL) (fun a' => K m a a' * Fs a' b)) = (fun a b => S [false, true] (fun j => P m j a * Q m j b)) := by
      funext a b; exact carry m hm a b
    rw [e]; exact this) U v
  have cnt : ∀ X : F, S cells (fun qr : Bool × Bool => if qr.1 = qr.2 then X else 0) = 2 * X := by
    intro X; simp [S, cells]; grind
  have o : ov (cellsA aL) bL U v Fs = 2 * ov aL bL u v f := by
    simp only [ov]; rw [S_cellsA, ← cnt]
    apply S_congr; intro qr _
    by_cases h : qr.1 = qr.2
    · rw [if_pos h]; apply S_congr; intro a _; apply S_congr; intro b _; simp only [U, Fs, h, ite_true]; grind
    · rw [if_neg h]; rw [S_congr aL _ (fun _ => 0) (fun a _ => by
        rw [S_congr bL _ (fun _ => 0) (fun b _ => by simp only [U, Fs, h, ite_false]; grind)]; exact S_zero bL)]; exact S_zero aL
  have nu : nrm (cellsA aL) U = 2 * nrm aL u := by
    simp only [nrm]; rw [S_cellsA, ← cnt]
    apply S_congr; intro qr _
    by_cases h : qr.1 = qr.2
    · rw [if_pos h]; apply S_congr; intro a _; simp only [U, h, ite_true]; grind
    · rw [if_neg h]; rw [S_congr aL _ (fun _ => 0) (fun a _ => by simp only [U, h, ite_false]; grind)]; exact S_zero aL
  have nf : nrm2 (cellsA aL) bL Fs = 2 * nrm2 aL bL f := by
    simp only [nrm2]; rw [S_cellsA, ← cnt]
    apply S_congr; intro qr _
    by_cases h : qr.1 = qr.2
    · rw [if_pos h]; apply S_congr; intro a _; apply S_congr; intro b _; simp only [Fs, h, ite_true]; grind
    · rw [if_neg h]; rw [S_congr aL _ (fun _ => 0) (fun a _ => by
        rw [S_congr bL _ (fun _ => 0) (fun b _ => by simp only [Fs, h, ite_false]; grind)]; exact S_zero bL)]; exact S_zero aL
  rw [o, nu, nf] at mono
  have : (4 : F) * (2 * (ov aL bL u v f * ov aL bL u v f)) ≤ 4 * (nrm aL u * nrm bL v * nrm2 aL bL f) := by grind
  exact cancel_pos _ _ _ (by have := two_pos (F := F); grind) this
/-- **No link is not enough** (no_link_fails): a state with no link, u0 on side 1 times v0 on side 2, is wholly caught by the
product direction u0 ⊗ v0, so it breaks the bound of link_needed -/
theorem no_link_fails (aL : List α) (bL : List β) (u0 : α → F) (v0 : β → F) (hu : 0 < nrm aL u0) (hv : 0 < nrm bL v0) :
    ¬ (2 * (ov aL bL u0 v0 (fun a b => u0 a * v0 b) * ov aL bL u0 v0 (fun a b => u0 a * v0 b)) ≤
      nrm aL u0 * nrm bL v0 * nrm2 aL bL (fun a b => u0 a * v0 b)) := by
  have o : ov aL bL u0 v0 (fun a b => u0 a * v0 b) = nrm aL u0 * nrm bL v0 := by
    simp only [ov, nrm]; rw [S_prod]; apply S_congr; intro a _; apply S_congr; intro b _; grind
  have n : nrm2 aL bL (fun a b => u0 a * v0 b) = nrm aL u0 * nrm bL v0 := by
    simp only [nrm2, nrm]; rw [S_prod]; apply S_congr; intro a _; apply S_congr; intro b _; grind
  rw [o, n]; intro h
  have p := OrderedRing.mul_pos hu hv
  have := OrderedRing.mul_pos p p
  grind
/-- **One link that is not full is not enough** (partial_fails): on one wire each, amounts p on (no, no) and q on (yes, yes)
with p² > q², the direction (no) ⊗ (no) catches more than half -/
theorem partial_fails (p q : F) (h : q * q < p * p) :
    let f : Bool → Bool → F := fun a b => if a = false ∧ b = false then p else if a = true ∧ b = true then q else 0
    let e0 : Bool → F := fun a => if a then 0 else 1
    ¬ (2 * (ov [false, true] [false, true] e0 e0 f * ov [false, true] [false, true] e0 e0 f) ≤
      nrm [false, true] e0 * nrm [false, true] e0 * nrm2 [false, true] [false, true] f) := by
  intro f e0
  simp only [ov, nrm, nrm2, f, e0, S]; simp; grind
end Least
#print axioms Least.messages_count
#print axioms Least.bessel
#print axioms Least.carry_count
#print axioms Least.bell_orth
#print axioms Least.free_needs_two_bits
#print axioms Least.cs_sum
#print axioms Least.bil_keep
#print axioms Least.link_monotone
#print axioms Least.branch_half
#print axioms Least.link_needed
#print axioms Least.no_link_fails
#print axioms Least.partial_fails
