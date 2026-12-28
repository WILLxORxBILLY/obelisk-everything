/- Agent-written, 2026-12-28. The ports two sides share (DERIVATION step 32; obl/README.md, "The ports two sides share").
Step 32's procedure: find a of side A and b of side B that are other, a port; take it off by changing every other charge of A
by a where it is other to b, and every other charge of B by b where it is other to a; do the same with what is left. Step 32
said the number taken off does not depend on the order or on how the sides are written down, and that what is left is what is
private, checked on 3,000 random pairs of sides. Here, for any sides of any size, over any charges that add with `other`
additive and symmetric:
- the procedure always ends (run_exists);
- any charges of A and of B that are other one to one are no more than the ports a run takes off (ports_max, from bound:
  their 2^N sums are all different, bior_inj);
- so every run on the same two sides, in any order and however they are written, takes off the same number (ports_count);
- what is left of A is exactly the charges of A silent to all of B (private_is).
On .obl's charges (Obl.lean's BB), with a worked run (Charges.one_port). With ../obl/52-Ports.obl. -/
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
/-! On .obl's charges: `C`, `Bc`, `plus`, `BB` copied word for word from Obl.lean -/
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
/-- X and Z of one wire -/
def X1 : Many := fun i => if i = 0 then (true, false) else (false, false)
def Z1 : Many := fun i => if i = 0 then (false, true) else (false, false)
/-- **A worked run** (one_port): side A holds X, side B holds Z, on one wire. They share one port, and nothing is private.
By ports_count, every run on sides with the same spans takes off one -/
theorem one_port : Run (charges 1) [X1] [Z1] [X1] [Z1] [] [] :=
  Run.take [] [] [] [] X1 Z1 [] [] [] [] (by decide) (Run.done [] [] (fun x hx => by simp at hx))
end Charges
#print axioms Ports.bior_inj
#print axioms Ports.bound
#print axioms Ports.run_exists
#print axioms Ports.run_inv
#print axioms Ports.ports_max
#print axioms Ports.ports_count
#print axioms Ports.private_is
#print axioms Charges.one_port
