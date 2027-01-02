/-
Audit22.lean -- audit of Late.lean, section 4 (round 22). Lean 4.15.0, core only. No `sorry`. Imports Late.
1. `reaches`, `ready_for_it`  every run from start items meets the premises: after n acts, n ≥ how many start items, n + that number ≥ s².
2. `one_number`               the tickets give one number: whatever way they are given out, h / w is the same. So "the chance" is well said. Also for uneven odds.
3. `odds_are_there`           uneven odds can always be given out.
4. `any_odds`                 the widest form: if at a record with N things no single one is picked with a chance above a(N) / D, any of m things is made within L acts with chance at most m (a(N) + ... + a(N+L-1)) / D. No frame is used.
5. `hardly_ever_odds`         odds anywhere between a and b, whatever they look at: the bound of `hardly_ever` times b / a, for every number of acts.
-/
import Late
namespace Audit22
open OnlyThoseTwo Thing Now Late
variable {M : Type} (F : Frame M)
/-! ## 1. Every run gets there -/
/-- R is reached from S by acts, each of two others that are there, not done before -/
abbrev Reached (S R : Rec M) : Prop := Later F (fun _ _ _ => True) S R
theorem reaches {S R : Rec M} (once : S.Nodup) (st : ∀ c ∈ S, isMade c = false) (r : Reached F S R) : Good F R ∧ R.length = S.length + (R.filter isMade).length := by
  induction r with
  | refl =>
    refine ⟨⟨once, fun u v h => by have := st _ h; cases this⟩, ?_⟩
    have : S.filter isMade = [] := List.filter_eq_nil_iff.2 fun c h => by rw [st c h]; decide
    rw [this]; rfl
  | @act T u v _ al ih =>
    have c : made u v ∈ rdyL F T := (mem_rdyL F).2 ⟨u, v, rfl, al.1, al.2.1, al.2.2.1, al.2.2.2.2⟩
    obtain ⟨g, i⟩ := Good.next F ih.1 c
    exact ⟨g, by rw [List.filter_cons_of_pos i, List.length_cons, List.length_cons, ih.2]; omega⟩
/-- the premises of `hardly_ever`, after n acts -/
theorem ready_for_it {S R : Rec M} (once : S.Nodup) (st : ∀ c ∈ S, isMade c = false) (r : Reached F S R) {n s : Nat} (acts : R.length = S.length + n) (n1 : S.length ≤ n) (n2 : s * s ≤ S.length + n) :
    Good F R ∧ R.length ≤ 2 * (R.filter isMade).length ∧ s * s ≤ R.length := by
  obtain ⟨g, e⟩ := reaches F once st r; exact ⟨g, by omega, by omega⟩
/-- and from a start with two others every number of acts is reached -/
theorem goes_on {S : Rec M} (o : ∃ u ∈ S, ∃ v ∈ S, F.B (mean F u) (mean F v) = true) : ∀ n, ∃ R, Reached F S R ∧ R.length = S.length + n
  | 0 => ⟨S, .refl, rfl⟩
  | n+1 => by
    obtain ⟨R, r, e⟩ := goes_on o n; obtain ⟨u, hu, v, hv, b⟩ := o
    obtain ⟨u', v', a⟩ := never_stops F (L := fun _ _ _ => True) (fun _ _ _ _ _ => trivial) (fun _ _ _ _ _ _ _ _ => trivial) (fun _ _ _ _ _ => trivial) ⟨[], u, v, b, trivial⟩ ⟨u, hu, v, hv, b⟩ r
    exact ⟨_, .act r a, by rw [List.length_cons, e]; rfl⟩
/-! ## 2, 3. Uneven odds -/
/-- `Odds P rdy wt L R w h`: like `Share`, but at the record R the thing c gets tickets in the proportion wt R c. A record lists its things newest first, so the odds may look at everything: the two, the company, the order, the past. -/
inductive Odds (P : Thing M → Bool) (rdy : Rec M → List (Thing M)) (wt : Rec M → Thing M → Nat) : Nat → Rec M → Nat → Nat → Prop
  | stop (R : Rec M) (w : Nat) : Odds P rdy wt 0 R w 0
  | act {L : Nat} {R : Rec M} {g : Nat} (h : Thing M → Nat) (hit : ∀ c ∈ rdy R, P c = true → h c = g * wt R c) (miss : ∀ c ∈ rdy R, P c = false → Odds P rdy wt L (c :: R) (g * wt R c) (h c)) :
      Odds P rdy wt (L+1) R (g * total (rdy R) (wt R)) (total (rdy R) h)
variable {P : Thing M → Bool} {rdy : Rec M → List (Thing M)} {wt : Rec M → Thing M → Nat}
theorem total_one (l : List (Thing M)) : total l (fun _ => 1) = l.length := by
  induction l with
  | nil => rfl
  | cons c l ih => show 1 + total l _ = _; rw [ih, List.length_cons, Nat.add_comm]
/-- even odds are the case where all weights are 1 -/
theorem even {L R w h} (s : Share P rdy L R w h) : Odds P rdy (fun _ _ => 1) L R w h := by
  induction s with
  | stop => exact .stop _ _
  | @act L R g h hit _ ih => rw [← total_one (rdy R)]; exact .act h (fun c hc p => by rw [Nat.mul_one]; exact hit c hc p) fun c hc p => by rw [Nat.mul_one]; exact ih c hc p
theorem total_same {l : List (Thing M)} {f f' : Thing M → Nat} {a b : Nat} (e : ∀ c ∈ l, f c * a = f' c * b) : total l f * a = total l f' * b := by
  induction l with
  | nil => simp [total]
  | cons c l ih => show (f c + total l f) * a = (f' c + total l f') * b; rw [Nat.add_mul, Nat.add_mul, e c (List.mem_cons_self _ _), ih fun c h => e c (List.mem_cons_of_mem _ h)]
theorem total_le {l : List (Thing M)} {f f' : Thing M → Nat} (e : ∀ c ∈ l, f c ≤ f' c) : total l f ≤ total l f' := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons c l ih => exact Nat.add_le_add (e c (List.mem_cons_self _ _)) (ih fun c h => e c (List.mem_cons_of_mem _ h))
/-- a chance is at most 1 -/
theorem at_most_one {L R w h} (o : Odds P rdy wt L R w h) : h ≤ w := by
  induction o with
  | stop => exact Nat.zero_le _
  | @act L R g h hit _ ih =>
    rw [← total_mul]; refine total_le fun c hc => ?_
    cases p : P c with
    | true => exact Nat.le_of_eq (hit c hc p)
    | false => exact ih c hc p
/-- **One number.** However the tickets are given out, h / w is the same. -/
theorem one_number : ∀ {L R w h w' h'}, Odds P rdy wt L R w h → Odds P rdy wt L R w' h' → h * w' = h' * w := by
  intro L R w h w' h' s; induction s generalizing w' h' with
  | stop => intro s'; cases s'; rw [Nat.zero_mul, Nat.zero_mul]
  | @act L R g h hit miss ih =>
    intro s'; cases s' with
    | @act _ _ g' h' hit' miss' =>
      have e : ∀ c ∈ rdy R, h c * g' = h' c * g := fun c hc => by
        cases p : P c with
        | true => rw [hit c hc p, hit' c hc p]; ac_rfl
        | false =>
          rcases Nat.eq_zero_or_pos (wt R c) with z | z
          · have a := at_most_one (miss c hc p); have b := at_most_one (miss' c hc p)
            rw [z, Nat.mul_zero] at a b; rw [Nat.le_zero.1 a, Nat.le_zero.1 b, Nat.zero_mul, Nat.zero_mul]
          · refine Nat.eq_of_mul_eq_mul_right z ?_
            calc h c * g' * wt R c = h c * (g' * wt R c) := Nat.mul_assoc _ _ _
              _ = h' c * (g * wt R c) := ih c hc p (miss' c hc p)
              _ = _ := (Nat.mul_assoc _ _ _).symm
      calc _ = (total (rdy R) h * g') * total (rdy R) (wt R) := (Nat.mul_assoc _ _ _).symm
        _ = (total (rdy R) h' * g) * total (rdy R) (wt R) := by rw [total_same e]
        _ = _ := Nat.mul_assoc _ _ _
theorem Odds.scale {L R w h} (s : Odds P rdy wt L R w h) (t : Nat) : Odds P rdy wt L R (t * w) (t * h) := by
  induction s with
  | stop R w => rw [Nat.mul_zero]; exact .stop _ _
  | @act L R g h hit _ ih =>
    rw [← Nat.mul_assoc, ← total_mul (rdy R) h t]
    exact .act _ (fun c hc p => by show t * h c = _; rw [hit c hc p, Nat.mul_assoc]) fun c hc p => by rw [Nat.mul_assoc]; exact ih c hc p
/-- **Uneven odds can always be given out:** if at every record that comes up something is ready and all odds are above 0. -/
theorem odds_are_there {Q : Nat → Rec M → Prop} (keep : ∀ n R c, Q (n+1) R → c ∈ rdy R → Q n (c :: R)) (go : ∀ n R, Q (n+1) R → rdy R ≠ []) (pos : ∀ n R c, Q (n+1) R → c ∈ rdy R → 0 < wt R c) :
    ∀ L R, Q L R → ∃ w h, 0 < w ∧ Odds P rdy wt L R w h
  | 0, R, _ => ⟨1, 0, Nat.one_pos, .stop _ _⟩
  | L+1, R, q => by
    have one : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy R) → ∃ g, 0 < g ∧ ∀ c ∈ l, ∃ h, Odds P rdy wt L (c :: R) (g * wt R c) h := by
      intro l; induction l with
      | nil => exact fun _ => ⟨1, Nat.one_pos, fun _ h => by cases h⟩
      | cons c l ih =>
        intro sub
        obtain ⟨g, g0, a⟩ := ih fun c h => sub c (List.mem_cons_of_mem _ h)
        obtain ⟨w, h, w0, s⟩ := odds_are_there keep go pos L _ (keep _ _ _ q (sub c (List.mem_cons_self _ _)))
        refine ⟨g * w, Nat.mul_pos g0 w0, fun d hd => ?_⟩
        rcases List.mem_cons.1 hd with e | hd
        · rw [e, show g * w * wt R c = (g * wt R c) * w by ac_rfl]; exact ⟨_, s.scale _⟩
        · obtain ⟨h', s'⟩ := a d hd; rw [show g * w * wt R d = w * (g * wt R d) by ac_rfl]; exact ⟨_, s'.scale w⟩
    obtain ⟨g, g0, a⟩ := one (rdy R) fun _ h => h
    have : ∀ c, ∃ h, (c ∈ rdy R → P c = true → h = g * wt R c) ∧ (c ∈ rdy R → P c = false → Odds P rdy wt L (c :: R) (g * wt R c) h) := fun c => by
      cases p : P c with
      | true => exact ⟨_, fun _ _ => rfl, fun _ e => absurd e (by decide)⟩
      | false =>
        by_cases hc : c ∈ rdy R
        · obtain ⟨h, s⟩ := a c hc; exact ⟨h, fun _ e => absurd e (by decide), fun _ _ => s⟩
        · exact ⟨0, fun h => absurd h hc, fun h => absurd h hc⟩
    obtain ⟨h, hh⟩ := Classical.axiomOfChoice this
    have w0 : 0 < total (rdy R) (wt R) := by
      cases e : rdy R with
      | nil => exact absurd e (go _ _ q)
      | cons c l => have := pos _ _ c q (by rw [e]; exact List.mem_cons_self _ _); show 0 < wt R c + _; omega
    exact ⟨_, _, Nat.mul_pos g0 w0, .act h (fun c hc p => (hh c).1 hc p) fun c hc p => (hh c).2 hc p⟩
/-! ## 4. The widest form -/
def tail (a : Nat → Nat) (N : Nat) : Nat → Nat | 0 => 0 | L+1 => a N + tail a (N+1) L
open Classical in
theorem countG {G l : List (Thing M)} (nd : l.Nodup) : l.countP (fun c => decide (c ∈ G)) ≤ G.length := by
  rw [List.countP_eq_length_filter]; exact no_longer (nd.filter _) fun c hc => of_decide_eq_true (List.mem_filter.1 hc).2
open Classical in
/-- **Any odds without a lasting favourite.** Q holds along the runs. If at a record with N things no single ready one is picked with a chance above a(N) / D, then any of the things in G is made within L acts with chance at most
|G| (a(N) + a(N+1) + ... + a(N+L-1)) / D. So if the a(N) / D have a finite sum, what is ready late is hardly ever made. Nothing is asked of the frame, nor of what is made. -/
theorem any_odds {G : List (Thing M)} {a : Nat → Nat} {D : Nat} {Q : Rec M → Prop} (keep : ∀ T c, Q T → c ∈ rdy T → Q (c :: T)) (once : ∀ T, Q T → (rdy T).Nodup)
    (cap : ∀ T c, Q T → c ∈ rdy T → wt T c * D ≤ a T.length * total (rdy T) (wt T)) :
    ∀ {L R w h}, Odds (fun c => decide (c ∈ G)) rdy wt L R w h → Q R → h * D ≤ G.length * tail a R.length L * w := by
  intro L R w h s; induction s with
  | stop => intro _; rw [Nat.zero_mul]; exact Nat.zero_le _
  | @act L R g h hit miss ih =>
    intro q
    generalize hW : total (rdy R) (wt R) = W at *
    have sum : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy R) → total l h * D ≤ l.countP (fun c => decide (c ∈ G)) * (a R.length * (g * W)) + G.length * tail a (R.length+1) L * (g * total l (wt R)) := by
      intro l; induction l with
      | nil => intro _; simp [total]
      | cons c l ihl =>
        intro sub
        have b := ihl fun c h => sub c (List.mem_cons_of_mem _ h)
        have cin := sub c (List.mem_cons_self _ _)
        show (h c + total l h) * D ≤ _ + _ * (g * (wt R c + total l (wt R)))
        rw [Nat.add_mul, Nat.mul_add g, Nat.mul_add]
        by_cases p : decide (c ∈ G) = true
        · have e : (c :: l).countP (fun c => decide (c ∈ G)) = l.countP (fun c => decide (c ∈ G)) + 1 := List.countP_cons_of_pos _ _ p
          have k : h c * D ≤ a R.length * (g * W) := by
            rw [hit c cin p, ← hW]
            calc g * wt R c * D = g * (wt R c * D) := Nat.mul_assoc _ _ _
              _ ≤ g * (a R.length * total (rdy R) (wt R)) := Nat.mul_le_mul_left _ (cap R c q cin)
              _ = _ := by ac_rfl
          rw [e, Nat.succ_mul]; omega
        · have e : (c :: l).countP (fun c => decide (c ∈ G)) = l.countP (fun c => decide (c ∈ G)) := List.countP_cons_of_neg _ _ p
          have k := ih c cin (by simpa using p) (keep R c q cin)
          rw [List.length_cons] at k; rw [e]; omega
    have b := sum (rdy R) fun _ h => h
    rw [hW] at b
    have k : (rdy R).countP (fun c => decide (c ∈ G)) * (a R.length * (g * W)) ≤ G.length * (a R.length * (g * W)) := Nat.mul_le_mul_right _ (countG (once R q))
    show _ ≤ G.length * (a R.length + tail a (R.length+1) L) * (g * W)
    rw [Nat.mul_add, Nat.add_mul, Nat.mul_assoc G.length (a R.length)]; omega
/-! ## 5. Odds between a and b, in every finite frame, for every number of acts -/
open Classical in
theorem shrinking_odds {G : List (Thing M)} {A a b : Nat} {Q : Rec M → Prop} (keep : ∀ T c, Q T → c ∈ rdyL F T → Q (c :: T)) (once : ∀ T, Q T → T.Nodup)
    (many : ∀ T s t, Q T → T.length = s * s + t → t ≤ 2 * s → s * (s+1) * (2*s+1) ≤ A * (rdyL F T).length)
    (fair : ∀ T c, Q T → c ∈ rdyL F T → a ≤ wt T c ∧ wt T c ≤ b) :
    ∀ {L R w h}, Odds (fun c => decide (c ∈ G)) (rdyL F) wt L R w h → Q R → ∀ s t, R.length = s * s + t → t ≤ 2 * s →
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
    have few := countG (G := G) (nodup_grid (fun u => R.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ R)) (fun _ => (once R q).filter _) (once R q) : (rdyL F R).Nodup)
    generalize hD : s * (s+1) * (2*s+1) = D at k; generalize hE : (2*s+1) * (s+1) = E; generalize hB : b * G.length * A = B
    generalize hW : total (rdyL F R) (wt R) = W at *
    have tE : t + 1 ≤ E := by
      rw [← hE]; calc t + 1 ≤ (2*s+1) * 1 := by omega
        _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
    -- the whole weight is at least a for each ready one
    have aW : a * (rdyL F R).length ≤ W := by
      rw [← hW, ← total_one, ← total_mul]; exact total_le fun c hc => by rw [Nat.mul_one]; exact (fair R c q hc).1
    have inG : ∀ c ∈ rdyL F R, decide (c ∈ G) = true → a * h c * D ≤ A * b * (g * W) := by
      intro c hc p; rw [hit c hc p]
      calc a * (g * wt R c) * D ≤ a * (g * b) * (A * (rdyL F R).length) := Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (fair R c q hc).2)) k
        _ = A * b * (g * (a * (rdyL F R).length)) := by ac_rfl
        _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ aW)
    have out : ∀ c ∈ rdyL F R, decide (c ∈ G) = false → a * h c * D + B * (g * wt R c) * (t+1) ≤ B * (g * wt R c) * E := by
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
    have sum : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdyL F R) → a * total l h * D + B * (g * total l (wt R)) * (t+1) ≤ l.countP (fun c => decide (c ∈ G)) * (A * b * (g * W)) + B * (g * total l (wt R)) * E := by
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
    have x := sum (rdyL F R) fun _ h => h
    rw [hW] at x
    have y : (rdyL F R).countP (fun c => decide (c ∈ G)) * (A * b * (g * W)) ≤ B * (g * W) := by
      calc _ ≤ G.length * (A * b * (g * W)) := Nat.mul_le_mul_right _ few
        _ = _ := by rw [← hB]; ac_rfl
    rw [Nat.mul_succ] at x; omega
open Classical in
/-- **Odds need not be even.** As `hardly_ever`, but at each act the odds of the ready ones may be anything from a to b, 0 < a, and may look at whatever they like. Then for every L the chance that something in G is made within L acts is at most
|G| × 26 M² × b / (a s). -/
theorem hardly_ever_odds (ms : List M) (cov : ∀ m, m ∈ ms) (M0 : 0 < ms.length) {R : Rec M} (g : Good F R) (half : R.length ≤ 2 * (R.filter isMade).length) (G : List (Thing M)) {s a b : Nat} (size : s * s ≤ R.length)
    (big : 26 * ms.length ^ 2 ≤ s) (fair : ∀ T c, c ∈ rdyL F T → a ≤ wt T c ∧ wt T c ≤ b) {L w h : Nat} (sh : Odds (fun c => decide (c ∈ G)) (rdyL F) wt L R w h) : a * h * s ≤ b * G.length * (26 * ms.length ^ 2) * w := by
  obtain ⟨r, t, e, l⟩ := root R.length
  have sr : s ≤ r := Nat.le_of_not_lt fun lt => by
    have : (r+1) * (r+1) ≤ s * s := Nat.mul_le_mul lt lt
    rw [Nat.add_mul, Nat.mul_add] at this; omega
  have x := shrinking_odds F (G := G) (A := 26 * ms.length ^ 2) (a := a) (b := b) (Q := fun T => Good F T ∧ T.length ≤ 2 * (T.filter isMade).length ∧ s * s ≤ T.length)
    (fun T c q hc => by
      obtain ⟨g', i⟩ := Good.next F q.1 hc
      refine ⟨g', ?_, by rw [List.length_cons]; exact Nat.le_succ_of_le q.2.2⟩
      rw [List.filter_cons_of_pos i, List.length_cons, List.length_cons]; have := q.2.1; omega)
    (fun T q => q.1.1)
    (fun T r' t' q len le => enough_ready F ms cov M0 q.1 q.2.1 len le (Nat.le_trans big (Nat.le_of_not_lt fun lt => by
      have : (r'+1) * (r'+1) ≤ s * s := Nat.mul_le_mul lt lt
      have := q.2.2; rw [Nat.add_mul, Nat.mul_add] at *; omega)))
    (fun T c _ hc => fair T c hc) sh ⟨g, half, size⟩ r t e l
  have y : a * h * r * ((r+1) * (2*r+1)) ≤ b * G.length * (26 * ms.length ^ 2) * w * ((r+1) * (2*r+1)) := by
    calc a * h * r * ((r+1) * (2*r+1)) = a * h * (r * (r+1) * (2*r+1)) := by ac_rfl
      _ ≤ b * G.length * (26 * ms.length ^ 2) * w * ((2*r+1) * (r+1)) := Nat.le_trans (Nat.le_add_right _ _) x
      _ = _ := by rw [Nat.mul_comm (2*r+1)]
  exact Nat.le_trans (Nat.mul_le_mul_left _ sr) (cancel y (Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _)))
end Audit22
#print axioms Audit22.reaches
#print axioms Audit22.ready_for_it
#print axioms Audit22.goes_on
#print axioms Audit22.one_number
#print axioms Audit22.odds_are_there
#print axioms Audit22.any_odds
#print axioms Audit22.hardly_ever_odds
