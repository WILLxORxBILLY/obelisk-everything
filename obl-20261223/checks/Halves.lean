/- Agent-written, 2026-12-29. The states of questions of the other kind, counted (DERIVATION step 29; obl/README.md, "Which
states are pairings"). Pairing.lean proved that a full state of questions of the other kind (not forcing the fusion of all
ends) is fixed by its even half (other_kind_by_even). Here F is a full state of questions of the pairing kind (forcing the
fusion of all ends). A half of F is what an additive reading φ of F reads as 0, where φ reads the fusion of all ends as 1.
- Every additive reading of a full state is cut out by a charge (cut_by_charge): step 32's procedure between F and all
  charges gives charges other one to one with F's (solve), and nothing but nothing is silent to every charge (nondegT).
- So every half extends (every_half_extends): of the cutting charge o and o with the fusion of all ends, one is a question;
  asking it in F gives a full state of questions of the other kind whose even half is the half. Asking the fusion of all
  ends in it gives F back (ask_back).
- Every state of the other kind comes from a reading (other_kind_reading): x ↦ other(o, x), for an odd charge o of it.
- A full state on 2 N ends holds exactly N independent charges (full_count_ends), as on wires (Counts.lean). A reading of F is
  fixed by its values on them, every list of values gives one (halves_count), and exactly 2^(N-1) of the lists read the
  fusion of all ends as 1 (half_of_values).
- Together (other_kind_count): the full states of questions of the other kind over F are one to one with those 2^(N-1) lists.
- A full state of questions of the other kind lies only over a state of the pairing kind that is all questions
  (over_questions).
"Of questions" is needed: with all full states, each even half has two states of the other kind over it (N = 1: the states
forcing end 0 and end 1 both have even half {0}), and over an F that is not all questions there are none of questions.
Ports.lean is copied here whole, with four lemmas of Counts.lean (bior_symm, bior_read, sumM_append, span_append), and
Pairing.lean whole, since checks are compiled one file at a time. -/
set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.deprecated false
set_option linter.unusedSectionVars false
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
namespace Pairing
/-! Step 31's law over any form: charges that add (fusion), with `other` (B) additive and symmetric. A state is a set of
forced charges inside a carrier (the charges on the ends there are). -/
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
variable {V : Type} (W : Bil V) (Cr : V → Prop)
/-- **Full** (step 31): the charges it forces are exactly the charges silent to all the charges it forces -/
def full (F : V → Prop) : Prop := (∀ x, F x → Cr x) ∧ ∀ x, Cr x → (F x ↔ ∀ y, F y → W.B x y = false)
/-- **The law** (step 31): ask c; keep every forced charge silent to c; add c -/
def ask (F : V → Prop) (c : V) : V → Prop :=
  fun x => (F x ∧ W.B x c = false) ∨ (F (W.add x c) ∧ W.B (W.add x c) c = false)
def askL : List V → (V → Prop) → (V → Prop)
  | [], F => F
  | c :: M, F => askL M (ask W F c)
theorem B_zero (y : V) : W.B W.zero y = false := by
  have h := W.B_add W.zero W.zero y; rw [W.zero_add] at h; revert h; cases W.B W.zero y <;> simp
theorem add_cancel (x c : V) : W.add (W.add x c) c = x := by rw [W.assoc, W.add_self, W.comm, W.zero_add]
theorem silent {F : V → Prop} (hF : full W Cr F) {x y : V} (hx : F x) (hy : F y) : W.B x y = false :=
  ((hF.2 x (hF.1 x hx)).1 hx) y hy
theorem full_zero (h0 : Cr W.zero) {F : V → Prop} (hF : full W Cr F) : F W.zero :=
  (hF.2 _ h0).2 (fun y _ => B_zero W y)
theorem B_add_r (a b c : V) : W.B a (W.add b c) = xor (W.B a b) (W.B a c) := by
  rw [W.B_symm, W.B_add, W.B_symm b, W.B_symm c]
/-- What the law gives: every answer is a kept charge a, or a with c -/
theorem ask_char {F : V → Prop} {c x : V} (hx : ask W F c x) : ∃ a, F a ∧ W.B a c = false ∧ (x = a ∨ x = W.add a c) := by
  rcases hx with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨x, h1, h2, Or.inl rfl⟩
  · exact ⟨W.add x c, h1, h2, Or.inr (add_cancel W x c).symm⟩
/-- **The law keeps a state full** (ask_full) -/
theorem ask_full (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) {F : V → Prop} (hF : full W Cr F) (c : V) (hc : Cr c)
    (hcc : W.B c c = false) : full W Cr (ask W F c) := by
  refine ⟨fun x hx => ?_, fun x hxC => ⟨fun hx y hy => ?_, fun hx => ?_⟩⟩
  · rcases hx with ⟨h, _⟩ | ⟨h, _⟩
    · exact hF.1 x h
    · have := hadd _ _ (hF.1 _ h) hc; rw [add_cancel] at this; exact this
  · obtain ⟨a, ha, hac, ex⟩ := ask_char W hx
    obtain ⟨b, hb, hbc, ey⟩ := ask_char W hy
    have hcb : W.B c b = false := by rw [W.B_symm]; exact hbc
    have hab := silent W Cr hF ha hb
    rcases ex with ex | ex <;> rcases ey with ey | ey <;> rw [ex, ey] <;>
      simp [W.B_add, B_add_r W, hab, hac, hbc, hcc, hcb]
  · -- x is silent to all of ask F c: then it is in it
    have hcin : ask W F c c := Or.inr ⟨by rw [W.add_self]; exact full_zero W Cr (by have := hadd _ _ hc hc; rwa [W.add_self] at this) hF,
      by rw [W.add_self]; exact B_zero W c⟩
    have hxc : W.B x c = false := hx c hcin
    have hxFc : ∀ f, F f → W.B f c = false → W.B x f = false := fun f hf hfc => hx f (Or.inl ⟨hf, hfc⟩)
    by_cases hall : ∀ f, F f → W.B f c = false
    · exact Or.inl ⟨(hF.2 x hxC).2 (fun f hf => hxFc f hf (hall f hf)), hxc⟩
    · have : ∃ f0, F f0 ∧ W.B f0 c = true := by
        apply Classical.byContradiction; intro hn; apply hall; intro f hf
        cases e : W.B f c
        · rfl
        · exact absurd ⟨f, hf, e⟩ hn
      obtain ⟨f0, hf0, hf0c⟩ := this
      have shift : ∀ f, F f → W.B f c = true → F (W.add f f0) ∧ W.B (W.add f f0) c = false := fun f hf hfc =>
        ⟨(hF.2 _ (hadd _ _ (hF.1 _ hf) (hF.1 _ hf0))).2 (fun y hy => by rw [W.B_add, silent W Cr hF hf hy, silent W Cr hF hf0 hy]; rfl),
         by rw [W.B_add, hfc, hf0c]; rfl⟩
      cases hx0 : W.B x f0
      · refine Or.inl ⟨(hF.2 x hxC).2 (fun f hf => ?_), hxc⟩
        cases hfc : W.B f c
        · exact hxFc f hf hfc
        · have ⟨a, b⟩ := shift f hf hfc
          have := hxFc _ a b; rw [W.B_symm, W.B_add, W.B_symm f0 x, hx0, W.B_symm] at this; simpa using this
      · refine Or.inr ⟨(hF.2 _ (hadd _ _ hxC hc)).2 (fun f hf => ?_), by rw [W.B_add, hxc, hcc]; rfl⟩
        rw [W.B_add]
        cases hfc : W.B f c
        · rw [hxFc f hf hfc, W.B_symm, hfc]; rfl
        · have ⟨a, b⟩ := shift f hf hfc
          have h1 := hxFc _ a b; rw [W.B_symm, W.B_add, W.B_symm f0 x, hx0, W.B_symm] at h1
          rw [W.B_symm c f, hfc]; revert h1; cases W.B x f <;> simp
theorem ask_c (h0 : Cr W.zero) {F : V → Prop} (hF : full W Cr F) (c : V) : ask W F c c :=
  Or.inr ⟨by rw [W.add_self]; exact full_zero W Cr h0 hF, by rw [W.add_self]; exact B_zero W c⟩
theorem ask_keep {F : V → Prop} (c m : V) (hm : F m) (hmc : W.B m c = false) : ask W F c m := Or.inl ⟨hm, hmc⟩
theorem askL_full (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) (M : List V)
    (hM : ∀ c, c ∈ M → Cr c ∧ W.B c c = false) {F : V → Prop} (hF : full W Cr F) : full W Cr (askL W M F) := by
  induction M generalizing F with
  | nil => exact hF
  | cons c M ih =>
    exact ih (fun d hd => hM d (List.mem_cons_of_mem c hd))
      (ask_full W Cr hadd hF c (hM c List.mem_cons_self).1 (hM c List.mem_cons_self).2)
theorem askL_keep (M : List V) {F : V → Prop} (m : V) (hm : F m) (hmM : ∀ c, c ∈ M → W.B m c = false) : askL W M F m := by
  induction M generalizing F with
  | nil => exact hm
  | cons c M ih => exact ih (ask_keep W c m hm (hmM c List.mem_cons_self)) (fun d hd => hmM d (List.mem_cons_of_mem c hd))
theorem askL_mem (h0 : Cr W.zero) (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) (M : List V)
    (hM : ∀ c, c ∈ M → Cr c ∧ W.B c c = false) (hp : M.Pairwise (fun a b => W.B a b = false)) {F : V → Prop}
    (hF : full W Cr F) (c : V) (hc : c ∈ M) : askL W M F c := by
  induction M generalizing F with
  | nil => simp at hc
  | cons d M ih =>
    have hp' := List.pairwise_cons.mp hp
    simp only [askL]
    rcases List.mem_cons.mp hc with e | e
    · subst e
      exact askL_keep W M _ (ask_c W Cr h0 hF c) hp'.1
    · exact ih (fun x hx => hM x (List.mem_cons_of_mem d hx)) hp'.2
        (ask_full W Cr hadd hF d (hM d List.mem_cons_self).1 (hM d List.mem_cons_self).2) e
/-- **Asking a full set gives its state, from any full state** (reached). M is a list of questions, all silent to each other;
S is everything silent to M. If S is full, then after asking M, one by one, the state is S, whatever full state came before -/
theorem reached (h0 : Cr W.zero) (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) (M : List V)
    (hM : ∀ c, c ∈ M → Cr c ∧ W.B c c = false) (hp : M.Pairwise (fun a b => W.B a b = false)) {F S : V → Prop}
    (hF : full W Cr F) (hS : full W Cr S) (hgen : ∀ x, Cr x → (∀ m, m ∈ M → W.B x m = false) → S x) :
    ∀ x, askL W M F x ↔ S x := by
  have hG := askL_full W Cr hadd M hM hF
  have toS : ∀ x, askL W M F x → S x := fun x hx =>
    hgen x (hG.1 x hx) (fun m hm => silent W Cr hG hx (askL_mem W Cr h0 hadd M hM hp hF m hm))
  intro x; refine ⟨toS x, fun hx => (hG.2 x (hS.1 x hx)).2 (fun y hy => silent W Cr hS hx (toS y hy))⟩
/-! Ends (step 29). 2 N ends: 0 .. N-1 of one kind (exterior), N .. 2N-1 of the other (interior). A charge is the set of ends
it is on; fusion is the change on each end; two charges are other when they share an odd number of ends -/
abbrev E := Nat → Bool
def par : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | k + 1, f => xor (par k f) (f k)
def eB (P : Nat) (x y : E) : Bool := par P (fun i => x i && y i)
def eAdd (x y : E) : E := fun i => xor (x i) (y i)
theorem par_xor (P : Nat) (f g : Nat → Bool) : par P (fun i => xor (f i) (g i)) = xor (par P f) (par P g) := by
  induction P with
  | zero => rfl
  | succ k ih =>
    simp only [par, ih]; generalize par k f = a; generalize par k g = b; generalize f k = c; generalize g k = d
    revert a b c d; decide
theorem par_congr (P : Nat) (f g : Nat → Bool) (h : ∀ i, i < P → f i = g i) : par P f = par P g := by
  induction P with
  | zero => rfl
  | succ k ih => simp only [par]; rw [ih (fun i hi => h i (by omega)), h k (by omega)]
theorem par_add (a b : Nat) (f : Nat → Bool) : par (a + b) f = xor (par a f) (par b (fun i => f (a + i))) := by
  induction b with
  | zero => simp [par]
  | succ k ih => rw [← Nat.add_assoc]; simp only [par, ih, Bool.xor_assoc]
theorem nf (a b : Nat) (h : a ≠ b) : (a == b) = false := beq_eq_false_iff_ne.2 h
theorem par_single (P p : Nat) (x : E) : par P (fun i => x i && (i == p)) = (decide (p < P) && x p) := by
  induction P with
  | zero => simp [par]
  | succ k ih =>
    simp only [par, ih]
    by_cases h : p < k
    · rw [nf k p (by omega), decide_eq_true h, decide_eq_true (show p < k + 1 by omega)]; simp
    · by_cases e : p = k
      · subst e; rw [decide_eq_false h]; simp
      · rw [nf k p (by omega), decide_eq_false h, decide_eq_false (show ¬ p < k + 1 by omega)]; simp
def ends (P : Nat) : Bil E where
  add := eAdd
  zero := fun _ => false
  B := eB P
  assoc := fun a b c => funext fun i => by simp [eAdd, Bool.xor_assoc]
  comm := fun a b => funext fun i => by simp [eAdd, Bool.xor_comm]
  zero_add := fun a => funext fun i => by simp [eAdd]
  add_self := fun a => funext fun i => by simp [eAdd]
  B_add := fun a b c => by
    simp only [eB, eAdd]; rw [← par_xor]; congr 1; funext i; cases a i <;> cases b i <;> cases c i <;> rfl
  B_symm := fun a b => by simp only [eB]; congr 1; funext i; exact Bool.and_comm _ _
def supp (P : Nat) (x : E) : Prop := ∀ i, P ≤ i → x i = false
theorem supp_zero (P : Nat) : supp P (ends P).zero := fun _ _ => rfl
theorem supp_add (P : Nat) (a b : E) (ha : supp P a) (hb : supp P b) : supp P ((ends P).add a b) := by
  intro i hi; show xor (a i) (b i) = false; rw [ha i hi, hb i hi]; rfl
/-- A line: the charge on two ends -/
def line (p q : Nat) : E := fun i => i == p || i == q
/-- Asking a charge about a line reads its two ends (B_line) -/
theorem B_line (P p q : Nat) (x : E) (hpq : p ≠ q) (hp : p < P) (hq : q < P) : eB P x (line p q) = xor (x p) (x q) := by
  have e : (fun i => x i && line p q i) = (fun i => xor (x i && (i == p)) (x i && (i == q))) := by
    funext i; simp only [line]
    by_cases a : i = p
    · subst a; rw [nf i q hpq]; simp
    · rw [nf i p a]; simp
  rw [eB, e, par_xor, par_single, par_single]; simp [hp, hq]
/-- **A forced line lies inside or outside every forced charge** (line_inside): if F forces x and the line pq, then x is on both
ends or on neither -/
theorem line_inside (P : Nat) {F : E → Prop} (hF : full (ends P) (supp P) F) {x : E} (hx : F x) (p q : Nat) (hpq : p ≠ q)
    (hp : p < P) (hq : q < P) (hl : F (line p q)) : x p = x q := by
  have := silent (ends P) (supp P) hF hx hl
  have e : eB P x (line p q) = false := this
  rw [B_line P p q x hpq hp hq] at e; revert e; cases x p <;> cases x q <;> simp
/-! The pairing state: end i with end N + i -/
def pairS (N : Nat) (x : E) : Prop := supp (2 * N) x ∧ ∀ i, i < N → x i = x (N + i)
def mline (N i : Nat) : E := line i (N + i)
theorem mline_pair (N i : Nat) (hi : i < N) : pairS N (mline N i) := by
  refine ⟨fun k hk => ?_, fun j hj => ?_⟩
  · simp only [mline, line]; rw [nf k i (by omega), nf k (N + i) (by omega)]; rfl
  · simp only [mline, line]; by_cases h : j = i
    · subst h; simp
    · rw [nf j i h, nf j (N + i) (by omega), nf (N + j) i (by omega), nf (N + j) (N + i) (by omega)]
theorem mline_B (N i j : Nat) (hi : i < N) (hj : j < N) : eB (2 * N) (mline N i) (mline N j) = false := by
  simp only [mline]; rw [B_line (2 * N) j (N + j) _ (by omega) (by omega) (by omega)]
  simp only [line]; by_cases h : j = i
  · subst h; simp
  · rw [nf j i h, nf j (N + i) (by omega), nf (N + j) i (by omega), nf (N + j) (N + i) (by omega)]; rfl
theorem pair_of_silent (N : Nat) (x : E) (hx : supp (2 * N) x) (h : ∀ i, i < N → eB (2 * N) x (mline N i) = false) :
    pairS N x := by
  refine ⟨hx, fun i hi => ?_⟩
  have := h i hi; simp only [mline] at this; rw [B_line (2 * N) i (N + i) x (by omega) (by omega) (by omega)] at this
  revert this; cases x i <;> cases x (N + i) <;> simp
/-- **The pairing state is full** (pair_full) -/
theorem pair_full (N : Nat) : full (ends (2 * N)) (supp (2 * N)) (pairS N) := by
  refine ⟨fun x hx => hx.1, fun x hxC => ⟨fun hx y hy => ?_, fun hx => ?_⟩⟩
  · show eB (2 * N) x y = false
    simp only [eB]; rw [show 2 * N = N + N by omega, par_add]
    rw [par_congr N (fun i => x (N + i) && y (N + i)) (fun i => x i && y i) (fun i hi => by rw [hx.2 i hi, hy.2 i hi])]
    simp
  · exact pair_of_silent N x hxC (fun i hi => hx _ (mline_pair N i hi))
/-- **Asking the N lines of a pairing gives that pairing, from any full state** (pairing_from_lines). So a pairing is what
lines make -/
theorem pairing_from_lines (N : Nat) {F : E → Prop} (hF : full (ends (2 * N)) (supp (2 * N)) F) :
    ∀ x, askL (ends (2 * N)) ((List.range N).map (mline N)) F x ↔ pairS N x := by
  apply reached (ends (2 * N)) (supp (2 * N)) (supp_zero _) (supp_add _) _ _ _ hF (pair_full N)
  · intro x hx hM; exact pair_of_silent N x hx (fun i hi => hM _ (List.mem_map.2 ⟨i, List.mem_range.2 hi, rfl⟩))
  · intro c hc; obtain ⟨i, hi, rfl⟩ := List.mem_map.1 hc; rw [List.mem_range] at hi
    exact ⟨(mline_pair N i hi).1, mline_B N i i hi hi⟩
  · rw [List.pairwise_map]; exact (List.pairwise_lt_range).imp_of_mem (fun {a b} ha hb _ => by
      rw [List.mem_range] at ha hb; exact mline_B N a b ha hb)
/-- **A forced charge on exterior ends leaves those ends with no partner** (no_partner). If F forces x, x is on no interior
end, and x is on the exterior end p, then no line from p to an interior end is forced -/
theorem no_partner (N : Nat) {F : E → Prop} (hF : full (ends (2 * N)) (supp (2 * N)) F) {x : E} (hx : F x)
    (hext : ∀ q, N ≤ q → x q = false) (p q : Nat) (hp : x p = true) (hpN : p < N) (hq : N ≤ q) (hq2 : q < 2 * N) :
    ¬ F (line p q) := fun hl => by
  have := line_inside (2 * N) hF hx p q (by omega) (by omega) hq2 hl
  rw [hp, hext q hq] at this; exact absurd this (by decide)
/-! The own change on ends: an exterior end squares to +1, an interior end to -1, and different ends are other. So a charge on
k ends, j of them interior, squares to (-1)^(k(k-1)/2 + j) -/
def tri : Nat → Bool | 0 => false | k + 1 => xor (tri k) (k % 2 == 1)
def cnt : Nat → E → Nat | 0, _ => 0 | k + 1, x => cnt k x + (if x k then 1 else 0)
def ownE (N : Nat) (x : E) : Bool := xor (tri (cnt (2 * N) x)) (par N (fun i => x (N + i)))
/-! Eight ends: a full state with no line. Its four questions are on four ends each; the first is on the four exterior ends
(a Y of step 29) -/
def g1 : E := fun i => i == 0 || i == 1 || i == 2 || i == 3
def g2 : E := fun i => i == 0 || i == 1 || i == 4 || i == 5
def g3 : E := fun i => i == 0 || i == 2 || i == 4 || i == 6
def g4 : E := fun i => i == 1 || i == 2 || i == 4 || i == 7
def comb (a b c d : Bool) : E := fun i => xor (xor (a && g1 i) (b && g2 i)) (xor (c && g3 i) (d && g4 i))
def S8 (x : E) : Prop := supp 8 x ∧ ∃ a b c d : Bool, ∀ i, i < 8 → x i = comb a b c d i
def mk8 (b0 b1 b2 b3 b4 b5 b6 b7 : Bool) : E := fun i =>
  match i with | 0 => b0 | 1 => b1 | 2 => b2 | 3 => b3 | 4 => b4 | 5 => b5 | 6 => b6 | 7 => b7 | _ => false
theorem eq_mk8 (x : E) : ∀ i, i < 8 → x i = mk8 (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7) i := by
  intro i hi
  have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl
theorem comb_silent : ∀ a b c d a' b' c' d' : Bool, eB 8 (comb a b c d) (comb a' b' c' d') = false := by decide
theorem comb_questions : ∀ a b c d : Bool, ownE 4 (comb a b c d) = false := by decide
theorem lines_kinds : ∀ p, p < 8 → ∀ q, q < 8 → p ≠ q → ownE 4 (line p q) = decide ((p < 4) = (q < 4)) := by decide
theorem silent_comb : ∀ b0 b1 b2 b3 b4 b5 b6 b7 : Bool,
    eB 8 (mk8 b0 b1 b2 b3 b4 b5 b6 b7) g1 = false → eB 8 (mk8 b0 b1 b2 b3 b4 b5 b6 b7) g2 = false →
    eB 8 (mk8 b0 b1 b2 b3 b4 b5 b6 b7) g3 = false → eB 8 (mk8 b0 b1 b2 b3 b4 b5 b6 b7) g4 = false →
    ∃ a b c d : Bool, ∀ i, i < 8 → mk8 b0 b1 b2 b3 b4 b5 b6 b7 i = comb a b c d i := by decide
theorem S8_of_silent (x : E) (hx : supp 8 x) (h1 : eB 8 x g1 = false) (h2 : eB 8 x g2 = false) (h3 : eB 8 x g3 = false)
    (h4 : eB 8 x g4 = false) : S8 x := by
  have e : ∀ g, eB 8 x g = eB 8 (mk8 (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7)) g :=
    fun g => par_congr 8 _ _ (fun i hi => congrArg (· && g i) (eq_mk8 x i hi))
  obtain ⟨a, b, c, d, h⟩ := silent_comb (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7)
    (by rw [← e]; exact h1) (by rw [← e]; exact h2) (by rw [← e]; exact h3) (by rw [← e]; exact h4)
  exact ⟨hx, a, b, c, d, fun i hi => by rw [eq_mk8 x i hi]; exact h i hi⟩
theorem g_supp (g : E) (hg : g = g1 ∨ g = g2 ∨ g = g3 ∨ g = g4) : supp 8 g := by
  intro i hi
  rcases hg with rfl | rfl | rfl | rfl <;> simp only [g1, g2, g3, g4] <;>
    simp only [nf i 0 (by omega), nf i 1 (by omega), nf i 2 (by omega), nf i 3 (by omega), nf i 4 (by omega),
      nf i 5 (by omega), nf i 6 (by omega), nf i 7 (by omega), Bool.or_false]
theorem g_S8 (g : E) (hg : g = g1 ∨ g = g2 ∨ g = g3 ∨ g = g4) : S8 g := by
  refine ⟨g_supp g hg, ?_⟩
  rcases hg with rfl | rfl | rfl | rfl
  · exact ⟨true, false, false, false, by decide⟩
  · exact ⟨false, true, false, false, by decide⟩
  · exact ⟨false, false, true, false, by decide⟩
  · exact ⟨false, false, false, true, by decide⟩
/-- **This state is full** (S8_full) -/
theorem S8_full : full (ends 8) (supp 8) S8 := by
  refine ⟨fun x hx => hx.1, fun x hxC => ⟨fun hx y hy => ?_, fun hx => ?_⟩⟩
  · obtain ⟨_, a, b, c, d, ha⟩ := hx; obtain ⟨_, a', b', c', d', hb⟩ := hy
    show eB 8 x y = false
    rw [show eB 8 x y = eB 8 (comb a b c d) (comb a' b' c' d') from
      par_congr 8 _ _ (fun i hi => by show (x i && y i) = (comb a b c d i && comb a' b' c' d' i); rw [ha i hi, hb i hi])]
    exact comb_silent _ _ _ _ _ _ _ _
  · exact S8_of_silent x hxC (hx g1 (g_S8 g1 (Or.inl rfl))) (hx g2 (g_S8 g2 (Or.inr (Or.inl rfl))))
      (hx g3 (g_S8 g3 (Or.inr (Or.inr (Or.inl rfl))))) (hx g4 (g_S8 g4 (Or.inr (Or.inr (Or.inr rfl)))))
/-- **It forces no line** (S8_no_line): no end has a partner -/
theorem S8_no_line (p q : Nat) (hp : p < 8) (hq : q < 8) (hpq : p ≠ q) : ¬ S8 (line p q) := by
  intro ⟨_, a, b, c, d, h⟩
  have key : ∀ p, p < 8 → ∀ q, q < 8 → p ≠ q → ∀ a b c d : Bool, ¬ (∀ i, i < 8 → line p q i = comb a b c d i) := by decide
  exact key p hp q hq hpq a b c d h
/-- **It is reached by asking its four questions, from any full state** (S8_reached) -/
theorem S8_reached {F : E → Prop} (hF : full (ends 8) (supp 8) F) : ∀ x, askL (ends 8) [g1, g2, g3, g4] F x ↔ S8 x := by
  apply reached (ends 8) (supp 8) (supp_zero 8) (supp_add 8) _ _ _ hF S8_full
  · intro x hx hM
    exact S8_of_silent x hx (hM g1 (by simp)) (hM g2 (by simp)) (hM g3 (by simp)) (hM g4 (by simp))
  · intro c hc; simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
    refine ⟨g_supp c hc, ?_⟩; rcases hc with rfl | rfl | rfl | rfl <;> decide
  · decide
/-! All charges, with true otherness. Two charges on a and b ends, sharing c, are other when a b + c is odd (step 32 for
products of ends; eB is the case where a or b is even) -/
def tB (P : Nat) (x y : E) : Bool := xor (par P x && par P y) (eB P x y)
def endsT (P : Nat) : Bil E where
  add := eAdd
  zero := fun _ => false
  B := tB P
  assoc := (ends P).assoc
  comm := (ends P).comm
  zero_add := (ends P).zero_add
  add_self := (ends P).add_self
  B_add := fun a b c => by
    have h1 : par P (eAdd a b) = xor (par P a) (par P b) := par_xor P a b
    have h2 : eB P (eAdd a b) c = xor (eB P a c) (eB P b c) := (ends P).B_add a b c
    simp only [tB]; rw [h1, h2]
    generalize par P a = p; generalize par P b = q; generalize par P c = r; generalize eB P a c = u; generalize eB P b c = w
    revert p q r u w; decide
  B_symm := fun a b => by simp only [tB]; rw [show eB P a b = eB P b a from (ends P).B_symm a b, Bool.and_comm]
/-- The fusion of all ends -/
def allEnds (P : Nat) : E := fun i => decide (i < P)
theorem par_allEnds : ∀ N, par (2 * N) (allEnds (2 * N)) = false
  | 0 => rfl
  | N + 1 => by
    rw [show 2 * (N + 1) = 2 * N + 1 + 1 by omega]; simp only [par]
    rw [par_congr (2 * N) (allEnds (2 * N + 1 + 1)) (allEnds (2 * N)) (fun i hi => by simp [allEnds]; omega), par_allEnds N]
    simp only [allEnds, decide_eq_true (show 2 * N < 2 * N + 1 + 1 by omega), decide_eq_true (show 2 * N + 1 < 2 * N + 1 + 1 by omega)]
    rfl
/-- **The fusion of all ends is other exactly to the charges on an odd number of ends** (allEnds_reads) -/
theorem allEnds_reads (N : Nat) (x : E) : tB (2 * N) (allEnds (2 * N)) x = par (2 * N) x := by
  simp only [tB, par_allEnds, Bool.false_and, Bool.false_xor, eB]
  apply par_congr; intro i hi; simp [allEnds, hi]
theorem supp_allEnds (P : Nat) : supp P (allEnds P) := fun i hi => by simp [allEnds]; omega
theorem full_add {W : Bil E} {Cr : E → Prop} (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) {F : E → Prop} (hF : full W Cr F)
    {a b : E} (ha : F a) (hb : F b) : F (W.add a b) :=
  (hF.2 _ (hadd _ _ (hF.1 a ha) (hF.1 b hb))).2 (fun y hy => by
    rw [W.B_add, silent W Cr hF ha hy, silent W Cr hF hb hy]; rfl)
/-- **Every full state forces the fusion of all ends, or half its charges are odd** (two_kinds). If it forces it, all its
charges are on an even number of ends: the states of the pairing kind. If not, it has a charge on an odd number of ends, and
adding that one charge turns its odd charges into its even ones and back -/
theorem two_kinds (N : Nat) {F : E → Prop} (hF : full (endsT (2 * N)) (supp (2 * N)) F) :
    (F (allEnds (2 * N)) → ∀ x, F x → par (2 * N) x = false) ∧
    (¬ F (allEnds (2 * N)) → ∃ o, F o ∧ par (2 * N) o = true ∧
      ∀ y, F y → F (eAdd o y) ∧ par (2 * N) (eAdd o y) = !par (2 * N) y) := by
  constructor
  · intro hP x hx
    have := silent (endsT (2 * N)) (supp (2 * N)) hF hP hx
    have e : tB (2 * N) (allEnds (2 * N)) x = false := this
    rwa [allEnds_reads] at e
  · intro hP
    have : ∃ o, F o ∧ tB (2 * N) (allEnds (2 * N)) o = true := by
      apply Classical.byContradiction; intro hn; apply hP
      apply (hF.2 _ (supp_allEnds _)).2; intro y hy
      cases e : tB (2 * N) (allEnds (2 * N)) y
      · exact e
      · exact absurd ⟨y, hy, e⟩ hn
    obtain ⟨o, ho, hoP⟩ := this
    rw [allEnds_reads] at hoP
    refine ⟨o, ho, hoP, fun y hy => ⟨full_add (W := endsT (2 * N)) (supp_add _) hF ho hy, ?_⟩⟩
    show par (2 * N) (fun i => xor (o i) (y i)) = _
    rw [par_xor, hoP]; simp
/-- **One question brings any full state to the pairing kind** (ask_allEnds): asking the fusion of all ends gives a full state
that forces it, so all its charges are even -/
theorem ask_allEnds (N : Nat) {F : E → Prop} (hF : full (endsT (2 * N)) (supp (2 * N)) F) :
    full (endsT (2 * N)) (supp (2 * N)) (ask (endsT (2 * N)) F (allEnds (2 * N))) ∧
    ∀ x, ask (endsT (2 * N)) F (allEnds (2 * N)) x → par (2 * N) x = false := by
  have hcc : (endsT (2 * N)).B (allEnds (2 * N)) (allEnds (2 * N)) = false := by
    show tB _ _ _ = false; rw [allEnds_reads, par_allEnds]
  have AF := ask_full (endsT (2 * N)) (supp (2 * N)) (supp_add _) hF _ (supp_allEnds _) hcc
  refine ⟨AF, (two_kinds N AF).1 (ask_c (endsT (2 * N)) (supp (2 * N)) (supp_zero _) hF _)⟩
/-- **The states of the pairing kind are the full states that force the fusion of all ends** (pairing_kind): a state is full
with `other` = an odd number of shared ends exactly when it is full with true otherness and forces the fusion of all ends.
So everything above about ends is about those states -/
theorem pairing_kind (N : Nat) (F : E → Prop) :
    full (ends (2 * N)) (supp (2 * N)) F ↔ (full (endsT (2 * N)) (supp (2 * N)) F ∧ F (allEnds (2 * N))) := by
  have tB_even : ∀ x y, par (2 * N) y = false → tB (2 * N) x y = eB (2 * N) x y := fun x y h => by
    simp only [tB, h, Bool.and_false, Bool.false_xor]
  have eB_self : ∀ x, eB (2 * N) x x = par (2 * N) x := fun x => by
    simp only [eB]; apply par_congr; intro i _; cases x i <;> rfl
  have eB_all : ∀ y, eB (2 * N) y (allEnds (2 * N)) = par (2 * N) y := fun y => by
    simp only [eB]; apply par_congr; intro i hi; simp [allEnds, hi]
  constructor
  · intro hF
    have ev : ∀ x, F x → par (2 * N) x = false := fun x hx => by
      have := silent (ends (2 * N)) (supp (2 * N)) hF hx hx; rw [← eB_self]; exact this
    refine ⟨⟨hF.1, fun x hx => ⟨fun h y hy => ?_, fun h => ?_⟩⟩, ?_⟩
    · show tB _ x y = false; rw [tB_even x y (ev y hy)]; exact (hF.2 x hx).1 h y hy
    · exact (hF.2 x hx).2 (fun y hy => by have := h y hy; show eB _ x y = false; rw [← tB_even x y (ev y hy)]; exact this)
    · exact (hF.2 _ (supp_allEnds _)).2 (fun y hy => by
        show eB _ (allEnds (2 * N)) y = false
        rw [show eB (2 * N) (allEnds (2 * N)) y = eB (2 * N) y (allEnds (2 * N)) from (ends (2 * N)).B_symm _ _, eB_all]; exact ev y hy)
  · intro ⟨hF, hP⟩
    have ev := (two_kinds N hF).1 hP
    refine ⟨hF.1, fun x hx => ⟨fun h y hy => ?_, fun h => ?_⟩⟩
    · show eB _ x y = false; rw [← tB_even x y (ev y hy)]; exact (hF.2 x hx).1 h y hy
    · exact (hF.2 x hx).2 (fun y hy => by have := h y hy; show tB _ x y = false; rw [tB_even x y (ev y hy)]; exact this)
/-! The own change on ends adds up through true otherness -/
/-- The own change over the first P ends, with the ends at N and above interior -/
def own' (N P : Nat) (x : E) : Bool := xor (tri (cnt P x)) (par P (fun i => x i && decide (N ≤ i)))
theorem tri_succ (k : Nat) : tri (k + 1) = xor (tri k) (k % 2 == 1) := rfl
theorem cnt_par : ∀ (P : Nat) (x : E), (cnt P x % 2 == 1) = par P x
  | 0, _ => rfl
  | P + 1, x => by
    simp only [cnt, par, ← cnt_par P x]
    rcases Nat.mod_two_eq_zero_or_one (cnt P x) with h | h <;> cases x P <;> simp [h, Nat.add_mod]
theorem own'_succ (N P : Nat) (x : E) :
    own' N (P + 1) x = xor (own' N P x) (x P && xor (par P x) (decide (N ≤ P))) := by
  simp only [own', cnt, par]
  cases h : x P
  · simp
  · simp only [ite_true, tri_succ, cnt_par]; generalize tri (cnt P x) = a; generalize par P x = b
    generalize par P (fun i => x i && decide (N ≤ i)) = c; generalize decide (N ≤ P) = d; revert a b c d; decide
/-- **The own change adds up through otherness** (own_add): own(x + y) = own x + own y + other(x, y) -/
theorem own_add (N : Nat) : ∀ (P : Nat) (x y : E), own' N P (eAdd x y) = xor (xor (own' N P x) (own' N P y)) (tB P x y)
  | 0, _, _ => rfl
  | P + 1, x, y => by
    rw [own'_succ, own'_succ, own'_succ, own_add N P x y]
    have h1 : par P (eAdd x y) = xor (par P x) (par P y) := par_xor P x y
    simp only [tB, eB, par] at *
    rw [h1]
    simp only [eAdd]
    generalize own' N P x = a; generalize own' N P y = b; generalize par P x = c; generalize par P y = d
    generalize par P (fun i => x i && y i) = e; generalize x P = f; generalize y P = g; generalize decide (N ≤ P) = h
    revert a b c d e f g h; decide
theorem tri_double : ∀ N, tri (2 * N) = (N % 2 == 1)
  | 0 => rfl
  | N + 1 => by
    rw [show 2 * (N + 1) = 2 * N + 1 + 1 by omega, tri_succ, tri_succ, tri_double N]
    have : (2 * N + 1) % 2 = 1 := by omega
    have : (2 * N) % 2 = 0 := by omega
    simp [*]; cases h : N % 2 == 1 <;> simp_all <;> omega
theorem cnt_all : ∀ P, cnt P (allEnds P) = P := by
  intro P
  have : ∀ Q, Q ≤ P → cnt Q (allEnds P) = Q := by
    intro Q; induction Q with
    | zero => intro _; rfl
    | succ k ih => intro h; simp only [cnt, ih (by omega)]; simp [allEnds]; omega
  exact this P (Nat.le_refl P)
theorem par_true : ∀ N, par N (fun _ => true) = (N % 2 == 1)
  | 0 => rfl
  | N + 1 => by
    simp only [par, par_true N]
    rcases Nat.mod_two_eq_zero_or_one N with h | h <;> simp [h, Nat.add_mod]
theorem par_false : ∀ N, par N (fun _ => false) = false
  | 0 => rfl
  | N + 1 => by simp only [par, par_false N]; rfl
/-- **The fusion of all ends is a question** (allEnds_question) -/
theorem allEnds_question (N : Nat) : own' N (2 * N) (allEnds (2 * N)) = false := by
  simp only [own', cnt_all, tri_double]
  rw [show 2 * N = N + N by omega, par_add]
  rw [par_congr N (fun i => allEnds (N + N) i && decide (N ≤ i)) (fun _ => false) (fun i hi => by
        simp only [allEnds]; rw [decide_eq_false (show ¬ N ≤ i by omega)]; simp),
    par_congr N (fun i => allEnds (N + N) (N + i) && decide (N ≤ N + i)) (fun _ => true) (fun i hi => by
        simp only [allEnds]; rw [decide_eq_true (show N + i < N + N by omega), decide_eq_true (show N ≤ N + i by omega)]; rfl),
    par_false, par_true]
  simp
theorem tB_symm (P : Nat) (x y : E) : tB P x y = tB P y x := (endsT P).B_symm x y
theorem reads_all (N : Nat) (x : E) : tB (2 * N) x (allEnds (2 * N)) = par (2 * N) x := by rw [tB_symm, allEnds_reads]
/-- This own change is the one used above (own'_eq): on 2 N ends, with ends N .. 2N-1 interior, it is ownE -/
theorem own'_eq (N : Nat) (x : E) : own' N (2 * N) x = ownE N x := by
  simp only [own', ownE]; congr 1
  rw [show 2 * N = N + N by omega, par_add,
    par_congr N (fun i => x i && decide (N ≤ i)) (fun _ => false) (fun i hi => by rw [decide_eq_false (show ¬ N ≤ i by omega)]; simp),
    par_false, par_congr N (fun i => x (N + i) && decide (N ≤ N + i)) (fun i => x (N + i))
      (fun i _ => by rw [decide_eq_true (show N ≤ N + i by omega)]; simp)]
  simp
/-- **A state of the other kind is fixed by its even half** (other_kind_by_even). Two full states of questions, neither
forcing the fusion of all ends, with the same charges on an even number of ends, are the same state -/
theorem other_kind_by_even (N : Nat) {F1 F2 : E → Prop} (h1 : full (endsT (2 * N)) (supp (2 * N)) F1)
    (h2 : full (endsT (2 * N)) (supp (2 * N)) F2) (q1 : ∀ x, F1 x → own' N (2 * N) x = false)
    (q2 : ∀ x, F2 x → own' N (2 * N) x = false) (n1 : ¬ F1 (allEnds (2 * N))) (n2 : ¬ F2 (allEnds (2 * N)))
    (ev : ∀ x, par (2 * N) x = false → (F1 x ↔ F2 x)) : ∀ x, F1 x ↔ F2 x := by
  let W := endsT (2 * N)
  obtain ⟨o1, f1, p1, sh1⟩ := (two_kinds N h1).2 n1
  obtain ⟨o2, f2, p2, sh2⟩ := (two_kinds N h2).2 n2
  -- the even half plus the fusion of all ends is full: it is F1 asked the fusion of all ends
  have A := ask_allEnds N h1
  have xev : par (2 * N) (eAdd o1 o2) = false := by
    show par _ (fun i => xor (o1 i) (o2 i)) = false; rw [par_xor, p1, p2]; rfl
  have sil : ∀ y, ask W F1 (allEnds (2 * N)) y → tB (2 * N) (eAdd o1 o2) y = false := by
    intro y hy
    obtain ⟨a, ha, hac, e⟩ := ask_char W hy
    have aev : par (2 * N) a = false := by
      have : tB (2 * N) a (allEnds (2 * N)) = false := hac
      rwa [reads_all] at this
    have a2 : F2 a := (ev a aev).1 ha
    have s1 : tB (2 * N) o1 a = false := silent W _ h1 f1 ha
    have s2 : tB (2 * N) o2 a = false := silent W _ h2 f2 a2
    have sx : tB (2 * N) (eAdd o1 o2) a = false := by
      show W.B (W.add o1 o2) a = false; rw [W.B_add]; show xor (tB _ o1 a) (tB _ o2 a) = false; rw [s1, s2]; rfl
    rcases e with e | e <;> rw [e]
    · exact sx
    · show W.B (eAdd o1 o2) (W.add a (allEnds (2 * N))) = false
      rw [B_add_r]; show xor (tB _ (eAdd o1 o2) a) (tB _ (eAdd o1 o2) (allEnds (2 * N))) = false
      rw [sx, reads_all, xev]; rfl
  have inA : ask W F1 (allEnds (2 * N)) (eAdd o1 o2) :=
    (A.1.2 _ (supp_add _ o1 o2 (h1.1 o1 f1) (h2.1 o2 f2))).2 (fun y hy => sil y hy)
  obtain ⟨a, ha, _, e⟩ := ask_char W inA
  have aev : par (2 * N) a = false := by
    rcases e with e | e
    · rw [← e]; exact xev
    · have : par (2 * N) (eAdd o1 o2) = par (2 * N) (W.add a (allEnds (2 * N))) := by rw [e]
      rw [xev] at this; show par _ a = false
      have k : par (2 * N) (W.add a (allEnds (2 * N))) = xor (par (2 * N) a) (par (2 * N) (allEnds (2 * N))) := par_xor _ _ _
      rw [k, par_allEnds] at this; simpa using this.symm
  have a2 : F2 a := (ev a aev).1 ha
  rcases e with e | e
  · -- o2 = o1 + a: so the odd charges of F2 are in F1, and F2 is inside F1
    have o2in : F1 o2 := by
      have : W.add o1 (eAdd o1 o2) = o2 := by
        show eAdd o1 (eAdd o1 o2) = o2; funext i; simp [eAdd]
      rw [← this, e]; exact full_add (W := W) (supp_add _) h1 f1 ha
    have sub : ∀ y, F2 y → F1 y := by
      intro y hy
      by_cases py : par (2 * N) y = false
      · exact (ev y py).2 hy
      · have : par (2 * N) y = true := by simpa using py
        have e1 := (sh2 y hy).1
        have ev1 : par (2 * N) (eAdd o2 y) = false := by rw [(sh2 y hy).2, this]; rfl
        have : F1 (eAdd o2 y) := (ev _ ev1).2 e1
        have k := full_add (W := W) (supp_add _) h1 o2in this
        have : W.add o2 (eAdd o2 y) = y := by show eAdd o2 (eAdd o2 y) = y; funext i; simp [eAdd]
        rwa [this] at k
    intro x; refine ⟨fun hx => ?_, sub x⟩
    exact (h2.2 x (h1.1 x hx)).2 (fun y hy => silent W _ h1 hx (sub y hy))
  · -- o2 = o1 + a + all: then o2 is not a question
    exfalso
    have : o2 = W.add o1 (W.add a (allEnds (2 * N))) := by
      rw [← e]; show o2 = eAdd o1 (eAdd o1 o2); funext i; simp [eAdd]
    have q := q2 o2 f2
    rw [this] at q
    rw [show W.add o1 (W.add a (allEnds (2 * N))) = eAdd o1 (eAdd a (allEnds (2 * N))) from rfl, own_add, own_add,
      q1 o1 f1, q1 a ha, allEnds_question] at q
    have t1 : tB (2 * N) a (allEnds (2 * N)) = false := by rw [reads_all, aev]
    have t2 : tB (2 * N) o1 (eAdd a (allEnds (2 * N))) = true := by
      show W.B o1 (W.add a (allEnds (2 * N))) = true
      rw [B_add_r]; show xor (tB _ o1 a) (tB _ o1 (allEnds (2 * N))) = true
      rw [show tB (2 * N) o1 a = false from silent W _ h1 f1 ha, reads_all, p1]; rfl
    rw [t1, t2] at q; simp at q
end Pairing
namespace Halves
open Pairing
/-- The ends with true otherness, as a form for step 32's procedure -/
def endsP (P : Nat) : Ports.Bil E where
  add := eAdd
  zero := fun _ => false
  B := tB P
  assoc := (endsT P).assoc
  comm := (endsT P).comm
  zero_add := (endsT P).zero_add
  add_self := (endsT P).add_self
  B_add := (endsT P).B_add
  B_symm := (endsT P).B_symm
/-- All charges on the first P ends -/
def setb (x : E) (k : Nat) : E := fun i => if i = k then true else x i
def allE : Nat → List E
  | 0 => [fun _ => false]
  | k + 1 => allE k ++ (allE k).map (fun x => setb x k)
theorem allE_supp : ∀ P x, x ∈ allE P → supp P x
  | 0, x, h => by simp [allE] at h; subst h; intro i _; rfl
  | P + 1, x, h => by
    simp only [allE, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨y, hy, rfl⟩
    · intro i hi; exact allE_supp P x h i (by omega)
    · intro i hi; simp only [setb]; rw [if_neg (by omega)]; exact allE_supp P y hy i (by omega)
theorem mem_allE : ∀ P x, supp P x → x ∈ allE P
  | 0, x, h => by simp only [allE, List.mem_singleton]; funext i; exact h i (by omega)
  | P + 1, x, h => by
    let y : E := fun i => if i = P then false else x i
    have hy : supp P y := by
      intro i hi; simp only [y]; split
      · rfl
      · exact h i (by omega)
    have my := mem_allE P y hy
    simp only [allE, List.mem_append, List.mem_map]
    cases hx : x P
    · left; have : y = x := by funext i; simp only [y]; split <;> simp_all
      rw [← this]; exact my
    · right; refine ⟨y, my, ?_⟩; funext i; simp only [setb, y]; split <;> simp_all
/-- **Nothing but nothing is silent to every charge** (nondegT) -/
theorem nondegT (N : Nat) (x : E) (hx : supp (2 * N) x) (h : ∀ y, supp (2 * N) y → tB (2 * N) x y = false) :
    x = fun _ => false := by
  have single : ∀ i, i < 2 * N → tB (2 * N) x (fun j => j == i) = xor (par (2 * N) x) (x i) := by
    intro i hi
    have p1 : par (2 * N) (fun j => j == i) = true := by
      have := par_single (2 * N) i (fun _ => true); simp only [Bool.true_and] at this; rw [this]; simp [hi]
    have e1 : eB (2 * N) x (fun j => j == i) = x i := by
      simp only [eB]; rw [par_single]; simp [hi]
    simp only [tB, p1, e1, Bool.and_true]
  have sup1 : ∀ i, i < 2 * N → supp (2 * N) (fun j => j == i) := fun i hi j hj => by simp; omega
  by_cases hp : par (2 * N) x = true
  · exfalso
    have all : ∀ i, i < 2 * N → x i = true := fun i hi => by
      have := h _ (sup1 i hi); rw [single i hi, hp] at this; simpa using this
    have : par (2 * N) x = par (2 * N) (allEnds (2 * N)) := par_congr _ _ _ (fun i hi => by rw [all i hi]; simp [allEnds, hi])
    rw [this, par_allEnds] at hp; exact absurd hp (by decide)
  · have hp' : par (2 * N) x = false := by simpa using hp
    funext i
    by_cases hi : i < 2 * N
    · have := h _ (sup1 i hi); rw [single i hi, hp'] at this; simpa using this
    · exact hx i (by omega)
/-- **Read off any values on the first of two lists other one to one** (solve) -/
theorem solve (W : Ports.Bil E) : ∀ (P Q : List E), Ports.bior W P Q → ∀ (f : E → Bool),
    ∃ o, Ports.span W Q o ∧ ∀ p, p ∈ P → W.B o p = f p
  | [], [], _, f => ⟨W.zero, Ports.span_zero W [], fun p hp => by simp at hp⟩
  | a :: P, b :: Q, h, f => by
    obtain ⟨o', ho', hp'⟩ := solve W P Q h.2.2.2 f
    let o := if xor (f a) (W.B o' a) then W.add o' b else o'
    have hba : W.B b a = true := by rw [W.B_symm]; exact h.1
    refine ⟨o, ?_, fun p hp => ?_⟩
    · have sQ := Ports.span_sub W Q (b :: Q) (fun x hx => Ports.span_mem W _ x (List.mem_cons_of_mem b hx)) o' ho'
      simp only [o]; split
      · exact Ports.span_add W _ sQ (Ports.span_mem W _ b List.mem_cons_self)
      · exact sQ
    · rcases List.mem_cons.1 hp with rfl | hp
      · simp only [o]; split
        · rename_i hc; rw [W.B_add, hba]; revert hc; cases f p <;> cases W.B o' p <;> simp
        · rename_i hc; revert hc; cases f p <;> cases W.B o' p <;> simp
      · have hbp : W.B b p = false := by rw [W.B_symm]; exact h.2.2.1 p hp
        simp only [o]; split
        · rw [W.B_add, hbp, hp' p hp]; simp
        · exact hp' p hp
  | [], _ :: _, h, _ => absurd h (by simp [Ports.bior])
  | _ :: _, [], h, _ => absurd h (by simp [Ports.bior])
theorem span_suppE (P : Nat) (L : List E) (hL : ∀ x, x ∈ L → supp P x) (x : E) (hx : Ports.span (endsP P) L x) : supp P x := by
  obtain ⟨m, -, rfl⟩ := hx
  induction L generalizing m with
  | nil => cases m <;> exact supp_zero P
  | cons a L ih =>
    cases m with
    | nil => exact supp_zero P
    | cons c m =>
      have := ih (fun y hy => hL y (List.mem_cons_of_mem a hy)) m
      cases c
      · exact this
      · exact supp_add P a _ (hL a List.mem_cons_self) this
open Classical in
/-- The charges of a state, as a list -/
noncomputable def gl (P : Nat) (F : E → Prop) : List E := (allE P).filter (fun x => decide (F x))
/-- **Every additive reading of a full state is cut out by a charge** (cut_by_charge): for an additive φ on F there is a
charge o with other(o, x) = φ(x) for every charge x of F -/
theorem cut_by_charge (N : Nat) (F : E → Prop) (hF : full (endsT (2 * N)) (supp (2 * N)) F) (φ : E → Bool)
    (hφ : ∀ x y, F x → F y → φ (eAdd x y) = xor (φ x) (φ y)) : ∃ o, supp (2 * N) o ∧ ∀ x, F x → tB (2 * N) o x = φ x := by
  let W := endsP (2 * N)
  have F0 : F (fun _ => false) := full_zero (endsT (2 * N)) _ (supp_zero _) hF
  have Fadd : ∀ a b, F a → F b → F (eAdd a b) := fun a b ha hb => full_add (W := endsT (2 * N)) (supp_add _) hF ha hb
  have φ0 : φ (fun _ => false) = false := by
    have := hφ _ _ F0 F0
    rw [show eAdd (fun _ => false) (fun _ => false) = (fun _ => false) from funext fun i => by simp [eAdd]] at this
    revert this; cases φ (fun _ => false) <;> simp
  have memF : ∀ x, x ∈ gl (2 * N) F ↔ (x ∈ allE (2 * N) ∧ F x) := fun x => by simp [gl]
  have spanF : ∀ x, Ports.span W (gl (2 * N) F) x → F x := by
    intro x ⟨m, _, e⟩; subst e
    have : ∀ (L : List E) (m : List Bool), (∀ y, y ∈ L → F y) → F (Ports.sumM W L m) := by
      intro L; induction L with
      | nil => intro m _; cases m <;> exact F0
      | cons a L ih =>
        intro m hL; cases m with
        | nil => exact F0
        | cons c m =>
          have := ih m (fun y hy => hL y (List.mem_cons_of_mem a hy))
          cases c
          · exact this
          · exact Fadd a _ (hL a List.mem_cons_self) this
    exact this _ m (fun y hy => ((memF y).1 hy).2)
  obtain ⟨as, bs, rA, rB, h⟩ := Ports.run_exists W _ (gl (2 * N) F) (allE (2 * N)) rfl
  obtain ⟨i1, i2, i3, i4, i5, i6, -⟩ := Ports.run_inv W h
  have suppAll : ∀ y, Ports.span W (allE (2 * N)) y → supp (2 * N) y := span_suppE _ _ (fun y hy => allE_supp _ y hy)
  have inAll : ∀ y, supp (2 * N) y → Ports.span W (allE (2 * N)) y := fun y hy => Ports.span_mem W _ y (mem_allE _ y hy)
  -- every charge of F is a sum of the a's
  have inAs : ∀ x, F x → Ports.span W as x := by
    intro x hx
    obtain ⟨α, π, hα, hπ, e⟩ := i1 x (Ports.span_mem W _ x ((memF x).2 ⟨mem_allE _ x (hF.1 x hx), hx⟩))
    have hπs : supp (2 * N) π := span_suppE _ rA (fun y hy => hF.1 y (spanF y (i6 y hy))) π hπ
    have z := nondegT N π hπs (fun y hy => i2 π hπ y (inAll y hy))
    rw [e, z]; show Ports.span W as (eAdd α (fun _ => false)); rw [show eAdd α (fun _ => false) = α from funext fun i => by simp [eAdd]]
    exact hα
  have asF : ∀ a, a ∈ as → F a := fun a ha => spanF a (i4 a ha)
  obtain ⟨o, ho, hoa⟩ := solve W as bs i3 φ
  refine ⟨o, suppAll o (Ports.span_sub W bs _ i5 o ho), fun x hx => ?_⟩
  obtain ⟨m, _, rfl⟩ := inAs x hx
  have z0 : W.B o W.zero = φ W.zero := by
    rw [W.B_symm, Ports.B_zero W o]; exact φ0.symm
  have key : ∀ (L : List E) (m : List Bool), (∀ a, a ∈ L → F a ∧ W.B o a = φ a) →
      F (Ports.sumM W L m) ∧ W.B o (Ports.sumM W L m) = φ (Ports.sumM W L m) := by
    intro L; induction L with
    | nil => intro m _; have e : Ports.sumM W [] m = W.zero := by cases m <;> rfl
             rw [e]; exact ⟨F0, z0⟩
    | cons a L ih =>
      intro m hL; cases m with
      | nil => exact ⟨F0, z0⟩
      | cons c m =>
        obtain ⟨f1, f2⟩ := ih m (fun y hy => hL y (List.mem_cons_of_mem a hy))
        obtain ⟨g1, g2⟩ := hL a List.mem_cons_self
        cases c
        · exact ⟨f1, f2⟩
        · refine ⟨Fadd a _ g1 f1, ?_⟩
          show W.B o (W.add a (Ports.sumM W L m)) = φ (eAdd a (Ports.sumM W L m))
          rw [Ports.B_add_r, g2, f2, hφ a _ g1 f1]
  exact (key as m (fun a ha => ⟨asF a ha, hoa a ha⟩)).2
/-- **Every half extends** (every_half_extends). Take a full state of questions F that forces the fusion of all ends, and an
additive reading φ of it that reads the fusion of all ends as 1; its half is what φ reads as 0. Then there is a full state
of questions that does not force the fusion of all ends, whose even charges are exactly that half. With other_kind_by_even
it is the only one: the states of the other kind over F are one to one with its halves -/
theorem every_half_extends (N : Nat) (F : E → Prop) (hF : full (endsT (2 * N)) (supp (2 * N)) F) (hP : F (allEnds (2 * N)))
    (hq : ∀ x, F x → own' N (2 * N) x = false) (φ : E → Bool) (hφ : ∀ x y, F x → F y → φ (eAdd x y) = xor (φ x) (φ y))
    (hφP : φ (allEnds (2 * N)) = true) :
    ∃ G : E → Prop, full (endsT (2 * N)) (supp (2 * N)) G ∧ (∀ x, G x → own' N (2 * N) x = false) ∧ ¬ G (allEnds (2 * N)) ∧
      ∀ x, par (2 * N) x = false → (G x ↔ F x ∧ φ x = false) := by
  let W := endsT (2 * N)
  obtain ⟨o, hos, hoF⟩ := cut_by_charge N F hF φ hφ
  have Fev := (two_kinds N hF).1 hP
  have po : par (2 * N) o = true := by have := hoF _ hP; rw [reads_all] at this; rw [this, hφP]
  let o' : E := if own' N (2 * N) o then eAdd o (allEnds (2 * N)) else o
  have o's : supp (2 * N) o' := by
    simp only [o']; split
    · exact supp_add _ _ _ hos (supp_allEnds _)
    · exact hos
  have po' : par (2 * N) o' = true := by
    simp only [o']; split
    · show par _ (fun i => xor (o i) (allEnds (2 * N) i)) = true; rw [par_xor, po, par_allEnds]; rfl
    · exact po
  have qo' : own' N (2 * N) o' = false := by
    simp only [o']; split
    · rename_i h; rw [own_add, h, allEnds_question, reads_all, po]; rfl
    · rename_i h; simpa using h
  have reads : ∀ x, par (2 * N) x = false → tB (2 * N) o' x = tB (2 * N) o x := by
    intro x hx; simp only [o']; split
    · show W.B (W.add o (allEnds (2 * N))) x = _; rw [W.B_add]
      show xor (tB _ o x) (tB _ (allEnds (2 * N)) x) = _; rw [allEnds_reads, hx]; simp
    · rfl
  have hcc : W.B o' o' = false := by
    show xor (par _ o' && par _ o') (eB _ o' o') = false
    have : eB (2 * N) o' o' = par (2 * N) o' := by simp only [eB]; apply par_congr; intro i _; cases o' i <;> rfl
    rw [this]; cases par (2 * N) o' <;> rfl
  refine ⟨ask W F o', ask_full W _ (supp_add _) hF o' o's hcc, fun x hx => ?_, fun hx => ?_, fun x hx => ⟨fun hG => ?_, fun ⟨h1, h2⟩ => ?_⟩⟩
  · obtain ⟨a, ha, hac, e⟩ := ask_char W hx
    rcases e with e | e <;> rw [e]
    · exact hq a ha
    · show own' N (2 * N) (eAdd a o') = false; rw [own_add, hq a ha, qo']; simp only [Bool.false_xor]; exact hac
  · rcases hx with ⟨h1, h2⟩ | ⟨h1, _⟩
    · have h2' : tB (2 * N) (allEnds (2 * N)) o' = false := h2
      rw [allEnds_reads, po'] at h2'; exact absurd h2' (by decide)
    · have := Fev _ h1
      have k : par (2 * N) (W.add (allEnds (2 * N)) o') = xor (par (2 * N) (allEnds (2 * N))) (par (2 * N) o') := par_xor _ _ _
      rw [k, par_allEnds, po'] at this; exact absurd this (by decide)
  · obtain ⟨a, ha, hac, e⟩ := ask_char W hG
    rcases e with e | e
    · rw [e]; refine ⟨ha, ?_⟩
      rw [← hoF a ha, ← reads a (Fev a ha), tB_symm]; exact hac
    · exfalso
      have k : par (2 * N) (W.add a o') = xor (par (2 * N) a) (par (2 * N) o') := par_xor _ _ _
      rw [← e, hx, Fev a ha, po'] at k; exact absurd k (by decide)
  · left; refine ⟨h1, ?_⟩
    show tB _ x o' = false; rw [tB_symm, reads x hx, hoF x h1, h2]
theorem allE_length : ∀ P, (allE P).length = 2 ^ P
  | 0 => rfl
  | P + 1 => by simp only [allE, List.length_append, List.length_map, allE_length P]; rw [Nat.pow_succ]; omega
theorem allE_nodup : ∀ P, (allE P).Nodup
  | 0 => by simp [allE]
  | P + 1 => by
    simp only [allE]
    have hs : ∀ x, x ∈ allE P → x P = false := fun x hx => allE_supp P x hx P (Nat.le_refl P)
    refine List.nodup_append.2 ⟨allE_nodup P, Ports.nodup_map_of_inj _ _ (allE_nodup P) (fun x hx y hy e => ?_), ?_⟩
    · funext i
      have := congrFun e i; simp only [setb] at this
      by_cases h : i = P
      · subst h; rw [hs x hx, hs y hy]
      · rwa [if_neg h, if_neg h] at this
    · intro x hx y hy e; subst e
      obtain ⟨z, _, rfl⟩ := List.mem_map.1 hy
      have := hs _ hx; simp [setb] at this
/-- **A full state on 2 N ends holds exactly N independent charges** (full_count_ends) -/
theorem full_count_ends (N : Nat) (F : E → Prop) (hF : full (endsT (2 * N)) (supp (2 * N)) F) :
    ∃ as : List E, as.length = N ∧ (∀ x, F x ↔ Ports.span (endsP (2 * N)) as x) ∧
      ∀ m m', m.length = N → m'.length = N → Ports.sumM (endsP (2 * N)) as m = Ports.sumM (endsP (2 * N)) as m' → m = m' := by
  let W := endsP (2 * N)
  have hFs : ∀ x, F x → supp (2 * N) x := hF.1
  have hFF : ∀ x y, F x → F y → tB (2 * N) x y = false := fun x y hx hy => silent (endsT (2 * N)) _ hF hx hy
  have hzero : F (fun _ => false) := full_zero (endsT (2 * N)) _ (supp_zero _) hF
  have hFadd : ∀ x y, F x → F y → F (eAdd x y) := fun x y hx hy => full_add (W := endsT (2 * N)) (supp_add _) hF hx hy
  have memF : ∀ x, x ∈ gl (2 * N) F ↔ (x ∈ allE (2 * N) ∧ F x) := fun x => by simp [gl]
  have spanF : ∀ x, Ports.span W (gl (2 * N) F) x ↔ F x := by
    intro x; constructor
    · intro ⟨m, _, e⟩; subst e
      have : ∀ (L : List E) (m : List Bool), (∀ y, y ∈ L → F y) → F (Ports.sumM W L m) := by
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
    · intro hx; exact Ports.span_mem W _ x ((memF x).2 ⟨mem_allE _ x (hFs x hx), hx⟩)
  have spanV : ∀ x, Ports.span W (allE (2 * N)) x ↔ supp (2 * N) x := fun x =>
    ⟨span_suppE _ _ (fun y hy => allE_supp _ y hy) x, fun h => Ports.span_mem W _ x (mem_allE _ x h)⟩
  obtain ⟨as, bs, rF, rV, h⟩ := Ports.run_exists W _ (gl (2 * N) F) (allE (2 * N)) rfl
  obtain ⟨i1, i2, i3, i4, i5, i6, i7⟩ := Ports.run_inv W h
  obtain ⟨j1, j2, -⟩ := Ports.run_inv W (Ports.run_symm W h)
  have hk := Ports.bior_len W as bs i3
  have rF0 : ∀ π, Ports.span W rF π → π = (fun _ => false) := fun π hπ =>
    nondegT N π (span_suppE _ _ (fun y hy => hFs y ((spanF y).1 (i6 y hy))) π hπ) (fun y hy => i2 π hπ y ((spanV y).2 hy))
  have Fas : ∀ x, F x ↔ Ports.span W as x := by
    intro x; constructor
    · intro hx; obtain ⟨α, π, hα, hπ, e⟩ := i1 x ((spanF x).2 hx)
      rw [e, rF0 π hπ]; show Ports.span W as (eAdd α (fun _ => false))
      rw [show eAdd α (fun _ => false) = α from funext fun i => by simp [eAdd]]; exact hα
    · intro hx; exact (spanF x).1 (Ports.span_sub W as _ i4 x hx)
  have rVF : ∀ π, Ports.span W rV π → F π := fun π hπ =>
    (hF.2 π ((spanV π).1 ((Ports.private_is W (Ports.run_symm W h) π).1 hπ).1)).2 (fun y hy =>
      ((Ports.private_is W (Ports.run_symm W h) π).1 hπ).2 y ((spanF y).2 hy))
  have cover : ∀ v, supp (2 * N) v → Ports.span W (bs ++ as) v := by
    intro v hv; obtain ⟨β, π, hβ, hπ, e⟩ := j1 v ((spanV v).2 hv)
    rw [e]; exact Ports.span_append W bs as hβ ((Fas π).1 (rVF π hπ))
  have inj : ∀ m m', m.length = bs.length + as.length → m'.length = bs.length + as.length →
      Ports.sumM W (bs ++ as) m = Ports.sumM W (bs ++ as) m' → m = m' := by
    intro m m' hm hm' e
    rw [← List.take_append_drop bs.length m, ← List.take_append_drop bs.length m'] at e ⊢
    have l1 : (m.take bs.length).length = bs.length := by simp; omega
    have l1' : (m'.take bs.length).length = bs.length := by simp; omega
    have l2 : (m.drop bs.length).length = as.length := by simp; omega
    have l2' : (m'.drop bs.length).length = as.length := by simp; omega
    rw [Ports.sumM_append W bs as _ _ l1, Ports.sumM_append W bs as _ _ l1'] at e
    have readA : ∀ (m2 : List Bool) q, q ∈ as → W.B (Ports.sumM W as m2) q = false := fun m2 q hq =>
      hFF _ _ ((Fas _).2 (Ports.span_sumM W as as (fun a ha => Ports.span_mem W as a ha) m2)) ((Fas q).2 (Ports.span_mem W as q hq))
    have e1 := Ports.bior_read W bs as (Ports.bior_symm W as bs i3) _ _ l1 l1' (fun q hq => by
      have := congrArg (fun z => W.B z q) e; simp only [W.B_add, readA _ q hq] at this; simpa using this)
    rw [e1] at e ⊢
    have e2 := Ports.cancel_left W _ _ _ e
    rw [Ports.bior_inj W as bs _ _ i3 l2 l2' e2]
  have sizeV := List.Nodup.length_le_of_subset (allE_nodup _)
    (show allE (2 * N) ⊆ (Ports.allM (bs ++ as).length).map (Ports.sumM W (bs ++ as)) from fun v hv => by
      obtain ⟨m, hm, e⟩ := cover v (allE_supp _ v hv)
      exact List.mem_map.2 ⟨m, (Ports.mem_allM _ m).2 hm, e.symm⟩)
  have sizeS := List.Nodup.length_le_of_subset
    (Ports.nodup_map_of_inj _ _ (Ports.allM_nodup (bs ++ as).length) (fun x hx y hy e =>
      inj x y (by have := (Ports.mem_allM _ x).1 hx; simpa using this) (by have := (Ports.mem_allM _ y).1 hy; simpa using this) e))
    (show (Ports.allM (bs ++ as).length).map (Ports.sumM W (bs ++ as)) ⊆ allE (2 * N) from fun v hv => by
      obtain ⟨m, hm, rfl⟩ := List.mem_map.1 hv
      exact mem_allE _ _ (span_suppE _ _ (fun y hy => by
        rcases List.mem_append.1 hy with hy | hy
        · exact (spanV y).1 (i5 y hy)
        · exact hFs y ((Fas y).2 (Ports.span_mem W as y hy))) _ ⟨m, (Ports.mem_allM _ m).1 hm, rfl⟩))
  simp only [List.length_map, Ports.allM_length, allE_length, List.length_append] at sizeV sizeS
  have hb := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 sizeV
  have hc := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 sizeS
  refine ⟨as, by omega, Fas, fun m m' hm hm' e => Ports.bior_inj W as bs m m' i3 (by omega) (by omega) e⟩
/-- A reading from values on a list: m picks some of the list, v gives each its value -/
def dot : List Bool → List Bool → Bool
  | a :: m, b :: v => xor (a && b) (dot m v)
  | _, _ => false
theorem dot_xor : ∀ (m m' v : List Bool), m.length = v.length → m'.length = v.length →
    dot (List.zipWith xor m m') v = xor (dot m v) (dot m' v)
  | [], [], [], _, _ => rfl
  | a :: m, a' :: m', b :: v, h, h' => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h h'
    simp only [List.zipWith_cons_cons, dot, dot_xor m m' v h h']
    generalize dot m v = p; generalize dot m' v = q; revert a a' b p q; decide
  | [], _ :: _, _, h, h' => by simp at h h'; omega
  | _ :: _, [], _, h, h' => by simp at h h'; omega
  | [], [], _ :: _, h, _ => by simp at h
  | _ :: _, _ :: _, [], h, _ => by simp at h
theorem dot_false : ∀ (c v : List Bool), (∀ b, b ∈ c → b = false) → dot c v = false
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | a :: c, b :: v, h => by simp only [dot, h a List.mem_cons_self, Bool.false_and, Bool.false_xor]; exact dot_false c v (fun x hx => h x (List.mem_cons_of_mem a hx))
/-- **Half of all value lists read a given nonzero pick as 1** (half_of_values) -/
theorem half_of_values : ∀ (N : Nat) (c : List Bool), c.length = N → true ∈ c →
    (Ports.allM N).countP (fun v => dot c v) = 2 ^ (N - 1)
  | 0, c, h, ht => by cases c <;> simp_all
  | N + 1, c0 :: c, h, ht => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h
    have e1 : (Ports.allM N).countP (fun v => dot (c0 :: c) (false :: v)) = (Ports.allM N).countP (fun v => dot c v) := by
      congr 1; funext v; simp [dot]
    have e2 : (Ports.allM N).countP (fun v => dot (c0 :: c) (true :: v)) = (Ports.allM N).countP (fun v => xor c0 (dot c v)) := by
      congr 1; funext v; simp [dot]
    have split : (Ports.allM (N + 1)).countP (fun v => dot (c0 :: c) v) =
        (Ports.allM N).countP (fun v => dot (c0 :: c) (false :: v)) + (Ports.allM N).countP (fun v => dot (c0 :: c) (true :: v)) := by
      simp only [Ports.allM, List.countP_append, List.countP_map]; rfl
    rw [split, e1, e2]
    have tot := List.length_eq_countP_add_countP (l := Ports.allM N) (fun v => dot c v)
    rw [Ports.allM_length] at tot
    have neg : (Ports.allM N).countP (fun v => !dot c v) = (Ports.allM N).countP (fun a => decide ¬ dot c a = true) := by
      first | (congr 1; done) | (congr 1; funext v; cases dot c v <;> rfl)
    by_cases hc : true ∈ c
    · have ih := half_of_values N c h hc
      have hN : 1 ≤ N := by
        cases N with
        | zero => cases c <;> simp_all
        | succ k => omega
      have p2 : 2 ^ N = 2 ^ (N - 1) * 2 := by rw [← Nat.pow_succ]; congr 1; omega
      cases c0
      · have : (Ports.allM N).countP (fun v => xor false (dot c v)) = (Ports.allM N).countP (fun v => dot c v) := by
          congr 1; funext v; simp
        rw [this, ih, Nat.add_sub_cancel]; omega
      · have : (Ports.allM N).countP (fun v => xor true (dot c v)) = (Ports.allM N).countP (fun v => !dot c v) := by
          congr 1; funext v; cases dot c v <;> rfl
        rw [this, neg, ih, Nat.add_sub_cancel]; rw [ih] at tot; omega
    · have c0t : c0 = true := by
        simp only [List.mem_cons] at ht; rcases ht with h' | h'
        · exact h'.symm
        · exact absurd h' hc
      have cf : ∀ b, b ∈ c → b = false := by
        intro b hb; cases b
        · rfl
        · exact absurd hb hc
      subst c0t
      rw [List.countP_eq_zero.2 (fun v _ => by simp [dot_false c v cf])]
      rw [List.countP_eq_length.2 (fun v _ => by simp [dot_false c v cf]), Ports.allM_length]; simp
/-- **The halves are counted** (halves_count). A full state F on 2 N ends (N ≥ 1) that forces the fusion of all ends has N
independent charges as; the fusion of all ends is the sum of the pick c of them. Every additive reading of F is fixed by its
values on as, every list of values gives one, and of these lists exactly 2^(N-1) read the fusion of all ends as 1. With
every_half_extends and other_kind_by_even: over F there are exactly 2^(N-1) full states of questions of the other kind -/
theorem halves_count (N : Nat) (hN : 1 ≤ N) (F : E → Prop) (hF : full (endsT (2 * N)) (supp (2 * N)) F)
    (hP : F (allEnds (2 * N))) :
    ∃ (as : List E) (c : List Bool), as.length = N ∧ c.length = N ∧ (∀ x, F x ↔ Ports.span (endsP (2 * N)) as x) ∧
      allEnds (2 * N) = Ports.sumM (endsP (2 * N)) as c ∧
      (∀ φ : E → Bool, (∀ x y, F x → F y → φ (eAdd x y) = xor (φ x) (φ y)) →
        ∀ m, m.length = N → φ (Ports.sumM (endsP (2 * N)) as m) = dot m (as.map φ)) ∧
      (∀ v, v.length = N → ∃ φ : E → Bool, (∀ x y, F x → F y → φ (eAdd x y) = xor (φ x) (φ y)) ∧
        ∀ m, m.length = N → φ (Ports.sumM (endsP (2 * N)) as m) = dot m v) ∧
      (Ports.allM N).countP (fun v => dot c v) = 2 ^ (N - 1) := by
  let W := endsP (2 * N)
  obtain ⟨as, hl, Fas, inj⟩ := full_count_ends N F hF
  obtain ⟨c, hc, hcP⟩ := (Fas _).1 hP
  have F0 : F (fun _ => false) := full_zero (endsT (2 * N)) _ (supp_zero _) hF
  have Fadd : ∀ a b, F a → F b → F (eAdd a b) := fun a b ha hb => full_add (W := endsT (2 * N)) (supp_add _) hF ha hb
  refine ⟨as, c, hl, by omega, Fas, hcP, ?_, ?_, half_of_values N c (by omega) ?_⟩
  · intro φ hφ
    have φ0 : φ (fun _ => false) = false := by
      have := hφ _ _ F0 F0
      rw [show eAdd (fun _ => false) (fun _ => false) = (fun _ => false) from funext fun i => by simp [eAdd]] at this
      revert this; cases φ (fun _ => false) <;> simp
    have key : ∀ (L : List E) (m : List Bool), (∀ a, a ∈ L → F a) → m.length = L.length →
        F (Ports.sumM W L m) ∧ φ (Ports.sumM W L m) = dot m (L.map φ) := by
      intro L; induction L with
      | nil => intro m _ hm; cases m with
        | nil => exact ⟨F0, φ0⟩
        | cons _ _ => simp at hm
      | cons a L ih =>
        intro m hL hm; cases m with
        | nil => simp at hm
        | cons b m =>
          simp only [List.length_cons, Nat.add_right_cancel_iff] at hm
          obtain ⟨f1, f2⟩ := ih m (fun y hy => hL y (List.mem_cons_of_mem a hy)) hm
          have ha := hL a List.mem_cons_self
          cases b
          · simp only [Ports.sumM_f, List.map_cons, dot, Bool.false_and, Bool.false_xor]; exact ⟨f1, f2⟩
          · simp only [Ports.sumM_t, List.map_cons, dot, Bool.true_and]
            exact ⟨Fadd a _ ha f1, by show φ (eAdd a _) = _; rw [hφ a _ ha f1, f2]⟩
    intro m hm
    exact (key as m (fun a ha => (Fas a).2 (Ports.span_mem W as a ha)) (by omega)).2
  · intro v hv
    classical
    let φ : E → Bool := fun x => if h : ∃ m, m.length = N ∧ x = Ports.sumM W as m then dot (Classical.choose h) v else false
    have φs : ∀ m, m.length = N → φ (Ports.sumM W as m) = dot m v := by
      intro m hm
      have h : ∃ m', m'.length = N ∧ Ports.sumM W as m = Ports.sumM W as m' := ⟨m, hm, rfl⟩
      simp only [φ, dif_pos h]
      have := Classical.choose_spec h
      rw [inj _ _ this.1 hm this.2.symm]
    refine ⟨φ, fun x y hx hy => ?_, φs⟩
    obtain ⟨m, hm, rfl⟩ := (Fas x).1 hx
    obtain ⟨m', hm', rfl⟩ := (Fas y).1 hy
    have e := Ports.sumM_xor W as m m' hm hm'
    have : eAdd (Ports.sumM W as m) (Ports.sumM W as m') = Ports.sumM W as (List.zipWith xor m m') := e
    rw [this, φs _ (by simp [hm, hm', hl]), φs m (by omega), φs m' (by omega), dot_xor m m' v (by omega) (by omega)]
  · apply Classical.byContradiction; intro hn
    have cf0 : ∀ b, b ∈ c → b = false := by
      intro b hb; cases b
      · rfl
      · exact absurd hb hn
    have cf : c = List.replicate c.length false := List.eq_replicate_iff.2 ⟨rfl, cf0⟩
    have z : Ports.sumM W as c = W.zero := by rw [cf, hc]; exact Ports.sumM_zeros W as
    have := congrFun (hcP.trans z) 0
    simp [allEnds, W, endsP] at this; omega
/-- **Every state of the other kind comes from a reading** (other_kind_reading). A full state G that does not force the
fusion of all ends is, over the state F = G asked the fusion of all ends (which is of the pairing kind), the extension of the
reading x ↦ other(o, x), for the odd charge o of G that two_kinds gives: that reading is additive, reads the fusion of all ends as 1, and the even
charges of G are exactly the charges of F it reads as 0. With every_half_extends, other_kind_by_even and halves_count: the
states of the other kind over F are one to one with the readings of F that read the fusion of all ends as 1 -/
theorem other_kind_reading (N : Nat) (G : E → Prop) (hG : full (endsT (2 * N)) (supp (2 * N)) G) (nG : ¬ G (allEnds (2 * N))) :
    ∃ φ : E → Bool, (∀ x y, φ (eAdd x y) = xor (φ x) (φ y)) ∧ φ (allEnds (2 * N)) = true ∧
      ∀ x, par (2 * N) x = false → (G x ↔ ask (endsT (2 * N)) G (allEnds (2 * N)) x ∧ φ x = false) := by
  let W := endsT (2 * N)
  obtain ⟨o, ho, po, -⟩ := (two_kinds N hG).2 nG
  refine ⟨tB (2 * N) o, fun x y => B_add_r W o x y, by rw [reads_all, po], fun x hx => ⟨fun h => ?_, fun ⟨h1, h2⟩ => ?_⟩⟩
  · refine ⟨Or.inl ⟨h, ?_⟩, silent W _ hG ho h⟩
    show tB _ x (allEnds (2 * N)) = false; rw [reads_all, hx]
  · obtain ⟨a, ha, hac, e⟩ := ask_char W h1
    rcases e with e | e
    · rw [e]; exact ha
    · exfalso
      have k : tB (2 * N) o x = xor (tB (2 * N) o a) (tB (2 * N) o (allEnds (2 * N))) := by
        rw [e]; exact B_add_r W o a (allEnds (2 * N))
      have s1 : tB (2 * N) o a = false := silent W _ hG ho ha
      rw [s1, reads_all, po, h2] at k
      exact absurd k (by decide)
/-- **Asking the fusion of all ends brings it back** (ask_back): if F is a full state forcing the fusion of all ends, and G
is a full state whose even charges are the charges of F that φ reads as 0, then asking the fusion of all ends in G gives F -/
theorem ask_back (N : Nat) (F G : E → Prop) (hF : full (endsT (2 * N)) (supp (2 * N)) F) (hP : F (allEnds (2 * N)))
    (hG : full (endsT (2 * N)) (supp (2 * N)) G) (φ : E → Bool)
    (hev : ∀ x, par (2 * N) x = false → (G x ↔ F x ∧ φ x = false)) :
    ∀ x, ask (endsT (2 * N)) G (allEnds (2 * N)) x ↔ F x := by
  let W := endsT (2 * N)
  have Fadd : ∀ a b, F a → F b → F (eAdd a b) := fun a b ha hb => full_add (W := endsT (2 * N)) (supp_add _) hF ha hb
  have sub : ∀ x, ask W G (allEnds (2 * N)) x → F x := by
    intro x hx
    obtain ⟨a, ha, hac, e⟩ := ask_char W hx
    have pa : par (2 * N) a = false := by have := hac; rw [show W.B a (allEnds (2 * N)) = tB _ a _ from rfl, reads_all] at this; exact this
    have Fa := ((hev a pa).1 ha).1
    rcases e with e | e <;> rw [e]
    · exact Fa
    · exact Fadd a _ Fa hP
  intro x; refine ⟨sub x, fun hx => ?_⟩
  have AF := (ask_allEnds N hG).1
  exact (AF.2 x (hF.1 x hx)).2 (fun y hy => silent W _ hF hx (sub y hy))
/-- The full states of questions of the other kind over F: those that do not force the fusion of all ends, and give F
when it is asked -/
def Other (N : Nat) (F G : E → Prop) : Prop :=
  full (endsT (2 * N)) (supp (2 * N)) G ∧ (∀ x, G x → own' N (2 * N) x = false) ∧ ¬ G (allEnds (2 * N)) ∧
    ∀ x, ask (endsT (2 * N)) G (allEnds (2 * N)) x ↔ F x
theorem dot_ext : ∀ (N : Nat) (v v' : List Bool), v.length = N → v'.length = N →
    (∀ m : List Bool, m.length = N → dot m v = dot m v') → v = v'
  | 0, [], [], _, _, _ => rfl
  | N + 1, b :: v, b' :: v', h, h', H => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h h'
    have hb : b = b' := by
      have := H (true :: List.replicate N false) (by simp)
      simp only [dot, Bool.true_and] at this
      rwa [dot_false _ v (fun x hx => List.eq_of_mem_replicate hx), dot_false _ v' (fun x hx => List.eq_of_mem_replicate hx),
        Bool.xor_false, Bool.xor_false] at this
    have ht : v = v' := dot_ext N v v' h h' (fun m hm => by
      have := H (false :: m) (by simp [hm]); simpa [dot] using this)
    rw [hb, ht]
  | 0, _ :: _, _, h, _, _ => by simp at h
  | 0, [], _ :: _, _, h', _ => by simp at h'
  | N + 1, [], _, h, _, _ => by simp at h
  | N + 1, _ :: _, [], _, h', _ => by simp at h'
/-- **The other states are counted** (other_kind_count). Take a full state of questions F on 2 N ends (N ≥ 1) that forces
the fusion of all ends. It is the span of N independent charges as, and the fusion of all ends is the sum of the pick c of
them. The full states of questions of the other kind over F are one to one with the lists v of N values that read c as 1:
each such list gives one, whose charges among F's are those v reads as 0; each one comes from such a list; two with the same
list are the same state; and one state has one list. Exactly 2^(N-1) lists read c as 1 -/
theorem other_kind_count (N : Nat) (hN : 1 ≤ N) (F : E → Prop) (hF : full (endsT (2 * N)) (supp (2 * N)) F)
    (hP : F (allEnds (2 * N))) (hq : ∀ x, F x → own' N (2 * N) x = false) :
    ∃ (as : List E) (c : List Bool), as.length = N ∧ (∀ x, F x ↔ Ports.span (endsP (2 * N)) as x) ∧
      allEnds (2 * N) = Ports.sumM (endsP (2 * N)) as c ∧ (Ports.allM N).countP (fun v => dot c v) = 2 ^ (N - 1) ∧
      (∀ v, v.length = N → dot c v = true → ∃ G, Other N F G ∧
        ∀ m, m.length = N → (G (Ports.sumM (endsP (2 * N)) as m) ↔ dot m v = false)) ∧
      (∀ G, Other N F G → ∃ v, v.length = N ∧ dot c v = true ∧
        ∀ m, m.length = N → (G (Ports.sumM (endsP (2 * N)) as m) ↔ dot m v = false)) ∧
      (∀ (G G' : E → Prop) (v : List Bool), Other N F G → Other N F G' →
        (∀ m, m.length = N → (G (Ports.sumM (endsP (2 * N)) as m) ↔ dot m v = false)) →
        (∀ m, m.length = N → (G' (Ports.sumM (endsP (2 * N)) as m) ↔ dot m v = false)) → ∀ x, G x ↔ G' x) ∧
      (∀ (G : E → Prop) (v v' : List Bool), v.length = N → v'.length = N →
        (∀ m, m.length = N → (G (Ports.sumM (endsP (2 * N)) as m) ↔ dot m v = false)) →
        (∀ m, m.length = N → (G (Ports.sumM (endsP (2 * N)) as m) ↔ dot m v' = false)) → v = v') := by
  let W := endsP (2 * N)
  obtain ⟨as, c, hl, hc, Fas, hcP, fixed, every, cnt⟩ := halves_count N hN F hF hP
  have Fev := (two_kinds N hF).1 hP
  have Fsum : ∀ m, m.length = N → F (Ports.sumM W as m) := fun m hm => (Fas _).2 ⟨m, by omega, rfl⟩
  refine ⟨as, c, hl, Fas, hcP, cnt, ?_, ?_, ?_, ?_⟩
  · intro v hv hcv
    obtain ⟨φ, hφ, hφv⟩ := every v hv
    have hφP : φ (allEnds (2 * N)) = true := by rw [hcP, hφv c hc]; exact hcv
    obtain ⟨G, hG, qG, nG, evG⟩ := every_half_extends N F hF hP hq φ hφ hφP
    refine ⟨G, ⟨hG, qG, nG, ask_back N F G hF hP hG φ evG⟩, fun m hm => ?_⟩
    rw [evG _ (Fev _ (Fsum m hm)), hφv m hm]; simp [Fsum m hm]
  · intro G ⟨hG, qG, nG, over⟩
    obtain ⟨φ, hφ, hφP, evG⟩ := other_kind_reading N G hG nG
    have fx := fixed φ (fun x y _ _ => hφ x y)
    refine ⟨as.map φ, by simp [hl], by rw [← fx c hc, ← hcP]; exact hφP, fun m hm => ?_⟩
    rw [evG _ (Fev _ (Fsum m hm)), over, fx m hm]; simp [Fsum m hm]
  · intro G G' v ⟨hG, qG, nG, over⟩ ⟨hG', qG', nG', over'⟩ e e'
    refine other_kind_by_even N hG hG' qG qG' nG nG' (fun x hx => ⟨fun h => ?_, fun h => ?_⟩)
    · have Fx := (over x).1 (Or.inl ⟨h, by show tB _ x _ = false; rw [reads_all, hx]⟩)
      obtain ⟨m, hm, rfl⟩ := (Fas x).1 Fx
      exact (e' m (by omega)).2 ((e m (by omega)).1 h)
    · have Fx := (over' x).1 (Or.inl ⟨h, by show tB _ x _ = false; rw [reads_all, hx]⟩)
      obtain ⟨m, hm, rfl⟩ := (Fas x).1 Fx
      exact (e m (by omega)).2 ((e' m (by omega)).1 h)
  · intro G v v' hv hv' e e'
    refine dot_ext N v v' hv hv' (fun m hm => ?_)
    have a := e m hm; have b := e' m hm
    revert a b; cases dot m v <;> cases dot m v' <;> simp
/-- **Over a state that is not all questions there is none of questions** (over_questions): asking the fusion of all ends in a
full state of questions gives a state of questions, so a full state of questions of the other kind lies only over a state of
the pairing kind that is all questions -/
theorem over_questions (N : Nat) (F G : E → Prop) (hG : Other N F G) : ∀ x, F x → own' N (2 * N) x = false := by
  obtain ⟨-, qG, -, over⟩ := hG
  intro x hx
  obtain ⟨g, hg, hgP, e⟩ := ask_char (endsT (2 * N)) ((over x).2 hx)
  have pg : par (2 * N) g = false := by
    have : tB (2 * N) g (allEnds (2 * N)) = false := hgP
    rwa [reads_all] at this
  rcases e with e | e <;> rw [e]
  · exact qG g hg
  · show own' N (2 * N) (eAdd g (allEnds (2 * N))) = false
    rw [own_add, qG g hg, allEnds_question, reads_all, pg]; rfl
end Halves
#print axioms Halves.nondegT
#print axioms Halves.solve
#print axioms Halves.cut_by_charge
#print axioms Halves.every_half_extends
#print axioms Halves.full_count_ends
#print axioms Halves.half_of_values
#print axioms Halves.halves_count
#print axioms Halves.other_kind_reading
#print axioms Halves.ask_back
#print axioms Halves.other_kind_count
#print axioms Halves.over_questions
