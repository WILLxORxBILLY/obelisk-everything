/-
Audit15.lean -- audit of Final.lean and Missing.lean. Lean 4.15.0 core only. No `sorry`.
-/
import Final
import Missing
import Total
namespace Audit15
open Bit Start State Final Missing
variable {V : Type} {add : V → V → V} {B : V → V → Bool}

/-! ## A. "Runs dry" from less: the picker may read ANYTHING, if what it reads comes to rest -/
structure RunBy {I σ : Type} (add : V → V → V) (B : V → V → Bool) (mean : I → V) (made : I → I → I) (see : Nat → σ) (pick : σ → Option (V × V)) (R : Nat → I → Prop) : Prop where
  step : ∀ n, (pick (see n) = none ∧ R (n+1) = R n) ∨
    ∃ i j, pick (see n) = some (mean i, mean j) ∧ R n i ∧ R n j ∧ B (mean i) (mean j) = true ∧ ∀ x, R (n+1) x ↔ R n x ∨ x = made i j
/-- No finiteness of V is asked. `see` can be which meanings are there, or counts up to a cap: anything that stops changing. -/
theorem settles_when_view_rests {I σ : Type} (R0 : Rules add B) (mean : I → V) (made : I → I → I) (mm : ∀ i j, mean (made i j) = add (mean i) (mean j))
    (see : Nat → σ) (pick : σ → Option (V × V)) (R : Nat → I → Prop) (run : RunBy add B mean made see pick R) (start : List I) (s0 : ∀ x, R 0 x ↔ x ∈ start)
    (N : Nat) (rest : ∀ k, see (N+k) = see N) : ∃ M, ∀ n, M ≤ n → R n = R M := by
  have up : ∀ n x, R n x → R (n+1) x := by
    intro n x h
    rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
    · rw [e]; exact h
    · exact (e x).mpr (.inl h)
  have finite : ∀ n, ∃ l : List I, ∀ x, R n x ↔ x ∈ l := by
    intro n; induction n with
    | zero => exact ⟨start, s0⟩
    | succ n ih =>
      obtain ⟨l, h⟩ := ih
      rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
      · exact ⟨l, by rw [e]; exact h⟩
      · exact ⟨made i j :: l, fun x => by rw [e, h, List.mem_cons]; exact or_comm⟩
  cases g : pick (see N) with
  | none =>
    refine ⟨N, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = N + k := ⟨n - N, by omega⟩
    induction k with
    | zero => rfl
    | succ k ih =>
      rcases run.step (N+k) with ⟨_, e⟩ | ⟨i, j, p, _⟩
      · exact e.trans (ih (by omega))
      · rw [rest k, g] at p; cases p
  | some pq =>
    obtain ⟨p, q⟩ := pq
    obtain ⟨l, hl⟩ := finite N
    have old : ∀ k, ∃ i j, R N i ∧ R N j ∧ ∀ x, R (N+k+1) x ↔ R (N+k) x ∨ x = made i j := by
      have back : ∀ k x, R (N+k) x → (mean x = p ∨ mean x = q) → R N x := by
        intro k; induction k with
        | zero => exact fun x h _ => h
        | succ k ih =>
          intro x h m
          rcases run.step (N+k) with ⟨_, e⟩ | ⟨i, j, g', hi, hj, b, e⟩
          · exact ih x (by rw [← e]; exact h) m
          · rw [rest k, g] at g'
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
      · rw [rest k, g] at g'; cases g'
      · rw [rest k, g] at g'
        exact ⟨i, j, back k i hi (.inl (congrArg Prod.fst (Option.some.inj g')).symm), back k j hj (.inr (congrArg Prod.snd (Option.some.inj g')).symm), e⟩
    let P : List (I × I) := l.flatMap (fun i => l.map (fun j => (i, j)))
    obtain ⟨M, hM⟩ := rests (fun k => lack P (fun ij => R (N+k) (made ij.1 ij.2))) (fun k => lack_le _ _ (fun ij h => up (N+k) _ h) P)
    have still : ∀ k, M ≤ k → R (N+k+1) = R (N+k) := by
      intro k hk
      obtain ⟨i, j, hi, hj, e⟩ := old k
      by_cases c : R (N+k) (made i j)
      · funext x; apply propext; rw [e]; exact ⟨fun h => h.elim id (fun h => h ▸ c), .inl⟩
      · have m : (i, j) ∈ P := List.mem_flatMap.mpr ⟨i, (hl i).mp hi, List.mem_map.mpr ⟨j, (hl j).mp hj, rfl⟩⟩
        have a := lack_lt (fun ij : I × I => R (N+k) (made ij.1 ij.2)) (fun ij => R (N+(k+1)) (made ij.1 ij.2)) (fun ij h => up (N+k) _ h) (i, j) c ((e _).mpr (.inr rfl)) P m
        have b := hM k hk; have d := hM (k+1) (by omega); simp only at b d; omega
    refine ⟨N+M, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = N + M + k := ⟨n - (N+M), by omega⟩
    induction k with
    | zero => rfl
    | succ k ih => have := still (M+k) (by omega); rw [← Nat.add_assoc] at this; exact this.trans (ih (by omega))

/-! ## B. A picker that reads EVERYTHING also runs dry, if each meaning is always served by the same item (for example the oldest) -/
theorem settles_with_fixed_items {I : Type} (made : I → I → I) (all : List V) (fin : ∀ v, v ∈ all) (rep : V → I) (R : Nat → I → Prop)
    (step : ∀ n, R (n+1) = R n ∨ ∃ p q, ∀ x, R (n+1) x ↔ R n x ∨ x = made (rep p) (rep q)) : ∃ N, ∀ n, N ≤ n → R n = R N := by
  have up : ∀ n x, R n x → R (n+1) x := by
    intro n x h
    rcases step n with e | ⟨p, q, e⟩
    · rw [e]; exact h
    · exact (e x).mpr (.inl h)
  let P : List (V × V) := all.flatMap (fun i => all.map (fun j => (i, j)))
  obtain ⟨M, hM⟩ := rests (fun k => lack P (fun pq => R k (made (rep pq.1) (rep pq.2)))) (fun k => lack_le _ _ (fun pq h => up k _ h) P)
  have still : ∀ k, M ≤ k → R (k+1) = R k := by
    intro k hk
    rcases step k with e | ⟨p, q, e⟩
    · exact e
    · by_cases c : R k (made (rep p) (rep q))
      · funext x; apply propext; rw [e]; exact ⟨fun h => h.elim id (fun h => h ▸ c), .inl⟩
      · have m : (p, q) ∈ P := List.mem_flatMap.mpr ⟨p, fin p, List.mem_map.mpr ⟨q, fin q, rfl⟩⟩
        have a := lack_lt (fun pq : V × V => R k (made (rep pq.1) (rep pq.2))) (fun pq => R (k+1) (made (rep pq.1) (rep pq.2))) (fun pq h => up k _ h) (p, q) c ((e _).mpr (.inr rfl)) P m
        have b := hM k hk; have d := hM (k+1) (by omega); simp only at b d; omega
  refine ⟨M, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ : ∃ k, n = M + k := ⟨n - M, by omega⟩
  induction k with
  | zero => rfl
  | succ k ih => exact (still (M+k) (by omega)).trans (ih (by omega))

/-! ## C. "All" done one act after another is not done by any present-state picker -/
/-- FINAL's own two theorems together: in every such run some other pair that is present is NEVER done. So "none is left out" needs an order that reads more than the present state. -/
theorem one_at_a_time_never_does_all (R0 : Rules add B) (mean : Item → V) (mm : ∀ i j, mean (.made i j) = add (mean i) (mean j)) (all : List V) (fin : ∀ v, v ∈ all)
    (pick : (V → Prop) → Option (V × V)) (R : Nat → Item → Prop) (run : Final.Run add B mean .made pick R) (start : List Item) (s0 : ∀ x, R 0 x ↔ x ∈ start)
    {x y : Item} (hx : x ∈ start) (hy : y ∈ start) (xy : B (mean x) (mean y) = true) :
    ∃ N i j, R N i ∧ R N j ∧ B (mean i) (mean j) = true ∧ ∀ n, ¬ R n (.made i j) := by
  have up : ∀ n x, R n x → R (n+1) x := by
    intro n x h
    rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
    · rw [e]; exact h
    · exact (e x).mpr (.inl h)
  have ups : ∀ n k x, R n x → R (n+k) x := by intro n k; induction k with
    | zero => exact fun _ h => h
    | succ k ih => exact fun x h => up _ _ (ih x h)
  have finite : ∀ n, ∃ l : List Item, ∀ x, R n x ↔ x ∈ l := by
    intro n; induction n with
    | zero => exact ⟨start, s0⟩
    | succ n ih =>
      obtain ⟨l, h⟩ := ih
      rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
      · exact ⟨l, by rw [e]; exact h⟩
      · exact ⟨.made i j :: l, fun x => by rw [e, h, List.mem_cons]; exact or_comm⟩
  obtain ⟨N, hN⟩ := settles R0 mean .made mm all fin pick R run start s0
  obtain ⟨l, hl⟩ := finite N
  have z : ∀ x, x ∈ start → x ∈ l := fun x h => (hl x).mp (by have := ups 0 N x ((s0 x).mpr h); rw [Nat.zero_add] at this; exact this)
  obtain ⟨i, j, hi, hj, b, no⟩ := always_new R0 mean mm l (z x hx) (z y hy) xy
  refine ⟨N, i, j, (hl i).mpr hi, (hl j).mpr hj, b, fun n h => no ((hl _).mp ?_)⟩
  rcases Nat.lt_or_ge n N with c | c
  · obtain ⟨k, rfl⟩ : ∃ k, N = n + k := ⟨N - n, by omega⟩
    exact ups n k _ h
  · rw [hN n c] at h; exact h

/-! ## D. By the yardstick of premise 1 (which meanings are present), "all" stands still like a wait -/
/-- in a complete world a whole round of "every other pair acts" gives back the same present state -/
theorem all_changes_nothing_there {T : V → Prop} (c : Closed add B T) : next add B (every B) T = T := closed_stays (every B) c 1
/-- so there "all" and "none" are the same in every later state -/
theorem all_and_none_look_alike {T : V → Prop} (c : Closed add B T) (n : Nat) : Bit.run add B (every B) T n = Bit.run add B (noCopy add B) T n := by
  rw [closed_stays _ c n, closed_stays _ c n]
/-- and also from x, y: the two laws have the same present state at every moment -/
theorem alike_from_the_start (R : Rules add B) {u v : V} (uv : B u v = true) : ∀ n, Bit.run add B (every B) (two u v) n = Bit.run add B (noCopy add B) (two u v) n := by
  have a : ∀ L : Law V Prop, L (two u v) u v = true → next add B L (two u v) = three add u v := by
    intro L l; funext w; apply propext; constructor
    · rintro (k | ⟨p, q, hp, hq, pq, _, e⟩)
      · exact k.elim .inl (fun k => .inr (.inl k))
      · rcases hp with a | a <;> rcases hq with b | b <;> subst a <;> subst b
        · rw [R.silent] at pq; cases pq
        · exact .inr (.inr e)
        · exact .inr (.inr (by rw [e, R.comm]))
        · rw [R.silent] at pq; cases pq
    · rintro (k | k | k)
      · exact .inl (.inl k)
      · exact .inl (.inr k)
      · exact .inr ⟨u, v, .inl rfl, .inr rfl, uv, l, k⟩
  have later : ∀ L : Law V Prop, L (two u v) u v = true → ∀ n, Bit.run add B L (two u v) (n+1) = three add u v := by
    intro L l n; induction n with
    | zero => exact a L l
    | succ n ih => show next add B L (Bit.run add B L (two u v) (n+1)) = _; rw [ih]; exact closed_stays L (three_closed R u v) 1
  intro n; cases n with
  | zero => rfl
  | succ n =>
    have nc : noCopy add B (two u v) u v = true := by
      have h : ¬ two u v (add u v) := by
        obtain ⟨_, uz, vz, _, _⟩ := reads R uv
        rintro (h | h)
        · rw [h, R.silent] at uz; cases uz
        · rw [h, R.silent] at vz; cases vz
      unfold noCopy; simp [uv, h]
    rw [later _ uv n, later _ nc n]

/-! ## E. Claim 3 also holds when the order of the two does not count -/
theorem no_nameless_unordered (R : Rules add B) {T : V → Prop} (c : Closed add B T) (pick : (V → Prop) → V → V → Prop) (nameless : ∀ a s p q, pick (fun x => s (turn add B a x)) (turn add B a p) (turn add B a q) ↔ pick s p q)
    {p q : V} (hp : T p) (b : B p q = true) (k : pick T p q) (only : ∀ p' q', pick T p' q' → (p' = p ∧ q' = q) ∨ (p' = q ∧ q' = p)) : False := by
  have same : (fun x => T (turn add B p x)) = T := funext (fun x => propext ⟨fun k => by have := turn_stays c R hp k; rw [turn_twice R] at this; exact this, turn_stays c R hp⟩)
  have n := (nameless p T p q).mpr k; rw [same, turn_off (R.silent p), turn_on b] at n
  obtain ⟨_, uz, vz, _, _⟩ := reads R b
  have r : B q (add q p) = true := by rw [R.comm]; exact vz
  rcases only _ _ n with ⟨_, e⟩ | ⟨e, _⟩
  · rw [e, R.silent] at r; cases r
  · rw [e, R.silent] at b; cases b

/-! ## F. D7's "total": the domain decides everything -/
/-- A2 is "which PERMITTED interaction is enacted". If total means "an answer wherever something is permitted", every law whatever has one, `noCopy` and "never" included. -/
theorem total_where_permitted {σ : Type} (here : σ → Prop) (L : Law V σ) (a0 : V) : ∃ sel : (V → σ) → V × V, ∀ s, (∃ u v, here (s u) ∧ here (s v) ∧ B u v = true ∧ L s u v = true) →
    here (s (sel s).1) ∧ here (s (sel s).2) ∧ B (sel s).1 (sel s).2 = true ∧ L s (sel s).1 (sel s).2 = true := by
  refine ⟨fun s => @dite _ (∃ u v, here (s u) ∧ here (s v) ∧ B u v = true ∧ L s u v = true) (Classical.propDecidable _) (fun h => (Classical.choose h, Classical.choose (Classical.choose_spec h))) (fun _ => (a0, a0)), fun s h => ?_⟩
  simp only [dif_pos h]; exact Classical.choose_spec (Classical.choose_spec h)
/-- and "an answer wherever an other pair is PRESENT" (`TotalOn`, all worlds) is word for word "at every start something may act" -/
theorem totalOn_is_starts {σ : Type} (here : σ → Prop) (L : Law V σ) (a0 : V) : (∃ sel, Total.TotalOn here B L (fun _ => True) sel) ↔ Starts here B L := by
  constructor
  · rintro ⟨sel, h⟩ s k; exact ⟨_, _, h s trivial k⟩
  · intro d; obtain ⟨sel, h⟩ := total_where_permitted (B := B) here L a0; exact ⟨sel, fun s _ k => h s (d s k)⟩

/-! ## G. "One premise with five names" -/
/-- two laws answer alike on the other pairs of every world made of u, v, u + v -/
def Alike (add : V → V → V) (B : V → V → Bool) (u v : V) (L L' : Law V Prop) : Prop := ∀ M, In add u v M → ∀ p q, M p → M q → B p q = true → L M p q = L' M p q
/-- only two laws are left on the other pairs -/
theorem two_left (R : Rules add B) {u v : V} (uv : B u v = true) (L : Law V Prop) (n : Nameless add B L) (d1 : Acts B L (two u v)) : Alike add B u v L (every B) ∨ Alike add B u v L (noCopy add B) := by
  by_cases a : All add B L u v
  · exact .inl (fun M i p q hp hq pq => (a M i p q hp hq pq).trans pq.symm)
  · refine .inr (fun M i p q hp hq pq => ?_)
    rcases two_or_three R uv i hp hq pq with e | e
    · have h : ¬ M (add p q) := by
        obtain ⟨_, uz, vz, _, _⟩ := reads R pq
        rw [e]; rintro (h | h)
        · rw [h, R.silent] at uz; cases uz
        · rw [h, R.silent] at vz; cases vz
      have r : noCopy add B M p q = true := by unfold noCopy; simp [pq, h]
      rw [r, e]; exact at_two R uv L n d1 p q (i p hp) (i q hq) pq
    · have r : noCopy add B M p q = false := by rw [e]; exact (go_or_stop (three_closed R u v) (i p hp) (i q hq) pq).2
      rw [r]
      cases l : L M p q with
      | false => rfl
      | true => exact absurd ((one_missing_thing R uv L n d1).1.mp ⟨p, q, i p hp, i q hq, pq, by rw [← e]; exact l⟩) a
/-- **ANY statement about the law that is true of "every" and false of `noCopy` is equivalent to "all" there.** So the equivalence of the five routes shows only that two laws are left; it does not show that the five say one thing. -/
theorem any_separator (R : Rules add B) {u v : V} (uv : B u v = true) (P : Law V Prop → Prop) (sees : ∀ L L', Alike add B u v L L' → (P L ↔ P L')) (yes : P (every B)) (no : ¬ P (noCopy add B))
    (L : Law V Prop) (n : Nameless add B L) (d1 : Acts B L (two u v)) : P L ↔ All add B L u v := by
  rcases two_left R uv L n d1 with a | a
  · exact ⟨fun _ M i p q hp hq pq => (a M i p q hp hq pq).trans pq, fun _ => (sees _ _ a).mpr yes⟩
  · refine ⟨fun h => absurd ((sees _ _ a).mp h) no, fun h => ?_⟩
    have k := h _ (fun _ h => h) u v (.inl rfl) (.inr (.inl rfl)) uv
    rw [a _ (fun _ h => h) u v (.inl rfl) (.inr (.inl rfl)) uv, (go_or_stop (three_closed R u v) (.inl rfl) (.inr (.inl rfl)) uv).2] at k; cases k

/-! ## H. The fifth route is not an equivalence as it is written in Missing.lean -/
open Classical in
/-- every other pair acts; and a silent pair acts too, once some other pair and its sum are present -/
noncomputable def loud (add : V → V → V) (B : V → V → Bool) : Law V Prop := fun M p q => B p q || decide (∃ a b, M a ∧ M b ∧ B a b = true ∧ M (add a b))
theorem loud_nameless (R : Rules add B) : Nameless add B (loud add B) := by
  intro a s p q
  have k : (∃ x y, s (turn add B a x) ∧ s (turn add B a y) ∧ B x y = true ∧ s (turn add B a (add x y))) ↔ (∃ x y, s x ∧ s y ∧ B x y = true ∧ s (add x y)) := by
    constructor
    · rintro ⟨x, y, hx, hy, xy, h⟩; exact ⟨_, _, hx, hy, (turn_keeps R a x y).trans xy, by rw [← turn_add R]; exact h⟩
    · rintro ⟨x, y, hx, hy, xy, h⟩; exact ⟨turn add B a x, turn add B a y, by rw [turn_twice R]; exact hx, by rw [turn_twice R]; exact hy, (turn_keeps R a x y).trans xy, by rw [turn_add R, turn_twice R, turn_twice R]; exact h⟩
  unfold loud; rw [turn_keeps R]; congr 1; exact decide_eq_decide.mpr k
open Classical in
theorem fifth_route_is_one_way (R : Rules add B) {u v : V} (uv : B u v = true) :
    Nameless add B (loud add B) ∧ Acts B (loud add B) (two u v) ∧ All add B (loud add B) u v ∧ ¬ PairOnly add B (loud add B) u v := by
  obtain ⟨_, uz, vz, _, _⟩ := reads R uv
  have n2 : ¬ ∃ a b, two u v a ∧ two u v b ∧ B a b = true ∧ two u v (add a b) := by
    rintro ⟨a, b, ha, hb, ab, h⟩
    obtain ⟨_, az, bz, _, _⟩ := reads R ab
    rcases ha with ha | ha <;> rcases hb with hb | hb <;> subst ha <;> subst hb
    · rw [R.silent] at ab; cases ab
    · rcases h with h | h
      · rw [h, R.silent] at az; cases az
      · rw [h, R.silent] at bz; cases bz
    · rcases h with h | h
      · rw [h, R.silent] at bz; cases bz
      · rw [h, R.silent] at az; cases az
    · rw [R.silent] at ab; cases ab
  refine ⟨loud_nameless R, ⟨u, v, .inl rfl, .inr rfl, uv, by unfold loud; rw [uv]; rfl⟩, fun M _ p q _ _ pq => by unfold loud; rw [pq]; rfl, ?_⟩
  rintro ⟨f, hf⟩
  have a := hf (two u v) (fun w h => h.elim .inl (fun e => .inr (.inl e))) u u (.inl rfl) (.inl rfl)
  have b := hf (three add u v) (fun _ h => h) u u (.inl rfl) (.inl rfl)
  have a' : loud add B (two u v) u u = false := by unfold loud; rw [R.silent]; simp only [Bool.false_or]; exact decide_eq_false n2
  have b' : loud add B (three add u v) u u = true := by unfold loud; rw [R.silent]; simp only [Bool.false_or]; exact decide_eq_true ⟨u, v, .inl rfl, .inr (.inl rfl), uv, .inr (.inr rfl)⟩
  rw [← a, a'] at b; rw [b'] at b; cases b

/-! ## I. Beyond one pair the five come apart -/
open Classical in
/-- "If some sum of an other pair present is itself present, act only on such pairs; otherwise act on all other pairs." -/
noncomputable def closedFirst (add : V → V → V) (B : V → V → Bool) : Law V Prop := fun M p q => B p q && decide ((∃ a b, M a ∧ M b ∧ B a b = true ∧ M (add a b)) → M (add p q))
theorem closedFirst_nameless (R : Rules add B) : Nameless add B (closedFirst add B) := by
  intro a s p q
  have k : (∃ x y, s (turn add B a x) ∧ s (turn add B a y) ∧ B x y = true ∧ s (turn add B a (add x y))) ↔ (∃ x y, s x ∧ s y ∧ B x y = true ∧ s (add x y)) := by
    constructor
    · rintro ⟨x, y, hx, hy, xy, h⟩; exact ⟨_, _, hx, hy, (turn_keeps R a x y).trans xy, by rw [← turn_add R]; exact h⟩
    · rintro ⟨x, y, hx, hy, xy, h⟩; exact ⟨turn add B a x, turn add B a y, by rw [turn_twice R]; exact hx, by rw [turn_twice R]; exact hy, (turn_keeps R a x y).trans xy, by rw [turn_add R, turn_twice R, turn_twice R]; exact h⟩
  have e : turn add B a (add (turn add B a p) (turn add B a q)) = add p q := by rw [turn_add R, turn_twice R, turn_twice R]
  unfold closedFirst; rw [turn_keeps R]; congr 1; refine decide_eq_decide.mpr ?_; show ((∃ x y, s (turn add B a x) ∧ s (turn add B a y) ∧ B x y = true ∧ s (turn add B a (add x y))) → s (turn add B a (add (turn add B a p) (turn add B a q)))) ↔ _; rw [e]; exact ⟨fun h g => h (k.mpr g), fun h g => h (k.mp g)⟩
open Classical in
/-- it acts at every start, any size, so it has a total selection -/
theorem closedFirst_starts : Starts Here B (closedFirst add B) := by
  intro M ⟨u, v, hu, hv, uv⟩
  by_cases g : ∃ a b, M a ∧ M b ∧ B a b = true ∧ M (add a b)
  · obtain ⟨a, b, ha, hb, ab, h⟩ := g
    exact ⟨a, b, ha, hb, ab, by unfold closedFirst; rw [ab]; simp only [Bool.true_and]; exact decide_eq_true (fun _ => h)⟩
  · exact ⟨u, v, hu, hv, uv, by unfold closedFirst; rw [uv]; simp only [Bool.true_and]; exact decide_eq_true (fun h => absurd h g)⟩
open Classical in
/-- and it does not let every other pair act, as soon as a fourth meaning w is other to u and u + w is not there -/
theorem closedFirst_not_all {u v w : V} (uv : B u v = true) (uw : B u w = true) (M : V → Prop) (hM : ∀ x, M x ↔ three add u v x ∨ x = w) (no : ¬ M (add u w)) :
    B u w = true ∧ M u ∧ M w ∧ closedFirst add B M u w = false := by
  refine ⟨uw, (hM _).mpr (.inl (.inl rfl)), (hM _).mpr (.inr rfl), ?_⟩
  unfold closedFirst; rw [uw]; simp only [Bool.true_and]
  exact decide_eq_false (fun h => no (h ⟨u, v, (hM _).mpr (.inl (.inl rfl)), (hM _).mpr (.inl (.inr (.inl rfl))), uv, (hM _).mpr (.inl (.inr (.inr rfl)))⟩))
/-- the other two stay one: in any part that is closed and hangs together, "an added meaning never stops a pair" still gives every other pair, in every world inside the part -/
theorem never_stopped_any_size (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (L : Law V Prop) (n : Nameless add B L)
    (never : ∀ M M' : V → Prop, (∀ w, M w → M' w) → (∀ w, M' w → T w) → ∀ p q, M p → M q → B p q = true → L M p q = true → L M' p q = true)
    {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) (l : L (two u v) u v = true) : ∀ M : V → Prop, (∀ w, M w → T w) → ∀ p q, M p → M q → B p q = true → L M p q = true := by
  intro M i p q hp hq pq
  have inv : ∀ a x y, T a → T x → T y → (L (two (turn add B a x) (turn add B a y)) (turn add B a x) (turn add B a y) = true ↔ L (two x y) x y = true) := by
    intro a x y _ _ _; have k := n a (two x y) x y; rw [two_turn R] at k; rw [k]
  have a := all_alike R c h (fun x y => L (two x y) x y = true) inv hu hv uv (i p hp) (i q hq) pq l
  exact never (two p q) M (fun w h => h.elim (fun e => e ▸ hp) (fun e => e ▸ hq)) i p q (.inl rfl) (.inr rfl) pq a
#print axioms settles_when_view_rests
#print axioms settles_with_fixed_items
#print axioms one_at_a_time_never_does_all
#print axioms all_changes_nothing_there
#print axioms alike_from_the_start
#print axioms no_nameless_unordered
#print axioms total_where_permitted
#print axioms totalOn_is_starts
#print axioms two_left
#print axioms any_separator
#print axioms fifth_route_is_one_way
#print axioms closedFirst_nameless
#print axioms closedFirst_starts
#print axioms closedFirst_not_all
#print axioms never_stopped_any_size
end Audit15
