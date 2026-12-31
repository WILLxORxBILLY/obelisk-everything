/- Agent-written, 2026-12-30. The two fields for more than one pair at once, for combinations of charges every two other
(DERIVATION step 30). Step 30 found the two fields for one pair: x X + z Z + e E squares to x² + z² - e², and its sign tells
a question (two ports), a forced answer (one port) and a turn (no port). Here, for any number of pairs, from the sign rules of
`word` alone (Law.lean's Words, copied whole below; that the word of no charge does nothing follows, act_zero_id):
- the square law (square_law): a combination of charges, every two other, squares to a plain number, the sum of the squares
  of the amounts, with a minus for each turn;
- what its sign says (fields, port_square): below zero, no direction is kept; at zero, every kept direction is sent to
  nothing, and the combination sends every table to such a direction or to nothing; above zero, with a root r, every kept
  direction is turned by r or by -r, and 2 r times any table is a part turned by r plus a part turned by -r. A kept direction
  turned by mu / nu needs mu² = nu² times the square, so with whole numbers it needs the square to be a square of a fraction.
  With whole numbers a kept direction needs a whole root of the square (port_whole_root). For more pairs the kept directions
  come in larger families, not counted here; T = 0, the point A, falls in the zero case;
- on whole-number tables over n wires (Law.lean's words): the 2 n ends, as words by obl/50-Pairing's dictionary, are every two
  other (ends_other); an exterior end is a question and an interior end a turn (end_own); so a combination of the ends squares
  to the squares of the exterior amounts less the squares of the interior amounts (ends_square).
Not covered: combinations of charges that are not every two other; X on two wires, which are silent, squares to 2 + 2 X X, no
plain number. - for one pair (step 30's x X + z Z + e E, as in Obl.lean, section OnePair): exactly two ports, in different directions,
  when the square is k * k with k > 0 (two_ports_exactly); exactly one when the square is zero and the element is not nothing
  (one_port_exactly); none when the square is not the square of a whole number (no_root_no_port), which covers the interior
  and, in the exterior, X + Z. So step 30's table holds with whole numbers, the exterior when its square has a whole root.
fields_checks.py checks ends_square on random tables over 1 to 4 wires, and the one-pair counts for amounts -4 to 4. -/
set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.deprecated false
namespace Law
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
structure SBil (V : Type) where
  add : V → V → V
  zero : V
  β : V → V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_self : ∀ a, add a a = zero
  βl : ∀ a b c, β (add a b) c = xor (β a c) (β b c)
  βr : ∀ a b c, β a (add b c) = xor (β a b) (β a c)
def SBil.bil {V : Type} (W : SBil V) : Bil V where
  add := W.add
  zero := W.zero
  B := fun a b => xor (W.β a b) (W.β b a)
  assoc := W.assoc
  comm := W.comm
  zero_add := W.zero_add
  add_self := W.add_self
  B_add := fun a b c => by
    simp only [W.βl, W.βr]; generalize W.β a c = p; generalize W.β c a = q; generalize W.β b c = r
    generalize W.β c b = s; revert p q r s; decide
  B_symm := fun a b => Bool.xor_comm _ _
def SBil.own {V : Type} (W : SBil V) (a : V) : Bool := W.β a a
/-! Tables of whole-number amounts, indexed by any cases K. Each charge acts on tables by its word. The sign rules of
`word`: a question squares to +1; two charges commute when silent and anticommute when other; the word of a b is the
word of a after the word of b, with the sign `left` (β) -/
def sgn (b : Bool) : Int := if b then -1 else 1
theorem sgn_sq (b : Bool) : sgn b * sgn b = 1 := by cases b <;> rfl
theorem sgn_xor (a b : Bool) : sgn (xor a b) = sgn a * sgn b := by cases a <;> cases b <;> rfl
structure Words (V K : Type) (W : SBil V) where
  act : V → (K → Int) → (K → Int)
  lin : ∀ c (f g : K → Int) (a b : Int) k, act c (fun i => a * f i + b * g i) k = a * act c f k + b * act c g k
  sq : ∀ c f, W.own c = false → act c (act c f) = f
  cm : ∀ s c f k, act s (act c f) k = sgn (W.bil.B s c) * act c (act s f) k
  pr : ∀ s c f k, act (W.add s c) f k = sgn (W.β s c) * act s (act c f) k
variable {V K : Type} {W : SBil V} (X : Words V K W)
/-- s is forced in the table f, with reply σ -/
def forced (f : K → Int) (s : V) (σ : Bool) : Prop := ∀ k, X.act s f k = sgn σ * f k
/-- Ask c and keep the part of the table that gives the reply r -/
def keep (c : V) (r : Bool) (f : K → Int) : K → Int := fun k => f k + sgn r * X.act c f k
theorem act_smul (c : V) (f : K → Int) (a : Int) (k : K) : X.act c (fun i => a * f i) k = a * X.act c f k := by
  have := X.lin c f f a 0 k; simp only [Int.zero_mul, Int.add_zero] at this; exact this
/-- **After asking, c is forced with the reply** (c_forced) -/
theorem c_forced (c : V) (r : Bool) (f : K → Int) (hq : W.own c = false) : forced X (keep X c r f) c r := by
  intro k
  have e : keep X c r f = fun i => 1 * f i + sgn r * X.act c f i := by funext i; simp [keep]
  rw [e, X.lin, X.sq c f hq]; simp only [keep]
  have := sgn_sq r; grind
/-- **Asking keeps every forced charge silent to it, with its reply** (kept) -/
theorem kept (c s : V) (r σ : Bool) (f : K → Int) (hs : forced X f s σ) (hsc : W.bil.B s c = false) :
    forced X (keep X c r f) s σ := by
  intro k
  have e : keep X c r f = fun i => 1 * f i + sgn r * X.act c f i := by funext i; simp [keep]
  rw [e, X.lin, X.cm s c f k, hsc]
  have h1 : X.act s f = fun i => sgn σ * f i := funext (hs)
  rw [h1, act_smul]; simp only [sgn]; grind
/-- **Fused forced charges are forced, with the sign of `left`** (fused) -/
theorem fused (g : K → Int) (a b : V) (α β' : Bool) (ha : forced X g a α) (hb : forced X g b β') :
    forced X g (W.add a b) (xor (xor α β') (W.β a b)) := by
  intro k
  rw [X.pr]
  have h1 : X.act b g = fun i => sgn β' * g i := funext hb
  rw [h1, act_smul, ha, sgn_xor, sgn_xor]; grind
/-- **Two charges forced in a table that is not zero are silent to each other** (forced_silent) -/
theorem forced_silent (g : K → Int) (hg : ∃ k, g k ≠ 0) (a b : V) (α β' : Bool) (ha : forced X g a α)
    (hb : forced X g b β') : W.bil.B a b = false := by
  obtain ⟨k, hk⟩ := hg
  have c := X.cm a b g k
  have h1 : X.act b g = fun i => sgn β' * g i := funext hb
  have h2 : X.act a g = fun i => sgn α * g i := funext ha
  rw [h1, act_smul, ha, h2, act_smul, hb] at c
  cases e : W.bil.B a b
  · rfl
  · rw [e] at c; simp only [sgn] at c
    have := sgn_sq α; have := sgn_sq β'
    exfalso; apply hk
    cases α <;> cases β' <;> simp [sgn] at c <;> omega
/-- **A free question can give either reply** (free_gives_either). If a table that is not zero forces s, and s is other to
the question c, then keeping either reply of c leaves something. With wrong_reply_empties: the replies a table allows are
exactly the ones the state allows, its forced reply if c is forced, either if not -/
theorem free_gives_either (f : K → Int) (hf : ∃ k, f k ≠ 0) (s c : V) (σ : Bool) (hs : forced X f s σ)
    (hsc : W.bil.B s c = true) (r : Bool) : ∃ k, keep X c r f k ≠ 0 := by
  apply Classical.byContradiction; intro hn
  have z : ∀ k, keep X c r f k = 0 := fun k => by
    apply Classical.byContradiction; intro h; exact hn ⟨k, h⟩
  have hc : ∀ k, X.act c f k = -(sgn r) * f k := by
    intro k; have := z k; simp only [keep] at this; have := sgn_sq r; cases r <;> simp [sgn] at * <;> omega
  obtain ⟨k, hk⟩ := hf
  have e1 := X.cm s c f k
  have hcf : X.act c f = fun i => -(sgn r) * f i := funext hc
  have hsf : X.act s f = fun i => sgn σ * f i := funext hs
  rw [hcf, act_smul, hs, hsc, hsf, act_smul, hc] at e1
  apply hk
  cases σ <;> cases r <;> simp [sgn] at e1 <;> omega
/-- **Step 31's law is what asking does** (law_from_asking). Let F be a full set of charges, each forced in the table f.
Ask a question c and keep the part with reply r. If anything is left, the charges forced in what is left are exactly those
step 31's law gives: every charge of F silent to c, c itself, and their fusions. The law is not put in: it is the table -/
theorem law_from_asking (Cr : V → Prop) (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) (F : V → Prop) (f : K → Int)
    (hF : full W.bil Cr F) (hFf : ∀ s, F s → ∃ σ, forced X f s σ) (c : V) (hc : Cr c) (hq : W.own c = false) (r : Bool)
    (hg : ∃ k, keep X c r f k ≠ 0) : ∀ x, Cr x → ((∃ σ, forced X (keep X c r f) x σ) ↔ ask W.bil F c x) := by
  have hcc : W.bil.B c c = false := by show xor (W.β c c) (W.β c c) = false; simp
  have sup : ∀ y, ask W.bil F c y → ∃ σ, forced X (keep X c r f) y σ := by
    intro y hy
    obtain ⟨a, ha, hac, e⟩ := ask_char W.bil hy
    obtain ⟨σ, hσ⟩ := hFf a ha
    have ka := kept X c a r σ f hσ hac
    rcases e with e | e <;> rw [e]
    · exact ⟨σ, ka⟩
    · exact ⟨_, fused X _ a c σ r ka (c_forced X c r f hq)⟩
  have AF := ask_full W.bil Cr hadd hF c hc hcc
  intro x hx
  refine ⟨fun ⟨σ, hσ⟩ => ?_, sup x⟩
  exact (AF.2 x hx).2 (fun y hy => by
    obtain ⟨τ, hτ⟩ := sup y hy
    exact forced_silent X _ hg x y σ τ hσ hτ)
/-- **And only an allowed reply leaves anything** (wrong_reply_empties): if c was forced with reply σ, keeping the other
reply leaves nothing -/
theorem wrong_reply_empties (c : V) (σ : Bool) (f : K → Int) (hc : forced X f c σ) (k : K) : keep X c (!σ) f k = 0 := by
  simp only [keep, hc k]; cases σ <;> simp [sgn] <;> omega
end Law

namespace Charges
open Law
abbrev C := Bool × Bool
def Bc (u v : C) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def plus (u v : C) : C := (u.1 ^^ v.1, u.2 ^^ v.2)
def left (u v : C) : Bool := u.2 && v.1
abbrev Many := Nat → C
def padd (u v : Many) : Many := fun i => plus (u i) (v i)
def own : Nat → Many → Bool
  | 0, _ => false
  | n+1, u => own n u ^^ left (u n) (u n)
def BB : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => BB n u v ^^ Bc (u n) (v n)
def zeroC : Many := fun _ => (false, false)
/-- `left`, added over the wires -/
def lf : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => lf n u v ^^ left (u n) (v n)
theorem lf_addl : ∀ n a b c, lf n (padd a b) c = (lf n a c ^^ lf n b c)
  | 0, _, _, _ => rfl
  | n+1, a, b, c => by
    simp only [lf, lf_addl n a b c, padd]; generalize lf n a c = x; generalize lf n b c = y
    obtain ⟨p, q⟩ := a n; obtain ⟨r, t⟩ := b n; obtain ⟨u, w⟩ := c n; revert x y p q r t u w; decide
theorem lf_addr : ∀ n a b c, lf n a (padd b c) = (lf n a b ^^ lf n a c)
  | 0, _, _, _ => rfl
  | n+1, a, b, c => by
    simp only [lf, lf_addr n a b c, padd]; generalize lf n a b = x; generalize lf n a c = y
    obtain ⟨p, q⟩ := a n; obtain ⟨r, t⟩ := b n; obtain ⟨u, w⟩ := c n; revert x y p q r t u w; decide
/-- The own change is `left` of a charge with itself -/
theorem lf_own : ∀ n u, lf n u u = own n u
  | 0, _ => rfl
  | n+1, u => by simp only [lf, own, lf_own n u]
/-- `other` is `left` both ways -/
theorem lf_BB : ∀ n u v, (lf n u v ^^ lf n v u) = BB n u v
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [lf, BB, ← lf_BB n u v]; generalize lf n u v = x; generalize lf n v u = y
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; revert x y p q r t; decide
def charges (n : Nat) : SBil Many where
  add := padd
  zero := zeroC
  β := lf n
  assoc := fun a b c => funext fun i => by simp only [padd, plus, Bool.xor_assoc]
  comm := fun a b => funext fun i => by simp only [padd, plus, Bool.xor_comm]
  zero_add := fun a => funext fun i => by simp [padd, plus, zeroC]
  add_self := fun a => funext fun i => by simp [padd, plus, zeroC]
  βl := lf_addl n
  βr := lf_addr n
theorem charges_B (n : Nat) (u v : Many) : (charges n).bil.B u v = BB n u v := lf_BB n u v
theorem charges_own (n : Nat) (u : Many) : (charges n).own u = own n u := lf_own n u
def supp (n : Nat) (u : Many) : Prop := ∀ i, n ≤ i → u i = (false, false)
theorem supp_add (n : Nat) (a b : Many) (ha : supp n a) (hb : supp n b) : supp n ((charges n).add a b) := by
  intro i hi; show plus (a i) (b i) = _; rw [ha i hi, hb i hi]; rfl
/-! Words acting on tables over n wires: a table gives an amount to each list of n bits. The word of u flips the bits
where u swaps, and changes the sign by the bits where u marks: mark first, then swap -/
def par : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | k + 1, g => xor (par k g) (g k)
theorem par_xor (n : Nat) (f g : Nat → Bool) : par n (fun i => xor (f i) (g i)) = xor (par n f) (par n g) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [par, ih]; generalize par k f = a; generalize par k g = b; generalize f k = c; generalize g k = d
    revert a b c d; decide
theorem par_congr (n : Nat) (f g : Nat → Bool) (h : ∀ i, i < n → f i = g i) : par n f = par n g := by
  induction n with
  | zero => rfl
  | succ k ih => simp only [par]; rw [ih (fun i hi => h i (by omega)), h k (by omega)]
theorem lf_par : ∀ n (u v : Many), lf n u v = par n (fun i => left (u i) (v i))
  | 0, _, _ => rfl
  | n + 1, u, v => by simp only [lf, par, lf_par n u v]
abbrev Bits := Nat → Bool
/-- Flip the bits where u swaps, on the n wires -/
def fl (n : Nat) (u : Many) (k : Bits) : Bits := fun i => if i < n then xor (k i) (u i).1 else k i
/-- The sign: the bits, after the flip, where u marks -/
def ex (n : Nat) (u : Many) (k : Bits) : Bool := par n (fun i => fl n u k i && (u i).2)
def act (n : Nat) (u : Many) (f : Bits → Int) (k : Bits) : Int := sgn (ex n u k) * f (fl n u k)
theorem fl_fl (n : Nat) (u v : Many) (k : Bits) : fl n u (fl n v k) = fl n (padd v u) k := by
  funext i; simp only [fl, padd, plus]; split <;> simp [Bool.xor_assoc]
theorem fl_self (n : Nat) (u : Many) (k : Bits) : fl n u (fl n u k) = k := by
  funext i; simp only [fl]; split <;> simp
theorem fl_comm (n : Nat) (u v : Many) (k : Bits) : fl n u (fl n v k) = fl n v (fl n u k) := by
  funext i; simp only [fl]; split
  · generalize (u i).1 = a; generalize (v i).1 = b; generalize k i = p; revert a b p; decide
  · rfl
/-- **.obl's words obey the sign rules on tables** (words) -/
def words (n : Nat) : Words Many Bits (charges n) where
  act := act n
  lin := fun c f g a b k => by simp only [act]; grind
  sq := fun c f hq => by
    funext k
    simp only [act, fl_self]
    have e : xor (ex n c k) (ex n c (fl n c k)) = (charges n).own c := by
      show _ = lf n c c
      rw [lf_par]; simp only [ex]; rw [← par_xor]; apply par_congr; intro i hi
      simp only [fl, if_pos hi, left]; generalize k i = p; generalize (c i).1 = q; generalize (c i).2 = r; revert p q r; decide
    rw [hq] at e
    have : ex n c (fl n c k) = ex n c k := by revert e; cases ex n c k <;> cases ex n c (fl n c k) <;> simp
    rw [this, ← Int.mul_assoc, sgn_sq, Int.one_mul]
  cm := fun s c f k => by
    simp only [act]
    rw [fl_comm n c s k]
    have e : xor (xor (ex n s k) (ex n c (fl n s k))) (xor (ex n c k) (ex n s (fl n c k))) = (charges n).bil.B s c := by
      show _ = xor (lf n s c) (lf n c s)
      rw [lf_par, lf_par]; simp only [ex]; simp only [← par_xor]; apply par_congr
      intro i hi; simp only [fl, if_pos hi, left]
      generalize k i = p; generalize (s i).1 = a; generalize (s i).2 = b; generalize (c i).1 = a'; generalize (c i).2 = b'
      revert p a b a' b'; decide
    rw [← e]
    generalize ex n s k = A at *; generalize ex n c (fl n s k) = B' at *; generalize ex n c k = C' at *
    generalize ex n s (fl n c k) = D at *
    cases A <;> cases B' <;> cases C' <;> cases D <;> simp [sgn] <;> grind
  pr := fun s c f k => by
    show sgn (ex n (padd s c) k) * f (fl n (padd s c) k) =
      sgn (lf n s c) * (sgn (ex n s k) * (sgn (ex n c (fl n s k)) * f (fl n c (fl n s k))))
    have e : ex n (padd s c) k = xor (xor (ex n s k) (ex n c (fl n s k))) (lf n s c) := by
      rw [lf_par]; simp only [ex]; simp only [← par_xor]; apply par_congr
      intro i hi; simp only [fl, padd, plus, if_pos hi, left]
      generalize k i = p; generalize (s i).1 = a; generalize (s i).2 = b; generalize (c i).1 = a'; generalize (c i).2 = b'
      revert p a b a' b'; decide
    rw [fl_fl n c s k, e, sgn_xor, sgn_xor]
    generalize sgn (ex n s k) = A; generalize sgn (ex n c (fl n s k)) = B'; generalize sgn (lf n s c) = C'
    generalize f (fl n (padd s c) k) = D
    grind
/-- **On n wires: step 31's law is what asking does** (charges_law). With .obl's words acting on tables, for any full set
F of charges forced in a table, asking a question and keeping a reply leaves forced exactly what the law gives -/
theorem charges_law (n : Nat) (F : Many → Prop) (f : Bits → Int) (hF : full (charges n).bil (supp n) F)
    (hFf : ∀ s, F s → ∃ σ, forced (words n) f s σ) (c : Many) (hc : supp n c) (hq : own n c = false) (r : Bool)
    (hg : ∃ k, keep (words n) c r f k ≠ 0) :
    ∀ x, supp n x → ((∃ σ, forced (words n) (keep (words n) c r f) x σ) ↔ ask (charges n).bil F c x) :=
  law_from_asking (words n) (supp n) (supp_add n) F f hF hFf c hc (by rw [charges_own]; exact hq) r hg
end Charges

namespace Whole
/-- A fraction whose square is a whole number is a whole number -/
theorem nat_sq (D v L : Nat) (hv : 0 < v) (h : D * (v * v) = L * L) : ∃ k, k * k = D := by
  have g0 : 0 < Nat.gcd v L := Nat.gcd_pos_of_pos_left L hv
  have cop := Nat.coprime_div_gcd_div_gcd g0
  obtain ⟨b, hb⟩ := Nat.gcd_dvd_left v L
  obtain ⟨a, ha⟩ := Nat.gcd_dvd_right v L
  have vb : v / Nat.gcd v L = b := by have := Nat.mul_div_cancel_left b g0; rw [← hb] at this; exact this
  have La : L / Nat.gcd v L = a := by have := Nat.mul_div_cancel_left a g0; rw [← ha] at this; exact this
  rw [vb, La] at cop
  have e : D * (b * b) = a * a := by
    have h2 : (Nat.gcd v L * Nat.gcd v L) * (D * (b * b)) = (Nat.gcd v L * Nat.gcd v L) * (a * a) := by
      have : D * (v * v) = L * L := h
      rw [hb, ha] at this; grind
    exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos g0 g0) h2
  have bd : b ∣ a * a := ⟨D * b, by grind⟩
  have b1 : b = 1 := Nat.Coprime.eq_one_of_dvd cop (cop.dvd_of_dvd_mul_left bd)
  exact ⟨a, by rw [b1] at e; grind⟩
theorem int_sq (D v L : Int) (hv : v ≠ 0) (h : D * (v * v) = L * L) : ∃ k : Int, k * k = D := by
  have hD : 0 ≤ D := by
    rcases Int.lt_or_le D 0 with c | c
    · have p : 0 < v * v := by
        rcases Int.lt_or_lt_of_ne hv with d | d
        · exact Int.mul_pos_of_neg_of_neg d d
        · exact Int.mul_pos d d
      have : D * (v * v) < 0 := Int.mul_neg_of_neg_of_pos c p
      have : 0 ≤ L * L := by rw [← Int.natAbs_mul_self]; exact Int.natCast_nonneg _
      omega
    · exact c
  have hn := congrArg Int.natAbs h
  simp only [Int.natAbs_mul] at hn
  obtain ⟨k, hk⟩ := nat_sq D.natAbs v.natAbs L.natAbs (Int.natAbs_pos.2 hv) hn
  refine ⟨(k : Int), ?_⟩
  have : (D.natAbs : Int) = D := Int.natAbs_of_nonneg hD
  rw [← this, ← hk]; simp
end Whole

namespace Fields
open Law
variable {V K : Type} {W : SBil V} (X : Words V K W)
/-- A combination of charges with amounts: T f = Σ a · (word of c on f) -/
def comb : List (V × Int) → (K → Int) → K → Int
  | [], _, _ => 0
  | p :: cs, f, k => p.2 * X.act p.1 f k + comb cs f k
theorem act_lin (c : V) (f g : K → Int) (a : Int) (k : K) : X.act c (fun i => a * f i + g i) k = a * X.act c f k + X.act c g k := by
  have := X.lin c f g a 1 k; simp only [Int.one_mul] at this; exact this
theorem act_zero_fn (c : V) (k : K) : X.act c (fun _ => 0) k = 0 := by
  have := X.lin c (fun _ => 0) (fun _ => 0) 0 0 k; simp at this; exact this
theorem comb_lin (cs : List (V × Int)) (f g : K → Int) (a : Int) (k : K) :
    comb X cs (fun i => a * f i + g i) k = a * comb X cs f k + comb X cs g k := by
  induction cs with
  | nil => simp [comb]
  | cons p cs ih => simp only [comb, ih, act_lin]; grind
theorem comb_zero (cs : List (V × Int)) (k : K) : comb X cs (fun _ => 0) k = 0 := by
  induction cs with
  | nil => rfl
  | cons p cs ih => simp only [comb]; rw [act_zero_fn, ih]; simp
theorem comb_smul (cs : List (V × Int)) (f : K → Int) (a : Int) (k : K) : comb X cs (fun i => a * f i) k = a * comb X cs f k := by
  have := comb_lin X cs f (fun _ => 0) a k
  simp only [Int.add_zero, comb_zero] at this; exact this
theorem sqnn (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ -a by omega); rwa [Int.neg_mul_neg] at this
/-- The word of c on a combination of charges all other to c is minus the combination on the word of c -/
theorem act_comb (c : V) (cs : List (V × Int)) (h : ∀ p, p ∈ cs → W.bil.B c p.1 = true) (f : K → Int) (k : K) :
    X.act c (comb X cs f) k = - comb X cs (X.act c f) k := by
  induction cs generalizing k with
  | nil => simp only [comb]; exact act_zero_fn X c k
  | cons p cs ih =>
    have e : comb X (p :: cs) f = fun i => p.2 * X.act p.1 f i + comb X cs f i := rfl
    rw [e, act_lin, ih (fun q hq => h q (List.mem_cons_of_mem p hq)) k, X.cm c p.1 f k, h p List.mem_cons_self]
    simp only [comb, sgn]; grind
/-- The word of no charge does nothing: it follows from the sign rules -/
theorem act_zero_id (f : K → Int) (k : K) : X.act W.zero f k = f k := by
  have β0 : W.β W.zero W.zero = false := by
    have := W.βl W.zero W.zero W.zero; rw [W.zero_add] at this; revert this; cases W.β W.zero W.zero <;> simp
  have sq := X.sq W.zero f β0
  have pr := X.pr W.zero W.zero f k
  rw [W.zero_add, β0, sq] at pr; simpa [sgn] using pr
/-- A charge's word done twice: the plain table for a question, minus it for a turn -/
theorem act_twice (c : V) (f : K → Int) (k : K) :
    X.act c (X.act c f) k = sgn (W.own c) * f k := by
  cases ho : W.own c
  · rw [X.sq c f ho]; simp [sgn]
  · have := X.pr c c f k
    rw [W.add_self, act_zero_id] at this
    have o : W.β c c = true := ho
    rw [o] at this; simp only [sgn] at this ⊢; grind
/-- **The square law** (square_law): a combination of charges, every two other, squares to a plain number: the sum of the
squares of the amounts, with a minus for each turn -/
theorem square_law (cs : List (V × Int))
    (hp : cs.Pairwise (fun p q => W.bil.B p.1 q.1 = true)) (f : K → Int) (k : K) :
    comb X cs (comb X cs f) k = (cs.map (fun p => p.2 * p.2 * sgn (W.own p.1))).sum * f k := by
  induction cs generalizing k with
  | nil => simp [comb]
  | cons p cs ih =>
    have hc := List.pairwise_cons.1 hp
    have e : comb X (p :: cs) f = fun i => p.2 * X.act p.1 f i + comb X cs f i := rfl
    simp only [comb]; rw [act_lin, comb_lin, act_comb X p.1 cs hc.1 f k, ih hc.2 k, act_twice X]
    simp only [List.map_cons, List.sum_cons]; grind
/-- A port of T: a table, not all zero, whose direction T keeps -/
def IsPort (T : (K → Int) → K → Int) (f : K → Int) : Prop :=
  (∃ k, f k ≠ 0) ∧ ∃ μ ν : Int, ν ≠ 0 ∧ ∀ k, ν * T f k = μ * f k
/-- The square of a combination -/
def lam (cs : List (V × Int)) : Int := (cs.map (fun p => p.2 * p.2 * sgn (W.own p.1))).sum
/-- **A kept direction needs a root of the square** (port_square): if T keeps the direction of a table, turning it by μ / ν,
then μ² = ν² · T². So with whole numbers a kept direction exists only when T² is the square of a fraction -/
theorem port_square (cs : List (V × Int)) (hp : cs.Pairwise (fun p q => W.bil.B p.1 q.1 = true))
    (f : K → Int) (μ ν : Int) (hf : ∃ k, f k ≠ 0) (h : ∀ k, ν * comb X cs f k = μ * f k) : μ * μ = ν * ν * lam (W := W) cs := by
  obtain ⟨k, hk⟩ := hf
  have e : (fun j => ν * comb X cs f j) = (fun j => μ * f j) := funext h
  have h2 : ν * comb X cs (comb X cs f) k = μ * comb X cs f k := by rw [← comb_smul, e, comb_smul]
  rw [square_law X cs hp] at h2
  have b := h k
  have : (μ * μ - ν * ν * lam (W := W) cs) * f k = 0 := by
    have : ν * (ν * comb X cs f k) = ν * (μ * f k) := by rw [b]
    simp only [lam] at *; grind
  rcases Int.mul_eq_zero.1 this with e | e
  · omega
  · exact absurd e hk
/-- **With whole numbers, a kept direction needs a whole root** (port_whole_root): if T keeps the direction of a table, turning it
by mu / nu with nu ≠ 0, then T² is the square of a whole number -/
theorem port_whole_root (cs : List (V × Int)) (hp : cs.Pairwise (fun p q => W.bil.B p.1 q.1 = true))
    (f : K → Int) (μ ν : Int) (hf : ∃ k, f k ≠ 0) (hν : ν ≠ 0) (h : ∀ k, ν * comb X cs f k = μ * f k) :
    ∃ r : Int, r * r = lam (W := W) cs := by
  have := port_square X cs hp f μ ν hf h
  exact Whole.int_sq (lam (W := W) cs) ν μ hν (by grind)
/-- **The three fields** (fields): with lam the square of a combination T of charges every two other: below zero, T keeps no
direction; zero, every direction T keeps it sends to nothing, and T sends every table to such a direction or to nothing;
above zero with a root r, every kept direction is turned by r or by -r, and 2 r times any table is the sum of a part T turns
by r and a part T turns by -r -/
theorem fields (cs : List (V × Int))
    (hp : cs.Pairwise (fun p q => W.bil.B p.1 q.1 = true)) :
    (lam (W := W) cs < 0 → ∀ f, ¬ IsPort (comb X cs) f) ∧
    (lam (W := W) cs = 0 → (∀ f μ ν, (∃ k, f k ≠ 0) → ν ≠ 0 → (∀ k, ν * comb X cs f k = μ * f k) → μ = 0) ∧
      ∀ f k, comb X cs (comb X cs f) k = 0) ∧
    (∀ r, r * r = lam (W := W) cs → (∀ f μ ν, (∃ k, f k ≠ 0) → (∀ k, ν * comb X cs f k = μ * f k) → μ * μ = ν * ν * (r * r)) ∧
      ∀ f k, comb X cs (fun i => r * f i + comb X cs f i) k = r * (r * f k + comb X cs f k) ∧
        comb X cs (fun i => r * f i - comb X cs f i) k = -r * (r * f k - comb X cs f k) ∧
        (r * f k + comb X cs f k) + (r * f k - comb X cs f k) = 2 * r * f k) := by
  have sq : ∀ f k, comb X cs (comb X cs f) k = lam (W := W) cs * f k := fun f k => square_law X cs hp f k
  have kept : ∀ f μ ν, (∃ k, f k ≠ 0) → (∀ k, ν * comb X cs f k = μ * f k) → μ * μ = ν * ν * lam (W := W) cs := by
    intro f μ ν ⟨k, hk⟩ h
    have e : (fun j => ν * comb X cs f j) = (fun j => μ * f j) := funext h
    have h2 : ν * comb X cs (comb X cs f) k = μ * comb X cs f k := by
      rw [← comb_smul, e, comb_smul]
    rw [sq] at h2
    have b := h k
    have : (μ * μ - ν * ν * lam (W := W) cs) * f k = 0 := by
      have : ν * (ν * comb X cs f k) = ν * (μ * f k) := by rw [b]
      grind
    rcases Int.mul_eq_zero.1 this with e | e
    · omega
    · exact absurd e hk
  refine ⟨fun hl f ⟨hf, μ, ν, hν, h⟩ => ?_, fun hl => ⟨fun f μ ν hf hν h => ?_, fun f k => by rw [sq, hl]; simp⟩,
    fun r hr => ⟨fun f μ ν hf h => by rw [hr]; exact kept f μ ν hf h, fun f k => ?_⟩⟩
  · have := kept f μ ν hf h
    have p1 := sqnn μ
    have p2 : 0 < ν * ν := by
      rcases Int.lt_or_gt_of_ne hν with h | h
      · exact Int.mul_pos_of_neg_of_neg h h
      · exact Int.mul_pos h h
    have : ν * ν * lam (W := W) cs < 0 := Int.mul_neg_of_pos_of_neg p2 hl
    omega
  · have := kept f μ ν hf h; rw [hl, Int.mul_zero] at this
    rcases Int.mul_eq_zero.1 this with e | e <;> exact e
  · have l1 := comb_lin X cs f (comb X cs f) r k
    have l2 : comb X cs (fun i => r * f i - comb X cs f i) k = r * comb X cs f k - comb X cs (comb X cs f) k := by
      have := comb_lin X cs f (fun i => -1 * comb X cs f i) r k
      rw [comb_smul] at this
      have e : (fun i => r * f i + -1 * comb X cs f i) = (fun i => r * f i - comb X cs f i) := by funext i; grind
      rw [e] at this; rw [this]; grind
    refine ⟨?_, ?_, by grind⟩
    · rw [l1, sq, ← hr]; grind
    · rw [l2, sq, ← hr]; grind
/-! On real tables over n wires: the ends of n pairs, as words (obl/50-Pairing's dictionary). -/
open Charges
/-- End i: wire i / 2; exterior (Z on the wires before, X on its wire) when i is even, interior (J on its wire) when odd -/
def endC (i : Nat) : Many := fun w =>
  if w < i / 2 then (false, true) else if w = i / 2 then (true, i % 2 == 1) else (false, false)
theorem par_point' (n a : Nat) : par n (fun w => decide (w = a)) = decide (a < n) := by
  induction n with
  | zero => simp [par]
  | succ m ih =>
    simp only [par, ih]
    by_cases h1 : a < m
    · simp [h1, show a < m + 1 by omega, show m ≠ a by omega]
    · by_cases h2 : a = m
      · subst h2; simp
      · simp [h1, h2, show ¬ a < m + 1 by omega, show m ≠ a by omega]
theorem par_false' (n : Nat) : par n (fun _ => false) = false := by
  induction n with
  | zero => rfl
  | succ m ih => simp only [par, ih]; rfl
theorem BB_par : ∀ n (u v : Many), BB n u v = par n (fun w => Bc (u w) (v w))
  | 0, _, _ => rfl
  | n + 1, u, v => by simp only [BB, par, BB_par n u v]
theorem endC_lt (i w : Nat) (h : w < i / 2) : endC i w = (false, true) := by simp [endC, h]
theorem endC_eq (i : Nat) : endC i (i / 2) = (true, i % 2 == 1) := by simp [endC]
theorem endC_gt (i w : Nat) (h : i / 2 < w) : endC i w = (false, false) := by
  simp [endC, show ¬ w < i / 2 by omega, show w ≠ i / 2 by omega]
theorem par_and' (P : Nat) (c : Bool) (f : Nat → Bool) : par P (fun i => c && f i) = (c && par P f) := by
  induction P with
  | zero => cases c <;> rfl
  | succ k ih => simp only [par, ih]; cases c <;> cases par k f <;> cases f k <;> rfl
/-- Two different ends are other: the only wire where they do not commute is the first one's -/
theorem ends_other (n i j : Nat) (hij : i < j) (hj : j < 2 * n) : (charges n).bil.B (endC i) (endC j) = true := by
  rw [charges_B, BB_par]
  have pt : ∀ w, Bc (endC i w) (endC j w) = decide (w = i / 2) := by
    intro w
    rcases Nat.lt_trichotomy w (i / 2) with h | h | h
    · rw [endC_lt i w h, endC_lt j w (by omega)]; simp [Bc, show w ≠ i / 2 by omega]
    · rw [h, endC_eq i]
      by_cases h3 : i / 2 < j / 2
      · rw [endC_lt j (i / 2) h3]; simp [Bc]
      · have e : i / 2 = j / 2 := by omega
        have hi : i % 2 = 0 := by omega
        have hj' : j % 2 = 1 := by omega
        rw [e, endC_eq j]; simp [Bc, hi, hj']
    · rw [endC_gt i w h]; simp [Bc, show w ≠ i / 2 by omega]
  rw [par_congr _ _ _ (fun w _ => pt w), par_point']; simp; omega
/-- An exterior end is a question, an interior end a turn -/
theorem end_own (n i : Nat) (hi : i < 2 * n) : (charges n).own (endC i) = (i % 2 == 1) := by
  rw [charges_own]
  have : own n (endC i) = lf n (endC i) (endC i) := (lf_own n (endC i)).symm
  rw [this, lf_par]
  have pt : ∀ w, left (endC i w) (endC i w) = ((i % 2 == 1) && decide (w = i / 2)) := by
    intro w
    rcases Nat.lt_trichotomy w (i / 2) with h | h | h
    · rw [endC_lt i w h]; simp [left, show w ≠ i / 2 by omega]
    · rw [h, endC_eq i]; simp [left]
    · rw [endC_gt i w h]; simp [left, show w ≠ i / 2 by omega]
  rw [par_congr _ _ _ (fun w _ => pt w), par_and', par_point']; simp; omega
theorem words_zero (n : Nat) (f : Bits → Int) (k : Bits) : (words n).act (charges n).zero f k = f k := by
  show sgn (ex n zeroC k) * f (fl n zeroC k) = f k
  have e1 : fl n zeroC k = k := by funext i; simp only [fl, zeroC]; split <;> simp
  have e2 : ex n zeroC k = false := by simp only [ex, zeroC, Bool.and_false]; exact par_false' n
  rw [e1, e2]; simp [sgn]
/-- **The two fields for any number of pairs** (ends_square): on whole-number tables over n wires, a combination of the 2 n ends
with amounts a squares to a plain number: the squares of the exterior amounts, less the squares of the interior amounts.
With `fields` and `port_whole_root` (the ends are every two other, ends_other), its sign says what is kept: above zero,
directions turned by the root or minus it, and none when the square has no whole root; zero, directions sent to nothing;
below zero, none -/
theorem ends_square (n : Nat) (a : Nat → Int) (f : Bits → Int) (k : Bits) :
    let cs := (List.range (2 * n)).map (fun i => (endC i, a i))
    comb (words n) cs (comb (words n) cs f) k =
      ((List.range (2 * n)).map (fun i => a i * a i * (if i % 2 = 1 then -1 else 1))).sum * f k := by
  intro cs
  have hp : cs.Pairwise (fun p q => (charges n).bil.B p.1 q.1 = true) := by
    simp only [cs, List.pairwise_map]
    refine List.Pairwise.imp_of_mem ?_ List.pairwise_lt_range
    intro i j hi hj hij
    exact ends_other n i j hij (List.mem_range.1 hj)
  rw [square_law (words n) cs hp f k]
  congr 1
  simp only [cs, List.map_map]
  congr 1
  apply List.map_congr_left
  intro i hi
  simp only [Function.comp_apply]
  rw [end_own n i (List.mem_range.1 hi)]
  by_cases h : i % 2 = 1 <;> simp [h, sgn]
end Fields

namespace OnePair
open Whole
/-! Step 30's one pair, as in Obl.lean (copied: M, el, fieldOf, Dir, br, on, IsPort) -/
structure M where (a b c d : Int)
def el (x z e : Int) : M := ⟨z, x - e, x + e, -z⟩
def fieldOf (x z e : Int) : Int := x*x + z*z - e*e
abbrev Dir := Int × Int
def br (p q : Dir) : Int := p.1*q.2 - p.2*q.1
def on (m : M) (w : Dir) : Dir := (m.a*w.1 + m.b*w.2, m.c*w.1 + m.d*w.2)
def IsPort (m : M) (w : Dir) : Prop := w ≠ (0, 0) ∧ br w (on m w) = 0
/-- The port condition, written out: u (x+e) u - 2 z u v - (x-e) v v = 0 -/
theorem port_iff (x z e u v : Int) :
    IsPort (el x z e) (u, v) ↔ (u, v) ≠ (0, 0) ∧ (x + e) * u * u - 2 * z * u * v - (x - e) * v * v = 0 := by
  simp only [IsPort, br, on, el]
  constructor <;> intro ⟨a, b⟩ <;> exact ⟨a, by grind⟩
theorem ne00 (u v : Int) : (u, v) ≠ (0, 0) ↔ ¬ (u = 0 ∧ v = 0) := by simp
/-- **No whole root, no port** (no_root_no_port): if the square is not the square of a whole number (so in the interior, and
in the exterior when the square has no whole root, as X + Z), the element keeps no direction -/
theorem no_root_no_port (x z e : Int) (h : ∀ k : Int, k * k ≠ fieldOf x z e) (w : Dir) : ¬ IsPort (el x z e) w := by
  obtain ⟨u, v⟩ := w
  rw [port_iff, ne00]; intro ⟨n, q⟩
  by_cases hxe : x + e = 0
  · exact h z (by simp only [fieldOf]; grind)
  · have key : ((x + e) * u - z * v) * ((x + e) * u - z * v) = fieldOf x z e * (v * v) := by
      simp only [fieldOf]
      have : (x + e) * ((x + e) * u * u - 2 * z * u * v - (x - e) * v * v) = 0 := by rw [q]; simp
      grind
    by_cases hv : v = 0
    · rw [hv] at key
      have : (x + e) * u * ((x + e) * u) = 0 := by grind
      rcases Int.mul_eq_zero.1 this with c | c <;> rcases Int.mul_eq_zero.1 c with d | d <;> grind
    · obtain ⟨k, hk⟩ := int_sq (fieldOf x z e) v _ hv key.symm
      exact h k hk
/-- **Exterior with a whole root: exactly two ports** (two_ports_exactly): when the square is k * k with k > 0, there are two
ports p and q in different directions, and every port lies along p or along q -/
theorem two_ports_exactly (x z e k : Int) (hk : 0 < k) (h : fieldOf x z e = k * k) :
    ∃ p q : Dir, IsPort (el x z e) p ∧ IsPort (el x z e) q ∧ br p q ≠ 0 ∧
      ∀ w, IsPort (el x z e) w → br w p = 0 ∨ br w q = 0 := by
  simp only [fieldOf] at h
  by_cases hxe : x + e = 0
  · have hz : z * z = k * k := by grind
    have z0 : z ≠ 0 := by intro c; rw [c] at hz; have := Int.mul_pos hk hk; omega
    refine ⟨(1, 0), (x - e, -2 * z), ?_, ?_, ?_, ?_⟩
    · rw [port_iff, ne00]; exact ⟨by simp, by grind⟩
    · rw [port_iff, ne00]; exact ⟨by intro c; exact z0 (by omega), by grind⟩
    · simp only [br]; intro c; exact z0 (by omega)
    · intro ⟨u, v⟩ hw; rw [port_iff] at hw
      have : v * (2 * z * u + (x - e) * v) = 0 := by grind
      rcases Int.mul_eq_zero.1 this with c | c
      · left; simp only [br]; grind
      · right; simp only [br]; grind
  · have fac : ∀ u v : Int, (x + e) * ((x + e) * u * u - 2 * z * u * v - (x - e) * v * v) =
        ((x + e) * u - (z + k) * v) * ((x + e) * u - (z - k) * v) := by intro u v; grind
    have port_of : ∀ u v : Int, (u, v) ≠ (0, 0) → ((x + e) * u - (z + k) * v) * ((x + e) * u - (z - k) * v) = 0 →
        IsPort (el x z e) (u, v) := by
      intro u v n z0; rw [port_iff]; refine ⟨n, ?_⟩; rw [← fac] at z0
      rcases Int.mul_eq_zero.1 z0 with c | c
      · exact absurd c hxe
      · exact c
    refine ⟨(z + k, x + e), (z - k, x + e), port_of _ _ (by simp; intro _; exact hxe) (by grind),
      port_of _ _ (by simp; intro _; exact hxe) (by grind), ?_, ?_⟩
    · simp only [br]; intro c
      have : (2 * k) * (x + e) = 0 := by grind
      rcases Int.mul_eq_zero.1 this with d | d
      · omega
      · exact hxe d
    · intro ⟨u, v⟩ hw; rw [port_iff] at hw
      have := fac u v; rw [hw.2, Int.mul_zero] at this
      rcases Int.mul_eq_zero.1 this.symm with c | c
      · left; simp only [br]; grind
      · right; simp only [br]; grind
/-- **On the boundary: exactly one port** (one_port_exactly): when the square is zero and the element is not nothing, there is
a port, and every port lies along it -/
theorem one_port_exactly (x z e : Int) (h : fieldOf x z e = 0) (hne : ¬ (x = 0 ∧ z = 0 ∧ e = 0)) :
    ∃ p : Dir, IsPort (el x z e) p ∧ ∀ w, IsPort (el x z e) w → br w p = 0 := by
  simp only [fieldOf] at h
  by_cases hxe : x + e = 0
  · have hz : z * z = 0 := by grind
    have z0 : z = 0 := by rcases Int.mul_eq_zero.1 hz with c | c <;> exact c
    have xe : x - e ≠ 0 := by intro c; exact hne ⟨by omega, z0, by omega⟩
    refine ⟨(1, 0), ?_, ?_⟩
    · rw [port_iff, ne00]; exact ⟨by simp, by grind⟩
    · intro ⟨u, v⟩ hw; rw [port_iff] at hw
      have : (x - e) * (v * v) = 0 := by rw [z0] at hw; grind
      rcases Int.mul_eq_zero.1 this with c | c
      · exact absurd c xe
      · simp only [br]; rcases Int.mul_eq_zero.1 c with d | d <;> grind
  · have fac : ∀ u v : Int, (x + e) * ((x + e) * u * u - 2 * z * u * v - (x - e) * v * v) =
        ((x + e) * u - z * v) * ((x + e) * u - z * v) := by intro u v; grind
    refine ⟨(z, x + e), ?_, ?_⟩
    · rw [port_iff]; refine ⟨by simp; intro _; exact hxe, ?_⟩
      have := fac z (x + e)
      have z0 : ((x + e) * z - z * (x + e)) * ((x + e) * z - z * (x + e)) = 0 := by grind
      rw [z0] at this
      rcases Int.mul_eq_zero.1 this with c | c
      · exact absurd c hxe
      · exact c
    · intro ⟨u, v⟩ hw; rw [port_iff] at hw
      have := fac u v; rw [hw.2, Int.mul_zero] at this
      simp only [br]
      rcases Int.mul_eq_zero.1 this.symm with c | c <;> grind
end OnePair
#print axioms Fields.act_zero_id
#print axioms Fields.square_law
#print axioms Fields.port_square
#print axioms Fields.port_whole_root
#print axioms Fields.fields
#print axioms Fields.ends_other
#print axioms Fields.end_own
#print axioms Fields.ends_square
#print axioms OnePair.no_root_no_port
#print axioms OnePair.two_ports_exactly
#print axioms OnePair.one_port_exactly
