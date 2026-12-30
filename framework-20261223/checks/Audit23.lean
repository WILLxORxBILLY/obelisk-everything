/-
Audit23.lean -- audit of BEATS.md (round 23). Lean 4.15.0, core only. No `sorry`. Imports Audit22.
A beat takes some of the comparisons that were ready when it began, all alike, without putting back. One after the other, that is: at a record T inside a beat, the next one is taken from the `pool`: what was ready when the beat began and is not done yet.
`cut T` is how many things there were when the present beat began.
1. `shrinking_pool`   the bound of `Late.shrinking`, for any pool.
2. `pool_is_large`    if there are now at most g times as many things as when the beat began, the pool is large.
3. `factor_loses`     growth by at most a factor g at each beat: for EVERY number of acts, the chance that something in G is made is at most |G| × 26 M² g² / s (from s² things on, s ≥ 26 M² g²). One at a beat, a hundred, a doubling, a tenfold: all are here.
                      How many go at each beat may depend on anything that is known.
4. `m_of_k`           taking m of k one after the other, all alike, a given one is among them with chance exactly m/k.
-/
import Audit22
namespace Audit23
open OnlyThoseTwo Thing Now Late Audit22
variable {M : Type} (F : Frame M)
/-! ## 1. The shrinking bound, for any pool -/
omit F in
open Classical in
theorem shrinking_pool {rdy : Rec M → List (Thing M)} {wt : Rec M → Thing M → Nat} {G : List (Thing M)} {A a b : Nat} {Q : Rec M → Prop} (keep : ∀ T c, Q T → c ∈ rdy T → Q (c :: T)) (once : ∀ T, Q T → (rdy T).Nodup)
    (many : ∀ T s t, Q T → T.length = s * s + t → t ≤ 2 * s → s * (s+1) * (2*s+1) ≤ A * (rdy T).length)
    (fair : ∀ T c, Q T → c ∈ rdy T → a ≤ wt T c ∧ wt T c ≤ b) :
    ∀ {L R w h}, Odds (fun c => decide (c ∈ G)) rdy wt L R w h → Q R → ∀ s t, R.length = s * s + t → t ≤ 2 * s →
      a * h * (s * (s+1) * (2*s+1)) + b * G.length * A * w * t ≤ b * G.length * A * w * ((2*s+1) * (s+1)) := by
  intro L R w h sh; induction sh with
  | stop R w =>
    intro _ s t _ le; rw [Nat.mul_zero, Nat.zero_mul, Nat.zero_add]
    refine Nat.mul_le_mul_left _ (Nat.le_trans le ?_)
    calc 2 * s ≤ (2*s+1) * 1 := by omega
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  | @act L R g h hit miss ih =>
    intro q s t len le
    have k := many R s t q len le
    have few := countG (G := G) (once R q)
    generalize hD : s * (s+1) * (2*s+1) = D at k; generalize hE : (2*s+1) * (s+1) = E; generalize hB : b * G.length * A = B
    generalize hW : total (rdy R) (wt R) = W at *
    have tE : t + 1 ≤ E := by
      rw [← hE]; calc t + 1 ≤ (2*s+1) * 1 := by omega
        _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
    -- the whole weight is at least a for each ready one
    have aW : a * (rdy R).length ≤ W := by
      rw [← hW, ← total_one, ← total_mul]; exact total_le fun c hc => by rw [Nat.mul_one]; exact (fair R c q hc).1
    have inG : ∀ c ∈ rdy R, decide (c ∈ G) = true → a * h c * D ≤ A * b * (g * W) := by
      intro c hc p; rw [hit c hc p]
      calc a * (g * wt R c) * D ≤ a * (g * b) * (A * (rdy R).length) := Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (fair R c q hc).2)) k
        _ = A * b * (g * (a * (rdy R).length)) := by ac_rfl
        _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ aW)
    have out : ∀ c ∈ rdy R, decide (c ∈ G) = false → a * h c * D + B * (g * wt R c) * (t+1) ≤ B * (g * wt R c) * E := by
      intro c hc p
      have i := ih c hc p (keep R c q hc)
      generalize g * wt R c = gc at i ⊢
      by_cases e : t + 1 ≤ 2 * s
      · have := i s (t+1) (by rw [List.length_cons, len]; omega) e; rw [hD, hE, hB] at this; exact this
      · have te : t = 2 * s := by omega
        have := i (s+1) 0 (by rw [List.length_cons, len, te, Nat.add_mul, Nat.mul_add]; omega) (Nat.zero_le _)
        rw [hB, Nat.mul_zero, Nat.add_zero] at this
        have e1 : a * h c * ((s+1) * (s+1+1) * (2*(s+1)+1)) = (a * h c * (s+1)) * ((2*(s+1)+1) * (s+1+1)) := by ac_rfl
        rw [e1] at this
        have small : a * h c * (s+1) ≤ B * gc := cancel this (Nat.mul_pos (by omega) (by omega))
        have e2 : a * h c * D = (a * h c * (s+1)) * (s * (2*s+1)) := by rw [← hD]; ac_rfl
        have e3 : E = s * (2*s+1) + (t+1) := by rw [← hE, te, Nat.mul_add, Nat.mul_comm (2*s+1) s]; omega
        calc a * h c * D + B * gc * (t+1) = (a * h c * (s+1)) * (s * (2*s+1)) + B * gc * (t+1) := by rw [e2]
          _ ≤ (B * gc) * (s * (2*s+1)) + B * gc * (t+1) := Nat.add_le_add_right (Nat.mul_le_mul_right _ small) _
          _ = B * gc * E := by rw [e3]; exact (Nat.mul_add (B * gc) _ _).symm
    have sum : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy R) → a * total l h * D + B * (g * total l (wt R)) * (t+1) ≤ l.countP (fun c => decide (c ∈ G)) * (A * b * (g * W)) + B * (g * total l (wt R)) * E := by
      intro l; induction l with
      | nil => intro _; simp [total]
      | cons c l ihl =>
        intro sub
        have x := ihl fun c h => sub c (List.mem_cons_of_mem _ h)
        have cin := sub c (List.mem_cons_self _ _)
        show a * (h c + total l h) * D + B * (g * (wt R c + total l (wt R))) * (t+1) ≤ _ + B * (g * (wt R c + total l (wt R))) * E
        simp only [Nat.mul_add, Nat.add_mul] at x ⊢
        by_cases p : decide (c ∈ G) = true
        · have e : (c :: l).countP (fun c => decide (c ∈ G)) = l.countP (fun c => decide (c ∈ G)) + 1 := List.countP_cons_of_pos _ _ p
          have y := inG c cin p
          have z : B * (g * wt R c) * (t+1) ≤ B * (g * wt R c) * E := Nat.mul_le_mul_left _ tE
          simp only [Nat.mul_add] at z
          rw [e, Nat.succ_mul]; omega
        · have e : (c :: l).countP (fun c => decide (c ∈ G)) = l.countP (fun c => decide (c ∈ G)) := List.countP_cons_of_neg _ _ p
          have y := out c cin (by simpa using p); simp only [Nat.mul_add] at y
          rw [e]; omega
    have x := sum (rdy R) fun _ h => h
    rw [hW] at x
    have y : (rdy R).countP (fun c => decide (c ∈ G)) * (A * b * (g * W)) ≤ B * (g * W) := by
      calc _ ≤ G.length * (A * b * (g * W)) := Nat.mul_le_mul_right _ few
        _ = _ := by rw [← hB]; ac_rfl
    rw [Nat.mul_succ] at x; omega
/-! ## 2. The pool of a beat -/
open Classical in
/-- what was ready when the beat began, and is not done yet. A record lists its things newest first, so the last `cut T` of them are what was there then. -/
noncomputable def pool (cut : Rec M → Nat) (T : Rec M) : List (Thing M) := (rdyL F (T.drop (T.length - cut T))).filter fun c => decide (c ∉ T)
theorem pool_ready {cut : Rec M → Nat} {T : Rec M} {c : Thing M} (h : c ∈ pool F cut T) : c ∈ rdyL F T := by
  classical
  obtain ⟨h1, h2⟩ := List.mem_filter.1 h; have h2 := of_decide_eq_true h2
  obtain ⟨u, v, e, r⟩ := (mem_rdyL F).1 h1
  exact (mem_rdyL F).2 ⟨u, v, e, List.mem_of_mem_drop r.1, List.mem_of_mem_drop r.2.1, r.2.2.1, by rw [← e]; exact h2⟩
theorem rdyL_nodup {T : Rec M} (h : T.Nodup) : (rdyL F T).Nodup := by
  classical
  exact nodup_grid (fun u => T.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ T)) (fun _ => h.filter _) h
theorem pool_nodup {cut : Rec M → Nat} {T : Rec M} (h : (T.drop (T.length - cut T)).Nodup) : (pool F cut T).Nodup := by
  classical
  exact (rdyL_nodup F h).filter _
/-- what the beat has done so far is all that is gone from the pool -/
theorem pool_len {cut : Rec M → Nat} {T : Rec M} (h : (T.drop (T.length - cut T)).Nodup) (le : cut T ≤ T.length) : (rdyL F (T.drop (T.length - cut T))).length + cut T ≤ (pool F cut T).length + T.length := by
  classical
  let X := rdyL F (T.drop (T.length - cut T))
  have nd : X.Nodup := rdyL_nodup F h
  have split : X.length = (X.filter fun c => decide (c ∉ T)).length + (X.filter fun c => !decide (c ∉ T)).length := by
    clear nd; generalize X = X; induction X with
    | nil => rfl
    | cons d X ih => by_cases q : d ∈ T <;> simp [q, ih] <;> omega
  have gone : (X.filter fun c => !decide (c ∉ T)).length ≤ (T.take (T.length - cut T)).length := by
    refine no_longer (nd.filter _) fun c hc => ?_
    obtain ⟨h1, h2⟩ := List.mem_filter.1 hc
    have inT : c ∈ T := Classical.byContradiction fun k => by rw [decide_eq_true k] at h2; cases h2
    obtain ⟨u, v, e, r⟩ := (mem_rdyL F).1 h1
    rw [← List.take_append_drop (T.length - cut T) T] at inT
    rcases List.mem_append.1 inT with q | q
    · exact q
    · exact absurd (e ▸ q) r.2.2.2
  rw [List.length_take] at gone
  show X.length + _ ≤ (X.filter fun c => decide (c ∉ T)).length + _; omega
/-- **The pool is large.** T0 is the record when the beat began, c things, at least half of them made; now there are s² + t things, at most g c. -/
theorem pool_is_large (ms : List M) (cov : ∀ m, m ∈ ms) (M0 : 0 < ms.length) {T T0 : Rec M} (g0 : Good F T0) (half : T0.length ≤ 2 * (T0.filter isMade).length) {g p s t : Nat} (gr : T.length ≤ g * T0.length) (g1 : 1 ≤ g)
    (len : T.length = s * s + t) (le : t ≤ 2 * s) (big : 26 * ms.length ^ 2 * g ^ 2 ≤ s) (pl : (rdyL F T0).length + T0.length ≤ p + T.length) : s * (s+1) * (2*s+1) ≤ 26 * ms.length ^ 2 * g ^ 2 * p := by
  have r := many_ready F ms cov g0
  generalize (T0.filter isMade).length = n at half r; generalize (rdyL F T0).length = k at r pl; generalize T0.length = c at *; generalize T.length = N at *; generalize ms.length = m at M0 big r ⊢
  generalize hA : 26 * m ^ 2 * g ^ 2 = A at big ⊢
  have s1 : 1 ≤ s := by
    have : 0 < 26 * m ^ 2 * g ^ 2 := Nat.mul_pos (Nat.mul_pos (by decide) (Nat.pos_pow_of_pos 2 M0)) (Nat.pos_pow_of_pos 2 g1)
    omega
  apply Nat.le_of_not_lt; intro lt
  have d : s * (s+1) * (2*s+1) ≤ 6 * s ^ 3 := by
    calc s * (s+1) * (2*s+1) ≤ s * (2*s) * (3*s) := Nat.mul_le_mul (Nat.mul_le_mul_left _ (by omega)) (by omega)
      _ = 6 * s ^ 3 := by rw [Nat.pow_succ, Nat.pow_two]; simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have ss : s ≤ s * s := Nat.le_mul_of_pos_left s s1
  have an : A * N ≤ 3 * s ^ 3 := by
    calc A * N ≤ s * (3 * (s * s)) := Nat.mul_le_mul big (by omega)
      _ = 3 * s ^ 3 := by rw [Nat.pow_succ, Nat.pow_two]; ac_rfl
  have up : A * (k + c) < 9 * s ^ 3 := by
    have : A * (k + c) ≤ A * (p + N) := Nat.mul_le_mul_left _ pl
    rw [Nat.mul_add A p N] at this; omega
  have up2 : (A * (k + c)) ^ 2 < (9 * s ^ 3) ^ 2 := by rw [Nat.pow_two, Nat.pow_two]; exact Nat.mul_lt_mul_of_lt_of_lt up up
  have low : (s ^ 3) ^ 2 ≤ 8 * g ^ 3 * n ^ 3 := by
    calc (s ^ 3) ^ 2 = (s * s) ^ 3 := by rw [← Nat.pow_mul, ← Nat.pow_two, ← Nat.pow_mul]
      _ ≤ (g * (2 * n)) ^ 3 := Nat.pow_le_pow_left (Nat.le_trans (by omega : s * s ≤ g * c) (Nat.mul_le_mul_left _ half)) 3
      _ = 8 * g ^ 3 * n ^ 3 := by rw [Nat.mul_pow, Nat.mul_pow, show (2:Nat) ^ 3 = 8 by rfl]; ac_rfl
  have c1 : A ^ 2 * (s ^ 3) ^ 2 ≤ 8 * g ^ 3 * m ^ 3 * (A * (k + c)) ^ 2 := by
    calc A ^ 2 * (s ^ 3) ^ 2 ≤ A ^ 2 * (8 * g ^ 3 * (m ^ 3 * (k + c) ^ 2)) := Nat.mul_le_mul_left _ (Nat.le_trans low (Nat.mul_le_mul_left _ r))
      _ = _ := by rw [Nat.mul_pow]; ac_rfl
  have c2 : 8 * g ^ 3 * m ^ 3 * (A * (k + c)) ^ 2 < 8 * g ^ 3 * m ^ 3 * (9 * s ^ 3) ^ 2 := Nat.mul_lt_mul_of_pos_left up2 (Nat.mul_pos (Nat.mul_pos (by decide) (Nat.pos_pow_of_pos 3 g1)) (Nat.pos_pow_of_pos 3 M0))
  have c3 : 8 * g ^ 3 * m ^ 3 * (9 * s ^ 3) ^ 2 ≤ A ^ 2 * (s ^ 3) ^ 2 := by
    rw [Nat.mul_pow, ← Nat.mul_assoc]; refine Nat.mul_le_mul_right _ ?_
    rw [← hA, Nat.mul_pow, Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul]
    have a : m ^ 3 ≤ m ^ (2*2) := Nat.pow_le_pow_right M0 (by decide)
    have b : g ^ 3 ≤ g ^ (2*2) := Nat.pow_le_pow_right g1 (by decide)
    have ab := Nat.mul_le_mul b a
    calc 8 * g ^ 3 * m ^ 3 * 9 ^ 2 = 648 * (g ^ 3 * m ^ 3) := by rw [show (9:Nat) ^ 2 = 81 by rfl, show 648 = 8 * 81 by rfl]; ac_rfl
      _ ≤ 676 * (g ^ (2*2) * m ^ (2*2)) := Nat.mul_le_mul (by decide) ab
      _ = _ := by rw [show (26:Nat) ^ 2 = 676 by rfl]; ac_rfl
  omega
/-! ## 3. Growth by a fixed factor loses things -/
open Classical in
/-- **Growth by at most a factor g at each beat.** Every finite frame (M meanings). R0 is the record at the beginning of some beat, as a run can reach it: good, at least half its things made, s² things or more, s ≥ 26 M² g². Later beats begin where `cut` says: at a record T the present
beat began with `cut T` things, not fewer than R0 has, and now there are at most g times as many. At each act each thing of the pool is as likely as any other. Take any list G of things. Then for EVERY L the chance that something in G is made within L acts is at most |G| × 26 M² g² / s. -/
theorem factor_loses (ms : List M) (cov : ∀ m, m ∈ ms) (M0 : 0 < ms.length) {R0 : Rec M} (r0 : Good F R0) (half : R0.length ≤ 2 * (R0.filter isMade).length) (G : List (Thing M)) {s g : Nat} (g1 : 1 ≤ g) (size : s * s ≤ R0.length)
    (big : 26 * ms.length ^ 2 * g ^ 2 ≤ s) {cut : Rec M → Nat} (c1 : ∀ T, R0.length ≤ T.length → R0.length ≤ cut T ∧ cut T ≤ T.length ∧ T.length ≤ g * cut T) {L w h : Nat}
    (sh : Share (fun c => decide (c ∈ G)) (pool F cut) L R0 w h) : h * s ≤ G.length * (26 * ms.length ^ 2 * g ^ 2) * w := by
  obtain ⟨r, t, e, l⟩ := root R0.length
  have sr : s ≤ r := Nat.le_of_not_lt fun lt => by
    have : (r+1) * (r+1) ≤ s * s := Nat.mul_le_mul lt lt
    rw [Nat.add_mul, Nat.mul_add] at this; omega
  -- every record on the way, back to R0, is good and at least half made
  let Q : Rec M → Prop := fun T => R0.length ≤ T.length ∧ ∀ j, R0.length + j ≤ T.length → Good F (T.drop j) ∧ (T.drop j).length ≤ 2 * ((T.drop j).filter isMade).length
  have q0 : Q R0 := ⟨Nat.le_refl _, fun j h => by
    cases j with
    | zero => exact ⟨r0, half⟩
    | succ j => omega⟩
  have keep : ∀ T c, Q T → c ∈ pool F cut T → Q (c :: T) := fun T c q hc => by
    refine ⟨by rw [List.length_cons]; have := q.1; omega, fun j h => ?_⟩
    cases j with
    | zero =>
      obtain ⟨g0, hf⟩ := q.2 0 q.1; obtain ⟨g', i⟩ := Good.next F g0 (pool_ready F hc)
      refine ⟨g', ?_⟩
      show (c :: T).length ≤ 2 * ((c :: T).filter isMade).length
      have hf : T.length ≤ 2 * (T.filter isMade).length := hf
      rw [List.filter_cons_of_pos i, List.length_cons, List.length_cons]; omega
    | succ j => rw [List.length_cons] at h; exact q.2 j (by omega)
  have start : ∀ T, Q T → Good F (T.drop (T.length - cut T)) ∧ (T.drop (T.length - cut T)).length ≤ 2 * ((T.drop (T.length - cut T)).filter isMade).length := fun T q =>
    q.2 _ (by have := c1 T q.1; omega)
  have a := shrinking_pool (rdy := pool F cut) (wt := fun _ _ => 1) (G := G) (A := 26 * ms.length ^ 2 * g ^ 2) (a := 1) (b := 1) (Q := Q) keep (fun T q => pool_nodup F (start T q).1.1)
    (fun T r' t' q len le => by
      obtain ⟨x, y, z⟩ := c1 T q.1
      have dl : (T.drop (T.length - cut T)).length = cut T := by rw [List.length_drop]; omega
      refine pool_is_large F ms cov M0 (start T q).1 (start T q).2 (by rw [dl]; exact z) g1 len le (Nat.le_trans big (Nat.le_of_not_lt fun lt => ?_)) (by rw [dl]; exact pool_len F (start T q).1.1 y)
      have : (r'+1) * (r'+1) ≤ s * s := Nat.mul_le_mul lt lt
      have := q.1; rw [Nat.add_mul, Nat.mul_add] at *; omega)
    (fun _ _ _ _ => ⟨Nat.le_refl _, Nat.le_refl _⟩) (even sh) q0 r t e l
  rw [Nat.one_mul, Nat.one_mul] at a
  have b : h * r * ((r+1) * (2*r+1)) ≤ G.length * (26 * ms.length ^ 2 * g ^ 2) * w * ((r+1) * (2*r+1)) := by
    calc h * r * ((r+1) * (2*r+1)) = h * (r * (r+1) * (2*r+1)) := by ac_rfl
      _ ≤ G.length * (26 * ms.length ^ 2 * g ^ 2) * w * ((2*r+1) * (r+1)) := Nat.le_trans (Nat.le_add_right _ _) a
      _ = _ := by rw [Nat.mul_comm (2*r+1)]
  exact Nat.le_trans (Nat.mul_le_mul_left _ sr) (cancel b (Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _)))
/-! ## 4. Within a beat: m of k -/
/-- Taken one after the other from k, all alike and without putting back, a given one is among the first m with chance exactly m / k. Q k T: at T there are k left, and p is one of them. -/
theorem m_of_k {p : Thing M} {pr : Thing M → Bool} (is : ∀ c, pr c = true ↔ c = p) {rdy : Rec M → List (Thing M)} {Q : Nat → Rec M → Prop} (has : ∀ k T, Q k T → (rdy T).Nodup ∧ (rdy T).length = k ∧ p ∈ rdy T)
    (next : ∀ k T c, Q (k+1) T → c ∈ rdy T → c ≠ p → Q k (c :: T)) : ∀ {m T w h}, Share pr rdy m T w h → ∀ k, Q k T → m ≤ k → h * k = m * w := by
  intro m T w h sh; induction sh with
  | stop => intro k _ _; rw [Nat.zero_mul, Nat.zero_mul]
  | @act i T g h hit miss ih =>
    intro k q le
    obtain ⟨nd, len, inn⟩ := has k T q
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have hp : pr p = true := (is p).2 rfl
    have one : (rdy T).countP pr = 1 := by
      have a : 0 < (rdy T).countP pr := List.countP_pos_iff.2 ⟨p, inn, hp⟩
      have b : (rdy T).countP pr ≤ [p].length := by
        rw [List.countP_eq_length_filter]; exact no_longer (nd.filter _) fun c hc => by rw [(is c).1 (List.mem_filter.1 hc).2]; exact List.mem_singleton.2 rfl
      rw [List.length_singleton] at b; omega
    have sum : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy T) → total l h * j + l.countP pr * (i * g) = l.countP pr * (g * j) + l.length * (i * g) := by
      intro l; induction l with
      | nil => intro _; simp [total]
      | cons c l ihl =>
        intro sub
        have x := ihl fun c h => sub c (List.mem_cons_of_mem _ h)
        have cin := sub c (List.mem_cons_self _ _)
        show (h c + total l h) * j + _ = _
        rw [Nat.add_mul, List.length_cons, Nat.succ_mul]
        by_cases e : pr c = true
        · rw [List.countP_cons_of_pos _ _ e, hit c cin e, Nat.succ_mul, Nat.succ_mul]; omega
        · rw [List.countP_cons_of_neg _ _ e]
          have y := ih c cin (by simpa using e) j (next j T c q cin fun k => e (k ▸ hp)) (by omega)
          omega
    have x := sum (rdy T) fun _ h => h
    rw [one, len, Nat.one_mul, Nat.one_mul, Nat.succ_mul] at x
    have x : total (rdy T) h * j = g * j + j * (i * g) := by omega
    rw [len]
    cases j with
    | zero =>
      have i0 : i = 0 := by omega
      subst i0
      -- only p is left
      match e : rdy T, len, inn with
      | [c], _, inn =>
        have : c = p := (List.mem_singleton.1 inn).symm
        subst this; have := hit c (by rw [e]; exact List.mem_singleton.2 rfl) hp
        show (h c + 0) * _ = _; rw [this]; omega
    | succ j =>
      have y : total (rdy T) h = (i+1) * g := Nat.eq_of_mul_eq_mul_right (Nat.succ_pos j) (by
        have e : (i+1) * g * (j+1) = i * g * (j+1) + g * (j+1) := by rw [Nat.succ_mul i g, Nat.add_mul]
        rw [Nat.mul_comm (j+1)] at x; rw [x, e, Nat.add_comm])
      rw [y, Nat.mul_assoc]
end Audit23
#print axioms Audit23.shrinking_pool
#print axioms Audit23.pool_len
#print axioms Audit23.pool_is_large
#print axioms Audit23.factor_loses
#print axioms Audit23.m_of_k
