/- Agent-written, 2026-12-30. A side's own steps never lower the local charges (DERIVATION step 29, "What Y costs";
SpentLines.lean). A state's local charges on side s are the charges it forces on side s's ends alone. Counted in pairs of ends,
side s's pairs with no independent local charge are its links across, counted from side s; so the links counted from either
side never grow when the local charges never become fewer. (For states that force the fusion of all ends the count is the same
from both sides; for others it can differ, which is why the theorems speak of local charges.) For a
full state on ends with true otherness, and own steps on an even number of one side's ends:
- a side's own question never lowers the local charges of its own side (ask_same_side): a forced local charge other to the
  question c is sent to itself with one fixed such charge and c, which is local and forced after asking, one to one;
- nor of the other side (ask_other_side): two even charges on different sides are silent;
- a side's own turn sends local charges to local charges, one to one (turn_keeps; turned_full: a turned full state is full);
- so along any run of own steps, by either side, the local charges never become fewer (own_steps_keep).
For step 29: the protocol's state has more local charges on side 1 than the state of asking Y directly (protocol_more_local:
every local charge of the direct state stays, and side 1's question is a new one). So no run of own steps by the two sides
leads from the protocol's state to the direct one (no_own_clearing): clearing the tie takes a step across.
The odd case goes the other way. Two charges on odd numbers of ends of different sides are other, so a step on an odd number of
one side's ends acts across. The turn across, a + l1, is u + v with u odd on side 1 and v odd on side 2; turning by u, then v,
then u is turning by u + v (turn_three); so three own turns on odd numbers of ends clear the tie (odd_turns_clear). In the
example u is ends 0, 1, 3 and v is end 8, both turns (example_odd). SpentLines.lean is copied here
whole (with Pairing.lean), and allE from Halves.lean, since checks are compiled one file at a time. -/
set_option autoImplicit false
set_option linter.deprecated false
set_option linter.unusedVariables false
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
namespace Spent
open Pairing
section generic
variable {V : Type} (W : Bil V) (Cr : V → Prop)
/-- The turn by t (step 6's `turn`): add t to every charge other to it -/
def turn (t x : V) : V := if W.B t x then W.add x t else x
theorem B_add_r' (a b c : V) : W.B a (W.add b c) = xor (W.B a b) (W.B a c) := by
  rw [W.B_symm, W.B_add, W.B_symm b, W.B_symm c]
theorem turn_turn (t u : V) (htt : W.B t t = false) : turn W t (turn W t u) = u := by
  unfold turn
  by_cases hu : W.B t u = true
  · have : W.B t (W.add u t) = true := by rw [B_add_r', hu, htt]; rfl
    rw [if_pos hu, if_pos this, W.assoc, W.add_self, W.comm, W.zero_add]
  · rw [if_neg hu, if_neg hu]
theorem turn_B (t u v : V) (htt : W.B t t = false) : W.B (turn W t u) (turn W t v) = W.B u v := by
  unfold turn
  have e1 : W.B u t = W.B t u := W.B_symm u t
  by_cases hu : W.B t u = true <;> by_cases hv : W.B t v = true
  · rw [if_pos hu, if_pos hv, W.B_add, B_add_r', B_add_r', e1, hu, hv, htt]; cases W.B u v <;> rfl
  · rw [if_pos hu, if_neg hv, W.B_add]; simp only [Bool.not_eq_true] at hv; rw [hv]; cases W.B u v <;> rfl
  · rw [if_neg hu, if_pos hv, B_add_r']; simp only [Bool.not_eq_true] at hu; rw [e1, hu]; cases W.B u v <;> rfl
  · rw [if_neg hu, if_neg hv]
theorem full_add' (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) {F : V → Prop} (hF : full W Cr F) {a b : V} (ha : F a)
    (hb : F b) : F (W.add a b) :=
  (hF.2 _ (hadd _ _ (hF.1 a ha) (hF.1 b hb))).2 (fun y hy => by
    rw [W.B_add, silent W Cr hF ha hy, silent W Cr hF hb hy]; rfl)
/-- Step 29's "What Y costs": a full state S with two lines across forced (l1, l2); Y free; side 1's question a (its Y-ends
and its spent ends) and side 2's question b, with a + b = Y + l1 + l2; a silent to b and other to each line; Y silent to the
lines; and no charge other to itself (true otherness) -/
structure Setup (S : V → Prop) (a b y l1 l2 : V) : Prop where
  hadd : ∀ u v, Cr u → Cr v → Cr (W.add u v)
  h0 : Cr W.zero
  hself : ∀ x, W.B x x = false
  hS : full W Cr S
  ca : Cr a
  cb : Cr b
  cy : Cr y
  cl1 : Cr l1
  hl1 : S l1
  hl2 : S l2
  hsum : W.add a b = W.add y (W.add l1 l2)
  hab : W.B a b = false
  hal1 : W.B a l1 = true
  hal2 : W.B a l2 = true
  hyl1 : W.B y l1 = false
  hyl2 : W.B y l2 = false
variable {W Cr} {S : V → Prop} {a b y l1 l2 : V}
theorem bits (h : Setup W Cr S a b y l1 l2) :
    W.B b l1 = true ∧ W.B b l2 = true ∧ W.B a y = false ∧ W.B b y = false ∧ W.B l1 l2 = false := by
  have l12 : W.B l1 l2 = false := silent W Cr h.hS h.hl1 h.hl2
  have hb : b = W.add a (W.add y (W.add l1 l2)) := by rw [← h.hsum, ← W.assoc, W.add_self, W.zero_add]
  have hy : y = W.add (W.add a b) (W.add l1 l2) := by rw [h.hsum, W.assoc, W.add_self, W.comm, W.zero_add]
  have b1 : W.B b l1 = true := by rw [hb]; simp only [W.B_add, h.hal1, h.hyl1, h.hself, W.B_symm l2 l1, l12]; rfl
  have b2 : W.B b l2 = true := by rw [hb]; simp only [W.B_add, h.hal2, h.hyl2, h.hself, l12]; rfl
  refine ⟨b1, b2, ?_, ?_, l12⟩
  · rw [hy]; simp only [B_add_r', h.hself, h.hab, h.hal1, h.hal2]; rfl
  · rw [hy]; simp only [B_add_r', h.hself, W.B_symm b a, h.hab, b1, b2]; rfl
/-- The protocol (ask a, then b) and asking Y directly -/
def X (W : Bil V) (S : V → Prop) (a b : V) : V → Prop := ask W (ask W S a) b
def D (W : Bil V) (S : V → Prop) (y : V) : V → Prop := ask W S y
theorem X_full (h : Setup W Cr S a b y l1 l2) : full W Cr (X W S a b) :=
  ask_full W Cr h.hadd (ask_full W Cr h.hadd h.hS a h.ca (h.hself a)) b h.cb (h.hself b)
theorem D_full (h : Setup W Cr S a b y l1 l2) : full W Cr (D W S y) := ask_full W Cr h.hadd h.hS y h.cy (h.hself y)
/-- Every charge of the protocol's state is silent to the turn by a + l1 of every charge of the direct state -/
theorem cross (h : Setup W Cr S a b y l1 l2) (z d : V) (hz : X W S a b z) (hd : D W S y d) :
    W.B z (turn W (W.add a l1) d) = false := by
  obtain ⟨b1, b2, ay, by', l12⟩ := bits h
  obtain ⟨z1, hz1, hz1b, ez⟩ := ask_char W hz
  obtain ⟨s, hs, hsa, ez1⟩ := ask_char W hz1
  obtain ⟨s', hs', hs'y, ed⟩ := ask_char W hd
  have hy : y = W.add (W.add a b) (W.add l1 l2) := by rw [h.hsum, W.assoc, W.add_self, W.comm, W.zero_add]
  have ss' : W.B s s' = false := silent W Cr h.hS hs hs'
  have sl1 : W.B s l1 = false := silent W Cr h.hS hs h.hl1
  have sl2 : W.B s l2 = false := silent W Cr h.hS hs h.hl2
  have s'l1 : W.B s' l1 = false := silent W Cr h.hS hs' h.hl1
  have s'l2 : W.B s' l2 = false := silent W Cr h.hS hs' h.hl2
  have sb : W.B s b = false := by
    rcases ez1 with e | e <;> rw [e] at hz1b
    · exact hz1b
    · rw [W.B_add, h.hab] at hz1b; simpa using hz1b
  have sy : W.B s y = false := by rw [hy]; simp only [B_add_r', hsa, sb, sl1, sl2]; rfl
  have s'ab : W.B s' b = W.B s' a := by
    rw [hy] at hs'y; simp only [B_add_r', s'l1, s'l2] at hs'y; revert hs'y; cases W.B s' a <;> cases W.B s' b <;> simp
  have f1 : W.B a s' = W.B s' a := W.B_symm a s'
  have f2 : W.B b s' = W.B s' a := by rw [W.B_symm, s'ab]
  have f3 : W.B l1 s' = false := by rw [W.B_symm]; exact s'l1
  have f4 : W.B l1 y = false := by rw [W.B_symm]; exact h.hyl1
  have f5 : W.B b a = false := by rw [W.B_symm]; exact h.hab
  have f6 : W.B s a = false := hsa
  rcases ez with e | e <;> rw [e] <;> rcases ez1 with e | e <;> rw [e] <;> rcases ed with e | e <;> rw [e] <;>
    unfold turn <;> split <;>
    simp only [W.B_add, B_add_r', ss', sy, sb, sl1, f1, f2, f3, f4, f5, f6, ay, by', b1, h.hself, h.hal1, h.hab,
      Bool.xor_false, Bool.false_xor] at * <;>
    (generalize W.B s' a = σ at *; cases σ <;> simp_all)
/-- **The protocol leaves the direct state turned by one charge** (protocol_is_turned): asking side 1's question a and side
2's question b leaves exactly the state that asking Y directly leaves, turned by a + l1 -/
theorem protocol_is_turned (h : Setup W Cr S a b y l1 l2) (z : V) (cz : Cr z) :
    X W S a b z ↔ D W S y (turn W (W.add a l1) z) := by
  have ct : Cr (W.add a l1) := h.hadd _ _ h.ca h.cl1
  have tt : W.B (W.add a l1) (W.add a l1) = false := h.hself _
  have cturn : ∀ u, Cr u → Cr (turn W (W.add a l1) u) := fun u cu => by
    unfold turn; split
    · exact h.hadd _ _ cu ct
    · exact cu
  have fwd : ∀ u, Cr u → X W S a b u → D W S y (turn W (W.add a l1) u) := fun u cu hu =>
    ((D_full h).2 _ (cturn u cu)).2 (fun d hd => by
      have e := turn_B W (W.add a l1) u (turn W (W.add a l1) d) tt
      rw [turn_turn W _ d tt] at e
      rw [e]; exact cross h u d hu hd)
  refine ⟨fwd z cz, fun hd => ((X_full h).2 z cz).2 (fun x hx => ?_)⟩
  rw [← turn_B W (W.add a l1) z x tt]
  exact silent W Cr (D_full h) hd (fwd x ((X_full h).1 x hx) hx)
/-- **The protocol forces Y** (protocol_forces_Y) -/
theorem protocol_forces_Y (h : Setup W Cr S a b y l1 l2) : X W S a b y := by
  obtain ⟨-, -, ay, -, -⟩ := bits h
  have ty : turn W (W.add a l1) y = y := by
    unfold turn; rw [if_neg (by rw [W.B_add, ay, W.B_symm, h.hyl1]; decide)]
  rw [protocol_is_turned h y h.cy, ty]; exact ask_c W Cr h.h0 h.hS y
theorem a_in_X (h : Setup W Cr S a b y l1 l2) : X W S a b a := ask_keep W b a (ask_c W Cr h.h0 h.hS a) h.hab
theorem l1_in_D (h : Setup W Cr S a b y l1 l2) : D W S y l1 := ask_keep W y l1 h.hl1 (by rw [W.B_symm]; exact h.hyl1)
theorem a_not_D (h : Setup W Cr S a b y l1 l2) : ¬ D W S y a := fun ha => by
  have := silent W Cr (D_full h) ha (l1_in_D h); rw [h.hal1] at this; exact absurd this (by decide)
/-- **One more step across clears it** (clear_by_line): asking the spent line l1 once more, in the protocol's state, gives
exactly the state of asking Y directly -/
theorem clear_by_line (h : Setup W Cr S a b y l1 l2) (z : V) (cz : Cr z) : ask W (X W S a b) l1 z ↔ D W S y z := by
  have F' := ask_full W Cr h.hadd (X_full h) l1 h.cl1 (h.hself l1)
  have tt : W.B (W.add a l1) (W.add a l1) = false := h.hself _
  have step1 : ∀ d, D W S y d → ask W (X W S a b) l1 d := fun d hd =>
    (F'.2 d ((D_full h).1 d hd)).2 (fun w hw => by
      obtain ⟨x, hx, hxl, ew⟩ := ask_char W hw
      have xa : W.B x a = false := silent W Cr (X_full h) hx (a_in_X h)
      have xt : W.B x (W.add a l1) = false := by rw [B_add_r', xa, hxl]; rfl
      have c := cross h x d hx hd
      have xd : W.B x d = false := by
        unfold turn at c; split at c
        · rw [B_add_r', xt] at c; simpa using c
        · exact c
      have dl : W.B d l1 = false := silent W Cr (D_full h) hd (l1_in_D h)
      rcases ew with e | e <;> rw [e]
      · rw [W.B_symm]; exact xd
      · rw [B_add_r', W.B_symm, xd, dl]; rfl)
  refine ⟨fun hw => ((D_full h).2 z cz).2 (fun d hd => silent W Cr F' hw (step1 d hd)), step1 z⟩
/-- **No turn other than across does it** (turn_needs): any turn t that takes the direct state to the protocol's is silent to
Y and to l1 + l2, and other to a -/
theorem turn_needs (h : Setup W Cr S a b y l1 l2) (t : V) (ct : Cr t) (htt : W.B t t = false)
    (hT : ∀ z, Cr z → (X W S a b z ↔ D W S y (turn W t z))) :
    W.B t y = false ∧ W.B t (W.add l1 l2) = false ∧ W.B t a = true := by
  obtain ⟨b1, b2, -, -, -⟩ := bits h
  have Dfull := D_full h
  have ta : W.B t a = true := by
    cases e : W.B t a
    · exfalso; have := (hT a h.ca).1 (a_in_X h); unfold turn at this; rw [e] at this; exact a_not_D h this
    · rfl
  have noD : ¬ D W S y t := fun hDt => by
    have := (hT a h.ca).1 (a_in_X h); unfold turn at this; rw [ta, if_pos rfl] at this
    have := full_add' W Cr h.hadd Dfull this hDt
    rw [W.assoc, W.add_self, W.comm, W.zero_add] at this; exact a_not_D h this
  have back : ∀ u, D W S y u → D W S y (W.add u t) → False := fun u hu hut => by
    have := full_add' W Cr h.hadd Dfull hu hut
    rw [← W.assoc, W.add_self, W.zero_add] at this; exact noD this
  refine ⟨?_, ?_, ta⟩
  · cases e : W.B t y
    · rfl
    · exfalso; have := (hT y h.cy).1 (protocol_forces_Y h); unfold turn at this; rw [e, if_pos rfl] at this
      exact back y (ask_c W Cr h.h0 h.hS y) this
  · have Sl := full_add' W Cr h.hadd h.hS h.hl1 h.hl2
    have la : W.B (W.add l1 l2) a = false := by rw [W.B_add, W.B_symm, h.hal1, W.B_symm, h.hal2]; rfl
    have lb : W.B (W.add l1 l2) b = false := by rw [W.B_add, W.B_symm, b1, W.B_symm, b2]; rfl
    have ly : W.B (W.add l1 l2) y = false := by rw [W.B_add, W.B_symm, h.hyl1, W.B_symm, h.hyl2]; rfl
    have hX : X W S a b (W.add l1 l2) := ask_keep W b _ (ask_keep W a _ Sl la) lb
    have hD : D W S y (W.add l1 l2) := ask_keep W y _ Sl ly
    cases e : W.B t (W.add l1 l2)
    · rfl
    · exfalso; have := (hT _ (h.hS.1 _ Sl)).1 hX
      unfold turn at this; rw [e, if_pos rfl] at this; exact back _ hD this
end generic
/-! On ends, with true otherness (Pairing's tB). A side is a set of ends s. -/
theorem tB_even (P : Nat) (t c : E) (hc : par P c = false) : tB P t c = eB P t c := by
  simp only [tB, hc, Bool.and_false, Bool.false_xor]
/-- Seen from one side: a charge on side s alone reads side s's part of y + l1 + l2 as it reads the whole -/
theorem restrict_reads (P : Nat) (s t c : E) (ht : ∀ i, t i = true → s i = true) :
    eB P t (fun i => s i && c i) = eB P t c := by
  simp only [eB]; apply par_congr; intro i _
  cases h : t i
  · rfl
  · rw [ht i h]; rfl
/-- **No turn by a charge on one side's ends alone takes the direct state to the protocol's** (one_side_cannot). Side 1's
question a is its part (on its ends s) of Y + l1 + l2, and Y, the lines and a are on an even number of ends. A turn by a
charge on side 1's ends alone that is silent to Y and to l1 + l2 is silent to a; one on the other side's ends alone shares no
end with a. Either way turn_needs fails -/
theorem one_side_cannot (N : Nat) {S : E → Prop} {a b y l1 l2 : E}
    (h : Setup (endsT (2 * N)) (supp (2 * N)) S a b y l1 l2) (s : E)
    (ha : a = fun i => s i && eAdd y (eAdd l1 l2) i) (py : par (2 * N) y = false)
    (pl1 : par (2 * N) l1 = false) (pl2 : par (2 * N) l2 = false) (pa : par (2 * N) a = false)
    (t : E) (ct : supp (2 * N) t) (hside : (∀ i, t i = true → s i = true) ∨ (∀ i, t i = true → s i = false)) :
    ¬ (∀ z, supp (2 * N) z → (X (endsT (2 * N)) S a b z ↔ D (endsT (2 * N)) S y (turn (endsT (2 * N)) t z))) := by
  intro hT
  have htt : (endsT (2 * N)).B t t = false := h.hself t
  obtain ⟨ty, tl, ta⟩ := turn_needs h t ct htt hT
  have ty' : tB (2 * N) t y = false := ty
  have tl' : tB (2 * N) t (eAdd l1 l2) = false := tl
  have ta' : tB (2 * N) t a = true := ta
  have pl : par (2 * N) (eAdd l1 l2) = false := by show par _ (fun i => xor (l1 i) (l2 i)) = false; rw [par_xor, pl1, pl2]; rfl
  rw [tB_even _ _ _ pa] at ta'; rw [tB_even _ _ _ py] at ty'; rw [tB_even _ _ _ pl] at tl'
  rcases hside with hs | hs
  · rw [ha, restrict_reads _ s t _ hs] at ta'
    have : eB (2 * N) t (eAdd y (eAdd l1 l2)) = xor (eB (2 * N) t y) (eB (2 * N) t (eAdd l1 l2)) := by
      simp only [eB, eAdd]; rw [← par_xor]; apply par_congr; intro i _; cases t i <;> cases y i <;> cases l1 i <;> cases l2 i <;> rfl
    rw [this, ty', tl'] at ta'; exact absurd ta' (by decide)
  · have : eB (2 * N) t a = false := by
      rw [ha]; simp only [eB]
      have hz : ∀ i, i < 2 * N → (t i && (s i && eAdd y (eAdd l1 l2) i)) = false := by
        intro i _
        cases e : t i
        · rfl
        · rw [hs i e]; rfl
      rw [par_congr _ _ (fun _ => false) hz, par_false]
    rw [this] at ta'; exact absurd ta' (by decide)
/-! The example of step 29, on 6 + 6 ends: exterior 0 to 5, interior 6 to 11. Side 1 holds 0, 1 (its Y-ends), 2, 3 (its
spent ends), 6, 7; side 2 holds 4, 5 (its Y-ends), 8, 9 (its spent ends), 10, 11. The lines across are 2-8 and 3-9. -/
def ch (l : List Nat) : E := fun i => l.contains i
def eY : E := ch [0, 1, 4, 5]
def eA : E := ch [0, 1, 2, 3]
def eB' : E := ch [4, 5, 8, 9]
def eL1 : E := ch [2, 8]
def eL2 : E := ch [3, 9]
def side1 : E := ch [0, 1, 2, 3, 6, 7]
/-- **The example meets the hypotheses on charges** (example_charges): all five are questions on an even number of ends; a is
side 1's part of Y + l1 + l2 and a + b = Y + l1 + l2; a is silent to b and other to each line; Y is silent to the lines -/
theorem example_charges :
    (own' 6 12 eY = false ∧ own' 6 12 eA = false ∧ own' 6 12 eB' = false ∧ own' 6 12 eL1 = false ∧ own' 6 12 eL2 = false) ∧
    (par 12 eY = false ∧ par 12 eA = false ∧ par 12 eL1 = false ∧ par 12 eL2 = false) ∧
    (∀ i, i < 12 → eAdd eA eB' i = eAdd eY (eAdd eL1 eL2) i ∧ eA i = (side1 i && eAdd eY (eAdd eL1 eL2) i)) ∧
    (tB 12 eA eB' = false ∧ tB 12 eA eL1 = true ∧ tB 12 eA eL2 = true ∧ tB 12 eY eL1 = false ∧ tB 12 eY eL2 = false) := by
  decide
end Spent

namespace Links
open Pairing Spent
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
theorem allE_nodup : ∀ P, (allE P).Nodup
  | 0 => by simp [allE]
  | P + 1 => by
    simp only [allE]
    have hs : ∀ x, x ∈ allE P → x P = false := fun x hx => allE_supp P x hx P (Nat.le_refl P)
    refine List.nodup_append.2 ⟨allE_nodup P, nodup_map_of_inj _ _ (allE_nodup P) (fun x hx y hy e => ?_), ?_⟩
    · funext i
      have := congrFun e i; simp only [setb] at this
      by_cases h : i = P
      · subst h; rw [hs x hx, hs y hy]
      · rwa [if_neg h, if_neg h] at this
    · intro x hx y hy e; subst e
      obtain ⟨z, _, rfl⟩ := List.mem_map.1 hy
      have := hs _ hx; simp [setb] at this

/-- A charge on side s: all its ends are ends of s -/
def on (s x : E) : Prop := ∀ i, x i = true → s i = true
/-- The other side: the ends not of s -/
def off (s : E) : E := fun i => !s i
open Classical in
/-- **The local charges of a state on side s**: the charges it forces that lie on side s alone -/
noncomputable def loc (P : Nat) (F : E → Prop) (s : E) : List E := (allE P).filter (fun x => decide (F x ∧ on s x))
theorem mem_loc (P : Nat) (F : E → Prop) (s x : E) : x ∈ loc P F s ↔ x ∈ allE P ∧ F x ∧ on s x := by
  simp [loc]
theorem len_le (P : Nat) (F G : E → Prop) (s r : E) (φ : E → E) (hmap : ∀ x, x ∈ loc P F s → φ x ∈ loc P G r)
    (hinj : ∀ x, x ∈ loc P F s → ∀ y, y ∈ loc P F s → φ x = φ y → x = y) : (loc P F s).length ≤ (loc P G r).length := by
  have nd := nodup_map_of_inj φ _ ((allE_nodup P).filter _) hinj
  have := nd.length_le_of_subset (fun z hz => by obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hz; exact hmap x hx)
  rw [List.length_map] at this; exact this
theorem disjoint_silent (P : Nat) (s x c : E) (hx : on s x) (hc : ∀ i, c i = true → s i = false) (pc : par P c = false) :
    tB P x c = false := by
  rw [Spent.tB_even P x c pc]; simp only [eB]
  have : ∀ i, i < P → (x i && c i) = false := fun i _ => by
    cases e : x i
    · rfl
    · cases f : c i
      · rfl
      · have := hc i f; rw [hx i e] at this; exact absurd this (by decide)
  rw [par_congr _ _ (fun _ => false) this, par_false]
theorem tB_add (P : Nat) (a b c : E) : tB P (eAdd a b) c = xor (tB P a c) (tB P b c) := (endsT P).B_add a b c
theorem on_add (s x y : E) (hx : on s x) (hy : on s y) : on s (eAdd x y) := fun i h => by
  simp only [eAdd] at h; cases e : x i
  · rw [e] at h; exact hy i (by simpa using h)
  · exact hx i e
variable (N : Nat)
local notation "W" => endsT (2 * N)
local notation "Cr" => supp (2 * N)
theorem full_add_e {F : E → Prop} (hF : full W Cr F) {a b : E} (ha : F a) (hb : F b) : F (eAdd a b) :=
  full_add' W Cr (supp_add _) hF ha hb
/-- **A side's own question keeps its local charges** (ask_same_side): asking c, on an even number of side s's ends, never
lowers the number of charges forced on side s alone -/
theorem ask_same_side (F : E → Prop) (hF : full W Cr F) (s c : E) (cc : Cr c) (hc : on s c) :
    (loc (2 * N) F s).length ≤ (loc (2 * N) (ask W F c) s).length := by
  by_cases hFc : F c
  · refine len_le _ _ _ _ _ id (fun x hx => ?_) (fun x _ y _ e => e)
    obtain ⟨m, fx, ox⟩ := (mem_loc _ _ _ _).1 hx
    exact (mem_loc _ _ _ _).2 ⟨m, ask_keep W c x fx (silent W Cr hF fx hFc), ox⟩
  · by_cases ex : ∃ x0, x0 ∈ loc (2 * N) F s ∧ tB (2 * N) x0 c = true
    · obtain ⟨x0, hx0, ox0c⟩ := ex
      obtain ⟨-, fx0, ox0⟩ := (mem_loc _ _ _ _).1 hx0
      let φ : E → E := fun x => if tB (2 * N) x c then eAdd (eAdd x x0) c else x
      have ins : ∀ x, x ∈ loc (2 * N) F s → ask W F c (φ x) ∧ on s (φ x) ∧ Cr (φ x) := by
        intro x hx
        obtain ⟨m, fx, ox⟩ := (mem_loc _ _ _ _).1 hx
        have sx := allE_supp _ x m
        simp only [φ]; split
        · rename_i hxc
          have f2 : F (eAdd x x0) := full_add_e N hF fx fx0
          have b2 : tB (2 * N) (eAdd x x0) c = false := by
            show tB (2 * N) (eAdd x x0) c = false
            rw [tB_add, hxc, ox0c]; rfl
          have e : eAdd (eAdd (eAdd x x0) c) c = eAdd x x0 := by funext i; simp only [eAdd]; cases x i <;> cases x0 i <;> cases c i <;> rfl
          refine ⟨Or.inr ⟨?_, ?_⟩, on_add _ _ _ (on_add _ _ _ ox ox0) hc, supp_add _ _ _ (supp_add _ _ _ sx (hF.1 _ fx0)) cc⟩
          · show F (eAdd (eAdd (eAdd x x0) c) c); rw [e]; exact f2
          · show tB _ (eAdd (eAdd (eAdd x x0) c) c) c = false; rw [e]; exact b2
        · rename_i hxc
          exact ⟨ask_keep W c x fx (by show tB (2 * N) x c = false; simpa using hxc), ox, sx⟩
      refine len_le _ _ _ _ _ φ (fun x hx => ?_) (fun x hx y hy e => ?_)
      · obtain ⟨a1, a2, a3⟩ := ins x hx
        exact (mem_loc _ _ _ _).2 ⟨mem_allE _ _ a3, a1, a2⟩
      · obtain ⟨-, fx, -⟩ := (mem_loc _ _ _ _).1 hx
        obtain ⟨-, fy, -⟩ := (mem_loc _ _ _ _).1 hy
        simp only [φ] at e
        split at e <;> split at e
        · funext i; have := congrFun e i; simp only [eAdd] at this; revert this
          cases x i <;> cases y i <;> cases x0 i <;> cases c i <;> simp
        · exfalso; apply hFc
          have : c = eAdd (eAdd x x0) y := by
            funext i; have := congrFun e i; simp only [eAdd] at this ⊢; revert this
            cases x i <;> cases y i <;> cases x0 i <;> cases c i <;> simp
          rw [this]; exact full_add_e N hF (full_add_e N hF fx fx0) fy
        · exfalso; apply hFc
          have : c = eAdd (eAdd y x0) x := by
            funext i; have := congrFun e i; simp only [eAdd] at this ⊢; revert this
            cases x i <;> cases y i <;> cases x0 i <;> cases c i <;> simp
          rw [this]; exact full_add_e N hF (full_add_e N hF fy fx0) fx
        · exact e
    · refine len_le _ _ _ _ _ id (fun x hx => ?_) (fun x _ y _ e => e)
      obtain ⟨m, fx, ox⟩ := (mem_loc _ _ _ _).1 hx
      have : tB (2 * N) x c = false := by
        cases e : tB (2 * N) x c
        · rfl
        · exact absurd ⟨x, hx, e⟩ ex
      exact (mem_loc _ _ _ _).2 ⟨m, ask_keep W c x fx this, ox⟩
/-- **The other side's question leaves them all** (ask_other_side): asking c, on an even number of the other side's ends,
keeps every charge forced on side s alone -/
theorem ask_other_side (F : E → Prop) (s c : E) (hc : ∀ i, c i = true → s i = false) (pc : par (2 * N) c = false) :
    (loc (2 * N) F s).length ≤ (loc (2 * N) (ask W F c) s).length := by
  refine len_le _ _ _ _ _ id (fun x hx => ?_) (fun x _ y _ e => e)
  obtain ⟨m, fx, ox⟩ := (mem_loc _ _ _ _).1 hx
  exact (mem_loc _ _ _ _).2 ⟨m, ask_keep W c x fx (disjoint_silent _ s x c ox hc pc), ox⟩
/-- The state turned by t -/
def turned (F : E → Prop) (t : E) : E → Prop := fun x => F (Spent.turn W t x)
theorem tB_self (P : Nat) (x : E) : tB P x x = false := by
  simp only [tB, eB, Bool.and_self]; cases par P x <;> rfl
theorem turn_supp (t x : E) (ct : Cr t) (cx : Cr x) : Cr (Spent.turn W t x) := by
  unfold Spent.turn; split
  · exact supp_add _ _ _ cx ct
  · exact cx
theorem turned_full (F : E → Prop) (hF : full W Cr F) (t : E) (ct : Cr t) : full W Cr (turned N F t) := by
  have tt : (endsT (2 * N)).B t t = false := tB_self _ t
  refine ⟨fun x hx => ?_, fun x cx => ⟨fun hx y hy => ?_, fun h => ?_⟩⟩
  · have := turn_supp N t _ ct (hF.1 _ hx); rwa [turn_turn W t x tt] at this
  · rw [← turn_B W t x y tt]; exact silent W Cr hF hx hy
  · refine ((hF.2 _ (turn_supp N t x ct cx)).2 (fun z hz => ?_))
    have e := turn_B W t x (Spent.turn W t z) tt
    rw [turn_turn W t z tt] at e
    rw [e]; apply h; show F (Spent.turn W t (Spent.turn W t z)); rw [turn_turn W t z tt]; exact hz
/-- **A turn on one side's ends keeps the local charges of both sides** (turn_keeps): t on an even number of side s's ends,
or of the other side's -/
theorem turn_keeps (F : E → Prop) (s t : E) (ct : Cr t) (pt : par (2 * N) t = false)
    (ht : on s t ∨ ∀ i, t i = true → s i = false) (htt : tB (2 * N) t t = false) :
    (loc (2 * N) F s).length ≤ (loc (2 * N) (turned N F t) s).length := by
  have tt : (endsT (2 * N)).B t t = false := htt
  refine len_le _ _ _ _ _ (Spent.turn W t) (fun x hx => ?_) (fun x _ y _ e => ?_)
  · obtain ⟨m, fx, ox⟩ := (mem_loc _ _ _ _).1 hx
    have sx := allE_supp _ x m
    refine (mem_loc _ _ _ _).2 ⟨mem_allE _ _ ?_, ?_, ?_⟩
    · unfold Spent.turn; split
      · exact supp_add _ _ _ sx ct
      · exact sx
    · show F (Spent.turn W t (Spent.turn W t x)); rw [turn_turn W t x tt]; exact fx
    · rcases ht with ht | ht
      · unfold Spent.turn; split
        · exact on_add _ _ _ ox ht
        · exact ox
      · have : (endsT (2 * N)).B t x = false := by
          show tB _ t x = false
          rw [show tB (2 * N) t x = tB (2 * N) x t from (endsT (2 * N)).B_symm t x]
          exact disjoint_silent _ s x t ox ht pt
        unfold Spent.turn; rw [this]; exact ox
  · have := congrArg (Spent.turn W t) e; rwa [turn_turn W t x tt, turn_turn W t y tt] at this
/-- **A run of own steps**: each step is a question or a turn on an even number of one side's ends, side s or the other.
Messages change no state. -/
inductive Own (s : E) (F : E → Prop) : (E → Prop) → Prop
  | refl : Own s F F
  | ask {G : E → Prop} (c : E) : Own s F G → Cr c → par (2 * N) c = false →
      (on s c ∨ ∀ i, c i = true → s i = false) → Own s F (ask W G c)
  | turn {G : E → Prop} (t : E) : Own s F G → Cr t → par (2 * N) t = false →
      (on s t ∨ ∀ i, t i = true → s i = false) → Own s F (turned N G t)
/-- **Own steps never lower the local charges** (own_steps_keep): along any run of own steps by either side, a full state
stays full and keeps at least as many charges on side s alone -/
theorem own_steps_keep (s : E) (F : E → Prop) (hF : full W Cr F) {G : E → Prop} (h : Own N s F G) :
    full W Cr G ∧ (loc (2 * N) F s).length ≤ (loc (2 * N) G s).length := by
  induction h with
  | refl => exact ⟨hF, Nat.le_refl _⟩
  | ask c _ cc pc side ih =>
    obtain ⟨fG, le⟩ := ih
    refine ⟨ask_full W Cr (supp_add _) fG c cc (tB_self _ c), ?_⟩
    rcases side with h | h
    · exact Nat.le_trans le (ask_same_side N _ fG s c cc h)
    · exact Nat.le_trans le (ask_other_side N _ s c h pc)
  | turn t _ ct pt side ih =>
    obtain ⟨fG, le⟩ := ih
    exact ⟨turned_full N _ fG t ct, Nat.le_trans le (turn_keeps N _ s t ct pt side (tB_self _ t))⟩
theorem loc_ext (P : Nat) (F G : E → Prop) (s : E) (e : ∀ z, F z ↔ G z) : loc P F s = loc P G s := by
  have : F = G := funext fun z => propext (e z)
  rw [this]
/-- **The protocol's state has more local charges than the direct one** (protocol_more_local), on side 1: every local charge
of the direct state stays, and side 1's question is a new one -/
theorem protocol_more_local {S : E → Prop} {a b y l1 l2 : E} (h : Setup W Cr S a b y l1 l2) (s : E)
    (ha : a = fun i => s i && eAdd y (eAdd l1 l2) i) (py : par (2 * N) y = false)
    (pl1 : par (2 * N) l1 = false) (pl2 : par (2 * N) l2 = false) (pa : par (2 * N) a = false) :
    (loc (2 * N) (D W S y) s).length < (loc (2 * N) (X W S a b) s).length := by
  have Dl2 : D W S y l2 := ask_keep W y l2 h.hl2 (by rw [(endsT (2 * N)).B_symm]; exact h.hyl2)
  have Dy : D W S y y := ask_c W Cr h.h0 h.hS y
  have keep : ∀ d, D W S y d → on s d → X W S a b d := by
    intro d hd od
    have Dd := D_full h
    have t1 : tB (2 * N) d y = false := silent W Cr Dd hd Dy
    have t2 : tB (2 * N) d l1 = false := silent W Cr Dd hd (l1_in_D h)
    have t3 : tB (2 * N) d l2 = false := silent W Cr Dd hd Dl2
    have ta : tB (2 * N) d a = false := by
      rw [tB_even _ _ _ pa, ha, restrict_reads _ s d _ od]
      have : eB (2 * N) d (eAdd y (eAdd l1 l2)) = xor (eB (2 * N) d y) (xor (eB (2 * N) d l1) (eB (2 * N) d l2)) := by
        simp only [eB, eAdd]; rw [← par_xor, ← par_xor]; apply par_congr; intro i _
        cases d i <;> cases y i <;> cases l1 i <;> cases l2 i <;> rfl
      rw [this, ← tB_even _ _ _ py, ← tB_even _ _ _ pl1, ← tB_even _ _ _ pl2, t1, t2, t3]; rfl
    have tt : tB (2 * N) (eAdd a l1) d = false := by
      rw [tB_add, show tB (2 * N) a d = tB (2 * N) d a from (endsT (2 * N)).B_symm a d,
        show tB (2 * N) l1 d = tB (2 * N) d l1 from (endsT (2 * N)).B_symm l1 d, ta, t2]; rfl
    have : Spent.turn (endsT (2 * N)) ((endsT (2 * N)).add a l1) d = d := by
      unfold Spent.turn; rw [show (endsT (2 * N)).B ((endsT (2 * N)).add a l1) d = tB (2 * N) (eAdd a l1) d from rfl, tt]; rfl
    exact (protocol_is_turned h d ((D_full h).1 d hd)).2 (by rw [this]; exact hd)
  have aon : on s a := fun i hi => by rw [ha] at hi; simp only [Bool.and_eq_true] at hi; exact hi.1
  have nd : (a :: loc (2 * N) (D W S y) s).Nodup := by
    refine List.nodup_cons.2 ⟨fun m => a_not_D h ((mem_loc _ _ _ _).1 m).2.1, (allE_nodup _).filter _⟩
  have sub : (a :: loc (2 * N) (D W S y) s) ⊆ loc (2 * N) (X W S a b) s := by
    intro z hz
    rcases List.mem_cons.1 hz with e | e
    · rw [e]; exact (mem_loc _ _ _ _).2 ⟨mem_allE _ _ h.ca, a_in_X h, aon⟩
    · obtain ⟨m, dz, oz⟩ := (mem_loc _ _ _ _).1 e
      exact (mem_loc _ _ _ _).2 ⟨m, keep z dz oz, oz⟩
  have := nd.length_le_of_subset sub
  simp only [List.length_cons] at this; omega
/-- **The two sides alone cannot clear the tie** (no_own_clearing): no run of own steps, by either side, on even numbers of
its own ends, leads from the protocol's state to the state of asking Y directly -/
theorem no_own_clearing {S : E → Prop} {a b y l1 l2 : E} (h : Setup W Cr S a b y l1 l2) (s : E)
    (ha : a = fun i => s i && eAdd y (eAdd l1 l2) i) (py : par (2 * N) y = false)
    (pl1 : par (2 * N) l1 = false) (pl2 : par (2 * N) l2 = false) (pa : par (2 * N) a = false)
    (G : E → Prop) (run : Own N s (X W S a b) G) : ¬ ∀ z, G z ↔ D W S y z := by
  intro e
  have k := (own_steps_keep N s _ (X_full h) run).2
  rw [loc_ext _ G (D W S y) s e] at k
  have := protocol_more_local N h s ha py pl1 pl2 pa
  omega
/-- Turning by u, then v, then u is turning by u + v, when u and v are other (Spent.turn, over any form) -/
theorem turn_three {V : Type} (W' : Bil V) (u v x : V) (huu : W'.B u u = false) (hvv : W'.B v v = false)
    (huv : W'.B u v = true) : Spent.turn W' u (Spent.turn W' v (Spent.turn W' u x)) = Spent.turn W' (W'.add u v) x := by
  have hvu : W'.B v u = true := by rw [W'.B_symm]; exact huv
  have t1 : ∀ t z, W'.B t z = true → Spent.turn W' t z = W'.add z t := fun t z h => by unfold Spent.turn; rw [if_pos h]
  have t0 : ∀ t z, W'.B t z = false → Spent.turn W' t z = z := fun t z h => by unfold Spent.turn; rw [h]; rfl
  cases ha : W'.B u x <;> cases hb : W'.B v x
  · have r : W'.B (W'.add u v) x = false := by rw [W'.B_add, ha, hb]; rfl
    rw [t0 u x ha, t0 v x hb, t0 u x ha, t0 _ x r]
  · have r : W'.B (W'.add u v) x = true := by rw [W'.B_add, ha, hb]; rfl
    have r2 : W'.B u (W'.add x v) = true := by rw [B_add_r', ha, huv]; rfl
    rw [t0 u x ha, t1 v x hb, t1 u _ r2, t1 _ x r, W'.assoc, W'.comm v u]
  · have r : W'.B (W'.add u v) x = true := by rw [W'.B_add, ha, hb]; rfl
    have r2 : W'.B v (W'.add x u) = true := by rw [B_add_r', hb, hvu]; rfl
    have r3 : W'.B u (W'.add (W'.add x u) v) = false := by rw [B_add_r', B_add_r', ha, huu, huv]; rfl
    rw [t1 u x ha, t1 v _ r2, t0 u _ r3, t1 _ x r, W'.assoc]
  · have r : W'.B (W'.add u v) x = false := by rw [W'.B_add, ha, hb]; rfl
    have r2 : W'.B v (W'.add x u) = false := by rw [B_add_r', hb, hvu]; rfl
    have r3 : W'.B u (W'.add x u) = true := by rw [B_add_r', ha, huu]; rfl
    rw [t1 u x ha, t0 v _ r2, t1 u _ r3, t0 _ x r, W'.assoc, W'.add_self, W'.comm, W'.zero_add]
/-- A run of own steps on any number of a side's ends, odd included -/
inductive OwnAny (s : E) (F : E → Prop) : (E → Prop) → Prop
  | refl : OwnAny s F F
  | ask {G : E → Prop} (c : E) : OwnAny s F G → Cr c → (on s c ∨ ∀ i, c i = true → s i = false) → OwnAny s F (ask W G c)
  | turn {G : E → Prop} (t : E) : OwnAny s F G → Cr t → (on s t ∨ ∀ i, t i = true → s i = false) →
      OwnAny s F (turned N G t)
/-- **Odd own steps can clear the tie** (odd_turns_clear). The turn across, a + l1, is u + v with u on side 1's ends and v on
the other side's, both on an odd number of ends, so other to each other. Then side 1 turns by u, side 2 by v, side 1 by u
again, and the state is exactly that of asking Y directly. Odd charges on different sides are other: a step on an odd number
of one side's ends acts across, so these steps are not local, and Links' own_steps_keep rightly leaves them out -/
theorem odd_turns_clear {S : E → Prop} {a b y l1 l2 : E} (h : Setup W Cr S a b y l1 l2) (s u v : E)
    (cu : Cr u) (cv : Cr v) (hu : on s u) (hv : ∀ i, v i = true → s i = false)
    (huv : eAdd u v = eAdd a l1) (pu : par (2 * N) u = true) (pv : par (2 * N) v = true) :
    ∃ G : E → Prop, OwnAny N s (X W S a b) G ∧ ∀ z, Cr z → (G z ↔ D W S y z) := by
  have other_uv : tB (2 * N) u v = true := by
    simp only [tB, pu, pv, eB]
    have : ∀ i, i < 2 * N → (u i && v i) = false := fun i _ => by
      cases e : u i
      · rfl
      · cases f : v i
        · rfl
        · have := hv i f; rw [hu i e] at this; exact absurd this (by decide)
    rw [par_congr _ _ (fun _ => false) this, par_false]; rfl
  refine ⟨turned N (turned N (turned N (X W S a b) u) v) u, ?_, fun z cz => ?_⟩
  · exact OwnAny.turn u (OwnAny.turn v (OwnAny.turn u OwnAny.refl cu (Or.inl hu)) cv (Or.inr hv)) cu (Or.inl hu)
  · show X W S a b (Spent.turn W u (Spent.turn W v (Spent.turn W u z))) ↔ D W S y z
    rw [turn_three (endsT (2 * N)) u v z (tB_self _ u) (tB_self _ v) other_uv]
    have e : (endsT (2 * N)).add u v = (endsT (2 * N)).add a l1 := huv
    have ct : supp (2 * N) ((endsT (2 * N)).add a l1) := supp_add _ _ _ h.ca h.cl1
    rw [e, protocol_is_turned h (Spent.turn (endsT (2 * N)) ((endsT (2 * N)).add a l1) z) (turn_supp N _ z ct cz),
      turn_turn (endsT (2 * N)) _ z (tB_self _ _)]
/-- The example of step 29: u = ends 0, 1, 3 (side 1), v = end 8 (side 2); both are turns (own change 1), odd, and u + v is
side 1's question with the first line -/
theorem example_odd :
    own' 6 12 (ch [0, 1, 3]) = true ∧ own' 6 12 (ch [8]) = true ∧ par 12 (ch [0, 1, 3]) = true ∧ par 12 (ch [8]) = true ∧
    (∀ i, i < 12 → eAdd (ch [0, 1, 3]) (ch [8]) i = eAdd eA eL1 i) := by decide
end Links
#print axioms Spent.protocol_is_turned
#print axioms Spent.clear_by_line
#print axioms Spent.one_side_cannot
#print axioms Links.ask_same_side
#print axioms Links.ask_other_side
#print axioms Links.turn_keeps
#print axioms Links.own_steps_keep
#print axioms Links.protocol_more_local
#print axioms Links.no_own_clearing
#print axioms Links.turn_three
#print axioms Links.odd_turns_clear
#print axioms Links.example_odd
