/- Agent-written, 2026-12-28. Which states are pairings (DERIVATION step 29; obl/README.md, "Which states are pairings").
Step 29 put in that the state is a pairing of ends. Here, from step 31's law alone (ask c; keep every forced charge silent to c;
add c), for any form where charges add and `other` adds (Bil):
- The law keeps a state full (ask_full), and asking a full set of mutually silent questions gives its state, from any full
  state (reached).
- On ends (step 29: two kinds; any two ends are other). Here a charge is a set of ends, with `other` = an odd number of
  shared ends (eB). That is true otherness when one of the two is on an even number of ends (step 32), not for two odd sets
  (two single ends are other but share none). The full states of this model are exactly the full states that force the
  fusion of all ends: their charges are all even, what lines and their fusions make. All results below are about those.
  Asking the N lines of the pairing of end i with end N + i gives that pairing, from any such full state
  (pairing_from_lines). A forced line lies inside or outside every forced charge (line_inside), so a forced charge on exterior
  ends leaves those ends with no partner of the other kind (no_partner). `full` here does not ask that the forced charges be
  questions; in a state of questions a line is always between unlike ends.
- On 4 + 4 ends there is a full state of questions with no line at all (S8_full, S8_no_line, comb_questions). It is reached by
  asking its four questions, from any such full state (S8_reached); the first is the Y on the four exterior ends.
- All charges, with true otherness (tB: on a and b ends sharing c, other when a b + c is odd). The fusion of all ends is
  other exactly to the charges on an odd number of ends (allEnds_reads). So every full state forces it, and then all its
  charges are even, or half its charges are odd (two_kinds); asking it brings any full state to the pairing kind
  (ask_allEnds); and the full states of the model above are exactly the full states that force it (pairing_kind). The own
  change on ends adds up through true otherness (own_add, own'_eq), the fusion of all ends is a question (allEnds_question),
  and a full state of questions of the other kind is fixed by its even half (other_kind_by_even).
So lines make a pairing; a forced question on four ends of one kind leaves its ends no partner. (A pairing can also be reached
by asking questions on more ends.) With ../obl/50-Pairing.obl and pairing_checks.py. -/
set_option autoImplicit false
set_option linter.unusedSimpArgs false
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
#print axioms Pairing.ask_full
#print axioms Pairing.reached
#print axioms Pairing.B_line
#print axioms Pairing.line_inside
#print axioms Pairing.pair_full
#print axioms Pairing.pairing_from_lines
#print axioms Pairing.no_partner
#print axioms Pairing.comb_questions
#print axioms Pairing.lines_kinds
#print axioms Pairing.S8_full
#print axioms Pairing.S8_no_line
#print axioms Pairing.S8_reached
#print axioms Pairing.two_kinds
#print axioms Pairing.ask_allEnds
#print axioms Pairing.pairing_kind
#print axioms Pairing.own_add
#print axioms Pairing.allEnds_question
#print axioms Pairing.other_kind_by_even
#print axioms Pairing.own'_eq
