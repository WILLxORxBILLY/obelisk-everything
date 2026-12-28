/- Agent-written, 2026-12-28. The full state is the state of F22 (DERIVATION step 31; obl/README.md, "The full state is F22's
state"). F22: a state is what all futures tell apart. Step 31's law, with replies: ask c; keep every forced charge silent to c,
with its reply; add c with the reply r. The replies of forced charges agree with fusion through the sign `left` (β).
- The law with replies keeps a state good (next_good).
- The same state gives the same futures (fut_same), and two different states are told apart by one question (tell_apart).
  So two good states give the same replies to every list of questions exactly when they are the same (full_is_F22).
- On .obl's charges (C, own, BB and left copied from Obl.lean), on n wires: the same (charges_F22), and a good state exists
  (start_good). With ../obl/51-Futures.obl and futures_checks.py. Part 1 copies step 31's law from Pairing.lean. -/
set_option linter.deprecated false
set_option autoImplicit false
set_option linter.unusedSimpArgs false
namespace Futures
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
/-! Signs. Charges add, and `β a b` is the sign that putting a to the left of b costs (Obl's `left`). `other` is β both
ways; the own change of a is β a a -/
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
/-- A state with signs: which charges are forced, and the reply each forced one gives -/
structure St (V : Type) where
  F : V → Prop
  σ : V → Bool
section
variable {V : Type} (W : SBil V) (Cr : V → Prop)
/-- A good state: full, every forced charge a question, and the replies agree with fusion: the reply of a b is the replies of a
and of b, and the sign of putting a left of b -/
def good (s : St V) : Prop :=
  full W.bil Cr s.F ∧ (∀ v, s.F v → W.own v = false) ∧
  ∀ a b, s.F a → s.F b → s.σ (W.add a b) = xor (xor (s.σ a) (s.σ b)) (W.β a b)
/-- The replies c can give: only its forced reply, if it is forced; either, if not -/
def allowed (s : St V) (c : V) (r : Bool) : Prop := s.F c → r = s.σ c
open Classical in
/-- Step 31's law, with the reply r: keep every forced charge silent to c, with its reply; add c, with r -/
noncomputable def next (s : St V) (c : V) (r : Bool) : St V :=
  ⟨ask W.bil s.F c, fun v => if s.F v then s.σ v else xor (xor (s.σ (W.add v c)) r) (W.β (W.add v c) c)⟩
/-- What can be seen: for a list of questions, the lists of replies that can come -/
def fut : St V → List V → List Bool → Prop
  | _, [], [] => True
  | s, c :: cs, r :: rs => allowed s c r ∧ fut (next W s c r) cs rs
  | _, _, _ => False
/-- Two states are the same: the same forced charges, with the same replies -/
def same (s t : St V) : Prop := (∀ v, s.F v ↔ t.F v) ∧ (∀ v, s.F v → s.σ v = t.σ v)
theorem full_add (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) {F : V → Prop} (hF : full W.bil Cr F) {a b : V} (ha : F a)
    (hb : F b) : F (W.add a b) :=
  (hF.2 _ (hadd _ _ (hF.1 a ha) (hF.1 b hb))).2 (fun y hy => by
    show xor (W.β (W.add a b) y) (W.β y (W.add a b)) = false
    have h1 : xor (W.β a y) (W.β y a) = false := silent W.bil Cr hF ha hy
    have h2 : xor (W.β b y) (W.β y b) = false := silent W.bil Cr hF hb hy
    rw [W.βl, W.βr]; revert h1 h2; generalize W.β a y = p; generalize W.β y a = q; generalize W.β b y = r'
    generalize W.β y b = t; revert p q r' t; decide)
theorem next_A {s : St V} {c : V} {r : Bool} {v : V} (hv : s.F v) : (next W s c r).σ v = s.σ v := by
  simp only [next, if_pos hv]
theorem next_B (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) {s : St V} (hs : good W Cr s) {c : V} {r : Bool}
    (hr : allowed s c r) {a : V} (ha : s.F a) : (next W s c r).σ (W.add a c) = xor (xor (s.σ a) r) (W.β a c) := by
  have e : W.add (W.add a c) c = a := add_cancel W.bil a c
  simp only [next]
  by_cases hv : s.F (W.add a c)
  · rw [if_pos hv]
    have hc : s.F c := by
      have := full_add W Cr hadd hs.1 ha hv
      rwa [← W.assoc, W.add_self, W.zero_add] at this
    rw [hr hc, hs.2.2 a c ha hc]
  · rw [if_neg hv, e]
theorem own_add (a b : V) : W.own (W.add a b) = xor (xor (W.own a) (W.own b)) (W.bil.B a b) := by
  show W.β (W.add a b) (W.add a b) = xor (xor (W.β a a) (W.β b b)) (xor (W.β a b) (W.β b a))
  rw [W.βl, W.βr, W.βr]; generalize W.β a a = p; generalize W.β a b = q; generalize W.β b a = t; generalize W.β b b = u
  revert p q t u; decide
/-- **The law with replies keeps a state good** (next_good). Ask a question c of a good state, take a reply it can give:
the next state is good -/
theorem next_good (hadd : ∀ a b, Cr a → Cr b → Cr (W.add a b)) {s : St V} (hs : good W Cr s) (c : V) (hc : Cr c)
    (hq : W.own c = false) (r : Bool) (hr : allowed s c r) : good W Cr (next W s c r) := by
  have hcc' : W.bil.B c c = false := by show xor (W.β c c) (W.β c c) = false; simp
  refine ⟨ask_full W.bil Cr hadd hs.1 c hc hcc', fun v hv => ?_, fun x y hx hy => ?_⟩
  · obtain ⟨a, ha, hac, e⟩ := ask_char W.bil hv
    have e' : v = a ∨ v = W.add a c := e
    rcases e' with e' | e' <;> rw [e']
    · exact hs.2.1 a ha
    · rw [own_add, hs.2.1 a ha, hq, hac]; rfl
  · obtain ⟨a, ha, hac, ex⟩ := ask_char W.bil hx
    obtain ⟨b, hb, hbc, ey⟩ := ask_char W.bil hy
    have ex' : x = a ∨ x = W.add a c := ex
    have ey' : y = b ∨ y = W.add b c := ey
    have hab := full_add W Cr hadd hs.1 ha hb
    have hac' : xor (W.β a c) (W.β c a) = false := hac
    have hbc' : xor (W.β b c) (W.β c b) = false := hbc
    have hcc : W.β c c = false := hq
    have co := hs.2.2 a b ha hb
    rcases ex' with ex' | ex' <;> rcases ey' with ey' | ey' <;> rw [ex', ey']
    · rw [next_A W hab, next_A W ha, next_A W hb, co]
    · rw [← W.assoc, next_B W Cr hadd hs hr hab, next_A W ha, next_B W Cr hadd hs hr hb, co, W.βl, W.βr]
      revert hac' hbc' hcc; generalize s.σ a = p; generalize s.σ b = q; generalize W.β a b = t; generalize W.β a c = u
      generalize W.β b c = w; generalize W.β c a = k; generalize W.β c b = m; generalize W.β c c = o
      generalize r = z; revert p q t u w k m o z; decide
    · rw [show W.add (W.add a c) b = W.add (W.add a b) c by rw [W.assoc, W.comm c b, ← W.assoc],
        next_B W Cr hadd hs hr hab, next_B W Cr hadd hs hr ha, next_A W hb, co, W.βl, W.βl]
      revert hac' hbc' hcc; generalize s.σ a = p; generalize s.σ b = q; generalize W.β a b = t; generalize W.β a c = u
      generalize W.β b c = w; generalize W.β c a = k; generalize W.β c b = m; generalize W.β c c = o
      generalize r = z; revert p q t u w k m o z; decide
    · rw [show W.add (W.add a c) (W.add b c) = W.add a b by
          rw [W.assoc, W.comm b c, ← W.assoc c c b, W.add_self, W.zero_add],
        next_A W hab, next_B W Cr hadd hs hr ha, next_B W Cr hadd hs hr hb, co, W.βl, W.βr, W.βr]
      revert hac' hbc' hcc; generalize s.σ a = p; generalize s.σ b = q; generalize W.β a b = t; generalize W.β a c = u
      generalize W.β b c = w; generalize W.β c a = k; generalize W.β c b = m; generalize W.β c c = o
      generalize r = z; revert p q t u w k m o z; decide
theorem allowed_same {s t : St V} (h : same s t) (c : V) (r : Bool) : allowed s c r ↔ allowed t c r := by
  constructor
  · intro a ht; have hs := (h.1 c).2 ht; rw [a hs, h.2 c hs]
  · intro a hs; rw [a ((h.1 c).1 hs), h.2 c hs]
theorem next_same {s t : St V} (h : same s t) (c : V) (r : Bool) : same (next W s c r) (next W t c r) := by
  have hF : ∀ v, ask W.bil s.F c v ↔ ask W.bil t.F c v := fun v => by simp only [ask, h.1]
  refine ⟨hF, fun v hv => ?_⟩
  simp only [next]
  by_cases a : s.F v
  · rw [if_pos a, if_pos ((h.1 v).1 a), h.2 v a]
  · have b : ¬ t.F v := fun b => a ((h.1 v).2 b)
    rw [if_neg a, if_neg b]
    have hv' : s.F (W.add v c) := by
      rcases hv with ⟨h1, _⟩ | ⟨h1, _⟩
      · exact absurd h1 a
      · exact h1
    rw [h.2 _ hv']
/-- **The same state, the same futures** (fut_same): what can be seen after a state depends on the state alone -/
theorem fut_same {s t : St V} (h : same s t) : ∀ cs rs, fut W s cs rs ↔ fut W t cs rs := by
  intro cs
  induction cs generalizing s t with
  | nil => intro rs; cases rs <;> simp [fut]
  | cons c cs ih =>
    intro rs; cases rs with
    | nil => simp [fut]
    | cons r rs => simp only [fut]; rw [allowed_same h c r, ih (next_same W h c r) rs]
/-- **Two different states are told apart by one question** (tell_apart). It is a forced charge of one of them, so a
question, and some reply can come from one and not from the other -/
theorem tell_apart {s t : St V} (hs : good W Cr s) (ht : good W Cr t) (h : ¬ same s t) :
    ∃ c, Cr c ∧ W.own c = false ∧ ∃ r, ¬ (allowed s c r ↔ allowed t c r) := by
  by_cases hF : ∀ v, s.F v ↔ t.F v
  · have : ∃ v, s.F v ∧ s.σ v ≠ t.σ v := by
      apply Classical.byContradiction; intro hn; apply h; refine ⟨hF, fun v hv => ?_⟩
      apply Classical.byContradiction; intro e; exact hn ⟨v, hv, e⟩
    obtain ⟨c, hc, e⟩ := this
    refine ⟨c, hs.1.1 c hc, hs.2.1 c hc, s.σ c, fun i => e ?_⟩
    exact ((i.1 (fun _ => rfl)) ((hF c).1 hc))
  · have : ∃ v, ¬ (s.F v ↔ t.F v) := by
      apply Classical.byContradiction; intro hn; apply hF; intro v
      apply Classical.byContradiction; intro e; exact hn ⟨v, e⟩
    obtain ⟨c, e⟩ := this
    by_cases hc : s.F c
    · have hc' : ¬ t.F c := fun b => e ⟨fun _ => b, fun _ => hc⟩
      refine ⟨c, hs.1.1 c hc, hs.2.1 c hc, !s.σ c, fun i => ?_⟩
      have := (i.2 (fun b => absurd b hc')) hc; cases h' : s.σ c <;> simp [h'] at this
    · have hc' : t.F c := by
        apply Classical.byContradiction; intro b; exact e ⟨fun a => absurd a hc, fun a => absurd a b⟩
      refine ⟨c, ht.1.1 c hc', ht.2.1 c hc', !t.σ c, fun i => ?_⟩
      have := (i.1 (fun b => absurd b hc)) hc'; cases h' : t.σ c <;> simp [h'] at this
/-- **The full state is the state of F22** (full_is_F22). Two good states give the same replies to every list of questions
exactly when they are the same state. A state is what all futures tell apart, and nothing more -/
theorem full_is_F22 {s t : St V} (hs : good W Cr s) (ht : good W Cr t) :
    (∀ cs rs, (∀ c, c ∈ cs → Cr c ∧ W.own c = false) → (fut W s cs rs ↔ fut W t cs rs)) ↔ same s t := by
  constructor
  · intro H; apply Classical.byContradiction; intro h
    obtain ⟨c, hc, hq, r, e⟩ := tell_apart W Cr hs ht h
    have := H [c] [r] (fun d hd => by simp only [List.mem_singleton] at hd; subst hd; exact ⟨hc, hq⟩)
    simp only [fut, and_true] at this; exact e this
  · intro h cs rs _; exact fut_same W h cs rs
end
end Futures
/-! On .obl's charges: `C`, `own`, `BB` and `left` copied word for word from Obl.lean. The sign β is `left`, wire by wire -/
namespace Charges
open Futures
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
/-- **On n wires: the full state with replies is F22's state** (charges_F22). Two good states give the same replies to every
list of questions on n wires exactly when they are the same -/
theorem charges_F22 (n : Nat) {s t : St Many} (hs : good (charges n) (supp n) s) (ht : good (charges n) (supp n) t) :
    (∀ cs rs, (∀ c, c ∈ cs → supp n c ∧ own n c = false) → (fut (charges n) s cs rs ↔ fut (charges n) t cs rs)) ↔
      same s t := by
  rw [← full_is_F22 (charges n) (supp n) hs ht]
  simp only [charges_own]
/-! A good state exists: the plain start, where every charge with no swap is forced, with reply 0 -/
def zs (i : Nat) : Many := fun k => if k = i then (false, true) else (false, false)
theorem BB_zs : ∀ n (u : Many) i, BB n u (zs i) = (decide (i < n) && (u i).1)
  | 0, _, _ => by simp [BB]
  | n+1, u, i => by
    simp only [BB, BB_zs n u i, zs]
    by_cases h : i < n
    · rw [if_neg (by omega), decide_eq_true h, decide_eq_true (show i < n + 1 by omega)]; simp [Bc]
    · by_cases e : n = i
      · subst e; rw [if_pos rfl, decide_eq_false h]; simp [Bc]
      · rw [if_neg e, decide_eq_false h, decide_eq_false (show ¬ i < n + 1 by omega)]; simp [Bc]
theorem BB_noswap : ∀ n (u v : Many), (∀ i, (u i).1 = false) → (∀ i, (v i).1 = false) → BB n u v = false
  | 0, _, _, _, _ => rfl
  | n+1, u, v, hu, hv => by
    simp only [BB, BB_noswap n u v hu hv, Bc, hu n, hv n]; simp
theorem lf_noswap : ∀ n (u v : Many), (∀ i, (v i).1 = false) → lf n u v = false
  | 0, _, _, _ => rfl
  | n+1, u, v, hv => by simp only [lf, lf_noswap n u v hv, left, hv n]; simp
def start (n : Nat) : St Many := ⟨fun u => supp n u ∧ ∀ i, (u i).1 = false, fun _ => false⟩
theorem start_good (n : Nat) : good (charges n) (supp n) (start n) := by
  refine ⟨⟨fun u hu => hu.1, fun u hu => ⟨fun h v hv => ?_, fun h => ⟨hu, fun i => ?_⟩⟩⟩, fun v hv => ?_, fun a b _ hb => ?_⟩
  · rw [charges_B]; exact BB_noswap n u v h.2 hv.2
  · by_cases hi : i < n
    · have z : (start n).F (zs i) := ⟨fun k hk => by simp only [zs]; rw [if_neg (by omega)],
        fun k => by simp only [zs]; split <;> rfl⟩
      have := h _ z; rw [charges_B, BB_zs, decide_eq_true hi] at this; simpa using this
    · rw [hu i (by omega)]
  · rw [charges_own, ← lf_own]; exact lf_noswap n v v hv.2
  · show false = (false ^^ false ^^ lf n a b); rw [lf_noswap n a b hb.2]; rfl
end Charges

#print axioms Futures.next_good
#print axioms Futures.fut_same
#print axioms Futures.tell_apart
#print axioms Futures.full_is_F22
#print axioms Charges.lf_own
#print axioms Charges.lf_BB
#print axioms Charges.charges_F22
#print axioms Charges.start_good
