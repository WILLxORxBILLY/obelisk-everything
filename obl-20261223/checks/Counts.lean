/- Agent-written, 2026-12-28. Step 33's counts (DERIVATION step 33; obl/README.md, "What a side holds, and what a meeting
changes"). Step 33 said, checked by number: a full state holds as many independent answers as there are pairs; and a meeting
changes a side's (inner pairs, bare ports) by (+1, -2), (-1, +2), or not at all. Proved here for any size:
- Every full state of charges on n wires is the span of exactly n independent charges (full_count) and has exactly 2^n
  charges (full_size), however it was reached; a full state exists (start_full). Proof: step 32's procedure between the state
  and all charges (Ports.lean, copied here), with nothing but nothing silent to every charge (nondeg).
- One side alone: take two of its charges that are other, make the rest silent to both, repeat (SRun). It always ends
  (srun_exists); the number of inner pairs does not depend on the run or the writing (pairs_unique); one more charge gives at
  most one more pair (pairs_one_more); what the side holds is its pairs and what is left (size_split); so a meeting, which
  changes one charge, changes (inner pairs, bare ports) by (+1, -2), (-1, +2) or not at all, when the side holds as many
  independent charges after as before (meeting_count). On .obl's charges: BB_self and side_basis.
With ../obl/53-Counts.obl. -/
set_option linter.unusedSectionVars false
set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.deprecated false
namespace Ports
/-- Charges that add (fusion), with `other` (B) additive and symmetric -/
structure Bil (V : Type) where
  add : V → V → V
  zero : V
  B : V → V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_self : ∀ a, add a a = zero
  B_add : ∀ a b c, B (add a b) c = xor (B a c) (B b c)
  B_symm : ∀ a b, B a b = B b a
variable {V : Type} (W : Bil V)
theorem add_zero (a : V) : W.add a W.zero = a := by rw [W.comm, W.zero_add]
theorem B_zero (y : V) : W.B W.zero y = false := by
  have h := W.B_add W.zero W.zero y; rw [W.zero_add] at h; revert h; cases W.B W.zero y <;> simp
theorem B_add_r (a b c : V) : W.B a (W.add b c) = xor (W.B a b) (W.B a c) := by
  rw [W.B_symm, W.B_add, W.B_symm b, W.B_symm c]
theorem swap4 (a b c d : V) : W.add (W.add a b) (W.add c d) = W.add (W.add a c) (W.add b d) := by
  rw [W.assoc, ← W.assoc b, W.comm b c, W.assoc c, ← W.assoc]
theorem cancel_left (a x y : V) (h : W.add a x = W.add a y) : x = y := by
  have := congrArg (W.add a) h; rwa [← W.assoc, ← W.assoc, W.add_self, W.zero_add, W.zero_add] at this
/-! Spans: the sums of some of a list -/
def sumM : List V → List Bool → V
  | a :: L, c :: m => if c then W.add a (sumM L m) else sumM L m
  | _, _ => W.zero
theorem sumM_t (a : V) (L : List V) (m : List Bool) : sumM W (a :: L) (true :: m) = W.add a (sumM W L m) := rfl
theorem sumM_f (a : V) (L : List V) (m : List Bool) : sumM W (a :: L) (false :: m) = sumM W L m := rfl
def span (L : List V) (x : V) : Prop := ∃ m : List Bool, m.length = L.length ∧ x = sumM W L m
theorem sumM_xor : ∀ (L : List V) (m m' : List Bool), m.length = L.length → m'.length = L.length →
    W.add (sumM W L m) (sumM W L m') = sumM W L (List.zipWith xor m m')
  | [], [], [], _, _ => by simp [sumM, W.zero_add]
  | a :: L, c :: m, c' :: m', h, h' => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h h'
    have ih := sumM_xor L m m' h h'
    cases c <;> cases c' <;> simp only [sumM_t, sumM_f, List.zipWith_cons_cons, Bool.xor_false, Bool.false_xor,
      Bool.xor_self, Bool.true_xor, Bool.not_true, Bool.not_false, ← ih]
    · rw [← W.assoc, W.comm (sumM W L m) a, W.assoc]
    · rw [W.assoc]
    · rw [swap4, W.add_self, W.zero_add]
  | [], _ :: _, _, h, _ => by simp at h
  | [], [], _ :: _, _, h => by simp at h
  | _ :: _, [], _, h, _ => by simp at h
  | _ :: _, _ :: _, [], _, h => by simp at h
theorem span_add (L : List V) {x y : V} (hx : span W L x) (hy : span W L y) : span W L (W.add x y) := by
  obtain ⟨m, hm, rfl⟩ := hx; obtain ⟨m', hm', rfl⟩ := hy
  exact ⟨List.zipWith xor m m', by simp [hm, hm'], (sumM_xor W L m m' hm hm')⟩
theorem sumM_zeros : ∀ (L : List V), sumM W L (List.replicate L.length false) = W.zero
  | [] => rfl
  | _ :: L => by simp only [List.length_cons, List.replicate_succ, sumM_f]; exact sumM_zeros L
theorem span_zero (L : List V) : span W L W.zero := ⟨List.replicate L.length false, by simp, (sumM_zeros W L).symm⟩
theorem span_mem : ∀ (L : List V) (a : V), a ∈ L → span W L a
  | [], _, h => by simp at h
  | b :: L, a, h => by
    rcases List.mem_cons.1 h with rfl | h
    · exact ⟨true :: List.replicate L.length false, by simp, by simp only [sumM_t, sumM_zeros, add_zero]⟩
    · obtain ⟨m, hm, e⟩ := span_mem L a h
      exact ⟨false :: m, by simp [hm], by simp only [sumM_f]; exact e⟩
/-- A span inside a span -/
theorem span_sub (L L' : List V) (h : ∀ a, a ∈ L → span W L' a) : ∀ x, span W L x → span W L' x := by
  intro x ⟨m, hm, e⟩; subst e
  induction L generalizing m with
  | nil => cases m <;> (simp only [sumM]; exact span_zero W L')
  | cons a L ih =>
    cases m with
    | nil => simp at hm
    | cons c m =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hm
      have ih' := ih (fun b hb => h b (List.mem_cons_of_mem a hb)) m hm
      cases c
      · simpa only [sumM_f] using ih'
      · simp only [sumM_t]; exact span_add W L' (h a List.mem_cons_self) ih'
theorem B_sumM_silent (q : V) : ∀ (L : List V) (m : List Bool), (∀ x, x ∈ L → W.B x q = false) → W.B (sumM W L m) q = false
  | [], _, _ => by simp only [sumM]; exact B_zero W q
  | _ :: _, [], _ => by simp only [sumM]; exact B_zero W q
  | a :: L, c :: m, h => by
    have ih := B_sumM_silent q L m (fun x hx => h x (List.mem_cons_of_mem a hx))
    cases c <;> simp only [sumM_t, sumM_f, W.B_add, ih, h a List.mem_cons_self] <;> rfl
theorem span_silent (q : V) (L : List V) (h : ∀ x, x ∈ L → W.B x q = false) (x : V) (hx : span W L x) : W.B x q = false := by
  obtain ⟨m, _, rfl⟩ := hx; exact B_sumM_silent W q L m h
/-! Pairs that are other one to one: a i is other to b i, and silent to every later b; every later a is silent to b i -/
def bior : List V → List V → Prop
  | [], [] => True
  | a :: P, b :: Q => W.B a b = true ∧ (∀ y, y ∈ Q → W.B a y = false) ∧ (∀ x, x ∈ P → W.B x b = false) ∧ bior P Q
  | _, _ => False
theorem bior_len : ∀ (P Q : List V), bior W P Q → P.length = Q.length
  | [], [], _ => rfl
  | _ :: P, _ :: Q, h => by simp only [List.length_cons]; rw [bior_len P Q h.2.2.2]
  | [], _ :: _, h => absurd h (by simp [bior])
  | _ :: _, [], h => absurd h (by simp [bior])
/-- The head of a sum, read by the first partner -/
theorem B_head (a b : V) (P : List V) (c : Bool) (m : List Bool) (hab : W.B a b = true)
    (hP : ∀ x, x ∈ P → W.B x b = false) : W.B (sumM W (a :: P) (c :: m)) b = c := by
  cases c
  · simp only [sumM_f]; exact B_sumM_silent W b P m hP
  · simp only [sumM_t, W.B_add, hab, B_sumM_silent W b P m hP]; rfl
/-- **Different subsets, different sums** (bior_inj) -/
theorem bior_inj : ∀ (P Q : List V) (m m' : List Bool), bior W P Q → m.length = P.length → m'.length = P.length →
    sumM W P m = sumM W P m' → m = m'
  | [], _, [], [], _, _, _, _ => rfl
  | a :: P, b :: Q, c :: m, c' :: m', h, hm, hm', e => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hm hm'
    have hc : c = c' := by rw [← B_head W a b P c m h.1 h.2.2.1, e, B_head W a b P c' m' h.1 h.2.2.1]
    subst hc
    have e' : sumM W P m = sumM W P m' := by
      cases c
      · simpa only [sumM_f] using e
      · simp only [sumM_t] at e; exact cancel_left W a _ _ e
    rw [bior_inj P Q m m' h.2.2.2 hm hm' e']
  | [], _, _ :: _, _, _, hm, _, _ => by simp at hm
  | [], _, [], _ :: _, _, _, hm', _ => by simp at hm'
  | _ :: _, [], _, _, h, _, _, _ => absurd h (by simp [bior])
  | _ :: _, _ :: _, [], _, _, hm, _, _ => by simp at hm
  | _ :: _, _ :: _, _ :: _, [], _, _, hm', _ => by simp at hm'
/-- A sum is zero when every partner reads it as zero -/
theorem bior_zero : ∀ (P Q : List V) (m : List Bool), bior W P Q → m.length = P.length →
    (∀ q, q ∈ Q → W.B (sumM W P m) q = false) → sumM W P m = W.zero
  | [], _, [], _, _, _ => rfl
  | a :: P, b :: Q, c :: m, h, hm, hz => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hm
    have hc : c = false := by rw [← B_head W a b P c m h.1 h.2.2.1]; exact hz b List.mem_cons_self
    subst hc; simp only [sumM_f] at hz ⊢
    exact bior_zero P Q m h.2.2.2 hm (fun q hq => hz q (List.mem_cons_of_mem b hq))
  | [], _, _ :: _, _, hm, _ => by simp at hm
  | _ :: _, [], _, h, _, _ => absurd h (by simp [bior])
  | _ :: _, _ :: _, [], _, hm, _ => by simp at hm
/-- Two lists, item by item -/
def F2 {α β : Type} (R : α → β → Prop) : List α → List β → Prop
  | [], [] => True
  | a :: A, p :: P => R a p ∧ F2 R A P
  | _, _ => False
theorem F2_len {α β : Type} (R : α → β → Prop) : ∀ (A : List α) (P : List β), F2 R A P → A.length = P.length
  | [], [], _ => rfl
  | _ :: A, _ :: P, h => by simp only [List.length_cons]; rw [F2_len R A P h.2]
  | [], _ :: _, h => absurd h (by simp [F2])
  | _ :: _, [], h => absurd h (by simp [F2])
theorem F2_mem {α β : Type} (R : α → β → Prop) : ∀ (A : List α) (P : List β), F2 R A P → ∀ x, x ∈ A → ∃ p, p ∈ P ∧ R x p
  | [], _, _, _, hx => by simp at hx
  | a :: A, p :: P, h, x, hx => by
    rcases List.mem_cons.1 hx with rfl | hx
    · exact ⟨p, List.mem_cons_self, h.1⟩
    · obtain ⟨q, hq, r⟩ := F2_mem R A P h.2 x hx; exact ⟨q, List.mem_cons_of_mem p hq, r⟩
  | _ :: _, [], h, _, _ => absurd h (by simp [F2])
theorem F2_imp {α β : Type} (R S : α → β → Prop) (hRS : ∀ a b, R a b → S a b) : ∀ (A : List α) (P : List β), F2 R A P → F2 S A P
  | [], [], _ => trivial
  | a :: A, p :: P, h => ⟨hRS a p h.1, F2_imp R S hRS A P h.2⟩
  | [], _ :: _, h => absurd h (by simp [F2])
  | _ :: _, [], h => absurd h (by simp [F2])
/-- Changing each a by something every partner reads as zero keeps the pairs other one to one -/
theorem bior_shift (Q0 : List V) : ∀ (A P Q : List V), (∀ q, q ∈ Q → q ∈ Q0) →
    F2 (fun α p => ∀ q, q ∈ Q0 → W.B α q = W.B p q) A P → bior W P Q → bior W A Q
  | [], [], [], _, _, _ => trivial
  | α :: A, p :: P, b :: Q, hQ, h, hb => by
    have hb0 : b ∈ Q0 := hQ b List.mem_cons_self
    refine ⟨by rw [h.1 b hb0]; exact hb.1, fun y hy => by rw [h.1 y (hQ y (List.mem_cons_of_mem b hy))]; exact hb.2.1 y hy,
      fun x hx => ?_, bior_shift Q0 A P Q (fun q hq => hQ q (List.mem_cons_of_mem b hq)) h.2 hb.2.2.2⟩
    obtain ⟨p', hp', r⟩ := F2_mem _ A P h.2 x hx
    rw [r b hb0]; exact hb.2.2.1 p' hp'
  | [], _ :: _, _, _, h, _ => absurd h (by simp [F2])
  | _ :: _, [], _, _, h, _ => absurd h (by simp [F2])
  | [], [], _ :: _, _, _, hb => absurd hb (by simp [bior])
  | _ :: _, _ :: _, [], _, _, hb => absurd hb (by simp [bior])
/-- All lists of n bits -/
def allM : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allM n).map (false :: ·) ++ (allM n).map (true :: ·)
theorem allM_length (n : Nat) : (allM n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [allM, List.length_append, List.length_map, ih]; rw [Nat.pow_succ]; omega
theorem mem_allM : ∀ (n : Nat) (m : List Bool), m ∈ allM n ↔ m.length = n
  | 0, m => by cases m <;> simp [allM]
  | n + 1, m => by
    cases m with
    | nil => simp [allM]
    | cons c m => cases c <;> simp [allM, mem_allM n m]
theorem nodup_cons_map (c : Bool) (L : List (List Bool)) (h : L.Nodup) : (L.map (c :: ·)).Nodup := by
  induction L with
  | nil => simp
  | cons x L ih =>
    have h' := List.nodup_cons.1 h; simp only [List.map_cons]
    refine List.nodup_cons.2 ⟨fun hm => ?_, ih h'.2⟩
    obtain ⟨y, hy, e⟩ := List.mem_map.1 hm; simp only [List.cons.injEq, true_and] at e; subst e; exact h'.1 hy
theorem allM_nodup : ∀ n, (allM n).Nodup
  | 0 => by simp [allM]
  | n + 1 => by
    simp only [allM]
    refine List.nodup_append.2 ⟨nodup_cons_map false _ (allM_nodup n), nodup_cons_map true _ (allM_nodup n), ?_⟩
    intro x hx y hy e; subst e
    obtain ⟨u, _, rfl⟩ := List.mem_map.1 hx; obtain ⟨w, _, e⟩ := List.mem_map.1 hy; simp at e
theorem nodup_map_of_inj {α β : Type} (f : α → β) (l : List α) (hl : l.Nodup) (hi : ∀ x, x ∈ l → ∀ y, y ∈ l → f x = f y → x = y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [List.map_cons]
    refine List.nodup_cons.mpr ⟨?_, ih hl'.2 (fun x hx y hy => hi x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy))⟩
    intro m; obtain ⟨y, hy, e⟩ := List.mem_map.1 m
    have := hi y (List.mem_cons_of_mem a hy) a List.mem_cons_self e; subst this; exact hl'.1 hy
theorem span_sumM (L A : List V) (hA : ∀ α, α ∈ A → span W L α) (m : List Bool) : span W L (sumM W A m) := by
  induction A generalizing m with
  | nil => cases m <;> exact span_zero W L
  | cons a A ih =>
    cases m with
    | nil => exact span_zero W L
    | cons c m =>
      have := ih (fun α h => hA α (List.mem_cons_of_mem a h)) m
      cases c
      · simpa only [sumM_f] using this
      · simp only [sumM_t]; exact span_add W L (hA a List.mem_cons_self) this
theorem forall2_choose {α β : Type} (R : α → β → Prop) : ∀ (P : List β), (∀ p, p ∈ P → ∃ a, R a p) → ∃ A, F2 R A P
  | [], _ => ⟨[], trivial⟩
  | p :: P, h => by
    obtain ⟨a, ha⟩ := h p List.mem_cons_self
    obtain ⟨A, hA⟩ := forall2_choose R P (fun q hq => h q (List.mem_cons_of_mem p hq))
    exact ⟨a :: A, ha, hA⟩
/-- **No more pairs other one to one than the list that covers** (bound). If every p of P is, as Q reads it, a sum of
some of L, and P, Q are other one to one, then P is no longer than L -/
theorem bound (L P Q : List V) (hb : bior W P Q) (hcov : ∀ p, p ∈ P → ∃ α, span W L α ∧ ∀ q, q ∈ Q → W.B α q = W.B p q) :
    P.length ≤ L.length := by
  obtain ⟨A, hA⟩ := forall2_choose (fun α p => span W L α ∧ ∀ q, q ∈ Q → W.B α q = W.B p q) P hcov
  have hl : A.length = P.length := F2_len _ A P hA
  have hbA : bior W A Q := bior_shift W Q A P Q (fun q hq => hq) (F2_imp _ _ (fun _ _ h => h.2) A P hA) hb
  have hspan : ∀ α, α ∈ A → span W L α := by
    intro α hα; obtain ⟨p, _, r⟩ := F2_mem _ A P hA α hα; exact r.1
  have nd : ((allM A.length).map (sumM W A)).Nodup :=
    nodup_map_of_inj _ _ (allM_nodup _) (fun x hx y hy e =>
      bior_inj W A Q x y hbA ((mem_allM _ x).1 hx) ((mem_allM _ y).1 hy) e)
  have sub : (allM A.length).map (sumM W A) ⊆ (allM L.length).map (sumM W L) := by
    intro x hx; obtain ⟨m, _, rfl⟩ := List.mem_map.1 hx
    obtain ⟨m', hm', e⟩ := span_sumM W L A hspan m
    exact List.mem_map.2 ⟨m', (mem_allM _ m').2 hm', e.symm⟩
  have := nd.length_le_of_subset sub
  simp only [List.length_map, allM_length] at this
  rw [← hl]; exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 this
/-! Step 32's procedure. Find a of side A and b of side B that are other: a port. Take it off: change every other charge of A by
a where it is other to b, and every other charge of B by b where it is other to a. Do the same with what is left -/
def fixL (a b : V) (L : List V) : List V := L.map (fun x => if W.B x b then W.add x a else x)
/-- `Run gA gB as bs rA rB`: from sides written gA, gB, the ports taken off are as, bs; what is left is rA, rB -/
inductive Run : List V → List V → List V → List V → List V → List V → Prop
  | done (gA gB : List V) (h : ∀ x, x ∈ gA → ∀ y, y ∈ gB → W.B x y = false) : Run gA gB [] [] gA gB
  | take (L1 L2 M1 M2 : List V) (a b : V) (as bs rA rB : List V) (hab : W.B a b = true)
      (h : Run (fixL W a b (L1 ++ L2)) (fixL W b a (M1 ++ M2)) as bs rA rB) :
      Run (L1 ++ a :: L2) (M1 ++ b :: M2) (a :: as) (b :: bs) rA rB
theorem fix_silent (a b : V) (hab : W.B a b = true) (L : List V) : ∀ x, x ∈ fixL W a b L → W.B x b = false := by
  intro x hx; obtain ⟨g, _, rfl⟩ := List.mem_map.1 hx
  cases h : W.B g b
  · simp [h]
  · simp only [h, if_true, W.B_add, hab]; rfl
theorem fix_in_span (a b : V) (L1 L2 : List V) : ∀ x, x ∈ fixL W a b (L1 ++ L2) → span W (L1 ++ a :: L2) x := by
  intro x hx; obtain ⟨g, hg, rfl⟩ := List.mem_map.1 hx
  have hg' : span W (L1 ++ a :: L2) g := span_mem W _ g (by simp at hg ⊢; rcases hg with h | h <;> simp [h])
  have ha : span W (L1 ++ a :: L2) a := span_mem W _ a (by simp)
  split
  · exact span_add W _ hg' ha
  · exact hg'
theorem gens_in_span (a b : V) (L1 L2 : List V) : ∀ g, g ∈ L1 ++ a :: L2 → span W (a :: fixL W a b (L1 ++ L2)) g := by
  intro g hg
  have ha : span W (a :: fixL W a b (L1 ++ L2)) a := span_mem W _ a List.mem_cons_self
  simp only [List.mem_append, List.mem_cons] at hg
  by_cases e : g = a
  · rw [e]; exact ha
  · have hg' : g ∈ L1 ++ L2 := by simp only [List.mem_append]; rcases hg with h | h | h <;> simp_all
    have hm : (if W.B g b then W.add g a else g) ∈ fixL W a b (L1 ++ L2) := List.mem_map.2 ⟨g, hg', rfl⟩
    have hs := span_mem W _ _ (List.mem_cons_of_mem a hm)
    cases h : W.B g b
    · simpa [h] using hs
    · simp only [h, if_true] at hs
      have := span_add W _ hs ha; rwa [W.assoc, W.add_self, add_zero] at this
theorem run_symm {gA gB as bs rA rB : List V} (h : Run W gA gB as bs rA rB) : Run W gB gA bs as rB rA := by
  induction h with
  | done gA gB h => exact Run.done gB gA (fun y hy x hx => by rw [W.B_symm]; exact h x hx y hy)
  | take L1 L2 M1 M2 a b as bs rA rB hab _ ih => exact Run.take M1 M2 L1 L2 b a bs as rB rA (by rw [W.B_symm]; exact hab) ih
theorem span_perp (L M : List V) (h : ∀ x, x ∈ L → ∀ y, y ∈ M → W.B x y = false) (π y : V) (hπ : span W L π)
    (hy : span W M y) : W.B π y = false := by
  have h1 : ∀ g, g ∈ M → W.B π g = false := fun g hg => span_silent W g L (fun x hx => h x hx g hg) π hπ
  rw [W.B_symm]; exact span_silent W π M (fun g hg => by rw [W.B_symm]; exact h1 g hg) y hy
theorem span_cons (a : V) (L : List V) (x : V) (hx : span W (a :: L) x) :
    ∃ (c : Bool) (S : V), span W L S ∧ x = (if c then W.add a S else S) := by
  obtain ⟨m, hm, rfl⟩ := hx
  cases m with
  | nil => simp at hm
  | cons c m => exact ⟨c, sumM W L m, ⟨m, by simpa using hm, rfl⟩, by cases c <;> rfl⟩
theorem span_cons_mk (a : V) (L : List V) (c : Bool) (S : V) (hS : span W L S) :
    span W (a :: L) (if c then W.add a S else S) := by
  obtain ⟨m, hm, rfl⟩ := hS; exact ⟨c :: m, by simp [hm], by cases c <;> rfl⟩
/-- What a run keeps true -/
theorem run_inv {gA gB as bs rA rB : List V} (h : Run W gA gB as bs rA rB) :
    (∀ x, span W gA x → ∃ α π, span W as α ∧ span W rA π ∧ x = W.add α π) ∧
    (∀ π, span W rA π → ∀ y, span W gB y → W.B π y = false) ∧
    bior W as bs ∧ (∀ a, a ∈ as → span W gA a) ∧ (∀ b, b ∈ bs → span W gB b) ∧
    (∀ r, r ∈ rA → span W gA r) ∧ (∀ r, r ∈ rB → span W gB r) := by
  induction h with
  | done gA gB h =>
    refine ⟨fun x hx => ⟨W.zero, x, span_zero W [], hx, (W.zero_add x).symm⟩, fun π hπ y hy => span_perp W gA gB h π y hπ hy,
      trivial, fun a ha => by simp at ha, fun b hb => by simp at hb, fun r hr => span_mem W gA r hr,
      fun r hr => span_mem W gB r hr⟩
  | take L1 L2 M1 M2 a b as bs rA rB hab _ ih =>
    obtain ⟨i1, i2, i3, i4, i5, i6, i7⟩ := ih
    have hba : W.B b a = true := by rw [W.B_symm]; exact hab
    have FA := fix_silent W a b hab (L1 ++ L2)
    have FB := fix_silent W b a hba (M1 ++ M2)
    have subA := span_sub W _ _ (fix_in_span W a b L1 L2)
    have subB := span_sub W _ _ (fix_in_span W b a M1 M2)
    refine ⟨fun x hx => ?_, fun π hπ y hy => ?_, ⟨hab, fun y hy => ?_, fun x hx => ?_, i3⟩, fun x hx => ?_, fun y hy => ?_,
      fun r hr => subA r (i6 r hr), fun r hr => subB r (i7 r hr)⟩
    · obtain ⟨c, S, hS, rfl⟩ := span_cons W a _ x (span_sub W _ _ (gens_in_span W a b L1 L2) x hx)
      obtain ⟨α, π, hα, hπ, rfl⟩ := i1 S hS
      refine ⟨if c then W.add a α else α, π, span_cons_mk W a as c α hα, hπ, ?_⟩
      cases c <;> simp [W.assoc]
    · obtain ⟨d, S, hS, rfl⟩ := span_cons W b _ y (span_sub W _ _ (gens_in_span W b a M1 M2) y hy)
      have hπb : W.B π b = false :=
        span_silent W b _ FA π (span_sub W rA _ (fun r hr => i6 r hr) π hπ)
      cases d
      · exact i2 π hπ S hS
      · simp only [if_true, B_add_r, hπb, i2 π hπ S hS]; rfl
    · rw [W.B_symm]; exact span_silent W a _ FB y (i5 y hy)
    · exact span_silent W b _ FA x (i4 x hx)
    · rcases List.mem_cons.1 hx with rfl | hx
      · exact span_mem W _ x (by simp)
      · exact subA x (i4 x hx)
    · rcases List.mem_cons.1 hy with rfl | hy
      · exact span_mem W _ y (by simp)
      · exact subB y (i5 y hy)
/-- **The procedure always ends** (run_exists) -/
theorem run_exists : ∀ n (gA gB : List V), gA.length = n → ∃ as bs rA rB, Run W gA gB as bs rA rB := by
  intro n
  induction n using Nat.strongRecOn with
  | _ n ih =>
    intro gA gB hn
    by_cases hno : ∃ x, x ∈ gA ∧ ∃ y, y ∈ gB ∧ W.B x y = true
    · obtain ⟨x, hx, y, hy, hxy⟩ := hno
      obtain ⟨L1, L2, rfl⟩ := List.append_of_mem hx
      obtain ⟨M1, M2, rfl⟩ := List.append_of_mem hy
      obtain ⟨as, bs, rA, rB, h⟩ := ih (L1 ++ L2).length (by simp at hn ⊢; omega) (fixL W x y (L1 ++ L2))
        (fixL W y x (M1 ++ M2)) (by simp [fixL])
      exact ⟨x :: as, y :: bs, rA, rB, Run.take L1 L2 M1 M2 x y as bs rA rB hxy h⟩
    · refine ⟨[], [], gA, gB, Run.done gA gB (fun x hx y hy => ?_)⟩
      cases e : W.B x y
      · rfl
      · exact absurd ⟨x, hx, y, hy, e⟩ hno
/-- **No more pairs other one to one than ports** (ports_max). Any a's of side A and b's of side B that are other one to one
are no more than the ports a run takes off -/
theorem ports_max {gA gB as bs rA rB : List V} (h : Run W gA gB as bs rA rB) (P Q : List V) (hb : bior W P Q)
    (hP : ∀ p, p ∈ P → span W gA p) (hQ : ∀ q, q ∈ Q → span W gB q) : P.length ≤ as.length := by
  obtain ⟨i1, i2, -⟩ := run_inv W h
  apply bound W as P Q hb
  intro p hp
  obtain ⟨α, π, hα, hπ, rfl⟩ := i1 p (hP p hp)
  exact ⟨α, hα, fun q hq => by rw [W.B_add, i2 π hπ q (hQ q hq)]; simp⟩
/-- **The number of ports does not depend on the order, or on how the two sides are written down** (ports_count) -/
theorem ports_count {gA gB as bs rA rB gA' gB' as' bs' rA' rB' : List V} (h : Run W gA gB as bs rA rB)
    (h' : Run W gA' gB' as' bs' rA' rB') (eA : ∀ x, span W gA x ↔ span W gA' x) (eB : ∀ y, span W gB y ↔ span W gB' y) :
    as.length = as'.length := by
  obtain ⟨-, -, b1, a1, c1, -⟩ := run_inv W h
  obtain ⟨-, -, b2, a2, c2, -⟩ := run_inv W h'
  apply Nat.le_antisymm
  · exact ports_max W h' as bs b1 (fun p hp => (eA p).1 (a1 p hp)) (fun q hq => (eB q).1 (c1 q hq))
  · exact ports_max W h as' bs' b2 (fun p hp => (eA p).2 (a2 p hp)) (fun q hq => (eB q).2 (c2 q hq))
/-- **What is left is what is private** (private_is): the charges of side A silent to all of side B. So it, too, does not
depend on the run -/
theorem private_is {gA gB as bs rA rB : List V} (h : Run W gA gB as bs rA rB) (x : V) :
    span W rA x ↔ (span W gA x ∧ ∀ y, span W gB y → W.B x y = false) := by
  obtain ⟨i1, i2, i3, _, i5, i6, _⟩ := run_inv W h
  constructor
  · intro hx; exact ⟨span_sub W rA gA i6 x hx, i2 x hx⟩
  · intro ⟨hx, hs⟩
    obtain ⟨α, π, ⟨m, hm, rfl⟩, hπ, rfl⟩ := i1 _ hx
    have z := bior_zero W as bs m i3 hm (fun q hq => by
      have := hs q (i5 q hq); rw [W.B_add, i2 π hπ q (i5 q hq)] at this; simpa using this)
    rw [z, W.zero_add]; exact hπ
end Ports
namespace Charges
open Ports
abbrev C := Bool × Bool
def Bc (u v : C) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def plus (u v : C) : C := (u.1 ^^ v.1, u.2 ^^ v.2)
abbrev Many := Nat → C
def padd (u v : Many) : Many := fun i => plus (u i) (v i)
def BB : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => BB n u v ^^ Bc (u n) (v n)
def zeroC : Many := fun _ => (false, false)
theorem BB_add : ∀ n u v w, BB n (padd u v) w = (BB n u w ^^ BB n v w)
  | 0, _, _, _ => rfl
  | n+1, u, v, w => by
    simp only [BB, BB_add n u v w, padd]
    generalize BB n u w = a; generalize BB n v w = b
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; obtain ⟨x, y⟩ := w n
    revert a b p q r t x y; decide
theorem BB_symm : ∀ n u v, BB n u v = BB n v u
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [BB, BB_symm n u v]
    generalize BB n v u = a; obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; revert a p q r t; decide
def charges (n : Nat) : Bil Many where
  add := padd
  zero := zeroC
  B := BB n
  assoc := fun a b c => funext fun i => by simp only [padd, plus, Bool.xor_assoc]
  comm := fun a b => funext fun i => by simp only [padd, plus, Bool.xor_comm]
  zero_add := fun a => funext fun i => by simp [padd, plus, zeroC]
  add_self := fun a => funext fun i => by simp [padd, plus, zeroC]
  B_add := BB_add n
  B_symm := BB_symm n
theorem BB_congr : ∀ n (u u' w w' : Many), (∀ i, i < n → u i = u' i) → (∀ i, i < n → w i = w' i) → BB n u w = BB n u' w'
  | 0, _, _, _, _, _, _ => rfl
  | n+1, u, u', w, w', hu, hw => by
    simp only [BB]; rw [BB_congr n u u' w w' (fun i hi => hu i (by omega)) (fun i hi => hw i (by omega)), hu n (by omega), hw n (by omega)]
def supp (n : Nat) (u : Many) : Prop := ∀ i, n ≤ i → u i = (false, false)
def upd (u : Many) (n : Nat) (c : C) : Many := fun i => if i = n then c else u i
def cs : List C := [(false, false), (true, false), (false, true), (true, true)]
def allC : Nat → List Many
  | 0 => [zeroC]
  | n + 1 => cs.flatMap (fun c => (allC n).map (fun u => upd u n c))
theorem allC_supp (n : Nat) (u : Many) (h : u ∈ allC n) : supp n u := by
  induction n generalizing u with
  | zero => simp only [allC, List.mem_singleton] at h; subst h; intro i _; rfl
  | succ n ih =>
    simp only [allC, List.mem_flatMap, List.mem_map] at h
    obtain ⟨c, _, w, hw, rfl⟩ := h
    intro i hi; simp only [upd]; rw [if_neg (by omega)]; exact ih w hw i (by omega)
theorem mem_allC (n : Nat) (u : Many) (h : supp n u) : u ∈ allC n := by
  induction n generalizing u with
  | zero => simp only [allC, List.mem_singleton]; funext i; exact h i (by omega)
  | succ n ih =>
    simp only [allC, List.mem_flatMap, List.mem_map]
    refine ⟨u n, ?_, upd u n (false, false), ih _ (fun i hi => ?_), ?_⟩
    · obtain ⟨p, q⟩ := u n; revert p q; decide
    · simp only [upd]; by_cases e : i = n
      · rw [if_pos e]
      · rw [if_neg e]; exact h i (by omega)
    · funext i; simp only [upd]; by_cases e : i = n
      · rw [if_pos e, e]
      · rw [if_neg e, if_neg e]
theorem allC_length (n : Nat) : (allC n).length = 4 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [allC, cs, List.length_flatMap, ih, Nat.pow_succ]; omega
theorem nodup_map_upd (n : Nat) (c : C) (l : List Many) (hl : l.Nodup) (hs : ∀ u, u ∈ l → supp n u) :
    (l.map (fun u => upd u n c)).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [List.map_cons]
    refine List.nodup_cons.mpr ⟨?_, ih hl'.2 (fun u hu => hs u (List.mem_cons_of_mem x hu))⟩
    intro m; simp only [List.mem_map] at m; obtain ⟨y, hy, e⟩ := m
    apply hl'.1
    have : y = x := by
      funext i; have := congrFun e i; simp only [upd] at this
      by_cases ei : i = n
      · subst ei; rw [hs y (List.mem_cons_of_mem x hy) i (Nat.le_refl _), hs x List.mem_cons_self i (Nat.le_refl _)]
      · rw [if_neg ei, if_neg ei] at this; exact this
    rw [← this]; exact hy
theorem disj_upd (n : Nat) (c c' : C) (hc : c ≠ c') (l l' : List Many) :
    ∀ a, a ∈ l.map (fun u => upd u n c) → ∀ b, b ∈ l'.map (fun u => upd u n c') → a ≠ b := by
  intro a ha b hb e
  simp only [List.mem_map] at ha hb; obtain ⟨x, _, rfl⟩ := ha; obtain ⟨y, _, rfl⟩ := hb
  have := congrFun e n; simp only [upd, if_pos] at this; exact hc this
theorem allC_nodup (n : Nat) : (allC n).Nodup := by
  induction n with
  | zero => simp [allC]
  | succ n ih =>
    have hs : ∀ u, u ∈ allC n → supp n u := fun u hu => allC_supp n u hu
    simp only [allC, cs, List.flatMap_cons, List.flatMap_nil, List.append_nil]
    refine List.nodup_append.mpr ⟨nodup_map_upd n _ _ ih hs, List.nodup_append.mpr ⟨nodup_map_upd n _ _ ih hs,
      List.nodup_append.mpr ⟨nodup_map_upd n _ _ ih hs, nodup_map_upd n _ _ ih hs, ?_⟩, ?_⟩, ?_⟩
    · exact disj_upd n _ _ (by decide) _ _
    · intro a ha b hb; simp only [List.mem_append] at hb
      rcases hb with hb | hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
    · intro a ha b hb; simp only [List.mem_append] at hb
      rcases hb with hb | hb | hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
end Charges
namespace Ports
variable {V : Type} (W : Bil V)
theorem bior_symm : ∀ (P Q : List V), bior W P Q → bior W Q P
  | [], [], _ => trivial
  | a :: P, b :: Q, h => ⟨by rw [W.B_symm]; exact h.1, fun y hy => by rw [W.B_symm]; exact h.2.2.1 y hy,
      fun x hx => by rw [W.B_symm]; exact h.2.1 x hx, bior_symm P Q h.2.2.2⟩
  | [], _ :: _, h => absurd h (by simp [bior])
  | _ :: _, [], h => absurd h (by simp [bior])
/-- Two sums that every partner reads alike are the same sum -/
theorem bior_read (P Q : List V) (h : bior W P Q) (m m' : List Bool) (hm : m.length = P.length) (hm' : m'.length = P.length)
    (e : ∀ q, q ∈ Q → W.B (sumM W P m) q = W.B (sumM W P m') q) : m = m' := by
  have hx := sumM_xor W P m m' hm hm'
  have z := bior_zero W P Q (List.zipWith xor m m') h (by simp [hm, hm']) (fun q hq => by
    rw [← hx, W.B_add, e q hq]; simp)
  rw [← hx] at z
  have : sumM W P m = sumM W P m' := by
    have := congrArg (W.add (sumM W P m')) z
    rwa [← W.assoc, W.comm (sumM W P m') (sumM W P m), W.assoc, W.add_self, add_zero, add_zero] at this
  exact bior_inj W P Q m m' h hm hm' this
theorem sumM_append : ∀ (L1 L2 : List V) (m1 m2 : List Bool), m1.length = L1.length →
    sumM W (L1 ++ L2) (m1 ++ m2) = W.add (sumM W L1 m1) (sumM W L2 m2)
  | [], L2, [], m2, _ => by simp [sumM, W.zero_add]
  | a :: L1, L2, c :: m1, m2, h => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h
    have ih := sumM_append L1 L2 m1 m2 h
    cases c
    · simp only [List.cons_append, sumM_f, ih]
    · simp only [List.cons_append, sumM_t, ih, W.assoc]
  | [], _, _ :: _, _, h => by simp at h
  | _ :: _, _, [], _, h => by simp at h
theorem span_append (L1 L2 : List V) {x y : V} (hx : span W L1 x) (hy : span W L2 y) : span W (L1 ++ L2) (W.add x y) := by
  obtain ⟨m1, h1, rfl⟩ := hx; obtain ⟨m2, h2, rfl⟩ := hy
  exact ⟨m1 ++ m2, by simp [h1, h2], (sumM_append W L1 L2 m1 m2 h1).symm⟩
end Ports
namespace Ports
variable {V : Type} (W : Bil V)
/-! One side alone: its inner pairs. Take two charges of it that are other; make every other one silent to both; repeat -/
def sfix (a b : V) (L : List V) : List V :=
  L.map (fun x => let y := (if W.B x b then W.add x a else x); if W.B x a then W.add y b else y)
/-- `SRun A ps rest`: the side written A gives the inner pairs ps; what is left is rest -/
inductive SRun : List V → List (V × V) → List V → Prop
  | done (A : List V) (h : ∀ x, x ∈ A → ∀ y, y ∈ A → W.B x y = false) : SRun A [] A
  | take (L1 L2 M1 M2 : List V) (a b : V) (ps : List (V × V)) (rest : List V) (hab : W.B a b = true)
      (hs : L1 ++ L2 = M1 ++ b :: M2) (h : SRun (sfix W a b (M1 ++ M2)) ps rest) : SRun (L1 ++ a :: L2) ((a, b) :: ps) rest
def pl : List (V × V) → List V
  | [] => []
  | (a, b) :: ps => a :: b :: pl ps
def ql : List (V × V) → List V
  | [] => []
  | (a, b) :: ps => b :: a :: ql ps
theorem pl_len (ps : List (V × V)) : (pl ps).length = 2 * ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => obtain ⟨a, b⟩ := p; simp only [pl, List.length_cons, ih]; omega
theorem mem_ql (ps : List (V × V)) (y : V) (hy : y ∈ ql ps) : y ∈ pl ps := by
  induction ps with
  | nil => simp [ql] at hy
  | cons p ps ih =>
    obtain ⟨a, b⟩ := p; simp only [ql, pl, List.mem_cons] at hy ⊢
    rcases hy with h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr (ih h))
theorem span_split (L1 L2 : List V) (x : V) (hx : span W (L1 ++ L2) x) : ∃ x1 x2, span W L1 x1 ∧ span W L2 x2 ∧ x = W.add x1 x2 := by
  obtain ⟨m, hm, rfl⟩ := hx
  have l1 : (m.take L1.length).length = L1.length := by simp at hm ⊢; omega
  have l2 : (m.drop L1.length).length = L2.length := by simp at hm ⊢; omega
  refine ⟨_, _, ⟨_, l1, rfl⟩, ⟨_, l2, rfl⟩, ?_⟩
  rw [← sumM_append W L1 L2 _ _ l1, List.take_append_drop]
theorem span_single (g x : V) (hx : span W [g] x) : x = W.zero ∨ x = g := by
  obtain ⟨m, hm, rfl⟩ := hx
  match m, hm with
  | [false], _ => exact Or.inl rfl
  | [true], _ => exact Or.inr (by simp only [sumM_t]; show W.add g W.zero = g; exact add_zero W g)
/-- Independent: different subsets, different sums -/
def indep (L : List V) : Prop :=
  ∀ m m', m.length = L.length → m'.length = L.length → sumM W L m = sumM W L m' → m = m'
/-- **An independent list is no longer than any list it lies in the span of** (indep_le) -/
theorem indep_le (L M : List V) (hL : indep W L) (h : ∀ x, x ∈ L → span W M x) : L.length ≤ M.length := by
  have nd := nodup_map_of_inj (sumM W L) _ (allM_nodup L.length) (fun x hx y hy e =>
    hL x y ((mem_allM _ x).1 hx) ((mem_allM _ y).1 hy) e)
  have sub : (allM L.length).map (sumM W L) ⊆ (allM M.length).map (sumM W M) := by
    intro x hx; obtain ⟨m, _, rfl⟩ := List.mem_map.1 hx
    obtain ⟨m', hm', e⟩ := span_sumM W M L h m
    exact List.mem_map.2 ⟨m', (mem_allM _ m').2 hm', e.symm⟩
  have := nd.length_le_of_subset sub
  simp only [List.length_map, allM_length] at this
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 this
/-- **So the number of independent charges a side holds is well defined** (size_unique) -/
theorem size_unique (I J : List V) (hI : indep W I) (hJ : indep W J) (e : ∀ x, span W I x ↔ span W J x) :
    I.length = J.length :=
  Nat.le_antisymm (indep_le W I J hI (fun x hx => (e x).1 (span_mem W I x hx)))
    (indep_le W J I hJ (fun x hx => (e x).2 (span_mem W J x hx)))
section alt
variable (alt : ∀ x : V, W.B x x = false)
include alt
theorem sfix_silent (a b : V) (hab : W.B a b = true) (L : List V) :
    ∀ x, x ∈ sfix W a b L → W.B x a = false ∧ W.B x b = false := by
  have hba : W.B b a = true := by rw [W.B_symm]; exact hab
  intro x hx; obtain ⟨g, _, rfl⟩ := List.mem_map.1 hx
  simp only
  cases h1 : W.B g b <;> cases h2 : W.B g a <;> simp only [h1, h2, if_true, if_false, Bool.false_eq_true, ↓reduceIte, W.B_add,
    alt, hab, hba] <;> decide
theorem sfix_in_span (a b : V) (A : List V) (ha : a ∈ A) (hb : b ∈ A) (L : List V) (hL : ∀ x, x ∈ L → x ∈ A) :
    ∀ x, x ∈ sfix W a b L → span W A x := by
  intro x hx; obtain ⟨g, hg, rfl⟩ := List.mem_map.1 hx
  have sg := span_mem W A g (hL g hg); have sa := span_mem W A a ha; have sb := span_mem W A b hb
  simp only
  split <;> split
  all_goals first
    | exact span_add W A (span_add W A sg sa) sb | exact span_add W A sg sa | exact span_add W A sg sb | exact sg
theorem sgens_in_span (a b : V) (hab : W.B a b = true) (L1 L2 M1 M2 : List V) (hs : L1 ++ L2 = M1 ++ b :: M2) :
    ∀ g, g ∈ L1 ++ a :: L2 → span W (a :: b :: sfix W a b (M1 ++ M2)) g := by
  intro g hg
  have sa : span W (a :: b :: sfix W a b (M1 ++ M2)) a := span_mem W _ a List.mem_cons_self
  have sb : span W (a :: b :: sfix W a b (M1 ++ M2)) b := span_mem W _ b (List.mem_cons_of_mem _ List.mem_cons_self)
  have hg' : g = a ∨ g ∈ M1 ++ b :: M2 := by
    rw [← hs]; simp only [List.mem_append, List.mem_cons] at hg ⊢; rcases hg with h | h | h <;> simp [h]
  rcases hg' with rfl | hg'
  · exact sa
  · by_cases e : g = b
    · rw [e]; exact sb
    · have hm : g ∈ M1 ++ M2 := by simp only [List.mem_append, List.mem_cons] at hg' ⊢; rcases hg' with h | h | h <;> simp_all
      have hx := span_mem W (a :: b :: sfix W a b (M1 ++ M2)) _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _
        (List.mem_map.2 ⟨g, hm, rfl⟩)))
      simp only at hx
      have key : ∀ (c d : Bool), span W (a :: b :: sfix W a b (M1 ++ M2))
          (let y := (if c then W.add g a else g); if d then W.add y b else y) → span W (a :: b :: sfix W a b (M1 ++ M2)) g := by
        intro c d h; cases c <;> cases d <;> simp only [Bool.false_eq_true, ↓reduceIte] at h
        · exact h
        · have := span_add W _ h sb; rwa [W.assoc, W.add_self, add_zero] at this
        · have := span_add W _ h sa; rwa [W.assoc, W.add_self, add_zero] at this
        · have h1 := span_add W _ h sb; rw [W.assoc, W.add_self, add_zero] at h1
          have h2 := span_add W _ h1 sa; rwa [W.assoc, W.add_self, add_zero] at h2
      exact key _ _ hx
theorem srun_inv {A : List V} {ps : List (V × V)} {rest : List V} (h : SRun W A ps rest) :
    (∀ x, span W A x → ∃ α π, span W (pl ps) α ∧ span W rest π ∧ x = W.add α π) ∧
    (∀ π, span W rest π → ∀ y, span W A y → W.B π y = false) ∧
    bior W (pl ps) (ql ps) ∧ (∀ p, p ∈ pl ps → span W A p) ∧ (∀ r, r ∈ rest → span W A r) := by
  induction h with
  | done A h =>
    exact ⟨fun x hx => ⟨W.zero, x, span_zero W [], hx, (W.zero_add x).symm⟩, fun π hπ y hy => span_perp W A A h π y hπ hy,
      trivial, fun p hp => by simp [pl] at hp, fun r hr => span_mem W A r hr⟩
  | take L1 L2 M1 M2 a b ps rest hab hs _ ih =>
    obtain ⟨i1, i2, i3, i4, i5⟩ := ih
    have hba : W.B b a = true := by rw [W.B_symm]; exact hab
    have ha : a ∈ L1 ++ a :: L2 := by simp
    have hb : b ∈ L1 ++ a :: L2 := by
      have : b ∈ L1 ++ L2 := by rw [hs]; simp
      simp only [List.mem_append, List.mem_cons] at this ⊢; rcases this with h | h <;> simp [h]
    have hM : ∀ x, x ∈ M1 ++ M2 → x ∈ L1 ++ a :: L2 := by
      intro x hx
      have : x ∈ L1 ++ L2 := by rw [hs]; simp only [List.mem_append, List.mem_cons] at hx ⊢; rcases hx with h | h <;> simp [h]
      simp only [List.mem_append, List.mem_cons] at this ⊢; rcases this with h | h <;> simp [h]
    have FS := sfix_silent W alt a b hab (M1 ++ M2)
    have subF := span_sub W _ _ (sfix_in_span W alt a b _ ha hb _ hM)
    have toT := span_sub W _ _ (sgens_in_span W alt a b hab L1 L2 M1 M2 hs)
    have Fa : ∀ x, span W (sfix W a b (M1 ++ M2)) x → W.B x a = false :=
      fun x hx => span_silent W a _ (fun y hy => (FS y hy).1) x hx
    have Fb : ∀ x, span W (sfix W a b (M1 ++ M2)) x → W.B x b = false :=
      fun x hx => span_silent W b _ (fun y hy => (FS y hy).2) x hx
    have restF : ∀ π, span W rest π → span W (sfix W a b (M1 ++ M2)) π := span_sub W _ _ i5
    refine ⟨fun x hx => ?_, fun π hπ y hy => ?_, ?_, fun p hp => ?_, fun r hr => subF r (i5 r hr)⟩
    · obtain ⟨c1, T, hT, rfl⟩ := span_cons W a _ x (toT x hx)
      obtain ⟨c2, S, hS, rfl⟩ := span_cons W b _ T hT
      obtain ⟨α, π, hα, hπ, rfl⟩ := i1 S hS
      refine ⟨if c1 then W.add a (if c2 then W.add b α else α) else (if c2 then W.add b α else α), π,
        span_cons_mk W a _ c1 _ (span_cons_mk W b _ c2 α hα), hπ, ?_⟩
      cases c1 <;> cases c2 <;> simp [W.assoc]
    · obtain ⟨d1, T, hT, rfl⟩ := span_cons W a _ y (toT y hy)
      obtain ⟨d2, S, hS, rfl⟩ := span_cons W b _ T hT
      have pa := Fa π (restF π hπ); have pb := Fb π (restF π hπ); have pS := i2 π hπ S hS
      cases d1 <;> cases d2 <;> simp [B_add_r, pa, pb, pS]
    · simp only [pl, ql]
      refine ⟨hab, fun y hy => ?_, fun x hx => ?_, hba, fun y hy => ?_, fun x hx => ?_, i3⟩
      · rcases List.mem_cons.1 hy with rfl | hy
        · exact alt y
        · rw [W.B_symm]; exact Fa y (i4 y (mem_ql ps y hy))
      · rcases List.mem_cons.1 hx with rfl | hx
        · exact alt x
        · exact Fb x (i4 x hx)
      · rw [W.B_symm]; exact Fb y (i4 y (mem_ql ps y hy))
      · exact Fa x (i4 x hx)
    · simp only [pl, List.mem_cons] at hp
      rcases hp with rfl | rfl | hp
      · exact span_mem W _ p ha
      · exact span_mem W _ p hb
      · exact subF p (i4 p hp)
/-- **The pairing always ends** (srun_exists) -/
theorem srun_exists : ∀ n (A : List V), A.length = n → ∃ ps rest, SRun W A ps rest := by
  intro n
  induction n using Nat.strongRecOn with
  | _ n ih =>
    intro A hn
    by_cases hno : ∃ x, x ∈ A ∧ ∃ y, y ∈ A ∧ W.B x y = true
    · obtain ⟨x, hx, y, hy, hxy⟩ := hno
      obtain ⟨L1, L2, rfl⟩ := List.append_of_mem hx
      have hne : y ≠ x := fun e => by rw [e, alt] at hxy; exact absurd hxy (by decide)
      have hy' : y ∈ L1 ++ L2 := by
        simp only [List.mem_append, List.mem_cons] at hy ⊢; rcases hy with h | h | h
        · exact Or.inl h
        · exact absurd h hne
        · exact Or.inr h
      obtain ⟨M1, M2, hs⟩ := List.append_of_mem hy'
      have hl : (sfix W x y (M1 ++ M2)).length < n := by
        have := congrArg List.length hs; simp [sfix] at this hn ⊢; omega
      obtain ⟨ps, rest, h⟩ := ih _ hl _ rfl
      exact ⟨(x, y) :: ps, rest, SRun.take L1 L2 M1 M2 x y ps rest hxy hs h⟩
    · refine ⟨[], A, SRun.done A (fun x hx y hy => ?_)⟩
      cases e : W.B x y
      · rfl
      · exact absurd ⟨x, hx, y, hy, e⟩ hno
/-- **No more charges other one to one in a side than twice its pairs** (srun_max) -/
theorem srun_max {A : List V} {ps : List (V × V)} {rest : List V} (h : SRun W A ps rest) (P Q : List V) (hb : bior W P Q)
    (hP : ∀ p, p ∈ P → span W A p) (hQ : ∀ q, q ∈ Q → span W A q) : P.length ≤ 2 * ps.length := by
  obtain ⟨i1, i2, -⟩ := srun_inv W alt h
  rw [← pl_len]
  apply bound W (pl ps) P Q hb
  intro p hp
  obtain ⟨α, π, hα, hπ, rfl⟩ := i1 p (hP p hp)
  exact ⟨α, hα, fun q hq => by rw [W.B_add, i2 π hπ q (hQ q hq)]; simp⟩
/-- **The number of inner pairs does not depend on the run, or on how the side is written** (pairs_unique) -/
theorem pairs_unique {A A' : List V} {ps ps' : List (V × V)} {rest rest' : List V} (h : SRun W A ps rest)
    (h' : SRun W A' ps' rest') (e : ∀ x, span W A x ↔ span W A' x) : ps.length = ps'.length := by
  obtain ⟨-, -, b1, p1, -⟩ := srun_inv W alt h
  obtain ⟨-, -, b2, p2, -⟩ := srun_inv W alt h'
  have u := srun_max W alt h' (pl ps) (ql ps) b1 (fun p hp => (e p).1 (p1 p hp)) (fun q hq => (e q).1 (p1 q (mem_ql ps q hq)))
  have v := srun_max W alt h (pl ps') (ql ps') b2 (fun p hp => (e p).2 (p2 p hp)) (fun q hq => (e q).2 (p2 q (mem_ql ps' q hq)))
  rw [pl_len] at u v; omega
/-- **One more charge gives at most one more inner pair** (pairs_one_more) -/
theorem pairs_one_more (K : List V) (g : V) {pk pa : List (V × V)} {rk ra : List V} (hK : SRun W K pk rk)
    (hA : SRun W (K ++ [g]) pa ra) : pk.length ≤ pa.length ∧ pa.length ≤ pk.length + 1 := by
  obtain ⟨k1, k2, k3, k4, -⟩ := srun_inv W alt hK
  obtain ⟨-, -, a3, a4, -⟩ := srun_inv W alt hA
  have KA : ∀ x, span W K x → span W (K ++ [g]) x := span_sub W _ _ (fun y hy => span_mem W _ y (by simp [hy]))
  constructor
  · have := srun_max W alt hA (pl pk) (ql pk) k3 (fun p hp => KA p (k4 p hp)) (fun q hq => KA q (k4 q (mem_ql pk q hq)))
    rw [pl_len] at this; omega
  · have Bz : ∀ y, W.B y W.zero = false := fun y => by rw [W.B_symm]; exact B_zero W y
    -- a charge left over in K reads a charge of K ++ [g] only through g
    have readπ : ∀ π, span W rk π → ∀ q, span W (K ++ [g]) q → ∀ π0, span W rk π0 → W.B π0 g = true →
        W.B (if W.B π g then π0 else W.zero) q = W.B π q := by
      intro π hπ q hq π0 h0 h0g
      obtain ⟨k', x2, hk', hx2, rfl⟩ := span_split W K [g] q hq
      rcases span_single W g x2 hx2 with e2 | e2 <;> rw [e2]
      · split <;> simp [B_add_r, k2 π hπ k' hk', k2 π0 h0 k' hk', Bz, B_zero]
      · cases e : W.B π g <;> simp [B_add_r, k2 π hπ k' hk', k2 π0 h0 k' hk', e, h0g, B_zero]
    have readz : (∀ π, span W rk π → W.B π g = false) → ∀ π, span W rk π → ∀ q, span W (K ++ [g]) q → W.B π q = false := by
      intro hno π hπ q hq
      obtain ⟨k', x2, hk', hx2, rfl⟩ := span_split W K [g] q hq
      rcases span_single W g x2 hx2 with e2 | e2 <;> rw [e2] <;> simp [B_add_r, k2 π hπ k' hk', Bz, hno π hπ]
    have cov : ∀ p, span W (K ++ [g]) p → ∃ α x2 π, span W (pl pk) α ∧ (x2 = W.zero ∨ x2 = g) ∧ span W rk π ∧
        p = W.add (W.add α π) x2 := by
      intro p hp; obtain ⟨k, x2, hk, hx2, rfl⟩ := span_split W K [g] p hp
      obtain ⟨α, π, hα, hπ, rfl⟩ := k1 k hk
      exact ⟨α, x2, π, hα, span_single W g x2 hx2, hπ, rfl⟩
    have two : 2 * pa.length ≤ 2 * pk.length + 2 := by
      by_cases hex : ∃ π0, span W rk π0 ∧ W.B π0 g = true
      · obtain ⟨π0, h0, h0g⟩ := hex
        have := bound W (pl pk ++ [g, π0]) (pl pa) (ql pa) a3 (fun p hp => by
          obtain ⟨α, x2, π, hα, hx2, hπ, e⟩ := cov p (a4 p hp)
          have sx2 : span W [g, π0] x2 := by
            rcases hx2 with e2 | e2 <;> rw [e2]
            · exact span_zero W _
            · exact span_mem W _ _ (by simp)
          have sρ : span W [g, π0] (if W.B π g then π0 else W.zero) := by
            split
            · exact span_mem W _ _ (by simp)
            · exact span_zero W _
          refine ⟨W.add α (W.add x2 (if W.B π g then π0 else W.zero)), span_append W _ _ hα (span_add W _ sx2 sρ),
            fun q hq => ?_⟩
          have r := readπ π hπ q (a4 q (mem_ql pa q hq)) π0 h0 h0g
          rw [e, W.B_add, W.B_add, W.B_add, W.B_add, r]
          generalize W.B α q = u; generalize W.B π q = v; generalize W.B x2 q = w; revert u v w; decide)
        simp only [List.length_append, pl_len, List.length_cons, List.length_nil] at this; omega
      · have hno : ∀ π, span W rk π → W.B π g = false := by
          intro π hπ; cases e : W.B π g
          · rfl
          · exact absurd ⟨π, hπ, e⟩ hex
        have := bound W (pl pk ++ [g]) (pl pa) (ql pa) a3 (fun p hp => by
          obtain ⟨α, x2, π, hα, hx2, hπ, e⟩ := cov p (a4 p hp)
          have sx2 : span W [g] x2 := by
            rcases hx2 with e2 | e2 <;> rw [e2]
            · exact span_zero W _
            · exact span_mem W _ _ (by simp)
          refine ⟨W.add α x2, span_append W _ _ hα sx2, fun q hq => ?_⟩
          rw [e, W.B_add, W.B_add, W.B_add, readz hno π hπ q (a4 q (mem_ql pa q hq))]; simp)
        simp only [List.length_append, pl_len, List.length_cons, List.length_nil] at this; omega
    omega
/-- **What a side holds is its pairs and what is left** (size_split): the two charges of each inner pair, with an
independent list of what is left, are independent and span the side -/
theorem size_split {A : List V} {ps : List (V × V)} {rest : List V} (h : SRun W A ps rest) (R : List V) (hR : indep W R)
    (eR : ∀ x, span W R x ↔ span W rest x) :
    indep W (pl ps ++ R) ∧ ∀ x, span W (pl ps ++ R) x ↔ span W A x := by
  obtain ⟨i1, i2, i3, i4, i5⟩ := srun_inv W alt h
  have restA : ∀ x, span W rest x → span W A x := span_sub W _ _ i5
  constructor
  · intro m m' hm hm' e
    have lp := pl_len ps
    rw [← List.take_append_drop (pl ps).length m, ← List.take_append_drop (pl ps).length m'] at e ⊢
    have l1 : (m.take (pl ps).length).length = (pl ps).length := by simp at hm ⊢; omega
    have l1' : (m'.take (pl ps).length).length = (pl ps).length := by simp at hm' ⊢; omega
    have l2 : (m.drop (pl ps).length).length = R.length := by simp at hm ⊢; omega
    have l2' : (m'.drop (pl ps).length).length = R.length := by simp at hm' ⊢; omega
    rw [sumM_append W _ _ _ _ l1, sumM_append W _ _ _ _ l1'] at e
    have readR : ∀ (m2 : List Bool), m2.length = R.length → ∀ q, q ∈ ql ps → W.B (sumM W R m2) q = false :=
      fun m2 hm2 q hq => i2 _ ((eR _).1 ⟨m2, hm2, rfl⟩) q (i4 q (mem_ql ps q hq))
    have e1 := bior_read W (pl ps) (ql ps) i3 _ _ l1 l1' (fun q hq => by
      have := congrArg (fun z => W.B z q) e
      simp only [W.B_add, readR _ l2 q hq, readR _ l2' q hq] at this; simpa using this)
    rw [e1] at e ⊢
    rw [hR _ _ l2 l2' (cancel_left W _ _ _ e)]
  · intro x; constructor
    · intro hx; obtain ⟨y, z, hy, hz, rfl⟩ := span_split W (pl ps) R x hx
      exact span_add W A (span_sub W _ _ i4 y hy) (restA z ((eR z).1 hz))
    · intro hx; obtain ⟨α, π, hα, hπ, rfl⟩ := i1 x hx; exact span_append W _ _ hα ((eR π).2 hπ)
/-- **A meeting changes (inner pairs, bare ports) by (+1, -2), by (-1, +2), or not at all** (meeting_count). The side holds
K and one more charge, g before the meeting and g' after it. I1, I2 are independent lists of what it holds, R1, R2 of what is
left after its pairs (its bare ports). When it holds as many independent charges after as before -/
theorem meeting_count (K : List V) (g g' : V) {pk p1 p2 : List (V × V)} {rk r1 r2 : List V} (hK : SRun W K pk rk)
    (h1 : SRun W (K ++ [g]) p1 r1) (h2 : SRun W (K ++ [g']) p2 r2) (I1 I2 R1 R2 : List V) (hI1 : indep W I1)
    (hI2 : indep W I2) (hR1 : indep W R1) (hR2 : indep W R2) (e1 : ∀ x, span W I1 x ↔ span W (K ++ [g]) x)
    (e2 : ∀ x, span W I2 x ↔ span W (K ++ [g']) x) (f1 : ∀ x, span W R1 x ↔ span W r1 x) (f2 : ∀ x, span W R2 x ↔ span W r2 x)
    (same : I1.length = I2.length) :
    ((p2.length : Int) - p1.length = 1 ∧ (R2.length : Int) - R1.length = -2) ∨
    ((p2.length : Int) - p1.length = -1 ∧ (R2.length : Int) - R1.length = 2) ∨
    (p2.length = p1.length ∧ R2.length = R1.length) := by
  have a := pairs_one_more W alt K g hK h1
  have b := pairs_one_more W alt K g' hK h2
  obtain ⟨s1, t1⟩ := size_split W alt h1 R1 hR1 f1
  obtain ⟨s2, t2⟩ := size_split W alt h2 R2 hR2 f2
  have u1 := size_unique W I1 _ hI1 s1 (fun x => (e1 x).trans (t1 x).symm)
  have u2 := size_unique W I2 _ hI2 s2 (fun x => (e2 x).trans (t2 x).symm)
  simp only [List.length_append, pl_len] at u1 u2
  omega
end alt
end Ports
namespace Charges
open Ports
theorem supp_add (n : Nat) (a b : Many) (ha : supp n a) (hb : supp n b) : supp n (padd a b) := by
  intro i hi; show plus (a i) (b i) = _; rw [ha i hi, hb i hi]; rfl
theorem supp_zero (n : Nat) : supp n zeroC := fun _ _ => rfl
theorem span_supp (n : Nat) (L : List Many) (hL : ∀ x, x ∈ L → supp n x) (x : Many) (hx : span (charges n) L x) : supp n x := by
  obtain ⟨m, -, rfl⟩ := hx
  induction L generalizing m with
  | nil => cases m <;> exact supp_zero n
  | cons a L ih =>
    cases m with
    | nil => exact supp_zero n
    | cons c m =>
      have := ih (fun x hx => hL x (List.mem_cons_of_mem a hx)) m
      cases c
      · exact this
      · exact supp_add n a _ (hL a List.mem_cons_self) this
def xs (i : Nat) : Many := fun k => if k = i then (true, false) else (false, false)
def zs (i : Nat) : Many := fun k => if k = i then (false, true) else (false, false)
theorem BB_xs : ∀ n (u : Many) i, BB n u (xs i) = (decide (i < n) && (u i).2)
  | 0, _, _ => by simp [BB]
  | n+1, u, i => by
    simp only [BB, BB_xs n u i, xs]
    by_cases h : i < n
    · rw [if_neg (by omega), decide_eq_true h, decide_eq_true (show i < n + 1 by omega)]; simp [Bc]
    · by_cases e : n = i
      · subst e; rw [if_pos rfl, decide_eq_false h]; simp [Bc]
      · rw [if_neg e, decide_eq_false h, decide_eq_false (show ¬ i < n + 1 by omega)]; simp [Bc]
theorem BB_zs : ∀ n (u : Many) i, BB n u (zs i) = (decide (i < n) && (u i).1)
  | 0, _, _ => by simp [BB]
  | n+1, u, i => by
    simp only [BB, BB_zs n u i, zs]
    by_cases h : i < n
    · rw [if_neg (by omega), decide_eq_true h, decide_eq_true (show i < n + 1 by omega)]; simp [Bc]
    · by_cases e : n = i
      · subst e; rw [if_pos rfl, decide_eq_false h]; simp [Bc]
      · rw [if_neg e, decide_eq_false h, decide_eq_false (show ¬ i < n + 1 by omega)]; simp [Bc]
theorem supp_xs (n i : Nat) (hi : i < n) : supp n (xs i) := fun k hk => by simp only [xs]; rw [if_neg (by omega)]
theorem supp_zs (n i : Nat) (hi : i < n) : supp n (zs i) := fun k hk => by simp only [zs]; rw [if_neg (by omega)]
/-- **Nothing but nothing is silent to every charge** (nondeg) -/
theorem nondeg (n : Nat) (x : Many) (hx : supp n x) (h : ∀ y, supp n y → BB n x y = false) : x = zeroC := by
  funext i
  by_cases hi : i < n
  · have a : (x i).2 = false := by have := h _ (supp_xs n i hi); rw [BB_xs, decide_eq_true hi] at this; simpa using this
    have b : (x i).1 = false := by have := h _ (supp_zs n i hi); rw [BB_zs, decide_eq_true hi] at this; simpa using this
    exact Prod.ext b a
  · exact hx i (by omega)
open Classical in
/-- The charges of a full state, as a list -/
noncomputable def gF (n : Nat) (F : Many → Prop) : List Many := (allC n).filter (fun x => decide (F x))
/-- **A full state on n wires holds exactly n independent answers** (full_count): it is the span of n charges, whose 2^n
sums are all different. And it has exactly 2^n charges (full_size). Every full state, however reached -/
theorem full_count (n : Nat) (F : Many → Prop) (hFs : ∀ x, F x → supp n x)
    (hF : ∀ x, supp n x → (F x ↔ ∀ y, F y → BB n x y = false)) :
    ∃ as : List Many, as.length = n ∧ (∀ x, F x ↔ span (charges n) as x) ∧
      ∀ m m', m.length = n → m'.length = n → sumM (charges n) as m = sumM (charges n) as m' → m = m' := by
  let W := charges n
  have hFF : ∀ x y, F x → F y → BB n x y = false := fun x y hx hy => (hF x (hFs x hx)).1 hx y hy
  have hzero : F zeroC := (hF _ (supp_zero n)).2 (fun y _ => by
    show BB n zeroC y = false
    have := BB_add n zeroC zeroC y; rw [show padd zeroC zeroC = zeroC from (charges n).add_self zeroC] at this
    revert this; cases BB n zeroC y <;> simp)
  have hFadd : ∀ x y, F x → F y → F (padd x y) := fun x y hx hy =>
    (hF _ (supp_add n x y (hFs x hx) (hFs y hy))).2 (fun z hz => by rw [BB_add, hFF x z hx hz, hFF y z hy hz]; rfl)
  have memF : ∀ x, x ∈ gF n F ↔ (x ∈ allC n ∧ F x) := fun x => by simp [gF]
  have spanF : ∀ x, span W (gF n F) x ↔ F x := by
    intro x; constructor
    · intro ⟨m, _, e⟩; subst e
      have : ∀ (L : List Many) (m : List Bool), (∀ y, y ∈ L → F y) → F (sumM W L m) := by
        intro L; induction L with
        | nil => intro m _; cases m <;> exact hzero
        | cons a L ih =>
          intro m hL; cases m with
          | nil => exact hzero
          | cons c m =>
            have := ih m (fun y hy => hL y (List.mem_cons_of_mem a hy))
            cases c
            · exact this
            · exact hFadd a _ (hL a List.mem_cons_self) this
      exact this _ m (fun y hy => ((memF y).1 hy).2)
    · intro hx; exact span_mem W _ x ((memF x).2 ⟨mem_allC n x (hFs x hx), hx⟩)
  have spanV : ∀ x, span W (allC n) x ↔ supp n x := fun x =>
    ⟨span_supp n _ (fun y hy => allC_supp n y hy) x, fun h => span_mem W _ x (mem_allC n x h)⟩
  obtain ⟨as, bs, rF, rV, h⟩ := run_exists W _ (gF n F) (allC n) rfl
  obtain ⟨i1, i2, i3, i4, i5, i6, i7⟩ := run_inv W h
  obtain ⟨j1, j2, -⟩ := run_inv W (run_symm W h)
  have hk := bior_len W as bs i3
  -- nothing of the state is private to it: so the state is the span of the a's
  have rF0 : ∀ π, span W rF π → π = zeroC := fun π hπ =>
    nondeg n π (span_supp n _ (fun y hy => hFs y ((spanF y).1 (i6 y hy))) π hπ)
      (fun y hy => i2 π hπ y ((spanV y).2 hy))
  have Fas : ∀ x, F x ↔ span W as x := by
    intro x; constructor
    · intro hx; obtain ⟨α, π, hα, hπ, e⟩ := i1 x ((spanF x).2 hx)
      rw [e, rF0 π hπ]; show span W as (padd α zeroC); rw [show padd α zeroC = α from add_zero W α]; exact hα
    · intro hx; exact (spanF x).1 (span_sub W as _ i4 x hx)
  -- what of all charges is private to the state is the state itself
  have rVF : ∀ π, span W rV π → F π := fun π hπ =>
    (hF π ((spanV π).1 ((private_is W (run_symm W h) π).1 hπ).1)).2 (fun y hy =>
      ((private_is W (run_symm W h) π).1 hπ).2 y ((spanF y).2 hy))
  -- so every charge is a sum of the b's and the a's
  have cover : ∀ v, supp n v → span W (bs ++ as) v := by
    intro v hv; obtain ⟨β, π, hβ, hπ, e⟩ := j1 v ((spanV v).2 hv)
    rw [e]; exact span_append W bs as hβ ((Fas π).1 (rVF π hπ))
  -- and the sums of the b's and the a's are all different
  have inj : ∀ m m', m.length = bs.length + as.length → m'.length = bs.length + as.length →
      sumM W (bs ++ as) m = sumM W (bs ++ as) m' → m = m' := by
    intro m m' hm hm' e
    rw [← List.take_append_drop bs.length m, ← List.take_append_drop bs.length m'] at e ⊢
    have l1 : (m.take bs.length).length = bs.length := by simp; omega
    have l1' : (m'.take bs.length).length = bs.length := by simp; omega
    have l2 : (m.drop bs.length).length = as.length := by simp; omega
    have l2' : (m'.drop bs.length).length = as.length := by simp; omega
    rw [sumM_append W bs as _ _ l1, sumM_append W bs as _ _ l1'] at e
    have readA : ∀ (m2 : List Bool) q, q ∈ as → W.B (sumM W as m2) q = false := fun m2 q hq =>
      hFF _ _ ((Fas _).2 (span_sumM W as as (fun a ha => span_mem W as a ha) m2)) ((Fas q).2 (span_mem W as q hq))
    have e1 := bior_read W bs as (bior_symm W as bs i3) _ _ l1 l1' (fun q hq => by
      have := congrArg (fun z => W.B z q) e; simp only [W.B_add, readA _ q hq] at this; simpa using this)
    rw [e1] at e ⊢
    have e2 := cancel_left W _ _ _ e
    rw [bior_inj W as bs _ _ i3 l2 l2' e2]
  have sizeV := List.Nodup.length_le_of_subset (allC_nodup n)
    (show allC n ⊆ (allM (bs ++ as).length).map (sumM W (bs ++ as)) from fun v hv => by
      obtain ⟨m, hm, e⟩ := cover v (allC_supp n v hv)
      exact List.mem_map.2 ⟨m, (mem_allM _ m).2 hm, e.symm⟩)
  have sizeS := List.Nodup.length_le_of_subset
    (nodup_map_of_inj _ _ (allM_nodup (bs ++ as).length) (fun x hx y hy e =>
      inj x y (by have := (mem_allM _ x).1 hx; simpa using this) (by have := (mem_allM _ y).1 hy; simpa using this) e))
    (show (allM (bs ++ as).length).map (sumM W (bs ++ as)) ⊆ allC n from fun v hv => by
      obtain ⟨m, hm, rfl⟩ := List.mem_map.1 hv
      exact mem_allC n _ (span_supp n _ (fun y hy => by
        rcases List.mem_append.1 hy with hy | hy
        · exact (spanV y).1 (i5 y hy)
        · exact hFs y ((Fas y).2 (span_mem W as y hy))) _ ⟨m, (mem_allM _ m).1 hm, rfl⟩))
  simp only [List.length_map, allM_length, allC_length, List.length_append] at sizeV sizeS
  have e4 : 4 ^ n = 2 ^ (2 * n) := by rw [Nat.pow_mul]
  rw [e4] at sizeV sizeS
  have hb := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 sizeV
  have hc := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 sizeS
  refine ⟨as, by omega, Fas, fun m m' hm hm' e => bior_inj W as bs m m' i3 (by omega) (by omega) e⟩
/-- **A full state on n wires has exactly 2^n charges** (full_size) -/
theorem full_size (n : Nat) (F : Many → Prop) (hFs : ∀ x, F x → supp n x)
    (hF : ∀ x, supp n x → (F x ↔ ∀ y, F y → BB n x y = false)) : (gF n F).length = 2 ^ n := by
  obtain ⟨as, hl, Fas, inj⟩ := full_count n F hFs hF
  have memF : ∀ x, x ∈ gF n F ↔ (x ∈ allC n ∧ F x) := fun x => by simp [gF]
  have nd1 : (gF n F).Nodup := (allC_nodup n).filter _
  have nd2 : ((allM n).map (sumM (charges n) as)).Nodup :=
    nodup_map_of_inj _ _ (allM_nodup n) (fun x hx y hy e => inj x y ((mem_allM n x).1 hx) ((mem_allM n y).1 hy) e)
  have s1 : gF n F ⊆ (allM n).map (sumM (charges n) as) := fun x hx => by
    obtain ⟨m, hm, e⟩ := (Fas x).1 ((memF x).1 hx).2
    exact List.mem_map.2 ⟨m, (mem_allM n m).2 (by omega), e.symm⟩
  have s2 : (allM n).map (sumM (charges n) as) ⊆ gF n F := fun x hx => by
    obtain ⟨m, hm, rfl⟩ := List.mem_map.1 hx
    have hF' : F (sumM (charges n) as m) := (Fas _).2 ⟨m, by rw [(mem_allM n m).1 hm, hl], rfl⟩
    exact (memF _).2 ⟨mem_allC n _ (hFs _ hF'), hF'⟩
  have a := nd1.length_le_of_subset s1; have b := nd2.length_le_of_subset s2
  simp only [List.length_map, allM_length] at a b; omega
theorem BB_noswap : ∀ n (u v : Many), (∀ i, (u i).1 = false) → (∀ i, (v i).1 = false) → BB n u v = false
  | 0, _, _, _, _ => rfl
  | n+1, u, v, hu, hv => by simp only [BB, BB_noswap n u v hu hv, Bc, hu n, hv n]; simp
/-- **A full state exists**: the start, every charge with no swap (start_full). So it holds n answers -/
theorem start_full (n : Nat) : ∀ x, supp n x → ((supp n x ∧ ∀ i, (x i).1 = false) ↔
    ∀ y, (supp n y ∧ ∀ i, (y i).1 = false) → BB n x y = false) := by
  intro x hx; constructor
  · intro h y hy; exact BB_noswap n x y h.2 hy.2
  · intro h; refine ⟨hx, fun i => ?_⟩
    by_cases hi : i < n
    · have := h (zs i) ⟨supp_zs n i hi, fun k => by simp only [zs]; split <;> rfl⟩
      rw [BB_zs, decide_eq_true hi] at this; simpa using this
    · rw [hx i (by omega)]
theorem BB_self : ∀ n u, BB n u u = false
  | 0, _ => rfl
  | n+1, u => by simp only [BB, BB_self n u]; obtain ⟨p, q⟩ := u n; revert p q; decide
/-- **Every side on n wires has an independent list of what it holds** (side_basis). With BB_self, meeting_count and
size_split apply to .obl's charges -/
theorem side_basis (n : Nat) (A : List Many) (hA : ∀ x, x ∈ A → supp n x) :
    ∃ I, indep (charges n) I ∧ ∀ x, span (charges n) I x ↔ span (charges n) A x := by
  let W := charges n
  obtain ⟨as, bs, rA, rB, h⟩ := run_exists W _ A (allC n) rfl
  obtain ⟨i1, -, i3, i4, -⟩ := run_inv W h
  have spanV : ∀ x, span W (allC n) x ↔ supp n x := fun x =>
    ⟨span_supp n _ (fun y hy => allC_supp n y hy) x, fun h => span_mem W _ x (mem_allC n x h)⟩
  refine ⟨as, fun m m' hm hm' e => bior_inj W as bs m m' i3 hm hm' e, fun x => ⟨fun hx => span_sub W as A i4 x hx, fun hx => ?_⟩⟩
  obtain ⟨α, π, hα, hπ, e⟩ := i1 x hx
  have p := (private_is W h π).1 hπ
  have z := nondeg n π (span_supp n A hA π p.1) (fun y hy => p.2 y ((spanV y).2 hy))
  rw [e, z]; show span W as (padd α zeroC); rw [show padd α zeroC = α from add_zero W α]; exact hα
end Charges
#print axioms Charges.full_count
#print axioms Charges.full_size
#print axioms Charges.start_full
#print axioms Ports.srun_exists
#print axioms Ports.pairs_unique
#print axioms Ports.pairs_one_more
#print axioms Ports.size_split
#print axioms Ports.meeting_count
#print axioms Charges.side_basis
