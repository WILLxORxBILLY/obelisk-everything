/- Agent-written, 2026-12-30; widened 2026-12-31 after review. Whether the amounts of step 23's table are the least (DERIVATION
step 23). Step 23: a forced answer crosses with one message; a free question, whole, with one full link and two message bits; a
link to a third side with two links and two message bits. Over any ordered field, on the table model: a shared state is any
table on side 1's cases × side 2's cases (so it holds any links and extra ends); side 1's steps are any maps on its own cases,
one per message, that together keep the weight; side 2's reading given the message is any set of directions that takes at most
a fixed multiple of the weight. One round, one way, no errors.
- The messages. messages_count: if side 2's right answer always carries all the weight, there are at least as many messages as
  inputs (summed over the messages, side 1's steps change nothing side 2 can read). So a forced answer needs one bit.
  carry_count_any: a protocol that leaves side 2, after a fix-up that keeps sizes, holding a table placed on its own cases,
  beside any leftover shared with side 1 (spare links included), takes as many messages as the states it carries apart
  (bessel: Bessel's inequality). free_needs_two_bits: the four charges of step 20 are every two at right angles (bell_orth), so
  carrying side 1's wire whole needs four messages, two bits. third_side_bits: a link to a third side that joins a full A–B
  link needs two bits too, whatever B does and however side 2 fixes up: with B as side 1 and A and C together as side 2, B
  can put one of the four charges on its end of the A–B link first, which on a full link is the same as putting it on A's end, so any protocol that makes a
  full A–C link leaves side 2 holding one of four charges at right angles. (Its form: in every branch, before side 2's fix-up,
  A's end of the joined A–B link is fully linked into side 2; C's end and any leftover are anywhere in side 2. This is needed:
  the rest of the start may already hold an A–C link, and then no message is needed.) third_side_any: the same from any links,
  partial or not, when A and C share nothing at the start: read from B, side 2's start fills a product of rank(A part) ×
  rank(C part); summed over the messages B's steps change nothing side 2 can read (ns_any); and a branch holding a full A–C
  link, A's end anywhere in A and C's anywhere in C, fills at most a quarter of that product (support_count, count_orth,
  trace_count, with marg_form, diag_form, parseval_w). Fix-ups are by A and by C, each on its own side. It counts the
  messages whose branch happens. (A and C share nothing exactly when, after a size-keeping step of B, B's cases split into a
  part paired with A and a part paired with C, the start's form here, if B may add blank cases; not written in Lean.)
- The links. A link is measured by how much of a state's weight one product direction (a direction of side 1 times one of
  side 2) can catch: a full link, at most half. This is "at least as linked as one full link": with more pairs of wires, links
  that are not full can together meet it. link_monotone: if every branch after side 1's own steps is at most half caught, so was
  the state before (with Cauchy–Schwarz summed, cs_sum, and inner products kept, bil_keep); so side 1's own steps cannot make every
  branch at least as linked as one full link from a state that is not. branch_half_any: a full link times any shared state is at most half caught.
  link_needed_local: if the acting side starts with its part of the shared state f and a state of its own, and every branch is a
  full link across times any shared leftover, then f is at least as linked as one full link. link_needed: carrying a free
  question whole (side 1's wire starting fully linked with a reference side 1 keeps) needs this. swap_links: a link from A to C
  made from links A–B and B–C needs both: across A | B C the acting side holds the B–C link as its own state, across A B | C the
  A–B link; neither is assumed full. no_link_fails and partial_fails: no link, and one link not full, fail the measure.
A reading by side 2 is covered as a step that keeps sizes on side 2 with a blank wire added (a blank wire changes neither
the weight nor the measure; that line is not written out). The form of a branch in link_needed_local (weights times unit
families at right angles) always exists over the real numbers; over a smaller field it is an assumption, as are the
Schmidt forms and frames of third_side_any (in third_side_bits, W has size 1 in the field whenever side 2's fix-up has
entries in the field). least_checks.py checks that the usual ways (one full link and four messages; with a spare link; swapping, for swap_links, third_side_bits and third_side_any;
a three-way start with no full link factor, for third_side_any) meet these
hypotheses, so the bounds are met. -/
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
(up to one factor κ): this covers questions, turns, extra ends and any branching. Side 2, given m, reads with directions
V m y on β, one list for each value y it may answer, which together take at most ρ times the weight. -/
variable {α β ι μ : Type}
/-- The table after side 1's map for input x and message m -/
def Lf (aL : List α) (L : ι → μ → α → α → F) (f : α → β → F) (x : ι) (m : μ) (a : α) (b : β) : F :=
  S aL (fun a' => L x m a a' * f a' b)
/-- The weight with which side 2, reading as for message m', answers y, when side 1's input is x and its message m -/
def d (aL : List α) (bL : List β) (L : ι → μ → α → α → F) (f : α → β → F) (V : μ → ι → List (β → F))
    (x : ι) (m' : μ) (m : μ) (y : ι) : F :=
  S (V m' y) (fun v => S aL (fun a => S bL (fun b => v b * Lf aL L f x m a b) * S bL (fun b => v b * Lf aL L f x m a b)))
/-- **Messages count** (messages_count). Side 1 has an input x, from a list. Whatever the shared state (any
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
/-- **At most half caught in every branch means at most half caught before** (link_monotone). If in every branch no product direction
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
@[simp] theorem S_zero {ι : Type} (l : List ι) : S l (fun _ => (0 : F)) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [S, ih]; grind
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
theorem S_mul_r_aux {ι : Type} {l : List ι} {g : ι → F} {c : F} : S l g * c = S l (fun i => g i * c) := by
  induction l with
  | nil => show (0 : F) * c = 0; grind
  | cons i l ih => simp only [S]; rw [← ih]; grind
/-! General leftovers: the sides may keep spare links, or any shared leftover. -/
theorem S_map {ι κ : Type} (l : List ι) (f : ι → κ) (g : κ → F) : S (l.map f) g = S l (fun i => g (f i)) := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [List.map_cons, S, ih]
theorem S_append {ι : Type} (l1 l2 : List ι) (g : ι → F) : S (l1 ++ l2) g = S l1 g + S l2 g := by
  induction l1 with
  | nil => show S l2 g = 0 + S l2 g; grind
  | cons i l ih => simp only [List.cons_append, S, ih]; grind
theorem S_pairs {ι κ : Type} (l1 : List ι) (l2 : List κ) (g : ι × κ → F) :
    S (l1.flatMap (fun i => l2.map (fun k => (i, k)))) g = S l1 (fun i => S l2 (fun k => g (i, k))) := by
  induction l1 with
  | nil => rfl
  | cons i l ih => simp only [List.flatMap_cons, S_append, S_map, ih, S]
theorem map_pair_nodup {ι κ : Type} (i : ι) : ∀ (l2 : List κ), l2.Nodup → (l2.map (fun k => (i, k))).Nodup
  | [], _ => by simp
  | k :: l, h => by
    simp only [List.map_cons]
    have h' := List.nodup_cons.1 h
    refine List.nodup_cons.2 ⟨fun m => ?_, map_pair_nodup i l h'.2⟩
    simp only [List.mem_map, Prod.mk.injEq] at m; obtain ⟨k', hk', -, e⟩ := m; exact h'.1 (e ▸ hk')
theorem pairs_nodup {ι κ : Type} (l1 : List ι) (l2 : List κ) (h1 : l1.Nodup) (h2 : l2.Nodup) :
    (l1.flatMap (fun i => l2.map (fun k => (i, k)))).Nodup := by
  induction l1 with
  | nil => simp
  | cons i l ih =>
    simp only [List.flatMap_cons]
    have h1' := List.nodup_cons.1 h1
    refine List.nodup_append.2 ⟨map_pair_nodup i l2 h2, ih h1'.2, ?_⟩
    intro x hx y hy hxy
    simp only [List.mem_map] at hx; obtain ⟨k, _, rfl⟩ := hx
    simp only [List.mem_flatMap, List.mem_map] at hy; obtain ⟨i', hi', k', _, rfl⟩ := hy
    simp only [Prod.mk.injEq] at hxy; rw [hxy.1] at h1'; exact h1'.1 hi'
/-- **Carrying whole, with any shared leftover, takes as many messages as the states it carries apart** (carry_count_any).
Side 1's steps for input x, with message m, leave a sum over leftovers k of a weight c on side 1's cases times side 2 holding
g x placed by E m k; the placed tables, over all k and all inputs, are every two at right angles and of one size ρ. This is
any protocol in which side 2, after a fix-up that keeps sizes, holds g x: its spare links and any leftover shared with side 1
are the sum over k -/
theorem carry_count_any {κ' γ : Type} [DecidableEq ι] [DecidableEq κ'] (aL : List α) (bL : List β) (xs : List ι)
    (hxs : xs.Nodup) (ms : List μ) (ks : List κ') (hks : ks.Nodup) (f : α → β → F)
    (hN : 0 < S aL (fun a => S bL (fun b => f a b * f a b)))
    (L : ι → μ → α → α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ x, x ∈ xs → ∀ g : α → F,
      S ms (fun m => S aL (fun a => S aL (fun a' => L x m a a' * g a') * S aL (fun a' => L x m a a' * g a'))) =
        κ * S aL (fun a => g a * g a))
    (g : ι → γ → F) (E : μ → κ' → (γ → F) → (β → F)) (ρ : F) (hρ : 0 < ρ)
    (fam : ∀ m, m ∈ ms → ∀ x y k k', x ∈ xs → y ∈ xs → k ∈ ks → k' ∈ ks →
      S bL (fun b => E m k (g x) b * E m k' (g y) b) = if (x, k) = (y, k') then ρ else 0)
    (c : ι → μ → κ' → α → F)
    (carry : ∀ x, x ∈ xs → ∀ m, m ∈ ms → ∀ a b, Lf aL L f x m a b = S ks (fun k => c x m k a * E m k (g x) b)) :
    xs.length ≤ ms.length := by
  let V : μ → ι → List (β → F) := fun m y => ks.map (fun k => E m k (g y))
  have total : ∀ x, x ∈ xs → S ms (fun m => S aL (fun a => S bL (fun b => Lf aL L f x m a b * Lf aL L f x m a b))) =
      κ * S aL (fun a => S bL (fun b => f a b * f a b)) := by
    intro x hx
    rw [S_congr ms _ (fun m => S bL (fun b => S aL (fun a => Lf aL L f x m a b * Lf aL L f x m a b))) (fun m _ => S_comm _ _ _), S_comm]
    rw [S_comm aL bL, ← S_mul]
    apply S_congr; intro b _; simp only [Lf]; exact hA x hx (fun a' => f a' b)
  -- reading one placed table against the branch
  have rd : ∀ x, x ∈ xs → ∀ m, m ∈ ms → ∀ k, k ∈ ks → ∀ a, S bL (fun b => E m k (g x) b * Lf aL L f x m a b) = c x m k a * ρ := by
    intro x hx m hm k hk a
    rw [S_congr bL _ (fun b => S ks (fun k' => c x m k' a * (E m k (g x) b * E m k' (g x) b)))
      (fun b _ => by rw [carry x hx m hm a b, ← S_mul]; apply S_congr; intro k' _; grind), S_comm]
    rw [S_congr ks _ (fun k' => c x m k' a * (if (x, k) = (x, k') then ρ else 0)) (fun k' hk' => by rw [S_mul, fam m hm x x k k' hx hx hk hk'])]
    rw [S_only ks hks _ k hk (fun k' _ hne => by rw [if_neg (fun e => hne (by simp at e; exact e.symm))]; grind)]
    simp
  have wt : ∀ x, x ∈ xs → ∀ m, m ∈ ms → ∀ a, S bL (fun b => Lf aL L f x m a b * Lf aL L f x m a b) = S ks (fun k => c x m k a * c x m k a) * ρ := by
    intro x hx m hm a
    rw [S_congr bL _ (fun b => S ks (fun k => c x m k a * E m k (g x) b) * Lf aL L f x m a b) (fun b _ => by rw [carry x hx m hm a b])]
    rw [S_congr bL _ (fun b => S ks (fun k => c x m k a * (E m k (g x) b * Lf aL L f x m a b))) (fun b _ => by rw [S_mul_r_aux]; apply S_congr; intro k _; grind)]
    rw [S_comm, S_congr ks _ (fun k => c x m k a * (c x m k a * ρ)) (fun k hk => by rw [S_mul, rd x hx m hm k hk a])]
    rw [S_congr ks _ (fun k => ρ * (c x m k a * c x m k a)) (fun k _ => by grind), S_mul]; grind
  refine messages_count aL bL xs ms f hN L κ hκ hA V ρ hρ (fun m hm h => ?_) (fun x hx => ?_)
  · simp only [V, S_map]
    have := bessel bL (xs.flatMap (fun y => ks.map (fun k => (y, k)))) (pairs_nodup xs ks hxs hks) (fun p => E m p.2 (g p.1)) ρ hρ
      (fun p p' hp hp' => by
        simp only [List.mem_flatMap, List.mem_map] at hp hp'
        obtain ⟨y, hy, k, hk, rfl⟩ := hp; obtain ⟨y', hy', k', hk', rfl⟩ := hp'
        rw [fam m hm y y' k k' hy hy' hk hk']) h
    rw [S_pairs] at this; exact this
  · simp only [d, V, S_map]
    rw [← total x hx, ← S_mul]
    apply S_congr; intro m hm
    rw [S_congr ks _ (fun k => S aL (fun a => (c x m k a * ρ) * (c x m k a * ρ))) (fun k hk => by
      apply S_congr; intro a _; rw [rd x hx m hm k hk a])]
    rw [S_comm, ← S_mul]; apply S_congr; intro a _
    rw [wt x hx m hm a]
    rw [S_congr ks _ (fun k => (ρ * ρ) * (c x m k a * c x m k a)) (fun k _ => by grind), S_mul]; grind
/-! A full link times any shared state. -/
/-- The pairs (j, k): j picks the end of the full link, k a piece of the shared leftover -/
def jk {κ' : Type} (ks : List κ') : List (Bool × κ') := [false, true].flatMap (fun j => ks.map (fun k => (j, k)))
theorem mem_jk {κ' : Type} (ks : List κ') (j : Bool) (k : κ') (hk : k ∈ ks) : (j, k) ∈ jk ks := by
  simp only [jk, List.mem_flatMap, List.mem_map]; exact ⟨j, by cases j <;> simp, k, hk, rfl⟩
theorem S_jk {κ' : Type} (ks : List κ') (g : Bool × κ' → F) : S (jk ks) g = S ks (fun k => g (false, k)) + S ks (fun k => g (true, k)) := by
  simp only [jk]; rw [S_pairs]; simp [S]; grind
/-- **A full link times any shared state is at most half caught** (branch_half_any). The branch is the sum over (j, k) of
s k times p (j, k) on side 1 times Q (j, k) on side 2, with the p every two at right angles and of size 1, and the Q too:
a full link (the two values of j, with equal weight) times a shared state with weights s k -/
theorem branch_half_any {κ' : Type} [DecidableEq κ'] (aL : List α) (bL : List β) (ks : List κ') (hks : ks.Nodup)
    (s : κ' → F) (p : Bool × κ' → α → F) (Q : Bool × κ' → β → F)
    (hp : ∀ x y, x ∈ jk ks → y ∈ jk ks → S aL (fun a => p x a * p y a) = if x = y then 1 else 0)
    (hQ : ∀ x y, x ∈ jk ks → y ∈ jk ks → S bL (fun b => Q x b * Q y b) = if x = y then 1 else 0) (u : α → F) (v : β → F) :
    let G : α → β → F := fun a b => S (jk ks) (fun x => s x.2 * p x a * Q x b)
    2 * (ov aL bL u v G * ov aL bL u v G) ≤ nrm aL u * nrm bL v * nrm2 aL bL G := by
  intro G
  have nd : (jk ks).Nodup := pairs_nodup [false, true] ks (by decide) hks
  let pu : Bool × κ' → F := fun x => S aL (fun a => p x a * u a)
  let qv : Bool × κ' → F := fun x => S bL (fun b => Q x b * v b)
  let T : F := S ks (fun k => s k * s k)
  have hov : ov aL bL u v G = S (jk ks) (fun x => s x.2 * pu x * qv x) := by
    simp only [ov, G, pu, qv]
    rw [S_congr aL _ (fun a => S (jk ks) (fun x => S bL (fun b => s x.2 * (u a * p x a) * (v b * Q x b))))
      (fun a _ => by
        rw [S_congr bL _ (fun b => S (jk ks) (fun x => s x.2 * (u a * p x a) * (v b * Q x b))) (fun b _ => by rw [← S_mul]; apply S_congr; intro x _; grind)]
        exact S_comm _ _ _)]
    rw [S_comm]; apply S_congr; intro x _
    symm
    rw [Semiring.mul_assoc, S_prod, ← S_mul]; apply S_congr; intro a _; rw [← S_mul]; apply S_congr; intro b _; grind
  have hG : nrm2 aL bL G = T + T := by
    simp only [nrm2, G]
    rw [S_congr aL _ (fun a => S bL (fun b => S (jk ks) (fun x => S (jk ks) (fun y => s x.2 * s y.2 * (p x a * p y a) * (Q x b * Q y b)))))
      (fun a _ => S_congr bL _ _ (fun b _ => by rw [S_prod]; apply S_congr; intro x _; apply S_congr; intro y _; grind))]
    rw [S_congr aL _ (fun a => S (jk ks) (fun x => S (jk ks) (fun y => S bL (fun b => s x.2 * s y.2 * (p x a * p y a) * (Q x b * Q y b)))))
      (fun a _ => by rw [S_comm]; apply S_congr; intro x _; rw [S_comm])]
    rw [S_comm]
    rw [S_congr (jk ks) _ (fun x => s x.2 * s x.2) (fun x hx => by
      rw [S_comm]
      rw [S_congr (jk ks) _ (fun y => s x.2 * s y.2 * (if x = y then 1 else 0) * (if x = y then 1 else 0)) (fun y hy => by
        rw [S_congr aL _ (fun a => (s x.2 * s y.2 * (p x a * p y a)) * S bL (fun b => Q x b * Q y b)) (fun a _ => by rw [S_mul]),
          S_congr aL _ (fun a => (s x.2 * s y.2 * S bL (fun b => Q x b * Q y b)) * (p x a * p y a)) (fun a _ => by grind), S_mul,
          hQ x y hx hy, hp x y hx hy]; try grind)]
      rw [S_only (jk ks) nd _ x hx (fun y _ hne => by rw [if_neg (Ne.symm hne)]; grind)]; simp only [ite_true]; grind)]
    rw [S_jk]
  have cs := cs_sum (jk ks) (fun x => s x.2 * pu x * qv x) (fun x => pu x * pu x) (fun x => s x.2 * s x.2 * (qv x * qv x))
    (fun x _ => sq_nn _) (fun x _ => OrderedRing.mul_nonneg (sq_nn _) (sq_nn _)) (fun x _ => by grind)
  have bu : S (jk ks) (fun x => pu x * pu x) ≤ 1 * nrm aL u := bessel aL (jk ks) nd p 1 OrderedRing.zero_lt_one hp u
  have bv : S (jk ks) (fun x => s x.2 * s x.2 * (qv x * qv x)) ≤ T * nrm bL v := by
    rw [S_jk]
    have e : S ks (fun k => s (false, k).2 * s (false, k).2 * (qv (false, k) * qv (false, k))) +
        S ks (fun k => s (true, k).2 * s (true, k).2 * (qv (true, k) * qv (true, k))) =
        S ks (fun k => s k * s k * (qv (false, k) * qv (false, k) + qv (true, k) * qv (true, k))) := by
      rw [← S_add]; apply S_congr; intro k _; grind
    rw [e]
    simp only [T]; rw [S_mul_r_aux]; apply S_le; intro k hk
    have b2 := bessel bL [false, true] (by decide) (fun j => Q (j, k)) 1 OrderedRing.zero_lt_one
      (fun j j' _ _ => by rw [hQ (j, k) (j', k) (mem_jk ks j k hk) (mem_jk ks j' k hk)]; simp) v
    have : qv (false, k) * qv (false, k) + qv (true, k) * qv (true, k) ≤ nrm bL v := by
      simp only [S, qv, nrm] at b2 ⊢; grind
    have := OrderedRing.mul_le_mul_of_nonneg_left this (sq_nn (s k))
    grind
  rw [hov, hG]
  have n2 := S_nonneg (jk ks) (fun x => s x.2 * s x.2 * (qv x * qv x)) (fun x _ => OrderedRing.mul_nonneg (sq_nn _) (sq_nn _))
  have nu : 0 ≤ nrm aL u := S_nonneg aL (fun a => u a * u a) (fun a _ => sq_nn _)
  have c2 := OrderedRing.mul_le_mul_of_nonneg_right bu n2
  have c3 := OrderedRing.mul_le_mul_of_nonneg_left bv (show 0 ≤ 1 * nrm aL u by grind)
  grind
/-- The cases of a side that holds two parts -/
def prodL {α1 α2 : Type} (l1 : List α1) (l2 : List α2) : List (α1 × α2) := l1.flatMap (fun a => l2.map (fun b => (a, b)))
/-- **A full link is needed, from any start the acting side holds on its own** (link_needed_local). The acting side holds its
part of the shared state f and a state w of its own; it does its steps (maps keeping the weight together, one per message),
and each branch is a full link across times any shared leftover (before any fix-up of the other side, which keeps sizes).
Then no product direction catches more than half the weight of f: f is at least as linked as one full link -/
theorem link_needed_local {κ' α2 : Type} [DecidableEq κ'] (aL : List α) (aL2 : List α2) (bL : List β) (ms : List μ)
    (f : α → β → F) (w : α2 → F) (hw : 0 < nrm aL2 w)
    (K : μ → α × α2 → α × α2 → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ g : α × α2 → F, S ms (fun m => S (prodL aL aL2) (fun a => S (prodL aL aL2) (fun a' => K m a a' * g a') *
      S (prodL aL aL2) (fun a' => K m a a' * g a'))) = κ * S (prodL aL aL2) (fun a => g a * g a))
    (ks : μ → List κ') (hks : ∀ m, (ks m).Nodup) (s : μ → κ' → F) (p : μ → Bool × κ' → α × α2 → F) (Q : μ → Bool × κ' → β → F)
    (hp : ∀ m x y, x ∈ jk (ks m) → y ∈ jk (ks m) → S (prodL aL aL2) (fun a => p m x a * p m y a) = if x = y then 1 else 0)
    (hQ : ∀ m x y, x ∈ jk (ks m) → y ∈ jk (ks m) → S bL (fun b => Q m x b * Q m y b) = if x = y then 1 else 0)
    (carry : ∀ m, m ∈ ms → ∀ a b, S (prodL aL aL2) (fun a' => K m a a' * (f a'.1 b * w a'.2)) =
      S (jk (ks m)) (fun x => s m x.2 * p m x a * Q m x b))
    (u : α → F) (v : β → F) :
    2 * (ov aL bL u v f * ov aL bL u v f) ≤ nrm aL u * nrm bL v * nrm2 aL bL f := by
  let Fs : α × α2 → β → F := fun a b => f a.1 b * w a.2
  let U : α × α2 → F := fun a => u a.1 * w a.2
  have mono := link_monotone (prodL aL aL2) bL ms K κ hκ hA Fs (fun m hm u' v' => by
    have := branch_half_any (prodL aL aL2) bL (ks m) (hks m) (s m) (p m) (Q m) (hp m) (hQ m) u' v'
    simp only at this
    have e : (fun a b => S (prodL aL aL2) (fun a' => K m a a' * Fs a' b)) = (fun a b => S (jk (ks m)) (fun x => s m x.2 * p m x a * Q m x b)) := by
      funext a b; exact carry m hm a b
    rw [e]; exact this) U v
  have o : ov (prodL aL aL2) bL U v Fs = ov aL bL u v f * nrm aL2 w := by
    simp only [ov, U, Fs, prodL, nrm]; rw [S_pairs, S_mul_r_aux]; apply S_congr; intro a _
    rw [S_prod, S_comm]; apply S_congr; intro b _; apply S_congr; intro a2 _; grind
  have nu : nrm (prodL aL aL2) U = nrm aL u * nrm aL2 w := by
    simp only [nrm, U, prodL]; rw [S_pairs, S_mul_r_aux]; apply S_congr; intro a _
    rw [← S_mul]; apply S_congr; intro a2 _; grind
  have nf : nrm2 (prodL aL aL2) bL Fs = nrm2 aL bL f * nrm aL2 w := by
    simp only [nrm2, Fs, prodL, nrm]; rw [S_pairs, S_mul_r_aux]; apply S_congr; intro a _
    rw [S_comm, S_mul_r_aux]; apply S_congr; intro b _
    rw [← S_mul]; apply S_congr; intro a2 _; grind
  rw [o, nu, nf] at mono
  have W2 := OrderedRing.mul_pos hw hw
  have : (nrm aL2 w * nrm aL2 w) * (2 * (ov aL bL u v f * ov aL bL u v f)) ≤ (nrm aL2 w * nrm aL2 w) * (nrm aL u * nrm bL v * nrm2 aL bL f) := by grind
  exact cancel_pos _ _ _ W2 this
/-- **A free question carried whole needs two message bits** (free_needs_two_bits). Side 1 puts one of the four charges on its
wire, which a wire R of side 2 shares with it (step 20); a protocol that then carries side 1's wire whole leaves side 2, after a
fix-up that keeps sizes, holding that charge on its new wire and R, beside any leftover shared with side 1 (spare links
included). So, whatever links are spent, it needs at least four messages -/
theorem free_needs_two_bits {κ' : Type} [DecidableEq κ'] (aL : List α) (bL : List β) (ms : List μ) (ks : List κ') (hks : ks.Nodup)
    (f : α → β → F) (hN : 0 < S aL (fun a => S bL (fun b => f a b * f a b)))
    (L : Fin 4 → μ → α → α → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ x, x ∈ [0, 1, 2, 3] → ∀ g : α → F,
      S ms (fun m => S aL (fun a => S aL (fun a' => L x m a a' * g a') * S aL (fun a' => L x m a a' * g a'))) =
        κ * S aL (fun a => g a * g a))
    (E : μ → κ' → (Bool × Bool → F) → (β → F))
    (fam : ∀ m, m ∈ ms → ∀ (x y : Fin 4) k k', k ∈ ks → k' ∈ ks →
      S bL (fun b => E m k (bell x) b * E m k' (bell y) b) = if (x, k) = (y, k') then 2 else 0)
    (c : Fin 4 → μ → κ' → α → F)
    (carry : ∀ x : Fin 4, ∀ m, m ∈ ms → ∀ a b, Lf aL L f x m a b = S ks (fun k => c x m k a * E m k (bell x) b)) :
    4 ≤ ms.length := by
  have two : (0 : F) < 2 := two_pos
  have := carry_count_any aL bL [0, 1, 2, 3] (by decide) ms ks hks f hN L κ hκ hA bell E 2 two
    (fun m hm x y k k' _ _ hk hk' => fam m hm x y k k' hk hk') c (fun x _ m hm a b => carry x m hm a b)
  simpa using this
/-- **Carrying a free question whole needs a state at least as linked as one full link** (link_needed): side 1's wire q starts fully linked with a reference R'
that side 1 keeps; carrying q whole leaves, in every branch, a full link across times any shared leftover. So no product
direction catches more than half of the shared state f. This is link_needed_local with side 1's own state the full link of q
and R' -/
theorem link_needed {κ' : Type} [DecidableEq κ'] (aL : List α) (bL : List β) (ms : List μ) (f : α → β → F)
    (K : μ → α × (Bool × Bool) → α × (Bool × Bool) → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ g : α × (Bool × Bool) → F, S ms (fun m => S (prodL aL cells) (fun a => S (prodL aL cells) (fun a' => K m a a' * g a') *
      S (prodL aL cells) (fun a' => K m a a' * g a'))) = κ * S (prodL aL cells) (fun a => g a * g a))
    (ks : μ → List κ') (hks : ∀ m, (ks m).Nodup) (s : μ → κ' → F) (p : μ → Bool × κ' → α × (Bool × Bool) → F) (Q : μ → Bool × κ' → β → F)
    (hp : ∀ m x y, x ∈ jk (ks m) → y ∈ jk (ks m) → S (prodL aL cells) (fun a => p m x a * p m y a) = if x = y then 1 else 0)
    (hQ : ∀ m x y, x ∈ jk (ks m) → y ∈ jk (ks m) → S bL (fun b => Q m x b * Q m y b) = if x = y then 1 else 0)
    (carry : ∀ m, m ∈ ms → ∀ a b, S (prodL aL cells) (fun a' => K m a a' * (f a'.1 b * (if a'.2.1 = a'.2.2 then 1 else 0))) =
      S (jk (ks m)) (fun x => s m x.2 * p m x a * Q m x b))
    (u : α → F) (v : β → F) :
    2 * (ov aL bL u v f * ov aL bL u v f) ≤ nrm aL u * nrm bL v * nrm2 aL bL f :=
  link_needed_local aL cells bL ms f (fun qr => if qr.1 = qr.2 then 1 else 0)
    (by simp [nrm, S, cells]; have := two_pos (F := F); grind) K κ hκ hA ks hks s p Q hp hQ carry u v
/-- What `link_needed_local` asks of a protocol, bundled: the acting side (cases α × α2) holds its part of the shared state f and a
state w of its own; its steps, one map per message, keep the weight together; and every branch is a full link across times any
shared leftover, before any fix-up of the other side -/
def Carries {α α2 β : Type} (μ κ' : Type) [DecidableEq κ'] (aL : List α) (aL2 : List α2) (bL : List β) (ms : List μ)
    (f : α → β → F) (w : α2 → F) : Prop :=
  ∃ (K : μ → α × α2 → α × α2 → F) (κ : F) (ks : μ → List κ') (s : μ → κ' → F) (p : μ → Bool × κ' → α × α2 → F)
    (Q : μ → Bool × κ' → β → F), 0 < κ ∧
    (∀ g : α × α2 → F, S ms (fun m => S (prodL aL aL2) (fun a => S (prodL aL aL2) (fun a' => K m a a' * g a') *
      S (prodL aL aL2) (fun a' => K m a a' * g a'))) = κ * S (prodL aL aL2) (fun a => g a * g a)) ∧
    (∀ m, (ks m).Nodup) ∧
    (∀ m x y, x ∈ jk (ks m) → y ∈ jk (ks m) → S (prodL aL aL2) (fun a => p m x a * p m y a) = if x = y then 1 else 0) ∧
    (∀ m x y, x ∈ jk (ks m) → y ∈ jk (ks m) → S bL (fun b => Q m x b * Q m y b) = if x = y then 1 else 0) ∧
    (∀ m, m ∈ ms → ∀ a b, S (prodL aL aL2) (fun a' => K m a a' * (f a'.1 b * w a'.2)) =
      S (jk (ks m)) (fun x => s m x.2 * p m x a * Q m x b))
theorem ov_swap (aL : List α) (bL : List β) (u : α → F) (v : β → F) (f : α → β → F) :
    ov aL bL u v f = ov bL aL v u (fun b a => f a b) := by
  simp only [ov]; rw [S_comm]; apply S_congr; intro b _; apply S_congr; intro a _; grind
theorem nrm2_swap (aL : List α) (bL : List β) (f : α → β → F) : nrm2 aL bL f = nrm2 bL aL (fun b a => f a b) := by
  simp only [nrm2]; rw [S_comm]
theorem nrm_pairs {α2 : Type} (aL : List α) (aL2 : List α2) (f : α → α2 → F) :
    nrm (prodL aL aL2) (fun x => f x.1 x.2) = nrm2 aL aL2 f := by
  simp only [nrm, nrm2, prodL]; rw [S_pairs]
/-- **A link to a third side needs both links** (swap_links). Side A shares a link f1 with side B, and side B's other part
shares a link f2 with side C. A protocol makes a full link between A and C: B acts and messages, and a side fixes up. Across the
cut A | B C, the acting side B C holds f2 as its own state; across A B | C, the acting side A B holds f1 as its own. If the
protocol carries a full link across each cut, then each of f1 and f2 is at least as linked as one full link. Neither link is
assumed full: each is the acting side's own state on the other cut -/
theorem swap_links {αA β1 β2 γ μ1 μ2 κ1 κ2 : Type} [DecidableEq κ1] [DecidableEq κ2]
    (aA : List αA) (b1 : List β1) (b2 : List β2) (cC : List γ) (ms1 : List μ1) (ms2 : List μ2)
    (f1 : αA → β1 → F) (f2 : β2 → γ → F) (h1 : 0 < nrm2 aA b1 f1) (h2 : 0 < nrm2 b2 cC f2)
    (cutA : Carries μ1 κ1 b1 (prodL b2 cC) aA ms1 (fun b a => f1 a b) (fun bc => f2 bc.1 bc.2))
    (cutC : Carries μ2 κ2 b2 (prodL aA b1) cC ms2 f2 (fun ab => f1 ab.1 ab.2)) :
    (∀ u v, 2 * (ov aA b1 u v f1 * ov aA b1 u v f1) ≤ nrm aA u * nrm b1 v * nrm2 aA b1 f1) ∧
    (∀ u v, 2 * (ov b2 cC u v f2 * ov b2 cC u v f2) ≤ nrm b2 u * nrm cC v * nrm2 b2 cC f2) := by
  constructor
  · intro u v
    obtain ⟨K, κ, ks, s, p, Q, hκ, hA, hks, hp, hQ, carry⟩ := cutA
    have := link_needed_local b1 (prodL b2 cC) aA ms1 (fun b a => f1 a b) (fun bc => f2 bc.1 bc.2)
      (by rw [nrm_pairs]; exact h2) K κ hκ hA ks hks s p Q hp hQ carry v u
    rw [ov_swap, nrm2_swap aA b1]; grind
  · intro u v
    obtain ⟨K, κ, ks, s, p, Q, hκ, hA, hks, hp, hQ, carry⟩ := cutC
    exact link_needed_local b2 (prodL aA b1) cC ms2 f2 (fun ab => f1 ab.1 ab.2)
      (by rw [nrm_pairs]; exact h1) K κ hκ hA ks hks s p Q hp hQ carry u v
/-! A link to a third side that joins a full A–B link, whatever B does. -/
/-- Side 1 puts charge x on its wire: the charge as a map on (wire, rest) -/
def Px {ρ : Type} (x : Fin 4) (g : Bool × ρ → F) : Bool × ρ → F := fun b => S [false, true] (fun b1 => bell x (b.1, b1) * g (b1, b.2))
theorem Px_keep {ρ : Type} (rL : List ρ) (x : Fin 4) (g : Bool × ρ → F) :
    S (prodL [false, true] rL) (fun b => Px x g b * Px x g b) = S (prodL [false, true] rL) (fun b => g b * g b) := by
  simp only [prodL]; rw [S_pairs, S_pairs, S_comm, S_comm [false, true] rL]
  apply S_congr; intro r _
  match x with
  | 0 => simp [S, Px, bell]; grind
  | 1 => simp [S, Px, bell]; grind
  | 2 => simp [S, Px, bell]; grind
  | 3 => simp [S, Px, bell]; grind
theorem bell_split (x : Fin 4) (j a : Bool) : bell (F := F) x (j, a) = S [false, true] (fun a' => (if j = a' then 1 else 0) * bell x (a', a)) := by
  cases j <;> simp [S] <;> grind
theorem bell_orth2 (x y : Fin 4) : S [false, true] (fun a => S [false, true] (fun a' => bell (F := F) x (a', a) * bell y (a', a))) =
    if x = y then 2 else 0 := by
  have := bell_orth (F := F) x y
  simp only [S, cells] at this ⊢; grind
/-- **A link to a third side that joins a full A–B link needs two message bits** (third_side_bits). Side 1 (B) has a wire b1 and
the rest of its cases; side 2 (A and C together) has A's wire a and the rest of its cases. The start: a full link between b1
and a, times any shared state f2 between the rests (the B–C link, and anything else). Side 1 does any steps, one map per
message, that together keep the weight. The protocol makes a full link between a and C: every branch, before side 2's fix-up
(any step of side 2 that keeps sizes, C's or A's), is a sum over leftovers k of a weight c on side 1's cases times W m k, where W m k c'
puts C's end of the link, in case c', into side 2's rest, every two (c', k) at right angles and of size 1. Then there are at
least four messages: two bits. This form is the one assumption about the protocol; B's steps are any. The reason: side 1 can put one of the four charges on b1
first, which on the full link is the same as putting it on a, so side 2 ends up holding one of four charges at right angles -/
theorem third_side_bits {ρ σ κ' : Type} [DecidableEq κ'] (rL : List ρ) (sL : List σ) (ms : List μ) (ks : List κ')
    (hks : ks.Nodup) (f2 : ρ → σ → F) (hN : 0 < nrm2 rL sL f2)
    (K : μ → Bool × ρ → Bool × ρ → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ g : Bool × ρ → F, S ms (fun m => S (prodL [false, true] rL) (fun b =>
      S (prodL [false, true] rL) (fun b' => K m b b' * g b') * S (prodL [false, true] rL) (fun b' => K m b b' * g b'))) =
        κ * S (prodL [false, true] rL) (fun b => g b * g b))
    (c : μ → κ' → Bool × ρ → F) (W : μ → κ' → Bool → σ → F)
    (hW : ∀ m, m ∈ ms → ∀ k k' c1 c2, k ∈ ks → k' ∈ ks →
      S sL (fun s => W m k c1 s * W m k' c2 s) = if (c1, k) = (c2, k') then 1 else 0)
    (carry : ∀ m, m ∈ ms → ∀ b a s, S (prodL [false, true] rL) (fun b' => K m b b' * ((if b'.1 = a then 1 else 0) * f2 b'.2 s)) =
      S ks (fun k => c m k b * W m k a s)) :
    4 ≤ ms.length := by
  let aL := prodL [false, true] rL
  let bL := prodL [false, true] sL
  let f0 : Bool × ρ → Bool × σ → F := fun b as => (if b.1 = as.1 then 1 else 0) * f2 b.2 as.2
  let L : Fin 4 → μ → Bool × ρ → Bool × ρ → F := fun x m b b' => S [false, true] (fun j => K m b (j, b'.2) * bell x (j, b'.1))
  let E : μ → κ' → (Bool × Bool → F) → (Bool × σ → F) := fun m k h as => S [false, true] (fun a' => W m k a' as.2 * h (a', as.1))
  have Lap : ∀ x m b (g : Bool × ρ → F), S aL (fun b' => L x m b b' * g b') = S aL (fun b'' => K m b b'' * Px x g b'') := by
    intro x m b g
    simp only [aL, prodL, L, Px]; rw [S_pairs, S_pairs]
    rw [S_congr [false, true] _ (fun b1 => S rL (fun r => S [false, true] (fun j => K m b (j, r) * (bell x (j, b1) * g (b1, r)))))
      (fun b1 _ => S_congr rL _ _ (fun r _ => by rw [S_mul_r_aux]; apply S_congr; intro j _; grind))]
    rw [S_comm, S_congr rL _ _ (fun r _ => S_comm _ _ _), S_comm]
    apply S_congr; intro j _; apply S_congr; intro r _; rw [← S_mul]
  refine free_needs_two_bits aL bL ms ks hks f0 ?_ L κ hκ ?_ E ?_ (fun _ => c) ?_
  · -- the start has weight 2 |f2|²
    have e : S aL (fun b => S bL (fun as => f0 b as * f0 b as)) = 2 * nrm2 rL sL f2 := by
      simp only [aL, bL, prodL, f0, nrm2]; rw [S_pairs]
      rw [S_congr [false, true] _ (fun _ => S rL (fun r => S sL (fun s => f2 r s * f2 r s))) (fun b1 _ => by
        apply S_congr; intro r _; rw [S_pairs, S_comm]; apply S_congr; intro s _
        cases b1 <;> simp [S] <;> grind)]
      simp [S]; grind
    rw [e]; have := two_pos (F := F); exact OrderedRing.mul_pos this hN
  · intro x _ g
    rw [S_congr ms _ (fun m => S aL (fun b => S aL (fun b'' => K m b b'' * Px x g b'') * S aL (fun b'' => K m b b'' * Px x g b'')))
      (fun m _ => S_congr aL _ _ (fun b _ => by rw [Lap]))]
    rw [hA, Px_keep]
  · intro m hm x y k k' hk hk'
    simp only [bL, prodL, E]; rw [S_pairs]
    rw [S_congr [false, true] _ (fun a => S [false, true] (fun a' => S [false, true] (fun a'' =>
        bell x (a', a) * bell y (a'', a) * S sL (fun s => W m k a' s * W m k' a'' s)))) (fun a _ => by
      rw [S_congr sL _ (fun s => S [false, true] (fun a' => S [false, true] (fun a'' => bell x (a', a) * bell y (a'', a) * (W m k a' s * W m k' a'' s))))
        (fun s _ => by rw [S_prod]; apply S_congr; intro a' _; apply S_congr; intro a'' _; grind)]
      rw [S_comm]; apply S_congr; intro a' _; rw [S_comm]; apply S_congr; intro a'' _; rw [S_mul])]
    rw [S_congr [false, true] _ (fun a => S [false, true] (fun a' => S [false, true] (fun a'' =>
        bell x (a', a) * bell y (a'', a) * (if (a', k) = (a'', k') then 1 else 0)))) (fun a _ => by
      apply S_congr; intro a' _; apply S_congr; intro a'' _; rw [hW m hm k k' a' a'' hk hk'])]
    by_cases hkk : k = k'
    · subst hkk
      rw [S_congr [false, true] _ (fun a => S [false, true] (fun a' => bell x (a', a) * bell y (a', a))) (fun a _ => by
        apply S_congr; intro a' _; cases a' <;> simp [S] <;> grind)]
      rw [bell_orth2]; by_cases hxy : x = y <;> simp [hxy]
    · rw [S_congr [false, true] _ (fun _ => 0) (fun a _ => by
        rw [S_congr [false, true] _ (fun _ => 0) (fun a' _ => by
          rw [S_congr [false, true] _ (fun _ => 0) (fun a'' _ => by simp [hkk]; grind)]; exact S_zero _)]; exact S_zero _)]
      simp [hkk]
  · intro x m hm b as
    obtain ⟨a, s⟩ := as
    simp only [Lf]; rw [Lap]
    have px : ∀ b'' : Bool × ρ, Px x (fun b' => f0 b' (a, s)) b'' = bell x (b''.1, a) * f2 b''.2 s := by
      intro b''; simp only [Px, f0]; cases a <;> simp [S] <;> grind
    rw [S_congr aL _ (fun b'' => S [false, true] (fun a' => bell x (a', a) * (K m b b'' * ((if b''.1 = a' then 1 else 0) * f2 b''.2 s))))
      (fun b'' _ => by rw [px, bell_split, S_mul_r_aux, ← S_mul]; apply S_congr; intro a' _; grind)]
    rw [S_comm]
    rw [S_congr [false, true] _ (fun a' => bell x (a', a) * S ks (fun k => c m k b * W m k a' s)) (fun a' _ => by
      rw [S_mul, carry m hm b a' s])]
    simp only [E]
    rw [S_congr [false, true] _ (fun a' => S ks (fun k => c m k b * (W m k a' s * bell x (a', a)))) (fun a' _ => by
      rw [← S_mul]; apply S_congr; intro k _; grind), S_comm]
    apply S_congr; intro k _; rw [S_mul]
/-! A link to a third side from any links: the count by room. -/
/-- The inner product of two tables on a list -/
def ip {δ : Type} (L : List δ) (x y : δ → F) : F := S L (fun d => x d * y d)
/-- **Parseval, with weights** (parseval_w): for tables c k every two at right angles, of sizes nu k, the size of a sum is the
sum of the sizes -/
theorem parseval_w {δ κ' : Type} [DecidableEq κ'] (L : List δ) (ks : List κ') (hks : ks.Nodup) (c : κ' → δ → F) (nu : κ' → F)
    (hc : ∀ k k', k ∈ ks → k' ∈ ks → S L (fun d => c k d * c k' d) = if k = k' then nu k else 0) (al : κ' → F) :
    S L (fun d => S ks (fun k => al k * c k d) * S ks (fun k => al k * c k d)) = S ks (fun k => nu k * (al k * al k)) := by
  rw [S_congr L _ (fun d => S ks (fun k => S ks (fun k' => al k * al k' * (c k d * c k' d)))) (fun d _ => by
    rw [S_prod]; apply S_congr; intro k _; apply S_congr; intro k' _; grind)]
  rw [S_comm]; apply S_congr; intro k hk
  rw [S_comm]
  rw [S_congr ks _ (fun k' => al k * al k' * (if k = k' then nu k else 0)) (fun k' hk' => by rw [S_mul, hc k k' hk hk'])]
  rw [S_only ks hks _ k hk (fun k' _ hne => by rw [if_neg (Ne.symm hne)]; grind)]; simp; grind
/-- **The trace count** (trace_count). A branch's tables, with weights nu k ≥ 0 and readings o k p against test tables p,
never take more than the start in any direction made of the test tables (where the start has sizes s p > 0). Then the
readings, each divided by the start's size, add up to at most the number of the branch's tables -/
theorem trace_count {ρ' κ' : Type} (Ps : List ρ') (s : ρ' → F) (hs : ∀ p, p ∈ Ps → 0 < s p)
    (ks : List κ') (nu : κ' → F) (hnu : ∀ k, k ∈ ks → 0 ≤ nu k) (o : κ' → ρ' → F)
    (hle : ∀ z : ρ' → F, S ks (fun k => nu k * (S Ps (fun p => z p * o k p) * S Ps (fun p => z p * o k p))) ≤
      S Ps (fun p => s p * (z p * z p))) :
    S ks (fun k => nu k * S Ps (fun p => o k p * o k p * (s p)⁻¹)) ≤ S ks (fun _ => 1) := by
  have sne : ∀ p, p ∈ Ps → s p ≠ 0 := fun p hp e => by have := hs p hp; rw [e] at this; exact Std.lt_irrefl this
  have i0 : ∀ p, p ∈ Ps → 0 ≤ (s p)⁻¹ := by
    intro p hp
    have m : s p * (s p)⁻¹ = 1 := Field.mul_inv_cancel (sne p hp)
    rcases Std.le_total (a := (s p)⁻¹) (b := 0) with c | c
    · have := OrderedRing.mul_le_mul_of_nonneg_left c (Std.le_of_lt (hs p hp)); have := OrderedRing.zero_lt_one (R := F); grind
    · exact c
  apply S_le; intro k hk
  let g := S Ps (fun p => o k p * o k p * (s p)⁻¹)
  let z : ρ' → F := fun p => o k p * (s p)⁻¹
  have lin : S Ps (fun p => z p * o k p) = g := by apply S_congr; intro p _; simp only [z]; grind
  have rhs : S Ps (fun p => s p * (z p * z p)) = g := by
    apply S_congr; intro p hp; simp only [z]; have := sne p hp; grind
  have h := hle z; rw [rhs] at h
  have g0 : 0 ≤ g := S_nonneg _ _ (fun p hp => OrderedRing.mul_nonneg (sq_nn _) (i0 p hp))
  have one : nu k * (g * g) ≤ g := by
    have := S_term ks (fun k => nu k * (S Ps (fun p => z p * o k p) * S Ps (fun p => z p * o k p)))
      (fun k hk => OrderedRing.mul_nonneg (hnu k hk) (sq_nn _)) k hk
    simp only [lin] at this; exact Std.le_trans this h
  show nu k * g ≤ 1
  by_cases gz : g = 0
  · rw [gz]; have := OrderedRing.zero_lt_one (R := F); grind
  · have gp : 0 < g := Std.lt_of_le_of_ne g0 (Ne.symm gz)
    apply cancel_pos _ _ g gp; grind
/-- **The support count** (support_count). If tables P p, every two at right angles and of size 1, with weights dd p > 0,
never take more than a fixed multiple of a start whose tables are e i (every two at right angles, size 1), then there are no
more of the P than of the e -/
theorem support_count {δ ι1 ρ' : Type} [DecidableEq ι1] [DecidableEq ρ'] (L : List δ) (is1 : List ι1) (his : is1.Nodup)
    (e : ι1 → δ → F) (he : ∀ i i', i ∈ is1 → i' ∈ is1 → S L (fun d => e i d * e i' d) = if i = i' then 1 else 0)
    (lam : ι1 → F) (Js : List ρ') (hJs : Js.Nodup) (P : ρ' → δ → F)
    (hP : ∀ p p', p ∈ Js → p' ∈ Js → S L (fun d => P p d * P p' d) = if p = p' then 1 else 0)
    (dd : ρ' → F) (hdd : ∀ p, p ∈ Js → 0 < dd p) (Cc : F)
    (hle : ∀ v : δ → F, S Js (fun p => dd p * (ip L (P p) v * ip L (P p) v)) ≤ Cc * S is1 (fun i => lam i * lam i * (ip L (e i) v * ip L (e i) v))) :
    S Js (fun _ => (1 : F)) ≤ S is1 (fun _ => (1 : F)) := by
  have sub : ∀ (g h : δ → F), S L (fun d => g d - h d) = S L g - S L h := by
    intro g h; have := S_add L g (fun d => - h d); have m := S_mul L (-1) h
    rw [S_congr L _ (fun d => g d + - h d) (fun d _ => by grind), this, S_congr L (fun d => - h d) (fun d => -1 * h d) (fun d _ => by grind), m]; grind
  have inspan : ∀ p, p ∈ Js → S is1 (fun i => ip L (e i) (P p) * ip L (e i) (P p)) = 1 := by
    intro p hp
    let co : ι1 → F := fun i => ip L (e i) (P p)
    let r : δ → F := fun d => P p d - S is1 (fun i => co i * e i d)
    have er : ∀ i, i ∈ is1 → ip L (e i) r = 0 := by
      intro i hi
      have : ip L (e i) r = S L (fun d => e i d * P p d - S is1 (fun i' => co i' * (e i d * e i' d))) := by
        unfold ip; apply S_congr; intro d _
        have : S is1 (fun i' => co i' * (e i d * e i' d)) = e i d * S is1 (fun i' => co i' * e i' d) := by
          rw [← S_mul]; apply S_congr; intro i' _; grind
        rw [this]; simp only [r]; grind
      rw [this, sub, S_comm, S_congr is1 _ (fun i' => co i' * (if i = i' then 1 else 0)) (fun i' hi' => by rw [S_mul, he i i' hi hi'])]
      rw [S_only is1 his _ i hi (fun i' _ hne => by rw [if_neg (Ne.symm hne)]; grind)]; simp only [co, ip, ite_true]; grind
    have h := hle r
    rw [S_congr is1 _ (fun _ => 0) (fun i hi => by rw [er i hi]; grind), S_zero] at h
    have hz : S Js (fun p => dd p * (ip L (P p) r * ip L (P p) r)) = 0 := by
      have := S_nonneg Js (fun p => dd p * (ip L (P p) r * ip L (P p) r)) (fun p hp => OrderedRing.mul_nonneg (Std.le_of_lt (hdd p hp)) (sq_nn _))
      grind
    have t := S_term Js (fun p => dd p * (ip L (P p) r * ip L (P p) r)) (fun p hp => OrderedRing.mul_nonneg (Std.le_of_lt (hdd p hp)) (sq_nn _)) p hp
    rw [hz] at t
    have pr0 : ip L (P p) r * ip L (P p) r = 0 := by
      have := hdd p hp
      have nn := sq_nn (ip L (P p) r)
      rcases Std.le_total (a := ip L (P p) r * ip L (P p) r) (b := 0) with c | c
      · exact Std.le_antisymm c nn
      · have := OrderedRing.mul_le_mul_of_nonneg_left c (Std.le_of_lt (hdd p hp))
        have m : dd p * (ip L (P p) r * ip L (P p) r) = 0 := Std.le_antisymm t (OrderedRing.mul_nonneg (Std.le_of_lt (hdd p hp)) nn)
        rcases Std.le_total (a := ip L (P p) r * ip L (P p) r) (b := 0) with d | d
        · exact Std.le_antisymm d nn
        · by_cases q : ip L (P p) r * ip L (P p) r = 0
          · exact q
          · have qp : 0 < ip L (P p) r * ip L (P p) r := Std.lt_of_le_of_ne d (Ne.symm q)
            have := OrderedRing.mul_pos (hdd p hp) qp; grind
    have pr : ip L (P p) r = 0 := by
      rcases Std.le_total (a := ip L (P p) r) (b := 0) with c | c <;>
      · by_cases q : ip L (P p) r = 0
        · exact q
        · have := sq_pos _ q; grind
    have : ip L (P p) r = 1 - S is1 (fun i => co i * co i) := by
      have : ip L (P p) r = S L (fun d => P p d * P p d - S is1 (fun i => co i * (e i d * P p d))) := by
        unfold ip; apply S_congr; intro d _
        have : S is1 (fun i => co i * (e i d * P p d)) = P p d * S is1 (fun i => co i * e i d) := by
          rw [← S_mul]; apply S_congr; intro i _; grind
        rw [this]; simp only [r]; grind
      rw [this, sub, hP p p hp hp, S_comm]; simp only [ite_true]; congr 1
      apply S_congr; intro i _; rw [S_mul]; simp only [co, ip]
    simp only [co] at this
    grind
  rw [S_congr Js _ (fun p => S is1 (fun i => ip L (e i) (P p) * ip L (e i) (P p))) (fun p hp => (inspan p hp).symm), S_comm]
  apply S_le; intro i hi
  have b := bessel L Js hJs P 1 OrderedRing.zero_lt_one hP (e i)
  rw [he i i hi hi] at b; simp only [ite_true] at b
  have : S Js (fun p => ip L (e i) (P p) * ip L (e i) (P p)) = S Js (fun p => S L (fun d => P p d * e i d) * S L (fun d => P p d * e i d)) := by
    apply S_congr; intro p _; simp only [ip]
    rw [S_congr L (fun d => e i d * P p d) (fun d => P p d * e i d) (fun d _ => by grind)]
  rw [this]; grind
/-- A reading of tables that adds up: the reading of a sum is the sum of the readings -/
def Additive {δ : Type} (Λ : (δ → F) → F) : Prop :=
  ∀ (ι : Type) (l : List ι) (t : ι → F) (X : ι → δ → F), Λ (fun x => S l (fun i => t i * X i x)) = S l (fun i => t i * Λ (X i))
/-- A weighted sum of values at points is a reading that adds up -/
theorem additive_eval {δ ε : Type} (L : List ε) (W : ε → F) (π : ε → δ) : Additive (fun x : δ → F => S L (fun d => W d * x (π d))) := by
  intro ι l t X
  show S L (fun d => W d * S l (fun i => t i * X i (π d))) = S l (fun i => t i * S L (fun d => W d * X i (π d)))
  rw [S_congr L _ (fun d => S l (fun i => t i * (W d * X i (π d)))) (fun d _ => by rw [← S_mul]; apply S_congr; intro i _; grind), S_comm]
  apply S_congr; intro i _; rw [S_mul]
/-- **No signalling, for any reading** (ns_any): summed over the messages, side 1's steps change no reading side 2 can make -/
theorem ns_any {β' δ : Type} (bL : List β') (ms : List μ) (K : μ → β' → β' → F) (κ : F)
    (hA : ∀ g : β' → F, S ms (fun m => S bL (fun b => S bL (fun b' => K m b b' * g b') * S bL (fun b' => K m b b' * g b'))) =
      κ * S bL (fun b => g b * g b))
    (f : β' → δ → F) (G : μ → β' → δ → F) (carry : ∀ m, m ∈ ms → ∀ b x, S bL (fun b' => K m b b' * f b' x) = G m b x)
    (Λ : (δ → F) → F) (hΛ : Additive Λ) :
    S ms (fun m => S bL (fun b => Λ (G m b) * Λ (G m b))) = κ * S bL (fun b => Λ (f b) * Λ (f b)) := by
  rw [← hA (fun b => Λ (f b))]
  apply S_congr; intro m hm; apply S_congr; intro b _
  have : G m b = fun x => S bL (fun b' => K m b b' * f b' x) := funext (fun x => (carry m hm b x).symm)
  rw [this, hΛ]
/-- An orthonormal family on a list without repeats has no more members than the list -/
theorem count_orth {δ κ' : Type} [DecidableEq δ] [DecidableEq κ'] (L : List δ) (hL : L.Nodup) (ks : List κ') (hks : ks.Nodup)
    (xi : κ' → δ → F) (hxi : ∀ k k', k ∈ ks → k' ∈ ks → S L (fun d => xi k d * xi k' d) = if k = k' then 1 else 0) :
    S ks (fun _ => (1 : F)) ≤ S L (fun _ => (1 : F)) := by
  rw [S_congr ks _ (fun k => S L (fun d => xi k d * xi k d)) (fun k hk => by rw [hxi k k hk hk]; simp), S_comm]
  apply S_le; intro d hd
  have b := bessel L ks hks xi 1 OrderedRing.zero_lt_one hxi (fun d' => if d' = d then 1 else 0)
  have pick : ∀ k, S L (fun d' => xi k d' * (if d' = d then 1 else 0)) = xi k d := by
    intro k; rw [S_only L hL _ d hd (fun d' _ hne => by rw [if_neg hne]; grind)]; simp; grind
  have one : S L (fun d' => (if d' = d then (1 : F) else 0) * (if d' = d then 1 else 0)) = 1 := by
    rw [S_only L hL _ d hd (fun d' _ hne => by rw [if_neg hne]; grind)]; simp; grind
  simp only [pick, one] at b; grind
theorem S_one_pairs {ι κ : Type} (l1 : List ι) (l2 : List κ) : S (prodL l1 l2) (fun _ => (1 : F)) = S l1 (fun _ => (1 : F)) * S l2 (fun _ => (1 : F)) := by
  simp only [prodL]; rw [S_pairs, S_prod]; apply S_congr; intro _ _; apply S_congr; intro _ _; grind
/-- **The marginal of a full link times anything** (marg_form): reading one part of the link (the part with frame P) with a table v, the size on
the other part is the sum, over the other part's frame, of the squared readings -/
theorem marg_form {αX γY LX LY : Type} [DecidableEq LY] (aL : List αX) (cL : List γY) (ls : List LX) (ls' : List LY) (hls' : ls'.Nodup)
    (P : Bool × LX → αX → F) (Q : Bool × LY → γY → F)
    (hQ : ∀ p p', p ∈ prodL [false, true] ls' → p' ∈ prodL [false, true] ls' → S cL (fun c => Q p c * Q p' c) = if p = p' then 1 else 0)
    (xi : LX × LY → F) (v : αX → F) :
    S cL (fun c => S aL (fun a => v a * S [false, true] (fun j => S ls (fun l => S ls' (fun l' => xi (l, l') * P (j, l) a * Q (j, l') c)))) *
      S aL (fun a => v a * S [false, true] (fun j => S ls (fun l => S ls' (fun l' => xi (l, l') * P (j, l) a * Q (j, l') c))))) =
    S (prodL [false, true] ls') (fun p => S ls (fun l => xi (l, p.2) * ip aL (P (p.1, l)) v) * S ls (fun l => xi (l, p.2) * ip aL (P (p.1, l)) v)) := by
  have hnd : (prodL [false, true] ls').Nodup := pairs_nodup [false, true] ls' (by decide) hls'
  have e : ∀ c, S aL (fun a => v a * S [false, true] (fun j => S ls (fun l => S ls' (fun l' => xi (l, l') * P (j, l) a * Q (j, l') c)))) =
      S (prodL [false, true] ls') (fun p => S ls (fun l => xi (l, p.2) * ip aL (P (p.1, l)) v) * Q p c) := by
    intro c; simp only [prodL]; rw [S_pairs]
    rw [S_congr aL _ (fun a => S [false, true] (fun j => S ls (fun l => S ls' (fun l' => v a * (xi (l, l') * P (j, l) a * Q (j, l') c))))) (fun a _ => by
      rw [← S_mul]; apply S_congr; intro j _; rw [← S_mul]; apply S_congr; intro l _; rw [← S_mul])]
    rw [S_comm]; apply S_congr; intro j _
    rw [S_comm, S_congr ls _ (fun l => S ls' (fun l' => S aL (fun a => v a * (xi (l, l') * P (j, l) a * Q (j, l') c)))) (fun l _ => S_comm _ _ _)]
    rw [S_comm]; apply S_congr; intro l' _
    rw [S_mul_r_aux]; apply S_congr; intro l _
    have : S aL (fun a => v a * (xi (l, l') * P (j, l) a * Q (j, l') c)) = S aL (fun a => (xi (l, l') * Q (j, l') c) * (P (j, l) a * v a)) :=
      S_congr aL _ _ (fun a _ => by grind)
    rw [this, S_mul]; simp only [ip]; grind
  rw [S_congr cL _ _ (fun c _ => by rw [e c])]
  exact parseval_w cL (prodL [false, true] ls') hnd Q (fun _ => 1) hQ _ |>.trans (by apply S_congr; intro p _; grind)
/-- **The weights of the other part** (diag_form): with the leftover's weights on one part's frame every two apart (dA), the
readings of the marginal add up to dA times the squared readings -/
theorem diag_form {κ' LX LY : Type} [DecidableEq LX] (ks : List κ') (ls : List LX) (hls : ls.Nodup) (ls' : List LY)
    (nu : κ' → F) (xi : κ' → LX × LY → F) (dA : LX → F)
    (hDA : ∀ l l1, l ∈ ls → l1 ∈ ls → S ks (fun k => nu k * S ls' (fun l' => xi k (l, l') * xi k (l1, l'))) = if l = l1 then dA l else 0)
    (pv : Bool × LX → F) :
    S ks (fun k => nu k * S (prodL [false, true] ls') (fun p => S ls (fun l => xi k (l, p.2) * pv (p.1, l)) * S ls (fun l => xi k (l, p.2) * pv (p.1, l)))) =
    S (prodL [false, true] ls) (fun p => dA p.2 * (pv p * pv p)) := by
  simp only [prodL]; rw [S_pairs]
  -- expand each square, push nu k inside
  rw [S_congr ks _ (fun k => S [false, true] (fun j => S ls' (fun l' => S ls (fun l => S ls (fun l1 =>
      nu k * (xi k (l, l') * xi k (l1, l')) * (pv (j, l) * pv (j, l1))))))) (fun k _ => by
    rw [S_pairs, ← S_mul]; apply S_congr; intro j _; rw [← S_mul]; apply S_congr; intro l' _
    rw [S_prod, ← S_mul]; apply S_congr; intro l _; rw [← S_mul]; apply S_congr; intro l1 _; grind)]
  rw [S_comm]; apply S_congr; intro j _
  -- bring the two sums over ls outside
  rw [S_congr ks _ (fun k => S ls (fun l => S ls (fun l1 => S ls' (fun l' => nu k * (xi k (l, l') * xi k (l1, l')) * (pv (j, l) * pv (j, l1)))))) (fun k _ => by
    rw [S_comm]; apply S_congr; intro l _; rw [S_comm])]
  rw [S_comm]; apply S_congr; intro l hl; rw [S_comm]
  rw [S_congr ls _ (fun l1 => (pv (j, l) * pv (j, l1)) * (if l = l1 then dA l else 0)) (fun l1 hl1 => by
    rw [← hDA l l1 hl hl1, ← S_mul]; apply S_congr; intro k _
    rw [← S_mul_r_aux, S_mul]; grind)]
  rw [S_only ls hls _ l hl (fun l1 _ hne => by rw [if_neg (Ne.symm hne)]; grind)]; simp; grind
theorem S_filter {ι : Type} (l : List ι) (p : ι → Bool) (g : ι → F) (h0 : ∀ i, i ∈ l → p i = false → g i = 0) :
    S l g = S (l.filter p) g := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    have ih' := ih (fun j hj => h0 j (List.mem_cons_of_mem i hj))
    by_cases hp : p i = true
    · simp only [List.filter_cons, hp, ite_true, S, ih']
    · have : p i = false := by simpa using hp
      simp only [List.filter_cons, this, S, ih', h0 i List.mem_cons_self this]; grind
theorem mem_prodL {ι κ : Type} (l1 : List ι) (l2 : List κ) (p : ι × κ) : p ∈ prodL l1 l2 ↔ p.1 ∈ l1 ∧ p.2 ∈ l2 := by
  obtain ⟨a, b⟩ := p; simp [prodL, List.mem_flatMap, List.mem_map]
theorem prod_orth {ι κ β1 β2 : Type} [DecidableEq ι] [DecidableEq κ] (b1L : List β1) (b2L : List β2) (is1 : List ι) (is2 : List κ)
    (u : ι → β1 → F) (hu : ∀ i i', i ∈ is1 → i' ∈ is1 → S b1L (fun b => u i b * u i' b) = if i = i' then 1 else 0)
    (v : κ → β2 → F) (hv : ∀ i i', i ∈ is2 → i' ∈ is2 → S b2L (fun b => v i b * v i' b) = if i = i' then 1 else 0) :
    ∀ p p', p ∈ prodL is1 is2 → p' ∈ prodL is1 is2 →
      S (prodL b1L b2L) (fun b => (u p.1 b.1 * v p.2 b.2) * (u p'.1 b.1 * v p'.2 b.2)) = if p = p' then 1 else 0 := by
  intro p p' hp hp'
  rw [mem_prodL] at hp hp'
  simp only [prodL]; rw [S_pairs]
  rw [S_congr b1L _ (fun b1 => (u p.1 b1 * u p'.1 b1) * S b2L (fun b2 => v p.2 b2 * v p'.2 b2)) (fun b1 _ => by
    rw [← S_mul]; apply S_congr; intro b2 _; grind)]
  rw [← S_mul_r_aux, hu _ _ hp.1 hp'.1, hv _ _ hp.2 hp'.2]
  obtain ⟨a, b⟩ := p; obtain ⟨a', b'⟩ := p'
  by_cases h1 : a = a' <;> by_cases h2 : b = b' <;> simp [h1, h2] <;> grind
open Classical in
/-- **A link to a third side needs two message bits, from any links** (third_side_any). Side 1 is B, with two parts; side 2
is A and C together. The start: any state between A and B's first part (in Schmidt form, amounts la), times any state between
B's second part and C (amounts mu); so A and C share nothing at the start, and the A–B and B–C links may be partial. B does
any steps, one map per message, that together keep the weight. The protocol makes a full A–C link: every branch, before the
fix-ups of A and C (each on its own side), is a full link between a two-valued part of A and one of C (frames P on
A, Q on C: A's end is the two-valued part j of the frame P, and C's of Q), times any leftover shared by B and the rest of A and C (weights nu k, tables xi k, marginal weights dA, dC > 0 on
the frames). Then there are at least four messages. The reason is room: read from B, side 2's start fills a product of
rank(A part) × rank(C part); summed over messages B's steps change nothing side 2 can read; and each branch, holding a full
link, fills at most a quarter of that product. The count is of messages whose branch happens (some leftover weight not zero) -/
theorem third_side_any {αA γC β1 β2 ι1 ι2 LA LC κ' : Type} [DecidableEq ι1] [DecidableEq ι2] [DecidableEq LA] [DecidableEq LC]
    [DecidableEq κ'] (aL : List αA) (cL : List γC) (b1L : List β1) (b2L : List β2) (ms : List μ)
    (is1 : List ι1) (h1 : is1.Nodup) (n1 : is1 ≠ []) (e : ι1 → αA → F)
    (he : ∀ i i', i ∈ is1 → i' ∈ is1 → S aL (fun a => e i a * e i' a) = if i = i' then 1 else 0)
    (u : ι1 → β1 → F) (hu : ∀ i i', i ∈ is1 → i' ∈ is1 → S b1L (fun b => u i b * u i' b) = if i = i' then 1 else 0)
    (la : ι1 → F) (hla : ∀ i, i ∈ is1 → la i ≠ 0)
    (is2 : List ι2) (h2 : is2.Nodup) (n2 : is2 ≠ []) (fC : ι2 → γC → F)
    (hf : ∀ i i', i ∈ is2 → i' ∈ is2 → S cL (fun c => fC i c * fC i' c) = if i = i' then 1 else 0)
    (v : ι2 → β2 → F) (hv : ∀ i i', i ∈ is2 → i' ∈ is2 → S b2L (fun b => v i b * v i' b) = if i = i' then 1 else 0)
    (mu : ι2 → F) (hmu : ∀ i, i ∈ is2 → mu i ≠ 0)
    (K : μ → β1 × β2 → β1 × β2 → F) (κ : F) (hκ : 0 < κ)
    (hA : ∀ g : β1 × β2 → F, S ms (fun m => S (prodL b1L b2L) (fun b => S (prodL b1L b2L) (fun b' => K m b b' * g b') *
      S (prodL b1L b2L) (fun b' => K m b b' * g b'))) = κ * S (prodL b1L b2L) (fun b => g b * g b))
    (ks : μ → List κ') (hks : ∀ m, (ks m).Nodup) (ls : μ → List LA) (hls : ∀ m, (ls m).Nodup)
    (ls' : μ → List LC) (hls' : ∀ m, (ls' m).Nodup)
    (P : μ → Bool × LA → αA → F) (hP : ∀ m p p', p ∈ prodL [false, true] (ls m) → p' ∈ prodL [false, true] (ls m) →
      S aL (fun a => P m p a * P m p' a) = if p = p' then 1 else 0)
    (Q : μ → Bool × LC → γC → F) (hQ : ∀ m p p', p ∈ prodL [false, true] (ls' m) → p' ∈ prodL [false, true] (ls' m) →
      S cL (fun c => Q m p c * Q m p' c) = if p = p' then 1 else 0)
    (c : μ → κ' → β1 × β2 → F) (nu : μ → κ' → F)
    (hc : ∀ m k k', k ∈ ks m → k' ∈ ks m → S (prodL b1L b2L) (fun b => c m k b * c m k' b) = if k = k' then nu m k else 0)
    (xi : μ → κ' → LA × LC → F)
    (hxi : ∀ m k k', k ∈ ks m → k' ∈ ks m → S (prodL (ls m) (ls' m)) (fun x => xi m k x * xi m k' x) = if k = k' then 1 else 0)
    (dA : μ → LA → F) (hdA : ∀ m l, l ∈ ls m → 0 < dA m l)
    (hDA : ∀ m l l1, l ∈ ls m → l1 ∈ ls m →
      S (ks m) (fun k => nu m k * S (ls' m) (fun l' => xi m k (l, l') * xi m k (l1, l'))) = if l = l1 then dA m l else 0)
    (dC : μ → LC → F) (hdC : ∀ m l', l' ∈ ls' m → 0 < dC m l')
    (hDC : ∀ m l' l1', l' ∈ ls' m → l1' ∈ ls' m →
      S (ks m) (fun k => nu m k * S (ls m) (fun l => xi m k (l, l') * xi m k (l, l1'))) = if l' = l1' then dC m l' else 0)
    (carry : ∀ m, m ∈ ms → ∀ (b : β1 × β2) (x : αA × γC), S (prodL b1L b2L) (fun b' => K m b b' *
      (S is1 (fun i => la i * u i b'.1 * e i x.1) * S is2 (fun i => mu i * v i b'.2 * fC i x.2))) =
      S (ks m) (fun k => c m k b * S [false, true] (fun j => S (ls m) (fun l => S (ls' m) (fun l' =>
        xi m k (l, l') * P m (j, l) x.1 * Q m (j, l') x.2))))) :
    4 ≤ (ms.filter (fun m => decide (∃ k, k ∈ ks m ∧ nu m k ≠ 0))).length := by
  -- names
  let bL := prodL b1L b2L
  let xL := prodL aL cL
  let g : β1 → αA → F := fun b1 a => S is1 (fun i => la i * u i b1 * e i a)
  let h : β2 → γC → F := fun b2 c' => S is2 (fun i => mu i * v i b2 * fC i c')
  let f : β1 × β2 → αA × γC → F := fun b x => g b.1 x.1 * h b.2 x.2
  let w : μ → κ' → αA × γC → F := fun m k x => S [false, true] (fun j => S (ls m) (fun l => S (ls' m) (fun l' =>
    xi m k (l, l') * P m (j, l) x.1 * Q m (j, l') x.2)))
  let G : μ → β1 × β2 → αA × γC → F := fun m b x => S (ks m) (fun k => c m k b * w m k x)
  have nu0 : ∀ m k, k ∈ ks m → 0 ≤ nu m k := by
    intro m k hk; have := hc m k k hk hk; simp only [ite_true] at this; rw [← this]; exact S_nonneg _ _ (fun b _ => sq_nn (c m k b))
  -- each branch, read any way that adds up
  have TF : ∀ Λ : (αA × γC → F) → F, Additive Λ → ∀ m, S bL (fun b => Λ (G m b) * Λ (G m b)) =
      S (ks m) (fun k => nu m k * (Λ (w m k) * Λ (w m k))) := by
    intro Λ hΛ m
    have e1 : ∀ b, Λ (G m b) = S (ks m) (fun k => Λ (w m k) * c m k b) := by
      intro b; have := hΛ κ' (ks m) (fun k => c m k b) (w m); simp only [G]; rw [this]; apply S_congr; intro k _; grind
    rw [S_congr bL _ _ (fun b _ => by rw [e1 b])]
    exact parseval_w bL (ks m) (hks m) (c m) (nu m) (hc m) (fun k => Λ (w m k))
  have NS : ∀ Λ : (αA × γC → F) → F, Additive Λ →
      S ms (fun m => S bL (fun b => Λ (G m b) * Λ (G m b))) = κ * S bL (fun b => Λ (f b) * Λ (f b)) :=
    fun Λ hΛ => ns_any bL ms K κ hA f G (fun m hm b x => carry m hm b x) Λ hΛ
  have Le2 : ∀ Λ : (αA × γC → F) → F, Additive Λ → ∀ m, m ∈ ms →
      S (ks m) (fun k => nu m k * (Λ (w m k) * Λ (w m k))) ≤ κ * S bL (fun b => Λ (f b) * Λ (f b)) := by
    intro Λ hΛ m hm; rw [← TF Λ hΛ m, ← NS Λ hΛ]
    exact S_term ms (fun m => S bL (fun b => Λ (G m b) * Λ (G m b))) (fun m _ => S_nonneg bL _ (fun b _ => sq_nn (Λ (G m b)))) m hm
  -- the start, read on the test tables E p = e i ⊗ fC i'
  let Ps := prodL is1 is2
  have hPs : Ps.Nodup := pairs_nodup is1 is2 h1 h2
  let E : ι1 × ι2 → αA × γC → F := fun p x => e p.1 x.1 * fC p.2 x.2
  let U : ι1 × ι2 → β1 × β2 → F := fun p b => u p.1 b.1 * v p.2 b.2
  have hU := prod_orth b1L b2L is1 is2 u hu v hv
  have ge : ∀ i, i ∈ is1 → ∀ b1, S aL (fun a => e i a * g b1 a) = la i * u i b1 := by
    intro i hi b1; simp only [g]
    rw [S_congr aL _ (fun a => S is1 (fun k => la k * u k b1 * (e i a * e k a))) (fun a _ => by
      rw [← S_mul]; apply S_congr; intro k _; grind), S_comm]
    rw [S_congr is1 _ (fun k => la k * u k b1 * (if i = k then 1 else 0)) (fun k hk => by rw [S_mul, he i k hi hk])]
    rw [S_only is1 h1 _ i hi (fun k _ hne => by rw [if_neg (Ne.symm hne)]; grind)]; simp; grind
  have hfc : ∀ i, i ∈ is2 → ∀ b2, S cL (fun c' => fC i c' * h b2 c') = mu i * v i b2 := by
    intro i hi b2; simp only [h]
    rw [S_congr cL _ (fun c' => S is2 (fun k => mu k * v k b2 * (fC i c' * fC k c'))) (fun c' _ => by
      rw [← S_mul]; apply S_congr; intro k _; grind), S_comm]
    rw [S_congr is2 _ (fun k => mu k * v k b2 * (if i = k then 1 else 0)) (fun k hk => by rw [S_mul, hf i k hi hk])]
    rw [S_only is2 h2 _ i hi (fun k _ hne => by rw [if_neg (Ne.symm hne)]; grind)]; simp; grind
  have Ef : ∀ p, p ∈ Ps → ∀ b, S xL (fun x => E p x * f b x) = (la p.1 * mu p.2) * U p b := by
    intro p hp b; rw [mem_prodL] at hp
    simp only [xL, prodL]; rw [S_pairs]
    rw [S_congr aL _ (fun a => (e p.1 a * g b.1 a) * S cL (fun c' => fC p.2 c' * h b.2 c')) (fun a _ => by
      rw [← S_mul]; apply S_congr; intro c' _; simp only [E, f]; grind)]
    rw [← S_mul_r_aux, ge p.1 hp.1, hfc p.2 hp.2]; simp only [U]; grind
  -- readings
  let o : μ → κ' → ι1 × ι2 → F := fun m k p => S xL (fun x => E p x * w m k x)
  let Lz : (ι1 × ι2 → F) → (αA × γC → F) → F := fun z X => S xL (fun x => S Ps (fun p => z p * E p x) * X x)
  have Lz_add : ∀ z, Additive (Lz z) := fun z => additive_eval xL (fun x => S Ps (fun p => z p * E p x)) id
  have Lz_lin : ∀ z X, Lz z X = S Ps (fun p => z p * S xL (fun x => E p x * X x)) := by
    intro z X; simp only [Lz]
    rw [S_congr xL _ (fun x => S Ps (fun p => z p * (E p x * X x))) (fun x _ => by rw [S_mul_r_aux]; apply S_congr; intro p _; grind), S_comm]
    apply S_congr; intro p _; rw [S_mul]
  have Rz : ∀ z, S bL (fun b => Lz z (f b) * Lz z (f b)) = S Ps (fun p => (la p.1 * mu p.2) * (la p.1 * mu p.2) * (z p * z p)) := by
    intro z
    rw [S_congr bL _ (fun b => S Ps (fun p => (z p * (la p.1 * mu p.2)) * U p b) * S Ps (fun p => (z p * (la p.1 * mu p.2)) * U p b)) (fun b _ => by
      rw [Lz_lin, S_congr Ps _ (fun p => (z p * (la p.1 * mu p.2)) * U p b) (fun p hp => by rw [Ef p hp b]; grind)])]
    rw [parseval_w bL Ps hPs U (fun _ => 1) hU (fun p => z p * (la p.1 * mu p.2))]
    apply S_congr; intro p _; grind
  let s' : ι1 × ι2 → F := fun p => κ * ((la p.1 * mu p.2) * (la p.1 * mu p.2))
  have hs' : ∀ p, p ∈ Ps → 0 < s' p := by
    intro p hp; rw [mem_prodL] at hp
    have : la p.1 * mu p.2 ≠ 0 := by
      intro z; have a1 := hla _ hp.1; have a2 := hmu _ hp.2
      have := Field.mul_inv_cancel a1; have := Field.mul_inv_cancel a2; grind
    exact OrderedRing.mul_pos hκ (sq_pos _ this)
  -- the trace count in each branch
  let tr : μ → F := fun m => S (ks m) (fun k => nu m k * S Ps (fun p => o m k p * o m k p * (s' p)⁻¹))
  have trle : ∀ m, m ∈ ms → tr m ≤ S (ks m) (fun _ => 1) := by
    intro m hm
    refine trace_count Ps s' hs' (ks m) (nu m) (nu0 m) (o m) (fun z => ?_)
    have := Le2 (Lz z) (Lz_add z) m hm
    rw [Rz z] at this
    have e2 : ∀ k, Lz z (w m k) = S Ps (fun p => z p * o m k p) := fun k => Lz_lin z (w m k)
    simp only [e2] at this
    refine Std.le_trans this (Std.le_of_eq ?_)
    rw [← S_mul]; apply S_congr; intro p _; simp only [s']; grind
  -- summed over the messages, the readings give the number of test tables
  have trsum : S ms tr = S Ps (fun _ => (1 : F)) := by
    simp only [tr]
    rw [S_congr ms _ (fun m => S Ps (fun p => (s' p)⁻¹ * S (ks m) (fun k => nu m k * (o m k p * o m k p)))) (fun m _ => by
      rw [S_congr (ks m) _ (fun k => S Ps (fun p => (s' p)⁻¹ * (nu m k * (o m k p * o m k p)))) (fun k _ => by
        rw [← S_mul]; apply S_congr; intro p _; grind), S_comm]
      apply S_congr; intro p _; rw [S_mul])]
    rw [S_comm]; apply S_congr; intro p hp
    rw [S_mul]
    have hLp := additive_eval xL (E p) id
    have rd : ∀ m, S (ks m) (fun k => nu m k * (o m k p * o m k p)) =
        S bL (fun b => (fun X : αA × γC → F => S xL (fun d => E p d * X (id d))) (G m b) *
          (fun X : αA × γC → F => S xL (fun d => E p d * X (id d))) (G m b)) := fun m => (TF _ hLp m).symm
    rw [S_congr ms _ _ (fun m _ => rd m), NS _ hLp]
    rw [S_congr bL _ (fun b => ((la p.1 * mu p.2) * (la p.1 * mu p.2)) * (U p b * U p b)) (fun b _ => by
      show S xL (fun x => E p x * f b x) * S xL (fun x => E p x * f b x) = _
      rw [Ef p hp b]; grind), S_mul, hU p p hp hp]
    simp only [ite_true, s']
    have := hs' p hp; simp only [s'] at this
    have ne : κ * ((la p.1 * mu p.2) * (la p.1 * mu p.2)) ≠ 0 := fun z => by rw [z] at this; exact Std.lt_irrefl this
    have := Field.mul_inv_cancel ne; grind
  -- room on A: the frame of A's end and the rest of A in a branch fit inside the A part of the start
  have roomA : ∀ m, m ∈ ms → S (prodL [false, true] (ls m)) (fun _ => (1 : F)) ≤ S is1 (fun _ => (1 : F)) := by
    intro m hm
    let Hn : F := S b2L (fun b2 => S cL (fun c' => h b2 c' * h b2 c'))
    refine support_count aL is1 h1 e he la (prodL [false, true] (ls m)) (pairs_nodup _ _ (by decide) (hls m)) (P m) (hP m)
      (fun p => dA m p.2) (fun p hp => hdA m p.2 ((mem_prodL _ _ p).1 hp).2) (κ * Hn) (fun vv => ?_)
    let Lc : γC → (αA × γC → F) → F := fun c0 X => S aL (fun a => vv a * X ((fun a => (a, c0)) a))
    have each := fun c0 => Le2 (Lc c0) (additive_eval aL vv (fun a => (a, c0))) m hm
    have tot : S cL (fun c0 => S (ks m) (fun k => nu m k * (Lc c0 (w m k) * Lc c0 (w m k)))) ≤
        S cL (fun c0 => κ * S bL (fun b => Lc c0 (f b) * Lc c0 (f b))) := S_le cL _ _ (fun c0 _ => each c0)
    have lhs : S cL (fun c0 => S (ks m) (fun k => nu m k * (Lc c0 (w m k) * Lc c0 (w m k)))) =
        S (prodL [false, true] (ls m)) (fun p => dA m p.2 * (ip aL (P m p) vv * ip aL (P m p) vv)) := by
      rw [S_comm, S_congr (ks m) _ (fun k => nu m k * S (prodL [false, true] (ls' m)) (fun p =>
          S (ls m) (fun l => xi m k (l, p.2) * ip aL (P m (p.1, l)) vv) * S (ls m) (fun l => xi m k (l, p.2) * ip aL (P m (p.1, l)) vv))) (fun k _ => by
        rw [S_mul, ← marg_form aL cL (ls m) (ls' m) (hls' m) (P m) (Q m) (hQ m) (xi m k) vv])]
      exact diag_form (ks m) (ls m) (hls m) (ls' m) (nu m) (xi m) (dA m) (hDA m) (fun q => ip aL (P m q) vv)
    have rhs : S cL (fun c0 => κ * S bL (fun b => Lc c0 (f b) * Lc c0 (f b))) =
        κ * Hn * S is1 (fun i => la i * la i * (ip aL (e i) vv * ip aL (e i) vv)) := by
      let X : β1 → F := fun b1 => S is1 (fun i => (la i * ip aL (e i) vv) * u i b1)
      have gx : ∀ b1, S aL (fun a => vv a * g b1 a) = X b1 := by
        intro b1; simp only [g, X, ip]
        rw [S_congr aL _ (fun a => S is1 (fun i => la i * u i b1 * (e i a * vv a))) (fun a _ => by
          rw [← S_mul]; apply S_congr; intro i _; grind), S_comm]
        apply S_congr; intro i _; rw [S_mul]; grind
      have lf : ∀ c0 b, Lc c0 (f b) = h b.2 c0 * X b.1 := by
        intro c0 b; show S aL (fun a => vv a * (g b.1 a * h b.2 c0)) = _
        rw [← gx, ← S_mul]; apply S_congr; intro a _; grind
      have px : S b1L (fun b1 => X b1 * X b1) = S is1 (fun i => la i * la i * (ip aL (e i) vv * ip aL (e i) vv)) := by
        rw [parseval_w b1L is1 h1 u (fun _ => 1) hu (fun i => la i * ip aL (e i) vv)]; apply S_congr; intro i _; grind
      rw [S_congr cL _ (fun c0 => κ * S b1L (fun b1 => S b2L (fun b2 => (h b2 c0 * h b2 c0) * (X b1 * X b1)))) (fun c0 _ => by
        simp only [bL, prodL]; rw [S_pairs]; congr 1; apply S_congr; intro b1 _; apply S_congr; intro b2 _; rw [lf]; grind)]
      rw [S_mul, S_comm, ← px]
      simp only [Hn]
      rw [show κ * S b1L (fun b1 => S cL (fun c0 => S b2L (fun b2 => h b2 c0 * h b2 c0 * (X b1 * X b1)))) =
          κ * (S b1L (fun b1 => X b1 * X b1) * S b2L (fun b2 => S cL (fun c' => h b2 c' * h b2 c'))) by
        congr 1; rw [S_mul_r_aux]; apply S_congr; intro b1 _
        generalize X b1 * X b1 = Y
        rw [S_comm, ← S_mul]; apply S_congr; intro b2 _
        rw [← S_mul]; apply S_congr; intro c' _; grind]
      grind
    rw [lhs] at tot; rw [rhs] at tot; exact tot
  -- room on C, the same with the sides' parts exchanged
  have roomC : ∀ m, m ∈ ms → S (prodL [false, true] (ls' m)) (fun _ => (1 : F)) ≤ S is2 (fun _ => (1 : F)) := by
    intro m hm
    let Hn' : F := S b1L (fun b1 => S aL (fun a => g b1 a * g b1 a))
    refine support_count cL is2 h2 fC hf mu (prodL [false, true] (ls' m)) (pairs_nodup _ _ (by decide) (hls' m)) (Q m) (hQ m)
      (fun p => dC m p.2) (fun p hp => hdC m p.2 ((mem_prodL _ _ p).1 hp).2) (κ * Hn') (fun vv => ?_)
    let La : αA → (αA × γC → F) → F := fun a0 X => S cL (fun c' => vv c' * X ((fun c' => (a0, c')) c'))
    have each := fun a0 => Le2 (La a0) (additive_eval cL vv (fun c' => (a0, c'))) m hm
    have tot : S aL (fun a0 => S (ks m) (fun k => nu m k * (La a0 (w m k) * La a0 (w m k)))) ≤
        S aL (fun a0 => κ * S bL (fun b => La a0 (f b) * La a0 (f b))) := S_le aL _ _ (fun a0 _ => each a0)
    have sw : ∀ k a0, La a0 (w m k) = S cL (fun c' => vv c' * S [false, true] (fun j => S (ls' m) (fun l => S (ls m) (fun l' =>
        (fun x : LC × LA => xi m k (x.2, x.1)) (l, l') * Q m (j, l) c' * P m (j, l') a0)))) := by
      intro k a0; apply S_congr; intro c' _; congr 1; apply S_congr; intro j _; rw [S_comm]
      apply S_congr; intro l _; apply S_congr; intro l' _; grind
    have lhs : S aL (fun a0 => S (ks m) (fun k => nu m k * (La a0 (w m k) * La a0 (w m k)))) =
        S (prodL [false, true] (ls' m)) (fun p => dC m p.2 * (ip cL (Q m p) vv * ip cL (Q m p) vv)) := by
      rw [S_comm, S_congr (ks m) _ (fun k => nu m k * S (prodL [false, true] (ls m)) (fun p =>
          S (ls' m) (fun l => (fun x : LC × LA => xi m k (x.2, x.1)) (l, p.2) * ip cL (Q m (p.1, l)) vv) *
          S (ls' m) (fun l => (fun x : LC × LA => xi m k (x.2, x.1)) (l, p.2) * ip cL (Q m (p.1, l)) vv))) (fun k _ => by
        rw [S_mul, ← marg_form cL aL (ls' m) (ls m) (hls m) (Q m) (P m) (hP m) (fun x => xi m k (x.2, x.1)) vv]
        congr 1; apply S_congr; intro a0 _; rw [sw k a0])]
      exact diag_form (ks m) (ls' m) (hls' m) (ls m) (nu m) (fun k x => xi m k (x.2, x.1)) (dC m) (hDC m) (fun q => ip cL (Q m q) vv)
    have rhs : S aL (fun a0 => κ * S bL (fun b => La a0 (f b) * La a0 (f b))) =
        κ * Hn' * S is2 (fun i => mu i * mu i * (ip cL (fC i) vv * ip cL (fC i) vv)) := by
      let Y : β2 → F := fun b2 => S is2 (fun i => (mu i * ip cL (fC i) vv) * v i b2)
      have hy : ∀ b2, S cL (fun c' => vv c' * h b2 c') = Y b2 := by
        intro b2; simp only [h, Y, ip]
        rw [S_congr cL _ (fun c' => S is2 (fun i => mu i * v i b2 * (fC i c' * vv c'))) (fun c' _ => by
          rw [← S_mul]; apply S_congr; intro i _; grind), S_comm]
        apply S_congr; intro i _; rw [S_mul]; grind
      have lf : ∀ a0 b, La a0 (f b) = g b.1 a0 * Y b.2 := by
        intro a0 b; show S cL (fun c' => vv c' * (g b.1 a0 * h b.2 c')) = _
        rw [← hy, ← S_mul]; apply S_congr; intro c' _; grind
      have py : S b2L (fun b2 => Y b2 * Y b2) = S is2 (fun i => mu i * mu i * (ip cL (fC i) vv * ip cL (fC i) vv)) := by
        rw [parseval_w b2L is2 h2 v (fun _ => 1) hv (fun i => mu i * ip cL (fC i) vv)]; apply S_congr; intro i _; grind
      rw [S_congr aL _ (fun a0 => κ * S b1L (fun b1 => S b2L (fun b2 => (g b1 a0 * g b1 a0) * (Y b2 * Y b2)))) (fun a0 _ => by
        simp only [bL, prodL]; rw [S_pairs]; congr 1; apply S_congr; intro b1 _; apply S_congr; intro b2 _; rw [lf]; grind)]
      rw [S_mul, S_comm, ← py]
      simp only [Hn']
      rw [show κ * S b1L (fun b1 => S aL (fun a0 => S b2L (fun b2 => g b1 a0 * g b1 a0 * (Y b2 * Y b2)))) =
          κ * (S b1L (fun b1 => S aL (fun a => g b1 a * g b1 a)) * S b2L (fun b2 => Y b2 * Y b2)) by
        congr 1; rw [S_mul_r_aux]; apply S_congr; intro b1 _; rw [S_mul_r_aux]; apply S_congr; intro a0 _
        generalize g b1 a0 * g b1 a0 = Z
        rw [← S_mul]]
      grind
    rw [lhs] at tot; rw [rhs] at tot; exact tot
  -- the count
  have pos1 : ∀ {ι : Type} (l : List ι), l ≠ [] → (0 : F) < S l (fun _ => (1 : F)) := by
    intro ι l hl
    cases l with
    | nil => exact absurd rfl hl
    | cons i l => simp only [S]; have := S_nonneg l (fun _ => (1 : F)) (fun _ _ => Std.le_of_lt OrderedRing.zero_lt_one); have := OrderedRing.zero_lt_one (R := F); grind
  have nn : ∀ {ι : Type} (l : List ι), (0 : F) ≤ S l (fun _ => (1 : F)) := fun l => S_nonneg l _ (fun _ _ => Std.le_of_lt OrderedRing.zero_lt_one)
  have two : ∀ {ι : Type} (l : List ι), S (prodL [false, true] l) (fun _ => (1 : F)) = 2 * S l (fun _ => (1 : F)) := by
    intro ι l; rw [S_one_pairs]; simp [S]; grind
  let N : F := S is1 (fun _ => (1 : F)) * S is2 (fun _ => (1 : F))
  have Npos : 0 < N := OrderedRing.mul_pos (pos1 is1 n1) (pos1 is2 n2)
  have per : ∀ m, m ∈ ms → 4 * tr m ≤ N := by
    intro m hm
    have t1 := trle m hm
    have t2 : S (ks m) (fun _ => (1 : F)) ≤ S (ls m) (fun _ => (1 : F)) * S (ls' m) (fun _ => (1 : F)) := by
      rw [← S_one_pairs]; exact count_orth (prodL (ls m) (ls' m)) (pairs_nodup _ _ (hls m) (hls' m)) (ks m) (hks m) (xi m) (hxi m)
    have rA := roomA m hm; rw [two] at rA
    have rC := roomC m hm; rw [two] at rC
    have A0 := nn (ls m); have C0 := nn (ls' m)
    have m1 := OrderedRing.mul_le_mul_of_nonneg_right rA (Std.le_trans (OrderedRing.mul_nonneg (Std.le_of_lt two_pos) C0) rC)
    have m2 := OrderedRing.mul_le_mul_of_nonneg_left rC (OrderedRing.mul_nonneg (Std.le_of_lt two_pos) A0)
    simp only [N]; grind
  let ms' := ms.filter (fun m => decide (∃ k, k ∈ ks m ∧ nu m k ≠ 0))
  have sumN : S ms' tr = N := by
    rw [← S_filter ms _ tr (fun m _ hp => by
      have : ¬ ∃ k, k ∈ ks m ∧ nu m k ≠ 0 := by simpa using hp
      simp only [tr]; rw [S_congr (ks m) _ (fun _ => 0) (fun k hk => by
        have : nu m k = 0 := Classical.byContradiction (fun q => this ⟨k, hk, q⟩)
        rw [this]; grind)]; exact S_zero _), trsum]
    simp only [Ps, N]; exact S_one_pairs is1 is2
  have per' : ∀ m, m ∈ ms' → 4 * tr m ≤ N := fun m hm => per m (List.mem_filter.1 hm).1
  have h4 : 4 * N ≤ N * S ms' (fun _ => (1 : F)) := by
    have a := S_mul ms' 4 tr
    have b : S ms' (fun m => 4 * tr m) ≤ S ms' (fun _ => N) := S_le ms' _ _ per'
    have c : S ms' (fun _ => N) = N * S ms' (fun _ => (1 : F)) := by rw [← S_mul]; apply S_congr; intro _ _; grind
    rw [sumN] at a; grind
  have h4' : (4 : F) ≤ S ms' (fun _ => (1 : F)) := cancel_pos _ _ N Npos (by grind)
  have l4 : S [(0 : Nat), 1, 2, 3] (fun _ => (1 : F)) ≤ S ms' (fun _ => (1 : F)) := by
    have : S [(0 : Nat), 1, 2, 3] (fun _ => (1 : F)) = 4 := by simp [S]; grind
    rw [this]; exact h4'
  have := len_le 1 OrderedRing.zero_lt_one _ _ l4
  simpa using this
end Least
#print axioms Least.messages_count
#print axioms Least.bessel
#print axioms Least.bell_orth
#print axioms Least.carry_count_any
#print axioms Least.free_needs_two_bits
#print axioms Least.third_side_bits
#print axioms Least.third_side_any
#print axioms Least.parseval_w
#print axioms Least.trace_count
#print axioms Least.support_count
#print axioms Least.ns_any
#print axioms Least.count_orth
#print axioms Least.marg_form
#print axioms Least.diag_form
#print axioms Least.cs_sum
#print axioms Least.bil_keep
#print axioms Least.link_monotone
#print axioms Least.branch_half_any
#print axioms Least.link_needed_local
#print axioms Least.link_needed
#print axioms Least.swap_links
#print axioms Least.no_link_fails
#print axioms Least.partial_fails
