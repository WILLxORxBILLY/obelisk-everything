/-
Final.lean -- wait, pick one, or all: what each comes to when the next act depends on the present state only. Lean 4.15.0 core only. No `sorry`.
The present state: which meanings are present (State.state_is_which). A picker reads it and gives back a pair of meanings, or nothing ("wait").
-/
import State
namespace Final
open Bit Start State
variable {V : Type} {add : V → V → V} {B : V → V → Bool}
/-! ## 1. Waiting is stopping -/
/-- If a wait leaves the world as it is, and the picker reads the world only, then one wait is a wait for ever. -/
theorem wait_is_stop {W P : Type} (pick : W → Option P) (w : Nat → W) (idle : ∀ n, pick (w n) = none → w (n+1) = w n) (n : Nat) (h : pick (w n) = none) : ∀ k, w (n+k) = w n ∧ pick (w (n+k)) = none
  | 0 => ⟨rfl, h⟩
  | k+1 => by have i := wait_is_stop pick w idle n h k; have e := idle (n+k) i.2; exact ⟨by rw [← Nat.add_assoc, e]; exact i.1, by rw [← Nat.add_assoc, e]; exact i.2⟩
/-! ## 2. One at a time runs dry -/
/-- a falling count comes to rest -/
theorem rests (f : Nat → Nat) (down : ∀ n, f (n+1) ≤ f n) : ∃ N, ∀ n, N ≤ n → f n = f N := by
  have go : ∀ k m, f m ≤ k → ∃ N, m ≤ N ∧ ∀ n, N ≤ n → f n = f N := by
    have mono : ∀ m j, f (m+j) ≤ f m := by
      intro m j; induction j with
      | zero => exact Nat.le_refl _
      | succ j ih => exact Nat.le_trans (down (m+j)) ih
    intro k; induction k with
    | zero => intro m h; exact ⟨m, Nat.le_refl _, fun n hn => by have := mono m (n-m); rw [Nat.add_sub_cancel' hn] at this; omega⟩
    | succ k ih =>
      intro m h
      by_cases e : ∃ n, m ≤ n ∧ f n < f m
      · obtain ⟨n, hn, l⟩ := e; obtain ⟨N, a, b⟩ := ih n (by omega); exact ⟨N, Nat.le_trans hn a, b⟩
      · refine ⟨m, Nat.le_refl _, fun n hn => ?_⟩
        have := mono m (n-m); rw [Nat.add_sub_cancel' hn] at this
        rcases Nat.lt_or_ge (f n) (f m) with c | c
        · exact absurd ⟨n, hn, c⟩ e
        · omega
  obtain ⟨N, _, h⟩ := go (f 0) 0 (Nat.le_refl _); exact ⟨N, h⟩
open Classical in
/-- how many entries of a list do NOT have a property -/
noncomputable def lack {A : Type} (l : List A) (p : A → Prop) : Nat := l.countP (fun a => !decide (p a))
open Classical in
theorem lack_le {A : Type} (p q : A → Prop) (h : ∀ a, p a → q a) : ∀ l : List A, lack l q ≤ lack l p
  | [] => Nat.le_refl _
  | a :: l => by
      have i := lack_le p q h l; unfold lack at *; rw [List.countP_cons, List.countP_cons]
      by_cases c : p a
      · simp [c, h a c]; exact i
      · by_cases d : q a <;> simp [c, d] <;> omega
open Classical in
theorem lack_lt {A : Type} (p q : A → Prop) (h : ∀ a, p a → q a) (a : A) (np : ¬ p a) (qa : q a) : ∀ l : List A, a ∈ l → lack l q < lack l p
  | [], m => by cases m
  | b :: l, m => by
      have i := lack_le p q h l
      rcases List.mem_cons.mp m with e | e
      · subst e; unfold lack at *; rw [List.countP_cons, List.countP_cons]; simp [np, qa]; omega
      · have j := lack_lt p q h a np qa l e; unfold lack at *; rw [List.countP_cons, List.countP_cons]
        by_cases c : p b
        · simp [c, h b c]; exact j
        · by_cases d : q b <;> simp [c, d] <;> omega
/-- a run, one act at a time. The picker names two meanings from the present state (or waits). Which items of those meanings are used is left free: any rule, also one that remembers. -/
structure Run {I : Type} (add : V → V → V) (B : V → V → Bool) (mean : I → V) (made : I → I → I) (pick : (V → Prop) → Option (V × V)) (R : Nat → I → Prop) : Prop where
  step : ∀ n, (pick (fun w => ∃ i, R n i ∧ mean i = w) = none ∧ R (n+1) = R n) ∨
    ∃ i j, pick (fun w => ∃ i, R n i ∧ mean i = w) = some (mean i, mean j) ∧ R n i ∧ R n j ∧ B (mean i) (mean j) = true ∧ ∀ x, R (n+1) x ↔ R n x ∨ x = made i j
/-- **It settles.** From any finite start, with any such picker, waiting allowed or not, there is a last new thing. After it the record never changes. -/
theorem settles {I : Type} (R0 : Rules add B) (mean : I → V) (made : I → I → I) (mm : ∀ i j, mean (made i j) = add (mean i) (mean j)) (all : List V) (fin : ∀ v, v ∈ all)
    (pick : (V → Prop) → Option (V × V)) (R : Nat → I → Prop) (run : Run add B mean made pick R) (start : List I) (s0 : ∀ x, R 0 x ↔ x ∈ start) : ∃ N, ∀ n, N ≤ n → R n = R N := by
  let S : Nat → V → Prop := fun n w => ∃ i, R n i ∧ mean i = w
  have up : ∀ n x, R n x → R (n+1) x := by
    intro n x h
    rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
    · rw [e]; exact h
    · exact (e x).mpr (.inl h)
  have ups : ∀ n w, S n w → S (n+1) w := fun n w ⟨i, h, e⟩ => ⟨i, up n i h, e⟩
  -- the meanings come to rest
  obtain ⟨N, hN⟩ := rests (fun n => lack all (S n)) (fun n => lack_le _ _ (ups n) all)
  have still : ∀ n, N ≤ n → S (n+1) = S n := by
    intro n hn; funext w; apply propext; refine ⟨fun h => ?_, ups n w⟩
    apply Classical.byContradiction; intro c
    have a := lack_lt (S n) (S (n+1)) (ups n) w c h all (fin w)
    have b := hN n hn; have d := hN (n+1) (by omega); omega
  have same : ∀ k, S (N+k) = S N := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => rw [← ih]; exact still (N+k) (by omega)
  -- the record at every moment is finite
  have finite : ∀ n, ∃ l : List I, ∀ x, R n x ↔ x ∈ l := by
    intro n; induction n with
    | zero => exact ⟨start, s0⟩
    | succ n ih =>
      obtain ⟨l, h⟩ := ih
      rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
      · exact ⟨l, by rw [e]; exact h⟩
      · exact ⟨made i j :: l, fun x => by rw [e, h, List.mem_cons]; exact or_comm⟩
  cases g : pick (S N) with
  | none =>
    refine ⟨N, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = N + k := ⟨n - N, by omega⟩
    induction k with
    | zero => rfl
    | succ k ih =>
      rcases run.step (N+k) with ⟨_, e⟩ | ⟨i, j, p, _⟩
      · exact e.trans (ih (by omega))
      · have p : pick (S (N+k)) = some (mean i, mean j) := p
        rw [same k, g] at p; cases p
  | some pq =>
    obtain ⟨p, q⟩ := pq
    obtain ⟨l, hl⟩ := finite N
    -- from N on, every act uses items that were there at N: what is made means p + q, which is neither p nor q
    have old : ∀ k, ∃ i j, R N i ∧ R N j ∧ mean i = p ∧ mean j = q ∧ B p q = true ∧ ∀ x, R (N+k+1) x ↔ R (N+k) x ∨ x = made i j := by
      have back : ∀ k x, R (N+k) x → (mean x = p ∨ mean x = q) → R N x := by
        intro k; induction k with
        | zero => exact fun x h _ => h
        | succ k ih =>
          intro x h m
          rcases run.step (N+k) with ⟨_, e⟩ | ⟨i, j, g', hi, hj, b, e⟩
          · exact ih x (by rw [← e]; exact h) m
          · have g' : pick (S (N+k)) = some (mean i, mean j) := g'
            rw [same k, g] at g'
            have e1 : p = mean i := congrArg Prod.fst (Option.some.inj g')
            have e2 : q = mean j := congrArg Prod.snd (Option.some.inj g')
            rcases (e x).mp h with a | a
            · exact ih x a m
            · exfalso; rw [a, mm, ← e1, ← e2] at m; rw [← e1, ← e2] at b
              have r := reads R0 b
              rcases m with m | m
              · have := r.2.1; rw [m, R0.silent] at this; cases this
              · have := r.2.2.1; rw [m, R0.silent] at this; cases this
      intro k
      rcases run.step (N+k) with ⟨g', _⟩ | ⟨i, j, g', hi, hj, b, e⟩
      · have g' : pick (S (N+k)) = none := g'
        rw [same k, g] at g'; cases g'
      · have g' : pick (S (N+k)) = some (mean i, mean j) := g'
        rw [same k, g] at g'
        have e1 : p = mean i := congrArg Prod.fst (Option.some.inj g')
        have e2 : q = mean j := congrArg Prod.snd (Option.some.inj g')
        exact ⟨i, j, back k i hi (.inl e1.symm), back k j hj (.inr e2.symm), e1.symm, e2.symm, by rw [e1, e2]; exact b, e⟩
    -- finitely many such pairs, and each new thing uses one up
    let P : List (I × I) := l.flatMap (fun i => l.map (fun j => (i, j)))
    obtain ⟨M, hM⟩ := rests (fun k => lack P (fun ij => R (N+k) (made ij.1 ij.2))) (fun k => lack_le _ _ (fun ij h => up (N+k) _ h) P)
    have rest : ∀ k, M ≤ k → R (N+k+1) = R (N+k) := by
      intro k hk
      obtain ⟨i, j, hi, hj, _, _, _, e⟩ := old k
      by_cases c : R (N+k) (made i j)
      · funext x; apply propext; rw [e]; exact ⟨fun h => h.elim id (fun h => h ▸ c), .inl⟩
      · have m : (i, j) ∈ P := List.mem_flatMap.mpr ⟨i, (hl i).mp hi, List.mem_map.mpr ⟨j, (hl j).mp hj, rfl⟩⟩
        have a := lack_lt (fun ij : I × I => R (N+k) (made ij.1 ij.2)) (fun ij => R (N+(k+1)) (made ij.1 ij.2)) (fun ij h => up (N+k) _ h) (i, j) c ((e _).mpr (.inr rfl)) P m
        have b := hM k hk; have d := hM (k+1) (by omega); simp only at b d; omega
    refine ⟨N+M, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = N + M + k := ⟨n - (N+M), by omega⟩
    induction k with
    | zero => rfl
    | succ k ih => have := rest (M+k) (by omega); rw [← Nat.add_assoc] at this; exact this.trans (ih (by omega))
/-! ## 3. If names do not matter, one cannot be picked at all -/
/-- **No nameless picker.** Turn the world by the first of the two: a closed world stays the same, and the picked pair (p, q) becomes (p, q + p). So the picker would have to give two answers. -/
theorem no_nameless_pick (R : Rules add B) {T : V → Prop} (c : Closed add B T) (pick : (V → Prop) → V × V)
    (nameless : ∀ a s, pick (fun x => s (turn add B a x)) = (turn add B a (pick s).1, turn add B a (pick s).2)) (hp : T (pick T).1) : B (pick T).1 (pick T).2 = false := by
  cases b : B (pick T).1 (pick T).2
  · rfl
  · have same : (fun x => T (turn add B (pick T).1 x)) = T := funext (fun x => propext ⟨fun k => by have := turn_stays c R hp k; rw [turn_twice R] at this; exact this, turn_stays c R hp⟩)
    have n := nameless (pick T).1 T; rw [same] at n
    have e : (pick T).2 = add (pick T).2 (pick T).1 := by have := congrArg Prod.snd n; rw [turn_on b] at this; exact this
    have k : B (pick T).2 (pick T).2 = true := by
      have r : B (pick T).2 (add (pick T).2 (pick T).1) = true := by rw [R.addR, R.silent, R.sym, b]; rfl
      rw [← e] at r; exact r
    rw [R.silent] at k; cases k
/-! ## 4. All together never runs dry -/
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
def size : Item → Nat | .start _ => 1 | .made u v => size u + size v
theorem size_pos : ∀ x, 0 < size x
  | .start _ => Nat.one_pos
  | .made u v => by have := size_pos u; simp only [size]; omega
/-- **In every finite record with an other pair, some other pair has not been made yet.** So if every other pair acts, every round makes something new, for ever. -/
theorem always_new (R : Rules add B) (mean : Item → V) (mm : ∀ i j, mean (.made i j) = add (mean i) (mean j)) (l : List Item) {x y : Item} (hx : x ∈ l) (hy : y ∈ l) (xy : B (mean x) (mean y) = true) :
    ∃ i j, i ∈ l ∧ j ∈ l ∧ B (mean i) (mean j) = true ∧ Item.made i j ∉ l := by
  apply Classical.byContradiction; intro no
  have all : ∀ i j, i ∈ l → j ∈ l → B (mean i) (mean j) = true → Item.made i j ∈ l := fun i j hi hj b => Classical.byContradiction (fun c => no ⟨i, j, hi, hj, b, c⟩)
  -- then things of every size would be there
  have grow : ∀ n, ∃ i j, i ∈ l ∧ j ∈ l ∧ B (mean i) (mean j) = true ∧ n < size i := by
    intro n; induction n with
    | zero => exact ⟨x, y, hx, hy, xy, size_pos x⟩
    | succ n ih =>
      obtain ⟨i, j, hi, hj, b, s⟩ := ih
      exact ⟨.made i j, i, all i j hi hj b, hi, by rw [mm]; exact (reads R b).2.2.2.1, by have := size_pos j; simp only [size]; omega⟩
  have bound : ∀ l : List Item, ∃ m, ∀ i, i ∈ l → size i ≤ m := by
    intro l; induction l with
    | nil => exact ⟨0, fun i h => by cases h⟩
    | cons a l ih => obtain ⟨m, h⟩ := ih; exact ⟨m + size a, fun i hi => by rcases List.mem_cons.mp hi with e | e; (rw [e]; omega); (have := h i e; omega)⟩
  obtain ⟨m, h⟩ := bound l; obtain ⟨i, _, hi, _, _, s⟩ := grow m; have := h i hi; omega
#print axioms wait_is_stop
#print axioms settles
#print axioms no_nameless_pick
#print axioms always_new
end Final
