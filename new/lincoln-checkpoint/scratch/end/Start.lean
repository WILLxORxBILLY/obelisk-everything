/-
Start.lean -- any moment could be the start. Lean 4.15.0 core only. No `sorry`. Any size, any number of pairs.
Decision 1 reads F2 ("at least one distinction exists") as performed. F2 is a condition on every comparison model, so it holds at every world that can be a start.
Decision 4: the law reads the present world only. So it cannot tell a world it has reached from the same world as a start.
A world is a function s : V → σ (what is present at each meaning), and `here` says when something is present. σ may carry counts.
-/
import Bit
namespace Start
open Bit
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
/-- **Decision 1 at every start:** in every world that holds an other pair, the law acts on some other pair that is present. -/
def Starts (here : σ → Prop) (B : V → V → Bool) (L : Law V σ) : Prop := ∀ s, (∃ u v, here (s u) ∧ here (s v) ∧ B u v = true) → ∃ u v, here (s u) ∧ here (s v) ∧ B u v = true ∧ L s u v = true
/-- worlds one after another, by any rule; what is present stays present (decision 2: results are added) -/
def after (step : (V → σ) → V → σ) (s : V → σ) : Nat → V → σ | 0 => s | n+1 => step (after step s n)
/-- **1. No last act.** For any law at all: names or not, counts or not. -/
theorem no_last_act (here : σ → Prop) (L : Law V σ) (d1 : Starts here B L) (step : (V → σ) → V → σ) (stay : ∀ s x, here (s x) → here (step s x)) (s : V → σ)
    {u v : V} (hu : here (s u)) (hv : here (s v)) (uv : B u v = true) : ∀ n, ∃ x y, here (after step s n x) ∧ here (after step s n y) ∧ B x y = true ∧ L (after step s n) x y = true := by
  have k : ∀ n x, here (s x) → here (after step s n x) := by
    intro n; induction n with
    | zero => exact fun _ h => h
    | succ n ih => exact fun x h => stay _ _ (ih x h)
  exact fun n => d1 _ ⟨u, v, k n u hu, k n v hv, uv⟩
/-- **2. Even starts, also for a law that can count.** Names do not matter to the law, nor to the way a round builds the next world. The start looks the same after every turn by a member
(for counts: each member equally often). Then every other pair acts, both ways round, in every round. -/
theorem even_start (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (here : σ → Prop) (L : Law V σ) (n : Nameless add B L) (d1 : Starts here B L)
    (step : (V → σ) → V → σ) (ns : ∀ a s x, step (fun z => s (turn add B a z)) x = step s (turn add B a x)) (keep : ∀ s, (∀ x, here (s x) ↔ T x) → ∀ x, here (step s x) ↔ T x)
    (s : V → σ) (exact_ : ∀ x, here (s x) ↔ T x) (even : ∀ a x, T a → s (turn add B a x) = s x) {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) :
    ∀ k x y, T x → T y → B x y = true → L (after step s k) x y = true := by
  have e : ∀ k, (∀ x, here (after step s k x) ↔ T x) ∧ ∀ a x, T a → after step s k (turn add B a x) = after step s k x := by
    intro k; induction k with
    | zero => exact ⟨exact_, even⟩
    | succ k ih =>
      refine ⟨keep _ ih.1, fun a x ha => ?_⟩
      have f : (fun z => after step s k (turn add B a z)) = after step s k := funext (fun z => ih.2 a z ha)
      show step (after step s k) (turn add B a x) = step (after step s k) x
      rw [← ns, f]
  intro k x y hx hy xy
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1 (after step s k) ⟨u, v, ((e k).1 u).mpr hu, ((e k).1 v).mpr hv, uv⟩
  rw [← l]; exact one_bit R c h L n _ (e k).2 hx hy xy (((e k).1 p).mp hp) (((e k).1 q).mp hq) pq
/-! ## A law that sees which meanings are present -/
abbrev Here : Prop → Prop := id
theorem closed_start (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (L : Law V Prop) (n : Nameless add B L) (d1 : Starts Here B L)
    {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) : ∀ k x y, T x → T y → B x y = true → L (run add B L T k) x y = true := by
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1 T ⟨u, v, hu, hv, uv⟩
  exact forced_for_ever R c h L n hp hq pq l
def two (u v : V) : V → Prop := fun w => w = u ∨ w = v
def three (add : V → V → V) (u v : V) : V → Prop := fun w => w = u ∨ w = v ∨ w = add u v
theorem sums (R : Rules add B) (u v : V) : add u (add u v) = v ∧ add v (add u v) = u ∧ add (add u v) u = v ∧ add (add u v) v = u := by
  have a : add (add u v) u = v := by rw [R.comm u v, R.back]
  exact ⟨by rw [R.comm, a], by rw [R.comm, R.back], a, R.back u v⟩
theorem reads (R : Rules add B) {u v : V} (uv : B u v = true) : B v u = true ∧ B u (add u v) = true ∧ B v (add u v) = true ∧ B (add u v) u = true ∧ B (add u v) v = true := by
  have a : B v u = true := by rw [R.sym]; exact uv
  have b : B u (add u v) = true := by rw [R.addR, R.silent, uv]; rfl
  have d : B v (add u v) = true := by rw [R.addR, R.silent, a]; rfl
  exact ⟨a, b, d, by rw [R.sym]; exact b, by rw [R.sym]; exact d⟩
theorem three_closed (R : Rules add B) (u v : V) : Closed add B (three add u v) := by
  obtain ⟨a, b, c, d⟩ := sums R u v
  rintro x y (e | e | e) (f | f | f) xy <;> subst e <;> subst f
  · rw [R.silent] at xy; cases xy
  · exact .inr (.inr rfl)
  · exact .inr (.inl a)
  · exact .inr (.inr (R.comm _ _))
  · rw [R.silent] at xy; cases xy
  · exact .inl b
  · exact .inr (.inl c)
  · exact .inl d
  · rw [R.silent] at xy; cases xy
theorem three_hangs (R : Rules add B) {u v : V} (uv : B u v = true) : Hangs B (three add u v) := by
  obtain ⟨a, b, c, d, e⟩ := reads R uv
  intro P p x y hx hy px
  have go : ∀ x y, three add u v x → three add u v y → B x y = true → P x → P y := p
  have U : three add u v u := .inl rfl
  have W : three add u v v := .inr (.inl rfl)
  have Z : three add u v (add u v) := .inr (.inr rfl)
  rcases hx with h | h | h <;> rcases hy with k | k | k <;> subst h <;> subst k
  · exact px
  · exact go _ _ U W uv px
  · exact go _ _ U Z b px
  · exact go _ _ W U a px
  · exact px
  · exact go _ _ W Z c px
  · exact go _ _ Z U d px
  · exact go _ _ Z W e px
  · exact px
/-- **3. From F2's least start.** x and y, other to each other. A nameless law that sees which meanings are present, with decision 1 at every start: every other pair present acts, both ways round, in every round, for ever. -/
theorem least_start (R : Rules add B) {u v : V} (uv : B u v = true) (L : Law V Prop) (n : Nameless add B L) (d1 : Starts Here B L) :
    ∀ k x y, run add B L (two u v) k x → run add B L (two u v) k y → B x y = true → L (run add B L (two u v) k) x y = true := by
  have vu := (reads R uv).1
  -- the turn by u + v swaps u and v and leaves the world {u, v}
  have t1 : turn add B (add u v) u = v := by rw [turn_on (reads R uv).2.2.2.1]; exact (sums R u v).1
  have t2 : turn add B (add u v) v = u := by rw [turn_on (reads R uv).2.2.2.2]; exact (sums R u v).2.1
  have same : (fun x => two u v (turn add B (add u v) x)) = two u v := by
    funext x; apply propext; constructor
    · intro k
      have b := turn_twice R (add u v) x
      rcases k with k | k <;> rw [k] at b
      · rw [t1] at b; exact .inr b.symm
      · rw [t2] at b; exact .inl b.symm
    · intro k
      rcases k with k | k <;> subst k
      · exact .inr t1
      · exact .inl t2
  have swap : L (two u v) v u = L (two u v) u v := by have := n (add u v) (two u v) u v; rw [same, t1, t2] at this; exact this
  have both : L (two u v) u v = true := by
    obtain ⟨p, q, hp, hq, pq, l⟩ := d1 (two u v) ⟨u, v, .inl rfl, .inr rfl, uv⟩
    rcases hp with a | a <;> rcases hq with b | b <;> subst a <;> subst b
    · rw [R.silent] at pq; cases pq
    · exact l
    · rw [swap] at l; exact l
    · rw [R.silent] at pq; cases pq
  have first : run add B L (two u v) 1 = three add u v := by
    funext w; apply propext; constructor
    · rintro (k | ⟨p, q, hp, hq, pq, _, e⟩)
      · rcases k with k | k
        · exact .inl k
        · exact .inr (.inl k)
      · rcases hp with a | a <;> rcases hq with b | b <;> subst a <;> subst b
        · rw [R.silent] at pq; cases pq
        · exact .inr (.inr e)
        · exact .inr (.inr (by rw [e, R.comm]))
        · rw [R.silent] at pq; cases pq
    · rintro (k | k | k)
      · exact .inl (.inl k)
      · exact .inl (.inr k)
      · exact .inr ⟨u, v, .inl rfl, .inr rfl, uv, both, k⟩
  have later : ∀ k, run add B L (two u v) (k+1) = three add u v := by
    intro k; induction k with
    | zero => exact first
    | succ k ih => show next add B L (run add B L (two u v) (k+1)) = _; rw [ih]; exact closed_stays L (three_closed R u v) 1
  intro k x y hx hy xy
  cases k with
  | zero =>
    rcases hx with a | a <;> rcases hy with b | b <;> subst a <;> subst b
    · rw [R.silent] at xy; cases xy
    · exact both
    · exact swap.trans both
    · rw [R.silent] at xy; cases xy
  | succ k =>
    rw [later k] at hx hy ⊢
    exact closed_start R (three_closed R u v) (three_hangs R uv) L n d1 (.inl rfl) (.inr (.inl rfl)) uv 0 x y hx hy xy
/-- the chain's law meets the premises, so they do not contradict each other -/
theorem every_starts : Starts Here B (every B) := fun _ ⟨u, v, hu, hv, uv⟩ => ⟨u, v, hu, hv, uv, uv⟩
/-- **4. `noCopy` breaks decision 1.** At the start x, y, x + y, which F2 admits, it never does anything. -/
theorem noCopy_frozen (R : Rules add B) {u v : V} (uv : B u v = true) : ¬ Starts Here B (noCopy add B) := by
  intro d1
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1 (three add u v) ⟨u, v, .inl rfl, .inr (.inl rfl), uv⟩
  rw [(go_or_stop (three_closed R u v) hp hq pq).2] at l; cases l
/-! ## Can the law see how many? -/
/-- items are told apart by how they were made (decision 2); the record is a set of them (steps 85, 89). `ans` is the law's answer, for one pair, on a record. -/
def Exchange {I : Type} (mean : I → V) (ans : (I → Prop) → Bool) : Prop := ∀ S i j, S i → mean i = mean j → ans (fun x => (S x ∧ x ≠ i) ∨ x = j) = ans S
/-- **5. It cannot.** If the answer never changes when an item is exchanged for any other of the same meaning, then two finite records with the same meanings get the same answer, whatever their numbers. -/
theorem cannot_count {I : Type} (mean : I → V) (ans : (I → Prop) → Bool) (ex : Exchange mean ans) (l l' : List I)
    (h : ∀ w, (∃ i, i ∈ l ∧ mean i = w) ↔ (∃ i, i ∈ l' ∧ mean i = w)) : ans (· ∈ l) = ans (· ∈ l') := by
  -- an item with a meaning already there can be added without a change
  have grow : ∀ (S : I → Prop) i j, S i → mean i = mean j → ans (fun x => S x ∨ x = j) = ans S := by
    intro S i j hi m
    by_cases hj : S j
    · congr 1; funext x; apply propext; exact ⟨fun k => k.elim id (fun e => e ▸ hj), .inl⟩
    · have k := ex (fun x => S x ∨ x = j) j i (.inr rfl) m.symm
      rw [← k]; congr 1; funext x; apply propext; constructor
      · rintro (⟨a | a, b⟩ | a)
        · exact a
        · exact absurd a b
        · exact a ▸ hi
      · intro a; exact .inl ⟨.inl a, fun e => hj (e ▸ a)⟩
  have many : ∀ (m : List I) (S : I → Prop), (∀ j, j ∈ m → ∃ i, S i ∧ mean i = mean j) → ans (fun x => S x ∨ x ∈ m) = ans S := by
    intro m; induction m with
    | nil => intro S _; congr 1; funext x; simp
    | cons a m ih =>
      intro S k
      obtain ⟨i, hi, e⟩ := k a (List.mem_cons_self _ _)
      rw [← grow S i a hi e, ← ih (fun x => S x ∨ x = a) (fun j hj => by obtain ⟨i, hi, e⟩ := k j (List.mem_cons_of_mem _ hj); exact ⟨i, .inl hi, e⟩)]
      congr 1; funext x; apply propext; simp [or_assoc]
  have a := many l' (· ∈ l) (fun j hj => by obtain ⟨i, hi, e⟩ := (h (mean j)).mpr ⟨j, hj, rfl⟩; exact ⟨i, hi, e⟩)
  have b := many l (· ∈ l') (fun j hj => by obtain ⟨i, hi, e⟩ := (h (mean j)).mp ⟨j, hj, rfl⟩; exact ⟨i, hi, e⟩)
  rw [← a, ← b]; congr 1; funext x; apply propext; exact or_comm
#print axioms no_last_act
#print axioms even_start
#print axioms least_start
#print axioms noCopy_frozen
#print axioms cannot_count
end Start
