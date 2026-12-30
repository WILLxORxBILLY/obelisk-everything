/-
Late.lean -- one act at a time, all ready ones equally likely: what is ready late is hardly ever made. Lean 4.15.0 core only. No `sorry`. Imports Now.
Section 1 (`ever_needs_names`), the tickets of section 2 and the count of section 3 are the auditor's (round 20, Audit20.lean). Section 4, one bound for every number of acts, is new.
-/
import Now
namespace Late
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## 1. "Ever, by the two only" is not enough: names are used -/
/-- E looks at the two only and reads what they mean; some two others are compared; whatever E asks for is done. Still [y, x] is never made. -/
theorem ever_needs_names : ∃ (E : Thing (Fin 4) → Thing (Fin 4) → Prop) (R : Nat → Rec (Fin 4)), R 0 = [x, y] ∧
    (∀ u v u' v', mean one u = mean one u' → mean one v = mean one v' → E u v → E u' v') ∧ (∃ u v, one.B (mean one u) (mean one v) = true ∧ E u v) ∧
    (∀ u v, E u v → one.B (mean one u) (mean one v) = true → (∃ n, u ∈ R n) → (∃ n, v ∈ R n) → ∃ n, made u v ∈ R n) ∧
    From one (R 0) (made y x) ∧ ∀ n, made y x ∉ R n := by
  let R : Nat → Rec (Fin 4) := fun n => match n with | 0 => [x, y] | _+1 => [made x y, x, y]
  have inR : ∀ n c, c ∈ R n → c = made x y ∨ c = x ∨ c = y := fun n c h => by
    cases n with
    | zero => rcases List.mem_cons.1 h with h | h
              · exact .inr (.inl h)
              · exact .inr (.inr (List.mem_singleton.1 h))
    | succ n => rcases List.mem_cons.1 h with h | h
                · exact .inl h
                · rcases List.mem_cons.1 h with h | h
                  · exact .inr (.inl h)
                  · exact .inr (.inr (List.mem_singleton.1 h))
  refine ⟨fun u v => mean one u = 1 ∧ mean one v = 2, R, rfl, fun u v u' v' e e' h => ⟨e ▸ h.1, e' ▸ h.2⟩, ⟨x, y, by decide, rfl, rfl⟩, ?_, ?_, ?_⟩
  · rintro u v ⟨h1, h2⟩ _ ⟨n, hu⟩ ⟨m, hv⟩
    have hu : u = x := by
      rcases inR n u hu with e | e | e
      · rw [e] at h1; exact absurd h1 (by decide)
      · exact e
      · rw [e] at h1; exact absurd h1 (by decide)
    have hv : v = y := by
      rcases inR m v hv with e | e | e
      · rw [e] at h2; exact absurd h2 (by decide)
      · rw [e] at h2; exact absurd h2 (by decide)
      · exact e
    exact ⟨1, by rw [hu, hv]; exact List.mem_cons_self _ _⟩
  · exact .made (.there (by simp [R])) (.there (by simp [R])) (by decide)
  · intro n h
    rcases inR n _ h with e | e | e
    · injection e with e _; exact absurd (congrArg (mean one) e) (by decide)
    · cases e
    · cases e
/-! ## 2. Equal chances, finite form. Tickets in place of fractions. -/
def total (l : List (Thing M)) (f : Thing M → Nat) : Nat := l.foldr (fun c s => f c + s) 0
/-- `Share P rdy L R w h`: w tickets stand at the record R. At each of the next L acts the tickets of a record are shared out equally among the things that can be made next (`rdy`), g to each.
h is how many tickets go through the making of a thing in P. So h / w is the chance that a thing in P gets made within L acts. -/
inductive Share (P : Thing M → Bool) (rdy : Rec M → List (Thing M)) : Nat → Rec M → Nat → Nat → Prop
  | stop (R : Rec M) (w : Nat) : Share P rdy 0 R w 0
  | act {L : Nat} {R : Rec M} {g : Nat} (h : Thing M → Nat) (hit : ∀ c ∈ rdy R, P c = true → h c = g) (miss : ∀ c ∈ rdy R, P c = false → Share P rdy L (c :: R) g (h c)) :
      Share P rdy (L+1) R (g * (rdy R).length) (total (rdy R) h)
theorem total_mul (l : List (Thing M)) (f : Thing M → Nat) (t : Nat) : total l (fun c => t * f c) = t * total l f := by
  induction l with
  | nil => rfl
  | cons c l ih => show t * f c + total l _ = t * (f c + total l f); rw [ih, Nat.mul_add]
theorem Share.scale {P : Thing M → Bool} {rdy : Rec M → List (Thing M)} {L R w h} (s : Share P rdy L R w h) (t : Nat) : Share P rdy L R (t * w) (t * h) := by
  induction s with
  | stop R w => rw [Nat.mul_zero]; exact .stop _ _
  | @act L R g h hit _ ih => rw [← Nat.mul_assoc, ← total_mul]; exact .act _ (fun c hc p => by show t * h c = _; rw [hit c hc p]) fun c hc p => ih c hc p
/-- The tickets can always be given out: where something is always ready, there are such numbers w and h, with w above 0. -/
theorem there_is_a_share {P : Thing M → Bool} {rdy : Rec M → List (Thing M)} {Q : Nat → Rec M → Prop} (keep : ∀ n R c, Q (n+1) R → c ∈ rdy R → Q n (c :: R)) (go : ∀ n R, Q (n+1) R → rdy R ≠ []) :
    ∀ L R, Q L R → ∃ w h, 0 < w ∧ Share P rdy L R w h
  | 0, R, _ => ⟨1, 0, Nat.one_pos, .stop _ _⟩
  | L+1, R, q => by
    have each : ∀ c ∈ rdy R, ∃ w h, 0 < w ∧ Share P rdy L (c :: R) w h := fun c hc => there_is_a_share keep go L _ (keep _ _ _ q hc)
    have one : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy R) → ∃ g, 0 < g ∧ ∀ c ∈ l, ∃ h, Share P rdy L (c :: R) g h := by
      intro l; induction l with
      | nil => exact fun _ => ⟨1, Nat.one_pos, fun _ h => by cases h⟩
      | cons c l ih =>
        intro sub
        obtain ⟨g, g0, a⟩ := ih fun c h => sub c (List.mem_cons_of_mem _ h)
        obtain ⟨w, h, w0, s⟩ := each c (sub c (List.mem_cons_self _ _))
        refine ⟨g * w, Nat.mul_pos g0 w0, fun d hd => ?_⟩
        rcases List.mem_cons.1 hd with e | hd
        · rw [e]; exact ⟨_, s.scale g⟩
        · obtain ⟨h', s'⟩ := a d hd; rw [Nat.mul_comm]; exact ⟨_, s'.scale w⟩
    obtain ⟨g, g0, a⟩ := one (rdy R) fun _ h => h
    have : ∀ c, ∃ h, (c ∈ rdy R → P c = true → h = g) ∧ (c ∈ rdy R → P c = false → Share P rdy L (c :: R) g h) := fun c => by
      cases p : P c with
      | true => exact ⟨g, fun _ _ => rfl, fun _ e => absurd e (by decide)⟩
      | false =>
        by_cases hc : c ∈ rdy R
        · obtain ⟨h, s⟩ := a c hc; exact ⟨h, fun _ e => absurd e (by decide), fun _ _ => s⟩
        · exact ⟨0, fun h => absurd h hc, fun h => absurd h hc⟩
    obtain ⟨h, hh⟩ := Classical.axiomOfChoice this
    exact ⟨_, _, Nat.mul_pos g0 (List.length_pos.2 (go _ _ q)), .act h (fun c hc p => (hh c).1 hc p) fun c hc p => (hh c).2 hc p⟩
/-! ## 3. Many are ready, whatever the run was. Whole numbers only. -/
open Classical in
/-- all that can be made next -/
noncomputable def rdyL (R : Rec M) : List (Thing M) := R.flatMap fun u => (R.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ R)).map (made u)
theorem mem_rdyL {R : Rec M} {c : Thing M} : c ∈ rdyL F R ↔ ∃ u v, c = made u v ∧ Ready F R u v := by
  classical
  unfold rdyL; constructor
  · intro h; obtain ⟨u, hu, h⟩ := List.mem_flatMap.1 h; obtain ⟨v, hv, e⟩ := List.mem_map.1 h
    obtain ⟨hv, b⟩ := List.mem_filter.1 hv; have b := of_decide_eq_true b
    exact ⟨u, v, e.symm, hu, hv, b.1, b.2⟩
  · rintro ⟨u, v, e, hu, hv, b, n⟩
    exact List.mem_flatMap.2 ⟨u, hu, List.mem_map.2 ⟨v, List.mem_filter.2 ⟨hv, decide_eq_true ⟨b, n⟩⟩, e.symm⟩⟩
theorem nodup_grid {A : List (Thing M)} (f : Thing M → List (Thing M)) (nf : ∀ u, (f u).Nodup) : A.Nodup → (A.flatMap fun u => (f u).map (made u)).Nodup := by
  induction A with
  | nil => exact fun _ => List.Pairwise.nil
  | cons a A ih =>
    intro nA; obtain ⟨na, nA⟩ := List.nodup_cons.1 nA
    show ((f a).map (made a) ++ A.flatMap fun u => (f u).map (made u)).Pairwise (· ≠ ·)
    refine List.pairwise_append.2 ⟨(nf a).map _ fun u v h e => h (by injection e), ih nA, fun c hc d hd e => ?_⟩
    obtain ⟨v, _, e1⟩ := List.mem_map.1 hc; obtain ⟨u, hu, hd⟩ := List.mem_flatMap.1 hd; obtain ⟨w, _, e2⟩ := List.mem_map.1 hd
    rw [← e1, ← e2] at e; injection e with e _; exact na (e ▸ hu)
theorem grid_length (A P : List (Thing M)) : (A.flatMap fun u => P.map (made u)).length = A.length * P.length := by
  induction A with
  | nil => simp
  | cons a A ih => rw [List.flatMap_cons, List.length_append, List.length_map, ih, List.length_cons, Nat.succ_mul, Nat.add_comm]
open Classical in
theorem no_longer : ∀ {l l' : List (Thing M)}, l.Nodup → (∀ c ∈ l, c ∈ l') → l.length ≤ l'.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, l', nd, sub => by
    obtain ⟨na, nd⟩ := List.nodup_cons.1 nd
    have ha := sub a (List.mem_cons_self _ _)
    have := no_longer (l' := l'.erase a) nd fun c hc => (List.mem_erase_of_ne fun e => na (by rw [← e]; exact hc)).2 (sub c (List.mem_cons_of_mem _ hc))
    rw [List.length_erase_of_mem ha] at this
    have p : 0 < l'.length := List.length_pos.2 fun e => by rw [e] at ha; cases ha
    rw [List.length_cons]; omega
/-- each thing once, and each made thing is made of two others that are there -/
def Good (R : Rec M) : Prop := R.Nodup ∧ ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ F.B (mean F u) (mean F v) = true
def isMade : Thing M → Bool | start _ _ => false | made _ _ => true
open Classical in
/-- some meaning holds at least the mean number -/
theorem common (f : Thing M → M) : ∀ (ms : List M) (S : List (Thing M)), (∀ c ∈ S, f c ∈ ms) → S ≠ [] → ∃ m ∈ ms, S.length ≤ ms.length * (S.filter fun c => decide (f c = m)).length := by
  intro ms S cov ne
  have top : ∀ ms : List M, ms ≠ [] → ∃ m ∈ ms, ∀ m' ∈ ms, (S.filter fun c => decide (f c = m')).length ≤ (S.filter fun c => decide (f c = m)).length := by
    intro ms; induction ms with
    | nil => intro h; exact absurd rfl h
    | cons m ms ih =>
      intro _; by_cases e : ms = []
      · exact ⟨m, List.mem_cons_self _ _, fun m' h => by rw [e] at h; rw [List.mem_singleton.1 h]; exact Nat.le_refl _⟩
      · obtain ⟨k, hk, t⟩ := ih e
        rcases Nat.le_total (S.filter fun c => decide (f c = m)).length (S.filter fun c => decide (f c = k)).length with q | q
        · exact ⟨k, List.mem_cons_of_mem _ hk, fun m' h => (List.mem_cons.1 h).elim (fun e => e ▸ q) (t m')⟩
        · exact ⟨m, List.mem_cons_self _ _, fun m' h => (List.mem_cons.1 h).elim (fun e => e ▸ Nat.le_refl _) fun h => Nat.le_trans (t m' h) q⟩
  have add : ∀ (ms : List M) (T : List (Thing M)) (k : Nat), (∀ c ∈ T, f c ∈ ms) → (∀ m ∈ ms, (T.filter fun c => decide (f c = m)).length ≤ k) → T.length ≤ ms.length * k := by
    intro ms; induction ms with
    | nil => intro T k cov _; cases T with
      | nil => simp
      | cons c T => have := cov c (List.mem_cons_self _ _); cases this
    | cons m ms ih =>
      intro T k cov le
      have a := ih (T.filter fun c => !decide (f c = m)) k (fun c hc => by
          obtain ⟨h, h'⟩ := List.mem_filter.1 hc
          rcases List.mem_cons.1 (cov c h) with e | e
          · rw [decide_eq_true e] at h'; cases h'
          · exact e) fun m' h => by
        refine Nat.le_trans ?_ (le m' (List.mem_cons_of_mem _ h))
        rw [List.filter_filter]; simp only [← List.countP_eq_length_filter]
        exact List.countP_mono_left fun c _ h => by simp only [Bool.and_eq_true] at h; first | exact h.1 | exact h.2
      have b := le m (List.mem_cons_self _ _)
      have c : T.length = (T.filter fun c => decide (f c = m)).length + (T.filter fun c => !decide (f c = m)).length := by
        clear a b ih cov le; induction T with
        | nil => rfl
        | cons d T ih => by_cases h : f d = m <;> simp [h, ih] <;> omega
      rw [List.length_cons, Nat.succ_mul]; omega
  have msne : ms ≠ [] := fun e => by
    cases S with
    | nil => exact ne rfl
    | cons c S => have := cov c (List.mem_cons_self _ _); rw [e] at this; cases this
  obtain ⟨m, hm, t⟩ := top ms msne
  exact ⟨m, hm, add ms S _ cov t⟩
open Classical in
/-- **Many are ready.** ms lists the meanings, M of them. With n made things among the N things of R, and k ready comparisons: n³ ≤ M³ (k + N)². So k grows at least like n√n / M√M, along every run,
from every start, also with copies and with parts that are silent to each other. -/
theorem many_ready (ms : List M) (cov : ∀ m, m ∈ ms) {R : Rec M} (g : Good F R) : (R.filter isMade).length ^ 3 ≤ ms.length ^ 3 * ((rdyL F R).length + R.length) ^ 2 := by
  by_cases ne : R.filter isMade = []
  · rw [ne]; simp
  obtain ⟨m, _, hm⟩ := common (mean F) ms (R.filter isMade) (fun _ _ => cov _) ne
  let A := (R.filter isMade).filter fun c => decide (mean F c = m)
  let P := R.filter fun c => F.B m (mean F c)
  have hm : (R.filter isMade).length ≤ ms.length * A.length := hm
  have nA : A.Nodup := (g.1.filter _).filter _
  have nP : P.Nodup := g.1.filter _
  have line : ∀ a b, F.B a b = true → F.B (F.add a b) a = true ∧ F.B (F.add a b) b = true := fun a b h =>
    ⟨by rw [B_add', F.self, F.symm, h]; rfl, by rw [B_add', F.self, h]; rfl⟩
  -- a kind can be common only if many are other to it
  have one : A.length ≤ P.length * P.length := by
    rw [← grid_length]; refine no_longer nA fun c hc => ?_
    obtain ⟨h1, h2⟩ := List.mem_filter.1 hc; obtain ⟨h1, h3⟩ := List.mem_filter.1 h1; have h2 := of_decide_eq_true h2
    cases c with
    | start => cases h3
    | made u v =>
      obtain ⟨hu, hv, b⟩ := g.2 u v h1; have l := line _ _ b
      have h2 : F.add (mean F u) (mean F v) = m := h2
      rw [h2] at l
      exact List.mem_flatMap.2 ⟨u, List.mem_filter.2 ⟨hu, l.1⟩, List.mem_map.2 ⟨v, List.mem_filter.2 ⟨hv, l.2⟩, rfl⟩⟩
  -- all pairs of others are ready or done
  have two : A.length * P.length ≤ (rdyL F R).length + R.length := by
    rw [← grid_length, ← List.length_append]; refine no_longer (nodup_grid (fun _ => P) (fun _ => nP) nA) fun c hc => ?_
    obtain ⟨u, hu, hc⟩ := List.mem_flatMap.1 hc; obtain ⟨v, hv, e⟩ := List.mem_map.1 hc
    obtain ⟨h1, h2⟩ := List.mem_filter.1 hu; have h2 := of_decide_eq_true h2; obtain ⟨hv, b⟩ := List.mem_filter.1 hv
    by_cases old : made u v ∈ R
    · exact List.mem_append.2 (.inr (e ▸ old))
    · exact List.mem_append.2 (.inl ((mem_rdyL F).2 ⟨u, v, e.symm, (List.mem_filter.1 h1).1, hv, by rw [h2]; exact b, old⟩))
  generalize (R.filter isMade).length = n at hm; generalize A.length = a at *; generalize P.length = p at *; generalize (rdyL F R).length + R.length = q at two
  calc n ^ 3 ≤ (ms.length * a) ^ 3 := Nat.pow_le_pow_left hm 3
    _ = ms.length ^ 3 * (a ^ 2 * a) := by rw [Nat.mul_pow, Nat.pow_succ a 2]
    _ ≤ ms.length ^ 3 * (a ^ 2 * (p * p)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ one)
    _ = ms.length ^ 3 * (a * p) ^ 2 := by rw [Nat.mul_pow, Nat.pow_two p]
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left two 2)
theorem Good.next {R : Rec M} (g : Good F R) {c : Thing M} (h : c ∈ rdyL F R) : Good F (c :: R) ∧ isMade c = true := by
  obtain ⟨u, v, e, r⟩ := (mem_rdyL F).1 h
  refine ⟨⟨List.nodup_cons.2 ⟨by rw [e]; exact r.2.2.2, g.1⟩, fun u' v' h' => ?_⟩, by rw [e]; rfl⟩
  rcases List.mem_cons.1 h' with h' | h'
  · rw [e] at h'; injection h' with e1 e2
    exact ⟨List.mem_cons_of_mem _ (e1 ▸ r.1), List.mem_cons_of_mem _ (e2 ▸ r.2.1), by rw [e1, e2]; exact r.2.2.1⟩
  · obtain ⟨a, b, d⟩ := g.2 u' v' h'; exact ⟨List.mem_cons_of_mem _ a, List.mem_cons_of_mem _ b, d⟩
/-! ## 4. What is ready late is hardly EVER made: one bound for every number of acts -/
/-- every number is a square and a rest of at most twice the root -/
theorem root : ∀ n : Nat, ∃ r t, n = r * r + t ∧ t ≤ 2 * r := by
  intro n; induction n with
  | zero => exact ⟨0, 0, rfl, Nat.le_refl _⟩
  | succ n ih =>
    obtain ⟨r, t, e, l⟩ := ih
    by_cases c : t + 1 ≤ 2 * r
    · exact ⟨r, t+1, by omega, c⟩
    · exact ⟨r+1, 0, by rw [Nat.add_mul, Nat.mul_add]; omega, Nat.zero_le _⟩
theorem cancel {a b c : Nat} (h : a * c ≤ b * c) (p : 0 < c) : a ≤ b := Nat.le_of_mul_le_mul_left (by rw [Nat.mul_comm c, Nat.mul_comm c]; exact h) p
open Classical in
/-- the bound that shrinks as things are added. A record has s² + t things, t ≤ 2s; A k ≥ s(s+1)(2s+1) are ready; G has m things. Then the chance that something in G is made within L acts is at most m A ((2s+1)(s+1) − t) / (s(s+1)(2s+1)), whatever L is. -/
theorem shrinking {G : List (Thing M)} {A : Nat} {Q : Rec M → Prop} (keep : ∀ T c, Q T → c ∈ rdyL F T → Q (c :: T)) (once : ∀ T, Q T → T.Nodup)
    (many : ∀ T s t, Q T → T.length = s * s + t → t ≤ 2 * s → s * (s+1) * (2*s+1) ≤ A * (rdyL F T).length) :
    ∀ {L R w h}, Share (fun c => decide (c ∈ G)) (rdyL F) L R w h → Q R → ∀ s t, R.length = s * s + t → t ≤ 2 * s →
      h * (s * (s+1) * (2*s+1)) + G.length * A * w * t ≤ G.length * A * w * ((2*s+1) * (s+1)) := by
  intro L R w h sh; induction sh with
  | stop R w =>
    intro _ s t _ le; rw [Nat.zero_mul, Nat.zero_add]
    refine Nat.mul_le_mul_left _ (Nat.le_trans le ?_)
    calc 2 * s ≤ (2*s+1) * 1 := by omega
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  | @act L R g h hit miss ih =>
    intro q s t len le
    have k := many R s t q len le
    have few : (rdyL F R).countP (fun c => decide (c ∈ G)) ≤ G.length := by
      rw [List.countP_eq_length_filter]
      have nd : (rdyL F R).Nodup := nodup_grid (fun u => R.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ R)) (fun _ => (once R q).filter _) (once R q)
      exact no_longer (nd.filter _) fun c hc => of_decide_eq_true (List.mem_filter.1 hc).2
    generalize hD : s * (s+1) * (2*s+1) = D at k; generalize hE : (2*s+1) * (s+1) = E; generalize hB : G.length * A = B
    have tE : t + 1 ≤ E := by
      rw [← hE]; calc t + 1 ≤ (2*s+1) * 1 := by omega
        _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
    -- what is not in G: the bound one act later
    have out : ∀ c ∈ rdyL F R, decide (c ∈ G) = false → h c * D + B * g * (t+1) ≤ B * g * E := by
      intro c hc p
      have i := ih c hc p (keep R c q hc)
      by_cases e : t + 1 ≤ 2 * s
      · have := i s (t+1) (by rw [List.length_cons, len]; omega) e; rw [hD, hE, hB] at this; exact this
      · have te : t = 2 * s := by omega
        have := i (s+1) 0 (by rw [List.length_cons, len, te, Nat.add_mul, Nat.mul_add]; omega) (Nat.zero_le _)
        rw [hB, Nat.mul_zero, Nat.add_zero] at this
        have e1 : h c * ((s+1) * (s+1+1) * (2*(s+1)+1)) = (h c * (s+1)) * ((2*(s+1)+1) * (s+1+1)) := by ac_rfl
        rw [e1] at this
        have small : h c * (s+1) ≤ B * g := cancel this (Nat.mul_pos (by omega) (by omega))
        have e2 : h c * D = (h c * (s+1)) * (s * (2*s+1)) := by rw [← hD]; ac_rfl
        have e3 : E = s * (2*s+1) + (t+1) := by rw [← hE, te, Nat.mul_add, Nat.mul_comm (2*s+1) s]; omega
        calc h c * D + B * g * (t+1) = (h c * (s+1)) * (s * (2*s+1)) + B * g * (t+1) := by rw [e2]
          _ ≤ (B * g) * (s * (2*s+1)) + B * g * (t+1) := Nat.add_le_add_right (Nat.mul_le_mul_right _ small) _
          _ = B * g * E := by rw [e3]; exact (Nat.mul_add (B * g) _ _).symm
    -- add up over all that is ready
    have sum : ∀ X Y Z, X ≤ Y → (∀ c ∈ rdyL F R, decide (c ∈ G) = true → h c * D = Z) → (∀ c ∈ rdyL F R, decide (c ∈ G) = false → h c * D + X ≤ Y) →
        ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdyL F R) → total l h * D + X * l.length ≤ l.countP (fun c => decide (c ∈ G)) * Z + Y * l.length := by
      intro X Y Z le yes no l; induction l with
      | nil => intro _; simp [total]
      | cons c l ihl =>
        intro sub
        have a := ihl fun c h => sub c (List.mem_cons_of_mem _ h)
        have cin := sub c (List.mem_cons_self _ _)
        show (h c + total l h) * D + _ ≤ _
        rw [Nat.add_mul, List.length_cons, Nat.mul_succ, Nat.mul_succ]
        by_cases p : decide (c ∈ G) = true
        · have b := yes c cin p
          have e : (c :: l).countP (fun c => decide (c ∈ G)) = l.countP (fun c => decide (c ∈ G)) + 1 := List.countP_cons_of_pos _ _ p
          rw [e, Nat.succ_mul]; omega
        · have b := no c cin (by simpa using p)
          have e : (c :: l).countP (fun c => decide (c ∈ G)) = l.countP (fun c => decide (c ∈ G)) := List.countP_cons_of_neg _ _ p
          rw [e]; omega
    have a := sum (B * g * (t+1)) (B * g * E) (g * D) (Nat.mul_le_mul_left _ tE) (fun c hc p => by rw [hit c hc p]) out (rdyL F R) fun _ h => h
    have b : (rdyL F R).countP (fun c => decide (c ∈ G)) * (g * D) ≤ B * g * (rdyL F R).length := by
      calc _ ≤ G.length * (g * (A * (rdyL F R).length)) := Nat.mul_le_mul few (Nat.mul_le_mul_left _ k)
        _ = _ := by rw [← hB]; ac_rfl
    have e1 : B * g * (t+1) * (rdyL F R).length = B * (g * (rdyL F R).length) * t + B * g * (rdyL F R).length := by
      rw [Nat.mul_succ, Nat.add_mul]; congr 1; ac_rfl
    have e2 : B * g * E * (rdyL F R).length = B * (g * (rdyL F R).length) * E := by ac_rfl
    rw [e1, e2] at a; omega
/-- enough is ready: with M meanings, N ≥ s² things of which at least half are made, and s ≥ 26 M², there are at least s(s+1)(2s+1) / (26 M²) ready -/
theorem enough_ready (ms : List M) (cov : ∀ m, m ∈ ms) (M0 : 0 < ms.length) {T : Rec M} (g : Good F T) (half : T.length ≤ 2 * (T.filter isMade).length) {s t : Nat} (len : T.length = s * s + t) (le : t ≤ 2 * s)
    (big : 26 * ms.length ^ 2 ≤ s) : s * (s+1) * (2*s+1) ≤ 26 * ms.length ^ 2 * (rdyL F T).length := by
  have r := many_ready F ms cov g
  generalize (T.filter isMade).length = n at half r; generalize (rdyL F T).length = k at r ⊢; generalize ms.length = m at M0 big r ⊢
  generalize hA : 26 * m ^ 2 = A at big ⊢
  have s1 : 1 ≤ s := by have : 1 ≤ m ^ 2 := Nat.pos_pow_of_pos 2 M0; omega
  apply Nat.le_of_not_lt; intro lt
  have d : s * (s+1) * (2*s+1) ≤ 6 * s ^ 3 := by
    calc s * (s+1) * (2*s+1) ≤ s * (2*s) * (3*s) := Nat.mul_le_mul (Nat.mul_le_mul_left _ (by omega)) (by omega)
      _ = 6 * s ^ 3 := by rw [Nat.pow_succ, Nat.pow_two]; simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have ss : s ≤ s * s := Nat.le_mul_of_pos_left s s1
  have an : A * T.length ≤ 3 * s ^ 3 := by
    calc A * T.length ≤ s * (3 * (s * s)) := Nat.mul_le_mul big (by omega)
      _ = 3 * s ^ 3 := by rw [Nat.pow_succ, Nat.pow_two]; ac_rfl
  have up : A * (k + T.length) < 9 * s ^ 3 := by rw [Nat.mul_add]; omega
  have up2 : (A * (k + T.length)) ^ 2 < (9 * s ^ 3) ^ 2 := by rw [Nat.pow_two, Nat.pow_two]; exact Nat.mul_lt_mul_of_lt_of_lt up up
  have low : (s ^ 3) ^ 2 ≤ 8 * n ^ 3 := by
    calc (s ^ 3) ^ 2 = (s * s) ^ 3 := by rw [← Nat.pow_mul, ← Nat.pow_two, ← Nat.pow_mul]
      _ ≤ (2 * n) ^ 3 := Nat.pow_le_pow_left (by omega) 3
      _ = 8 * n ^ 3 := by rw [Nat.mul_pow]
  have c1 : A ^ 2 * (s ^ 3) ^ 2 ≤ 8 * m ^ 3 * (A * (k + T.length)) ^ 2 := by
    calc A ^ 2 * (s ^ 3) ^ 2 ≤ A ^ 2 * (8 * (m ^ 3 * (k + T.length) ^ 2)) := Nat.mul_le_mul_left _ (Nat.le_trans low (Nat.mul_le_mul_left _ r))
      _ = _ := by rw [Nat.mul_pow]; ac_rfl
  have c2 : 8 * m ^ 3 * (A * (k + T.length)) ^ 2 < 8 * m ^ 3 * (9 * s ^ 3) ^ 2 := Nat.mul_lt_mul_of_pos_left up2 (Nat.mul_pos (by decide) (Nat.pos_pow_of_pos 3 M0))
  have c3 : 8 * m ^ 3 * (9 * s ^ 3) ^ 2 ≤ A ^ 2 * (s ^ 3) ^ 2 := by
    rw [Nat.mul_pow, ← Nat.mul_assoc]; refine Nat.mul_le_mul_right _ ?_
    rw [← hA, Nat.mul_pow, ← Nat.pow_mul]
    have : m ^ 3 ≤ m ^ (2*2) := Nat.pow_le_pow_right M0 (by decide)
    omega
  omega
open Classical in
/-- **Hardly ever made, for every number of acts.** Every finite frame (M meanings), every record R that a run can reach in which at least half the things are made, with s² things or more, s ≥ 26 M². One act at a time, all ready ones equally likely. Take any list G of things. Then for EVERY L the chance that something in G is made within L acts is at most |G| × 26 M² / s. The bound does not grow with L. So with chance at least 1 − |G| × 26 M² / s nothing in G gets made from then on. -/
theorem hardly_ever (ms : List M) (cov : ∀ m, m ∈ ms) (M0 : 0 < ms.length) {R : Rec M} (g : Good F R) (half : R.length ≤ 2 * (R.filter isMade).length) (G : List (Thing M)) {s : Nat} (size : s * s ≤ R.length) (big : 26 * ms.length ^ 2 ≤ s)
    {L w h : Nat} (sh : Share (fun c => decide (c ∈ G)) (rdyL F) L R w h) : h * s ≤ G.length * (26 * ms.length ^ 2) * w := by
  obtain ⟨r, t, e, l⟩ := root R.length
  have sr : s ≤ r := Nat.le_of_not_lt fun lt => by
    have : (r+1) * (r+1) ≤ s * s := Nat.mul_le_mul lt lt
    rw [Nat.add_mul, Nat.mul_add] at this; omega
  have a := shrinking F (G := G) (A := 26 * ms.length ^ 2) (Q := fun T => Good F T ∧ T.length ≤ 2 * (T.filter isMade).length ∧ s * s ≤ T.length)
    (fun T c q hc => by
      obtain ⟨g', i⟩ := Good.next F q.1 hc
      refine ⟨g', ?_, by rw [List.length_cons]; exact Nat.le_succ_of_le q.2.2⟩
      rw [List.filter_cons_of_pos i, List.length_cons, List.length_cons]; have := q.2.1; omega)
    (fun T q => q.1.1)
    (fun T r' t' q len le => enough_ready F ms cov M0 q.1 q.2.1 len le (Nat.le_trans big (Nat.le_of_not_lt fun lt => by
      have : (r'+1) * (r'+1) ≤ s * s := Nat.mul_le_mul lt lt
      have := q.2.2; rw [Nat.add_mul, Nat.mul_add] at *; omega)))
    sh ⟨g, half, size⟩ r t e l
  have b : h * r * ((r+1) * (2*r+1)) ≤ G.length * (26 * ms.length ^ 2) * w * ((r+1) * (2*r+1)) := by
    calc h * r * ((r+1) * (2*r+1)) = h * (r * (r+1) * (2*r+1)) := by ac_rfl
      _ ≤ G.length * (26 * ms.length ^ 2) * w * ((2*r+1) * (r+1)) := Nat.le_trans (Nat.le_add_right _ _) a
      _ = _ := by rw [Nat.mul_comm (2*r+1)]
  exact Nat.le_trans (Nat.mul_le_mul_left _ sr) (cancel b (Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _)))
open Classical in
/-- **Any number of ready things is left out, with a chance as near to 1 as one likes.** For all m and c: at every such record with s² things or more, s ≥ 26 M² (m c + 1), there are m different ready comparisons, and for every L the chance that any of the m is made within L acts is at most 1/c. -/
theorem many_are_left (ms : List M) (cov : ∀ m, m ∈ ms) (M0 : 0 < ms.length) {R : Rec M} (g : Good F R) (half : R.length ≤ 2 * (R.filter isMade).length) (m c : Nat) {s : Nat} (size : s * s ≤ R.length) (big : 26 * ms.length ^ 2 * (m * c + 1) ≤ s) (c0 : 0 < c) :
    ∃ G : List (Thing M), G.Nodup ∧ G.length = m ∧ (∀ d ∈ G, d ∈ rdyL F R) ∧ ∀ L w h, Share (fun d => decide (d ∈ G)) (rdyL F) L R w h → h * c ≤ w := by
  have A0 : 0 < 26 * ms.length ^ 2 := Nat.mul_pos (by decide) (Nat.pos_pow_of_pos 2 M0)
  generalize hA : 26 * ms.length ^ 2 = A at big A0
  have b1 : A ≤ s := Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.succ_pos _)) big
  have b2 : A * m * c ≤ s := Nat.le_trans (by rw [Nat.mul_assoc]; exact Nat.mul_le_mul_left _ (Nat.le_succ _)) big
  have s0 : 0 < s := Nat.lt_of_lt_of_le A0 b1
  -- at least m are ready
  have have_m : m ≤ (rdyL F R).length := by
    have r := many_ready F ms cov g
    apply Nat.le_of_not_lt; intro lt
    obtain ⟨r, t, e, l⟩ := root R.length
    have sr : s ≤ r := Nat.le_of_not_lt fun lt => by
      have : (r+1) * (r+1) ≤ s * s := Nat.mul_le_mul lt lt
      rw [Nat.add_mul, Nat.mul_add] at this; omega
    have k := enough_ready F ms cov M0 g half e l (by rw [hA]; exact Nat.le_trans b1 sr)
    rw [hA] at k
    have k1 : A * m * c < r * (r+1) * (2*r+1) := by
      have r0 : 0 < r := Nat.lt_of_lt_of_le s0 sr
      calc A * m * c ≤ r := Nat.le_trans b2 sr
        _ < r * (r+1) := by rw [Nat.mul_succ]; have := Nat.mul_pos r0 r0; omega
        _ ≤ _ := Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
    have k2 : A * (rdyL F R).length ≤ A * m * c := by
      rw [Nat.mul_assoc]; exact Nat.mul_le_mul_left _ (Nat.le_trans (Nat.le_of_lt lt) (Nat.le_mul_of_pos_right _ c0))
    omega
  have nd : (rdyL F R).Nodup := nodup_grid (fun u => R.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ R)) (fun _ => g.1.filter _) g.1
  refine ⟨(rdyL F R).take m, nd.sublist (List.take_sublist _ _), by rw [List.length_take]; omega, fun d h => List.mem_of_mem_take h, fun L w h sh => ?_⟩
  have a := hardly_ever F ms cov M0 g half _ size (by rw [hA]; exact b1) sh
  rw [hA, List.length_take, Nat.min_eq_left have_m] at a
  have : h * c * s ≤ w * s := by
    calc h * c * s = h * s * c := by ac_rfl
      _ ≤ m * A * w * c := Nat.mul_le_mul_right _ a
      _ = w * (A * m * c) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left _ b2
  exact cancel this s0
/-- and such chances are there, for every L, from every record that holds two others -/
theorem chances_are_there (P : Thing M → Bool) {R : Rec M} (o : ∃ u ∈ R, ∃ v ∈ R, F.B (mean F u) (mean F v) = true) (L : Nat) : ∃ w h, 0 < w ∧ Share P (rdyL F) L R w h := by
  refine there_is_a_share (Q := fun _ R => ∃ u ∈ R, ∃ v ∈ R, F.B (mean F u) (mean F v) = true) (fun _ R c ⟨u, hu, v, hv, b⟩ _ => ⟨u, List.mem_cons_of_mem _ hu, v, List.mem_cons_of_mem _ hv, b⟩) (fun _ R o e => ?_) L R o
  obtain ⟨u, hu, v, hv, b⟩ := o
  obtain ⟨u', v', a⟩ := never_stops F (L := fun _ _ _ => True) (fun _ _ _ _ _ => trivial) (fun _ _ _ _ _ _ _ _ => trivial) (fun _ _ _ _ _ => trivial) ⟨[], u, v, b, trivial⟩ ⟨u, hu, v, hv, b⟩ Later.refl
  have := (mem_rdyL F).2 ⟨u', v', rfl, a.1, a.2.1, a.2.2.1, a.2.2.2.2⟩
  rw [e] at this; cases this
#print axioms ever_needs_names
#print axioms many_ready
#print axioms shrinking
#print axioms enough_ready
#print axioms hardly_ever
#print axioms many_are_left
#print axioms chances_are_there
end Late
