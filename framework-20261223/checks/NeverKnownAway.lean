/-! # Step 70 for every size, start to finish: an odd world always keeps a witness that no fact can reach.
Lean 4.15.0 core, no Mathlib. A world is built from one witness by disclosures and by further started witnesses, in any order. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace NeverKnownAway
structure Wd where
  V : Type
  add : V → V → V
  z : V
  B : V → V → Bool
  q : V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)

namespace Wd
variable (W : Wd)
theorem addz (a : W.V) : W.add a W.z = a := by rw [W.comm, W.zadd]
theorem cancel (a b : W.V) : W.add a (W.add a b) = b := by rw [← W.assoc, W.self, W.zadd]
theorem BaddR (x y w : W.V) : W.B w (W.add x y) = xor (W.B w x) (W.B w y) := by
  rw [W.Bsymm, W.Badd, W.Bsymm x, W.Bsymm y]
theorem Bz (x : W.V) : W.B W.z x = false := by
  have h := W.Badd x x x; rw [W.self] at h; have k := W.Badd x x
  rw [W.self] at k; rw [k x]; cases W.B x x <;> rfl
theorem qz : W.q W.z = false := by
  have h := W.charge W.z W.z; rw [W.self, W.Bself] at h; cases k : W.q W.z <;> rw [k] at h <;> simp at h ⊢
theorem same {a b : W.V} (h : W.add a b = W.z) : a = b := by
  have k := W.cancel a b; rw [h, W.addz] at k; exact k
end Wd

/-- One disclosure (steps 59, 62). The new meanings are v + a·r + b·ρ: r is the difference between the trace and its meaning,
uncharged and silent to the old world; ρ is silent to the old world, other to r, with any charge c. -/
def ext (W : Wd) (c : Bool) : Wd where
  V := W.V × Bool × Bool
  add x y := (W.add x.1 y.1, xor x.2.1 y.2.1, xor x.2.2 y.2.2)
  z := (W.z, false, false)
  B x y := xor (W.B x.1 y.1) (xor (x.2.1 && y.2.2) (x.2.2 && y.2.1))
  q x := xor (W.q x.1) (xor (x.2.1 && x.2.2) (x.2.2 && c))
  assoc := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp [W.assoc]
  comm := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp [W.comm a b, Bool.xor_comm a1, Bool.xor_comm a2]
  zadd := by rintro ⟨a, a1, a2⟩; simp [W.zadd]
  self := by rintro ⟨a, a1, a2⟩; simp [W.self]
  Bsymm := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.Bsymm a b]
    cases W.B b a <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl
  Badd := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp only [W.Badd]
    cases W.B a d <;> cases W.B b d <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases d1 <;> cases d2 <;> rfl
  Bself := by rintro ⟨a, a1, a2⟩; simp only [W.Bself]; cases a1 <;> cases a2 <;> rfl
  charge := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.charge]
    cases W.q a <;> cases W.q b <;> cases W.B a b <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases c <;> rfl

/-- The first witness: u, v, u + v, all charged. -/
def pair : Wd where
  V := Bool × Bool
  add x y := (xor x.1 y.1, xor x.2 y.2)
  z := (false, false)
  B x y := xor (x.1 && y.2) (x.2 && y.1)
  q x := x.1 || x.2
  assoc := by rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; simp
  comm := by rintro ⟨a, b⟩ ⟨c, d⟩; simp [Bool.xor_comm a, Bool.xor_comm b]
  zadd := by rintro ⟨a, b⟩; simp
  self := by rintro ⟨a, b⟩; simp
  Bsymm := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  Badd := by rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  Bself := by rintro ⟨a, b⟩; cases a <;> cases b <;> rfl
  charge := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- A further started witness: silent to everything before it (step 66). -/
def fresh (W : Wd) : Wd where
  V := W.V × Bool × Bool
  add x y := (W.add x.1 y.1, xor x.2.1 y.2.1, xor x.2.2 y.2.2)
  z := (W.z, false, false)
  B x y := xor (W.B x.1 y.1) (xor (x.2.1 && y.2.2) (x.2.2 && y.2.1))
  q x := xor (W.q x.1) (x.2.1 || x.2.2)
  assoc := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp [W.assoc]
  comm := by rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp [W.comm a b, Bool.xor_comm a1, Bool.xor_comm a2]
  zadd := by rintro ⟨a, a1, a2⟩; simp [W.zadd]
  self := by rintro ⟨a, a1, a2⟩; simp [W.self]
  Bsymm := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.Bsymm a b]
    cases W.B b a <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl
  Badd := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩ ⟨d, d1, d2⟩; simp only [W.Badd]
    cases W.B a d <;> cases W.B b d <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases d1 <;> cases d2 <;> rfl
  Bself := by rintro ⟨a, a1, a2⟩; simp only [W.Bself]; cases a1 <;> cases a2 <;> rfl
  charge := by
    rintro ⟨a, a1, a2⟩ ⟨b, b1, b2⟩; simp only [W.charge]
    cases W.q a <;> cases W.q b <;> cases W.B a b <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl

/-- Worlds with an odd (`true`) or even (`false`) number of witnesses, and any disclosures. -/
inductive Built : Wd → Bool → Prop
  | one : Built pair true
  | disclose {W p} (h : Built W p) (c : Bool) : Built (ext W c) p
  | witness {W p} (h : Built W p) : Built (fresh W) (!p)

/-- +1 for a word that can be read, −1 for a word that acts. -/
def sgn (W : Wd) (x : W.V) : Int := if W.q x then -1 else 1

/-- Adding up over all words of a world. -/
structure Sum (W : Wd) where
  T : (W.V → Int) → Int
  add : ∀ f g, T (fun x => f x + g x) = T f + T g
  shift : ∀ f t, T (fun x => f (W.add x t)) = T f
  nonneg : ∀ f, (∀ x, 0 ≤ f x) → 0 ≤ T f

def sum4 {V : Type} (T : (V → Int) → Int) (f : V × Bool × Bool → Int) : Int :=
  T (fun v => f (v, false, false)) + T (fun v => f (v, true, false)) + T (fun v => f (v, false, true)) + T (fun v => f (v, true, true))

theorem T_zero {W : Wd} (S : Sum W) : S.T (fun _ => 0) = 0 := by
  have h := S.add (fun _ => 0) (fun _ => 0); simp at h; omega
theorem T_neg {W : Wd} (S : Sum W) (f : W.V → Int) : S.T (fun x => - f x) = - S.T f := by
  have h := S.add f (fun x => - f x)
  have e : (fun x => f x + - f x) = fun _ => (0 : Int) := by funext x; omega
  rw [e, T_zero S] at h; omega

theorem sum_exists {W : Wd} {p : Bool} (h : Built W p) :
    ∃ S : Sum W, (p = true → S.T (sgn W) < 0) ∧ (p = false → 0 < S.T (sgn W)) := by
  induction h with
  | one =>
      refine ⟨⟨fun f => f (false, false) + f (true, false) + f (false, true) + f (true, true), fun f g => by simp only []; omega, ?_, ?_⟩, ?_, ?_⟩
      · rintro f ⟨a, b⟩; cases a <;> cases b <;> simp [pair] <;> omega
      · intro f h; have := h (false, false); have := h (true, false); have := h (false, true); have := h (true, true); simp only []; omega
      · intro _; decide
      · intro h; cases h
  | @disclose W p h c ih =>
      obtain ⟨S, h1, h2⟩ := ih
      have key : sum4 S.T (sgn (ext W c)) = 2 * S.T (sgn W) := by
        unfold sum4
        have e0 : (fun v => sgn (ext W c) (v, false, false)) = sgn W := by funext v; simp [sgn, ext]
        have e1 : (fun v => sgn (ext W c) (v, true, false)) = sgn W := by funext v; simp [sgn, ext]
        cases c
        · have e2 : (fun v => sgn (ext W false) (v, false, true)) = sgn W := by funext v; simp [sgn, ext]
          have e3 : (fun v => sgn (ext W false) (v, true, true)) = fun v => - sgn W v := by
            funext v; cases k : W.q v <;> simp [sgn, ext, k]
          rw [e0, e1, e2, e3, T_neg]; omega
        · have e2 : (fun v => sgn (ext W true) (v, false, true)) = fun v => - sgn W v := by
            funext v; cases k : W.q v <;> simp [sgn, ext, k]
          have e3 : (fun v => sgn (ext W true) (v, true, true)) = sgn W := by funext v; simp [sgn, ext]
          rw [e0, e1, e2, e3, T_neg]; omega
      refine ⟨⟨sum4 S.T, ?_, ?_, ?_⟩, ?_, ?_⟩
      · intro f g; simp only [sum4, S.add]; omega
      · rintro f ⟨t, a, b⟩
        cases a <;> cases b <;> simp only [sum4, ext, Bool.false_xor, Bool.true_xor, Bool.not_false, Bool.not_true, Bool.xor_false, Bool.xor_true] <;>
          rw [S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _))] <;> omega
      · intro f h
        have := S.nonneg _ (fun v => h (v, false, false)); have := S.nonneg _ (fun v => h (v, true, false))
        have := S.nonneg _ (fun v => h (v, false, true)); have := S.nonneg _ (fun v => h (v, true, true))
        simp only [sum4]; omega
      · intro hp; have := h1 hp; show sum4 S.T (sgn (ext W c)) < 0; rw [key]; omega
      · intro hp; have := h2 hp; show 0 < sum4 S.T (sgn (ext W c)); rw [key]; omega
  | @witness W p h ih =>
      obtain ⟨S, h1, h2⟩ := ih
      have key : sum4 S.T (sgn (fresh W)) = -2 * S.T (sgn W) := by
        unfold sum4
        have e0 : (fun v => sgn (fresh W) (v, false, false)) = sgn W := by funext v; simp [sgn, fresh]
        have e1 : (fun v => sgn (fresh W) (v, true, false)) = fun v => - sgn W v := by funext v; cases k : W.q v <;> simp [sgn, fresh, k]
        have e2 : (fun v => sgn (fresh W) (v, false, true)) = fun v => - sgn W v := by funext v; cases k : W.q v <;> simp [sgn, fresh, k]
        have e3 : (fun v => sgn (fresh W) (v, true, true)) = fun v => - sgn W v := by funext v; cases k : W.q v <;> simp [sgn, fresh, k]
        rw [e0, e1, e2, e3, T_neg]; omega
      refine ⟨⟨sum4 S.T, ?_, ?_, ?_⟩, ?_, ?_⟩
      · intro f g; simp only [sum4, S.add]; omega
      · rintro f ⟨t, a, b⟩
        cases a <;> cases b <;> simp only [sum4, fresh, Bool.false_xor, Bool.true_xor, Bool.not_false, Bool.not_true, Bool.xor_false, Bool.xor_true] <;>
          rw [S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _))] <;> omega
      · intro f h
        have := S.nonneg _ (fun v => h (v, false, false)); have := S.nonneg _ (fun v => h (v, true, false))
        have := S.nonneg _ (fun v => h (v, false, true)); have := S.nonneg _ (fun v => h (v, true, true))
        simp only [sum4]; omega
      · intro hp; have := h2 (by simpa using hp); show sum4 S.T (sgn (fresh W)) < 0; rw [key]; omega
      · intro hp; have := h1 (by simpa using hp); show 0 < sum4 S.T (sgn (fresh W)); rw [key]; omega

/-- x is silent to every fact in the list. -/
def silentTo (W : Wd) (fs : List W.V) (x : W.V) : Bool := fs.all fun f => !(W.B x f)

theorem silent_shift (W : Wd) (f x : W.V) : ∀ fs : List W.V, (∀ g ∈ fs, W.B f g = false) →
    silentTo W fs (W.add x f) = silentTo W fs x
  | [], _ => rfl
  | g :: gs, h => by
      have ih := silent_shift W f x gs (fun k hk => h k (List.mem_cons_of_mem _ hk))
      have hg : W.B f g = false := h g (List.mem_cons_self _ _)
      unfold silentTo at ih ⊢
      rw [List.all_cons, List.all_cons, ih, W.Badd, hg, Bool.xor_false]

/-- **Holding a fact cancels every word that is other to it.** So the sum over the words silent to all facts is the whole sum. -/
theorem sum_over_what_is_left {W : Wd} (S : Sum W) : ∀ fs : List W.V, (∀ f ∈ fs, W.q f = false) →
    (∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false) → S.T (fun x => if silentTo W fs x then sgn W x else 0) = S.T (sgn W)
  | [], _, _ => by simp [silentTo]
  | f :: fs, hr, hs => by
      have ih := sum_over_what_is_left S fs (fun g hg => hr g (List.mem_cons_of_mem _ hg))
        (fun g hg k hk => hs g (List.mem_cons_of_mem _ hg) k (List.mem_cons_of_mem _ hk))
      have qf := hr f (List.mem_cons_self _ _)
      -- words silent to the rest but other to f
      let φ : W.V → Int := fun x => if silentTo W fs x && W.B x f then sgn W x else 0
      have flip : ∀ x, φ (W.add x f) = - φ x := by
        intro x
        have e1 : silentTo W fs (W.add x f) = silentTo W fs x :=
          silent_shift W f x fs (fun g hg => hs f (List.mem_cons_self _ _) g (List.mem_cons_of_mem _ hg))
        have e2 : W.B (W.add x f) f = W.B x f := by rw [W.Badd, W.Bself, Bool.xor_false]
        simp only [φ, e1, e2, sgn, W.charge, qf]
        cases silentTo W fs x <;> cases hB : W.B x f <;> cases W.q x <;> simp
      have zero : S.T φ = 0 := by
        have h := S.shift φ f
        have e : (fun x => φ (W.add x f)) = fun x => - φ x := funext flip
        rw [e, T_neg] at h; omega
      have split : (fun x => if silentTo W fs x then sgn W x else 0) = fun x => (if silentTo W (f :: fs) x then sgn W x else 0) + φ x := by
        funext x
        have c : silentTo W (f :: fs) x = (!(W.B x f) && silentTo W fs x) := by unfold silentTo; rw [List.all_cons]
        show (if silentTo W fs x then sgn W x else 0) =
          (if silentTo W (f :: fs) x then sgn W x else 0) + (if silentTo W fs x && W.B x f then sgn W x else 0)
        rw [c]; cases silentTo W fs x <;> cases W.B x f <;> simp
      rw [split, S.add, zero] at ih; omega

/-- **An odd world can never be known away.** Hold any facts at all. There is still a word that acts and is silent to every one of
them. By step 70 it belongs to a whole witness, and when no more facts can be added, that witness is all there is. -/
theorem odd_world_keeps_a_witness {W : Wd} (h : Built W true) (fs : List W.V) (hr : ∀ f ∈ fs, W.q f = false)
    (hs : ∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false) : ∃ x, W.q x = true ∧ ∀ f ∈ fs, W.B x f = false := by
  obtain ⟨S, hneg, _⟩ := sum_exists h
  have total := sum_over_what_is_left S fs hr hs
  apply Classical.byContradiction; intro no
  have : 0 ≤ S.T (fun x => if silentTo W fs x then sgn W x else 0) := by
    apply S.nonneg; intro x
    cases hx : silentTo W fs x
    · simp
    · have : W.q x = false := by
        cases hq : W.q x
        · rfl
        · exact absurd ⟨x, hq, fun f hf => by have := List.all_eq_true.mp hx f hf; simpa using this⟩ no
      simp [sgn, this]
  rw [total] at this; have := hneg rfl; omega

/-- Words that follow from the facts held. -/
inductive Span (W : Wd) (fs : List W.V) : W.V → Prop
  | nothing : Span W fs W.z
  | fact {f x} : f ∈ fs → Span W fs x → Span W fs (W.add f x)

theorem span_is_silent (W : Wd) (fs : List W.V) (y : W.V) (hy : ∀ f ∈ fs, W.B y f = false) {x : W.V} (h : Span W fs x) :
    W.B x y = false := by
  induction h with
  | nothing =>
      have h := W.Badd y y y; rw [W.self] at h; rw [h, W.Bself]; rfl
  | fact hf _ ih => rw [W.Badd, ih, W.Bsymm, hy _ hf]; rfl

/-- No more facts can be added: whatever can be read and is silent to every fact already follows from them. -/
def Full (W : Wd) (fs : List W.V) : Prop := ∀ x, W.q x = false → (∀ f ∈ fs, W.B x f = false) → Span W fs x

theorem silent_iff {W : Wd} {fs : List W.V} {x : W.V} : silentTo W fs x = true ↔ ∀ f ∈ fs, W.B x f = false := by
  unfold silentTo; rw [List.all_eq_true]; constructor
  · intro h f hf; simpa using h f hf
  · intro h f hf; simp [h f hf]

/-- The words silent to all facts add up to the sum of the world, and adding a silent word a only reorders them. -/
theorem twice_the_sum {W : Wd} (S : Sum W) (fs : List W.V) (hr : ∀ f ∈ fs, W.q f = false) (hs : ∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false)
    (a : W.V) : S.T (fun x => (if silentTo W fs x then sgn W x else 0) + (if silentTo W fs (W.add x a) then sgn W (W.add x a) else 0))
      = 2 * S.T (sgn W) := by
  rw [S.add, S.shift (fun x => if silentTo W fs x then sgn W x else 0) a, sum_over_what_is_left S fs hr hs]; omega

/-- **An even world leaves nothing.** When no more facts can be added, no acting word is silent to all of them. -/
theorem even_world_leaves_nothing {W : Wd} (h : Built W false) (fs : List W.V) (hr : ∀ f ∈ fs, W.q f = false)
    (hs : ∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false) (full : Full W fs) : ∀ a, (∀ f ∈ fs, W.B a f = false) → W.q a = false := by
  obtain ⟨S, _, hpos⟩ := sum_exists h
  intro a ha
  cases qa : W.q a
  · rfl
  · exfalso
    have two := twice_the_sum S fs hr hs a
    have le : 0 ≤ S.T (fun x => - ((if silentTo W fs x then sgn W x else 0) + (if silentTo W fs (W.add x a) then sgn W (W.add x a) else 0))) := by
      apply S.nonneg; intro x
      have e : silentTo W fs (W.add x a) = silentTo W fs x := silent_shift W a x fs ha
      rw [e]
      cases hx : silentTo W fs x
      · simp
      · cases qx : W.q x
        · have sp := full x qx (silent_iff.mp hx)
          have B0 := span_is_silent W fs a ha sp
          simp [sgn, W.charge, qx, qa, B0]
        · simp only [sgn, qx, if_true]; split <;> simp
    rw [T_neg, two] at le; have := hpos rfl; omega

/-- **An odd world leaves exactly one witness.** When no more facts can be added there are two acting words a and b, silent to every
fact and other to each other, and every word silent to all facts is nothing, a, b or a + b, up to what follows from the facts. -/
theorem odd_world_leaves_one_witness {W : Wd} (h : Built W true) (fs : List W.V) (hr : ∀ f ∈ fs, W.q f = false)
    (hs : ∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false) (full : Full W fs) :
    ∃ a b, W.q a = true ∧ W.q b = true ∧ W.q (W.add a b) = true ∧ W.B a b = true ∧ (∀ f ∈ fs, W.B a f = false) ∧ (∀ f ∈ fs, W.B b f = false) ∧
      ∀ x, (∀ f ∈ fs, W.B x f = false) →
        Span W fs x ∨ Span W fs (W.add x a) ∨ Span W fs (W.add x b) ∨ Span W fs (W.add x (W.add a b)) := by
  obtain ⟨S, hneg, _⟩ := sum_exists h
  obtain ⟨a, qa, ha⟩ := odd_world_keeps_a_witness h fs hr hs
  have sadd : ∀ x y, (∀ f ∈ fs, W.B x f = false) → (∀ f ∈ fs, W.B y f = false) → ∀ f ∈ fs, W.B (W.add x y) f = false :=
    fun x y hx hy f hf => by rw [W.Badd, hx f hf, hy f hf]; rfl
  have other : ∃ b, W.q b = true ∧ (∀ f ∈ fs, W.B b f = false) ∧ W.B a b = true := by
    apply Classical.byContradiction; intro no
    have two := twice_the_sum S fs hr hs a
    have ge : 0 ≤ S.T (fun x => (if silentTo W fs x then sgn W x else 0) + (if silentTo W fs (W.add x a) then sgn W (W.add x a) else 0)) := by
      apply S.nonneg; intro x
      have e : silentTo W fs (W.add x a) = silentTo W fs x := silent_shift W a x fs ha
      rw [e]
      cases hx : silentTo W fs x
      · simp
      · cases qx : W.q x
        · cases qxa : W.q (W.add x a) <;> simp [sgn, qx, qxa]
        · have B0 : W.B x a = false := by
            cases hB : W.B x a
            · rfl
            · exact absurd ⟨x, qx, silent_iff.mp hx, by rw [W.Bsymm]; exact hB⟩ no
          simp [sgn, W.charge, qx, qa, B0]
    rw [two] at ge; have := hneg rfl; omega
  obtain ⟨b, qb, hb, ab⟩ := other
  have qab : W.q (W.add a b) = true := by rw [W.charge, qa, qb, ab]; rfl
  refine ⟨a, b, qa, qb, qab, ab, ha, hb, fun x hx => ?_⟩
  cases qx : W.q x
  · exact Or.inl (full x qx hx)
  · cases xa : W.B x a
    · exact Or.inr (Or.inl (full _ (by rw [W.charge, qx, qa, xa]; rfl) (sadd x a hx ha)))
    · cases xb : W.B x b
      · exact Or.inr (Or.inr (Or.inl (full _ (by rw [W.charge, qx, qb, xb]; rfl) (sadd x b hx hb))))
      · refine Or.inr (Or.inr (Or.inr (full _ ?_ (sadd x _ hx (sadd a b ha hb)))))
        have : W.B x (W.add a b) = false := by rw [W.Bsymm, W.Badd, W.Bsymm a x, W.Bsymm b x, xa, xb]; rfl
        rw [W.charge, qx, qab, this]; rfl

/-- **Step 72, closed.** Let f and the facts fs be a full set of an even world, and let f go. If g and h could each fill the gap (they can
be read, are silent to fs, and are other to f), they are the same up to what follows from the facts. So at most one new fact fits. -/
theorem closed_gap_has_one_new_fact {W : Wd} (hW : Built W false) (f : W.V) (fs : List W.V) (hr : ∀ x ∈ f :: fs, W.q x = false)
    (hs : ∀ x ∈ f :: fs, ∀ y ∈ f :: fs, W.B x y = false) (full : Full W (f :: fs)) (g h : W.V) (qg : W.q g = false) (qh : W.q h = false)
    (sg : ∀ x ∈ fs, W.B g x = false) (sh : ∀ x ∈ fs, W.B h x = false) (gf : W.B g f = true) (hf : W.B h f = true) :
    Span W (f :: fs) (W.add g h) := by
  have silent2 : ∀ x ∈ f :: fs, W.B (W.add g h) x = false := by
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · rw [e, W.Badd, gf, hf]; rfl
    · rw [W.Badd, sg x e, sh x e]; rfl
  cases gh : W.B g h
  · exact full _ (by rw [W.charge, qg, qh, gh]; rfl) silent2
  · exfalso
    have qf := hr f (List.mem_cons_self _ _)
    have act := even_world_leaves_nothing hW (f :: fs) hr hs full (W.add (W.add g h) f) (by
      intro x hx
      rw [W.Badd, silent2 x hx, hs f (List.mem_cons_self _ _) x hx]; rfl)
    have B0 : W.B (W.add g h) f = false := silent2 f (List.mem_cons_self _ _)
    rw [W.charge, W.charge, qg, qh, gh, qf, B0] at act; cases act

/-! ## No hand counts left: gaps, pickers and the number of facts. -/
/-- In a built world nothing but "nothing" is silent to everything. -/
theorem built_nothing_hidden {W : Wd} {p : Bool} (h : Built W p) : ∀ x, (∀ y, W.B x y = false) → x = W.z := by
  induction h with
  | one => rintro ⟨a, b⟩ h; have h1 := h (true, false); have h2 := h (false, true); cases a <;> cases b <;> simp_all [pair]
  | @disclose W p _ c ih =>
      rintro ⟨v, a, b⟩ h
      have hv : v = W.z := ih v (fun y => by have := h (y, false, false); simpa [ext] using this)
      have ha := h (W.z, false, true); have hb := h (W.z, true, false)
      subst hv; cases a <;> cases b <;> simp_all [ext, W.Bself]
  | @witness W p _ ih =>
      rintro ⟨v, a, b⟩ h
      have hv : v = W.z := ih v (fun y => by have := h (y, false, false); simpa [fresh] using this)
      have ha := h (W.z, false, true); have hb := h (W.z, true, false)
      subst hv; cases a <;> cases b <;> simp_all [fresh, W.Bself]

theorem BaddR (W : Wd) (x y w : W.V) : W.B w (W.add x y) = xor (W.B w x) (W.B w y) := by
  rw [W.Bsymm, W.Badd, W.Bsymm x, W.Bsymm y]

/-- **Double silence.** If every word that is silent to all the facts is silent to x as well, then x follows from the facts. -/
theorem double_silence (W : Wd) (hid : ∀ x, (∀ y, W.B x y = false) → x = W.z) : ∀ (fs : List W.V) (x : W.V),
    (∀ y, (∀ f ∈ fs, W.B f y = false) → W.B x y = false) → Span W fs x
  | [], x, h => by rw [hid x (fun y => h y (fun _ hf => absurd hf (List.not_mem_nil _)))]; exact .nothing
  | f :: fs, x, h => by
      have weaken : ∀ {u}, Span W fs u → Span W (f :: fs) u := by
        intro u hu; induction hu with
        | nothing => exact .nothing
        | fact hf _ ih => exact .fact (List.mem_cons_of_mem _ hf) ih
      by_cases all : ∀ y, (∀ g ∈ fs, W.B g y = false) → W.B x y = false
      · exact weaken (double_silence W hid fs x all)
      · have ⟨y0, hy0⟩ := Classical.not_forall.mp all
        have ⟨s0, b0⟩ := Classical.not_imp.mp hy0
        have xy0 : W.B x y0 = true := by simpa using b0
        have fy0 : W.B f y0 = true := by
          cases hf : W.B f y0
          · have := h y0 (fun g hg => by
              rcases List.mem_cons.mp hg with e | e
              · rw [e]; exact hf
              · exact s0 g e)
            rw [xy0] at this; cases this
          · rfl
        have r := double_silence W hid fs (W.add f x) (fun y hy => by
          rw [W.Badd]
          cases hfy : W.B f y
          · have := h y (fun g hg => by
              rcases List.mem_cons.mp hg with e | e
              · rw [e]; exact hfy
              · exact hy g e)
            rw [this]; rfl
          · have := h (W.add y y0) (fun g hg => by
              rcases List.mem_cons.mp hg with e | e
              · rw [e, BaddR, hfy, fy0]; rfl
              · rw [BaddR, hy g e, s0 g e]; rfl)
            rw [BaddR, xy0] at this; cases hxy : W.B x y <;> simp_all)
        have := Span.fact (W := W) (fs := f :: fs) (List.mem_cons_self _ _) (weaken r)
        rwa [← W.assoc, W.self, W.zadd] at this

/-- **Every independent fact has a word that picks it out** (used in step 76): other to it, silent to the rest. It can be chosen
readable. So letting that fact go always leaves something new to put in the gap (step 72). -/
theorem gap_always_has_a_new_fact {W : Wd} {p : Bool} (hW : Built W p) (f : W.V) (fs : List W.V) (qf : W.q f = false)
    (sf : ∀ x ∈ fs, W.B f x = false) (ind : ¬ Span W fs f) :
    ∃ g, W.q g = false ∧ (∀ x ∈ fs, W.B g x = false) ∧ W.B g f = true := by
  have : ∃ h, (∀ x ∈ fs, W.B x h = false) ∧ W.B f h = true := by
    apply Classical.byContradiction; intro no
    apply ind; apply double_silence W (built_nothing_hidden hW)
    intro y hy; cases hB : W.B f y
    · rfl
    · exact absurd ⟨y, hy, hB⟩ no
  obtain ⟨h, hs, hf⟩ := this
  cases qh : W.q h
  · exact ⟨h, qh, fun x hx => by rw [W.Bsymm]; exact hs x hx, by rw [W.Bsymm]; exact hf⟩
  · refine ⟨W.add h f, by rw [W.charge, qh, qf, W.Bsymm, hf]; rfl, fun x hx => ?_, ?_⟩
    · rw [W.Badd, W.Bsymm h, hs x hx, sf x hx]; rfl
    · rw [W.Badd, W.Bsymm h, hf, W.Bself]; rfl

/-- **Step 72, open: there are four new facts.** Let g be one new filler for the gap left by f, and let a and b be the witness that is
left, with representatives chosen other to g. Then g, g + a, g + b and g + a + b + f all fill the gap, and they are other to each other. -/
theorem open_gap_has_four (W : Wd) (f g a b : W.V) (K : W.V → Prop) (qf : W.q f = false) (qg : W.q g = false) (qa : W.q a = true) (qb : W.q b = true)
    (gf : W.B g f = true) (ab : W.B a b = true) (af : W.B a f = false) (bf : W.B b f = false) (ag : W.B a g = true) (bg : W.B b g = true)
    (sg : ∀ x, K x → W.B g x = false) (sa : ∀ x, K x → W.B a x = false) (sb : ∀ x, K x → W.B b x = false) (sf : ∀ x, K x → W.B f x = false) :
    let c := W.add (W.add a b) f
    (W.q (W.add g a) = false ∧ W.q (W.add g b) = false ∧ W.q (W.add g c) = false) ∧
    (∀ x, K x → W.B (W.add g a) x = false ∧ W.B (W.add g b) x = false ∧ W.B (W.add g c) x = false) ∧
    (W.B (W.add g a) f = true ∧ W.B (W.add g b) f = true ∧ W.B (W.add g c) f = true) ∧
    (W.B g (W.add g a) = true ∧ W.B g (W.add g b) = true ∧ W.B g (W.add g c) = true ∧ W.B (W.add g a) (W.add g b) = true ∧
      W.B (W.add g a) (W.add g c) = true ∧ W.B (W.add g b) (W.add g c) = true) := by
  intro c
  have ga : W.B g a = true := by rw [W.Bsymm]; exact ag
  have gb : W.B g b = true := by rw [W.Bsymm]; exact bg
  have fa : W.B f a = false := by rw [W.Bsymm]; exact af
  have fb : W.B f b = false := by rw [W.Bsymm]; exact bf
  have fg : W.B f g = true := by rw [W.Bsymm]; exact gf
  have ba : W.B b a = true := by rw [W.Bsymm]; exact ab
  refine ⟨⟨?_, ?_, ?_⟩, fun x hx => ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [c, W.charge, W.Badd, BaddR, W.Bself, qf, qg, qa, qb, gf, ab, af, bf, ag, bg, ga, gb, fa, fb, fg, ba] <;>
    simp [sg x hx, sa x hx, sb x hx, sf x hx]
/-- Such representatives always exist: if a is silent to g, then a + f is other to g, and it is the same meaning of the witness left. -/
theorem representative (W : Wd) (f g a : W.V) (gf : W.B g f = true) (qf : W.q f = false) (qa : W.q a = true) (af : W.B a f = false)
    (ag : W.B a g = false) : W.q (W.add a f) = true ∧ W.B (W.add a f) g = true := by
  refine ⟨by rw [W.charge, qa, qf, af]; rfl, by rw [W.Badd, ag, W.Bsymm, gf]; rfl⟩

/-- **Step 72, open: there are no others.** Let f and the facts fs be a full set of an odd world, let a, b be the witness that is left, and
let g fill the gap left by f. Then every filler h is g, g + a, g + b or g + a + b, up to what follows from the facts. -/
theorem open_gap_has_no_fifth {W : Wd} (hW : Built W true) (f : W.V) (fs : List W.V) (hr : ∀ x ∈ f :: fs, W.q x = false)
    (hs : ∀ x ∈ f :: fs, ∀ y ∈ f :: fs, W.B x y = false) (full : Full W (f :: fs)) :
    ∃ a b, W.q a = true ∧ W.q b = true ∧ W.q (W.add a b) = true ∧ W.B a b = true ∧ (∀ x ∈ f :: fs, W.B a x = false) ∧ (∀ x ∈ f :: fs, W.B b x = false) ∧
      ∀ g h, (∀ x ∈ fs, W.B g x = false) → (∀ x ∈ fs, W.B h x = false) → W.B g f = true → W.B h f = true →
        Span W (f :: fs) (W.add g h) ∨ Span W (f :: fs) (W.add (W.add g h) a) ∨ Span W (f :: fs) (W.add (W.add g h) b) ∨
          Span W (f :: fs) (W.add (W.add g h) (W.add a b)) := by
  obtain ⟨a, b, qa, qb, qab, ab, sa, sb, cover⟩ := odd_world_leaves_one_witness hW (f :: fs) hr hs full
  refine ⟨a, b, qa, qb, qab, ab, sa, sb, fun g h sg sh gf hf => cover _ ?_⟩
  intro x hx
  rcases List.mem_cons.mp hx with e | e
  · rw [e, W.Badd, gf, hf]; rfl
  · rw [W.Badd, sg x e, sh x e]; rfl

/-! ### The exact number of facts. -/
/-- As `Built`, and counting: m = witnesses + disclosures. -/
inductive BuiltN : Wd → Bool → Nat → Prop
  | one : BuiltN pair true 1
  | disclose {W p m} (h : BuiltN W p m) (c : Bool) : BuiltN (ext W c) p (m + 1)
  | witness {W p m} (h : BuiltN W p m) : BuiltN (fresh W) (!p) (m + 1)
theorem BuiltN.built {W p m} (h : BuiltN W p m) : Built W p := by
  induction h with
  | one => exact .one
  | disclose _ c ih => exact .disclose ih c
  | witness _ ih => exact .witness ih

noncomputable def ind {V : Type} (P : V → Prop) (x : V) : Int := @ite Int (P x) (Classical.propDecidable _) 1 0
theorem ind_yes {V : Type} {P : V → Prop} {x : V} (h : P x) : ind P x = 1 := by unfold ind; exact if_pos h
theorem ind_no {V : Type} {P : V → Prop} {x : V} (h : ¬ P x) : ind P x = 0 := by unfold ind; exact if_neg h

theorem pt_yes {V : Type} {z y : V} (h : y = z) : ind (fun x => x = z) y = 1 := ind_yes (P := fun x => x = z) h
theorem pt_no {V : Type} {z y : V} (h : ¬ y = z) : ind (fun x => x = z) y = 0 := ind_no (P := fun x => x = z) h

/-- The sum over any world, exactly: −2^m for an odd number of witnesses, 2^m for an even number. And one word counts as one. -/
theorem sum_exact {W : Wd} {p : Bool} {m : Nat} (h : BuiltN W p m) :
    ∃ S : Sum W, S.T (sgn W) = (if p then -(2 ^ m : Int) else 2 ^ m) ∧ S.T (ind fun x => x = W.z) = 1 := by
  have pw : ∀ k : Nat, (2 : Int) ^ (k + 1) = 2 * 2 ^ k := fun k => by rw [Int.pow_succ, Int.mul_comm]
  induction h with
  | one =>
      refine ⟨⟨fun f => f (false, false) + f (true, false) + f (false, true) + f (true, true), fun f g => by simp only []; omega, ?_, ?_⟩, ?_, ?_⟩
      · rintro f ⟨a, b⟩; cases a <;> cases b <;> simp [pair] <;> omega
      · intro f h; have := h (false, false); have := h (true, false); have := h (false, true); have := h (true, true); simp only []; omega
      · decide
      · show ind _ (false, false) + ind _ (true, false) + ind _ (false, true) + ind _ (true, true) = (1 : Int)
        rw [pt_yes (V := pair.V) (z := pair.z) (y := (false, false)) rfl, pt_no (V := pair.V) (z := pair.z) (y := (true, false)) (by simp [pair]),
          pt_no (V := pair.V) (z := pair.z) (y := (false, true)) (by simp [pair]), pt_no (V := pair.V) (z := pair.z) (y := (true, true)) (by simp [pair])]; rfl
  | @disclose W p m h c ih =>
      obtain ⟨S, h1, h2⟩ := ih
      have key : sum4 S.T (sgn (ext W c)) = 2 * S.T (sgn W) := by
        unfold sum4
        have e0 : (fun v => sgn (ext W c) (v, false, false)) = sgn W := by funext v; simp [sgn, ext]
        have e1 : (fun v => sgn (ext W c) (v, true, false)) = sgn W := by funext v; simp [sgn, ext]
        cases c
        · have e2 : (fun v => sgn (ext W false) (v, false, true)) = sgn W := by funext v; simp [sgn, ext]
          have e3 : (fun v => sgn (ext W false) (v, true, true)) = fun v => - sgn W v := by
            funext v; cases k : W.q v <;> simp [sgn, ext, k]
          rw [e0, e1, e2, e3, T_neg]; omega
        · have e2 : (fun v => sgn (ext W true) (v, false, true)) = fun v => - sgn W v := by
            funext v; cases k : W.q v <;> simp [sgn, ext, k]
          have e3 : (fun v => sgn (ext W true) (v, true, true)) = sgn W := by funext v; simp [sgn, ext]
          rw [e0, e1, e2, e3, T_neg]; omega
      refine ⟨⟨sum4 S.T, ?_, ?_, ?_⟩, ?_, ?_⟩
      · intro f g; simp only [sum4, S.add]; omega
      · rintro f ⟨t, a, b⟩
        cases a <;> cases b <;> simp only [sum4, ext, Bool.false_xor, Bool.true_xor, Bool.not_false, Bool.not_true, Bool.xor_false, Bool.xor_true] <;>
          rw [S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _))] <;> omega
      · intro f h
        have := S.nonneg _ (fun v => h (v, false, false)); have := S.nonneg _ (fun v => h (v, true, false))
        have := S.nonneg _ (fun v => h (v, false, true)); have := S.nonneg _ (fun v => h (v, true, true))
        simp only [sum4]; omega
      · show sum4 S.T (sgn (ext W c)) = _; rw [key, h1, pw]; cases p <;> simp <;> omega
      · show sum4 S.T _ = 1
        unfold sum4
        have e0 : (fun v => ind (fun x => x = (ext W c).z) (v, false, false)) = ind fun x => x = W.z := by
          funext v; by_cases hv : v = W.z
          · rw [pt_yes hv, pt_yes (by rw [hv]; rfl)]
          · rw [pt_no hv, pt_no (fun h => hv (congrArg (fun t => t.1) h))]
        have e1 : ∀ a b, (a, b) ≠ (false, false) → (fun v => ind (fun x => x = (ext W c).z) (v, a, b)) = fun _ => 0 := by
          intro a b hab; funext v; exact pt_no (fun h => hab (congrArg (fun t => t.2) h))
        rw [e0, e1 true false (by decide), e1 false true (by decide), e1 true true (by decide), T_zero, h2]; rfl
  | @witness W p m h ih =>
      obtain ⟨S, h1, h2⟩ := ih
      have key : sum4 S.T (sgn (fresh W)) = -2 * S.T (sgn W) := by
        unfold sum4
        have e0 : (fun v => sgn (fresh W) (v, false, false)) = sgn W := by funext v; simp [sgn, fresh]
        have e1 : (fun v => sgn (fresh W) (v, true, false)) = fun v => - sgn W v := by funext v; cases k : W.q v <;> simp [sgn, fresh, k]
        have e2 : (fun v => sgn (fresh W) (v, false, true)) = fun v => - sgn W v := by funext v; cases k : W.q v <;> simp [sgn, fresh, k]
        have e3 : (fun v => sgn (fresh W) (v, true, true)) = fun v => - sgn W v := by funext v; cases k : W.q v <;> simp [sgn, fresh, k]
        rw [e0, e1, e2, e3, T_neg]; omega
      refine ⟨⟨sum4 S.T, ?_, ?_, ?_⟩, ?_, ?_⟩
      · intro f g; simp only [sum4, S.add]; omega
      · rintro f ⟨t, a, b⟩
        cases a <;> cases b <;> simp only [sum4, fresh, Bool.false_xor, Bool.true_xor, Bool.not_false, Bool.not_true, Bool.xor_false, Bool.xor_true] <;>
          rw [S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _)), S.shift (fun v => f (v, _, _))] <;> omega
      · intro f h
        have := S.nonneg _ (fun v => h (v, false, false)); have := S.nonneg _ (fun v => h (v, true, false))
        have := S.nonneg _ (fun v => h (v, false, true)); have := S.nonneg _ (fun v => h (v, true, true))
        simp only [sum4]; omega
      · show sum4 S.T (sgn (fresh W)) = _; rw [key, h1, pw]; cases p <;> simp <;> omega
      · show sum4 S.T _ = 1
        unfold sum4
        have e0 : (fun v => ind (fun x => x = (fresh W).z) (v, false, false)) = ind fun x => x = W.z := by
          funext v; by_cases hv : v = W.z
          · rw [pt_yes hv, pt_yes (by rw [hv]; rfl)]
          · rw [pt_no hv, pt_no (fun h => hv (congrArg (fun t => t.1) h))]
        have e1 : ∀ a b, (a, b) ≠ (false, false) → (fun v => ind (fun x => x = (fresh W).z) (v, a, b)) = fun _ => 0 := by
          intro a b hab; funext v; exact pt_no (fun h => hab (congrArg (fun t => t.2) h))
        rw [e0, e1 true false (by decide), e1 false true (by decide), e1 true true (by decide), T_zero, h2]; rfl

/-- Independent facts: none follows from the ones after it. -/
inductive Indep (W : Wd) : List W.V → Prop
  | nil : Indep W []
  | cons {f fs} : ¬ Span W fs f → Indep W fs → Indep W (f :: fs)

theorem span_cons (W : Wd) (f : W.V) (fs : List W.V) (x : W.V) : Span W (f :: fs) x ↔ Span W fs x ∨ Span W fs (W.add x f) := by
  have weaken : ∀ {u}, Span W fs u → Span W (f :: fs) u := by
    intro u hu; induction hu with
    | nothing => exact .nothing
    | fact hf _ ih => exact .fact (List.mem_cons_of_mem _ hf) ih
  constructor
  · intro h; induction h with
    | nothing => exact Or.inl .nothing
    | @fact g x hg _ ih =>
        rcases List.mem_cons.mp hg with e | e
        · subst e; rcases ih with h | h
          · right; rwa [W.comm g x, W.assoc, W.self, W.comm, W.zadd]
          · left; rwa [W.comm]
        · rcases ih with h | h
          · left; exact .fact e h
          · right; rw [W.assoc]; exact .fact e h
  · rintro (h | h)
    · exact weaken h
    · have := Span.fact (W := W) (fs := f :: fs) (List.mem_cons_self _ _) (weaken h)
      rwa [W.comm x f, ← W.assoc, W.self, W.zadd] at this

theorem span_add (W : Wd) (fs : List W.V) {x y : W.V} (hx : Span W fs x) (hy : Span W fs y) : Span W fs (W.add x y) := by
  induction hx with
  | nothing => rwa [W.zadd]
  | fact hf _ ih => rw [W.assoc]; exact .fact hf ih

theorem span_can_be_read (W : Wd) (fs : List W.V) (hr : ∀ f ∈ fs, W.q f = false) (hs : ∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false) {x : W.V}
    (h : Span W fs x) : W.q x = false := by
  induction h with
  | nothing =>
      have h := W.charge W.z W.z; rw [W.self, W.Bself] at h; cases k : W.q W.z <;> rw [k] at h <;> simp at h ⊢
  | @fact f x hf hx ih =>
      have : W.B x f = false := span_is_silent W fs f (hs f hf) hx
      rw [W.charge, hr f hf, ih, W.Bsymm, this]; rfl

/-- s independent facts give 2^s words that follow from them. -/
theorem size_of_span {W : Wd} (S : Sum W) (one : S.T (ind fun x => x = W.z) = 1) : ∀ {fs : List W.V}, Indep W fs →
    S.T (ind (Span W fs)) = 2 ^ fs.length := by
  intro fs h; induction h with
  | nil =>
      have : ind (Span W []) = ind fun x => x = W.z := by
        funext x; by_cases hx : x = W.z
        · rw [pt_yes hx, ind_yes (by rw [hx]; exact .nothing)]
        · rw [pt_no hx, ind_no]; intro h; cases h with
          | nothing => exact hx rfl
          | fact hf _ => cases hf
      rw [this, one]; rfl
  | @cons f fs hf _ ih =>
      have : ind (Span W (f :: fs)) = fun x => ind (Span W fs) x + ind (Span W fs) (W.add x f) := by
        funext x
        by_cases h1 : Span W fs x <;> by_cases h2 : Span W fs (W.add x f)
        · exfalso; apply hf; have := span_add W fs h1 h2; rwa [← W.assoc, W.self, W.zadd] at this
        · rw [ind_yes h1, ind_no h2, ind_yes ((span_cons W f fs x).mpr (Or.inl h1))]; rfl
        · rw [ind_no h1, ind_yes h2, ind_yes ((span_cons W f fs x).mpr (Or.inr h2))]; rfl
        · rw [ind_no h1, ind_no h2, ind_no (fun h => by rcases (span_cons W f fs x).mp h with h | h; exact h1 h; exact h2 h)]; rfl
      rw [this, S.add, S.shift, ih, List.length_cons, Int.pow_succ]; omega

/-- **The number of facts, exactly.** In a world with m witnesses and disclosures in all, every full set of independent facts has m
facts when the number of witnesses is even, and m − 1 when it is odd. -/
theorem number_of_facts_exact {W : Wd} {p : Bool} {m : Nat} (h : BuiltN W p m) (fs : List W.V) (ind' : Indep W fs)
    (hr : ∀ f ∈ fs, W.q f = false) (hs : ∀ f ∈ fs, ∀ g ∈ fs, W.B f g = false) (full : Full W fs) :
    fs.length + (if p then 1 else 0) = m := by
  obtain ⟨S, total, one⟩ := sum_exact h
  have left := sum_over_what_is_left S fs hr hs
  have size := size_of_span S one ind'
  have spanSilent : ∀ {x}, Span W fs x → ∀ f ∈ fs, W.B x f = false := fun hx f hf => span_is_silent W fs f (hs f hf) hx
  have inj : ∀ a b : Nat, (2 : Int) ^ a = 2 ^ b → a = b := by
    intro a b hab
    have : (2 : Nat) ^ a = 2 ^ b := by exact_mod_cast hab
    rcases Nat.lt_trichotomy a b with g | g | g
    · have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).2 g; omega
    · exact g
    · have := (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).2 g; omega
  cases p
  · have e : (fun x => if silentTo W fs x then sgn W x else 0) = ind (Span W fs) := by
      funext x; by_cases hx : Span W fs x
      · rw [ind_yes hx, if_pos (silent_iff.mpr (spanSilent hx))]; simp [sgn, span_can_be_read W fs hr hs hx]
      · rw [ind_no hx]; split
        · rename_i hsil; exact absurd (full x (even_world_leaves_nothing h.built fs hr hs full x (silent_iff.mp hsil)) (silent_iff.mp hsil)) hx
        · rfl
    rw [e, size, total] at left
    simpa using inj _ _ (by simpa using left)
  · obtain ⟨a, b, qa, qb, qab, ab, sa, sb, cover⟩ := odd_world_leaves_one_witness h.built fs hr hs full
    have rd : ∀ {x}, Span W fs x → W.q x = false := fun hx => span_can_be_read W fs hr hs hx
    have nospan : ∀ {u v}, W.q (W.add u v) = true → Span W fs u → Span W fs v → False := fun hq hu hv => by
      have := rd (span_add W fs hu hv); rw [hq] at this; cases this
    have cab : ∀ x y, W.add (W.add x a) (W.add x y) = W.add a y := fun x y => by
      rw [W.comm x a, W.assoc, ← W.assoc x x, W.self, W.zadd]
    have cb : ∀ x y, W.add (W.add x b) (W.add x y) = W.add b y := fun x y => by
      rw [W.comm x b, W.assoc, ← W.assoc x x, W.self, W.zadd]
    have x0 : ∀ x y, W.add x (W.add x y) = y := fun x y => by rw [← W.assoc, W.self, W.zadd]
    have e : (fun x => if silentTo W fs x then sgn W x else 0) = fun x =>
        ((ind (Span W fs) x + - ind (Span W fs) (W.add x a)) + (- ind (Span W fs) (W.add x b) + - ind (Span W fs) (W.add x (W.add a b)))) := by
      funext x
      have n1 : Span W fs x → ¬ Span W fs (W.add x a) := fun h k => nospan (by rw [x0]; exact qa) h k
      have n2 : Span W fs x → ¬ Span W fs (W.add x b) := fun h k => nospan (by rw [x0]; exact qb) h k
      have n3 : Span W fs x → ¬ Span W fs (W.add x (W.add a b)) := fun h k => nospan (by rw [x0]; exact qab) h k
      have n4 : Span W fs (W.add x a) → ¬ Span W fs (W.add x b) := fun h k => nospan (by rw [cab]; exact qab) h k
      have n5 : Span W fs (W.add x a) → ¬ Span W fs (W.add x (W.add a b)) := fun h k =>
        nospan (by rw [cab, x0]; exact qb) h k
      have n6 : Span W fs (W.add x b) → ¬ Span W fs (W.add x (W.add a b)) := fun h k =>
        nospan (by rw [cb, W.comm a b, x0]; exact qa) h k
      have back : ∀ y, (∀ f ∈ fs, W.B y f = false) → Span W fs (W.add x y) → silentTo W fs x = true := by
        intro y hy hxy; apply silent_iff.mpr; intro f hf
        have := spanSilent hxy f hf; rw [W.Badd, hy f hf, Bool.xor_false] at this; exact this
      have qof : ∀ y, W.q y = true → (∀ f ∈ fs, W.B y f = false) → Span W fs (W.add x y) → W.q x = true := by
        intro y qy sy hxy
        have r := rd hxy
        have b0 : W.B (W.add x y) y = false := span_is_silent W fs y sy hxy
        rw [W.Badd, W.Bself, Bool.xor_false] at b0
        rw [W.charge, qy, b0] at r; cases hq : W.q x
        · rw [hq] at r; cases r
        · rfl
      have sab : ∀ f ∈ fs, W.B (W.add a b) f = false := fun f hf => by rw [W.Badd, sa f hf, sb f hf]; rfl
      by_cases h0 : Span W fs x
      · rw [if_pos (silent_iff.mpr (spanSilent h0)), ind_yes h0, ind_no (n1 h0), ind_no (n2 h0), ind_no (n3 h0)]
        simp [sgn, rd h0]
      · by_cases h1 : Span W fs (W.add x a)
        · rw [if_pos (back a sa h1), ind_no h0, ind_yes h1, ind_no (n4 h1), ind_no (n5 h1)]; simp [sgn, qof a qa sa h1]
        · by_cases h2 : Span W fs (W.add x b)
          · rw [if_pos (back b sb h2), ind_no h0, ind_no h1, ind_yes h2, ind_no (n6 h2)]; simp [sgn, qof b qb sb h2]
          · by_cases h3 : Span W fs (W.add x (W.add a b))
            · rw [if_pos (back _ sab h3), ind_no h0, ind_no h1, ind_no h2, ind_yes h3]; simp [sgn, qof _ qab sab h3]
            · rw [ind_no h0, ind_no h1, ind_no h2, ind_no h3]; split
              · rename_i hsil; rcases cover x (silent_iff.mp hsil) with h | h | h | h
                · exact absurd h h0
                · exact absurd h h1
                · exact absurd h h2
                · exact absurd h h3
              · rfl
    rw [e, S.add, S.add, S.add, T_neg, T_neg, T_neg, S.shift, S.shift, S.shift, size, total] at left
    simp only [if_true] at left ⊢
    apply inj; rw [Int.pow_succ]; omega

/-! ### Step 72: the least number of acts. -/
/-- The turn by a. -/
def turnBy (W : Wd) (a x : W.V) : W.V := if W.B x a then W.add x a else x
def Closed (W : Wd) (L : W.V → Prop) : Prop := ∀ x y, L x → L y → L (W.add x y)
def after1 (W : Wd) (a : W.V) (L : W.V → Prop) : W.V → Prop := fun x => ∃ y, L y ∧ x = turnBy W a y

theorem turn_keeps_sums (W : Wd) (a x y : W.V) : turnBy W a (W.add x y) = W.add (turnBy W a x) (turnBy W a y) := by
  have mv : ∀ p r s : W.V, W.add (W.add p r) s = W.add (W.add p s) r := fun p r s => by rw [W.assoc, W.comm r s, ← W.assoc]
  unfold turnBy; rw [W.Badd]
  cases W.B x a <;> cases W.B y a <;> simp
  · rw [W.assoc]
  · rw [mv]
  · rw [mv x a, W.assoc x, W.assoc y, W.self, W.comm y, W.zadd]
theorem turn_keeps_silence (W : Wd) (a y : W.V) : W.B (turnBy W a y) a = W.B y a := by
  unfold turnBy; cases h : W.B y a
  · simp [h]
  · simp [W.Badd, h, W.Bself]
theorem after1_closed (W : Wd) (a : W.V) {L : W.V → Prop} (hL : Closed W L) : Closed W (after1 W a L) := by
  rintro _ _ ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩; exact ⟨W.add x y, hL x y hx hy, (turn_keeps_sums W a x y).symm⟩

/-- **One act at most doubles what two sets of facts have in common.** -/
theorem one_act_at_most_doubles {W : Wd} (S : Sum W) (a : W.V) (L M : W.V → Prop) (hL : Closed W L) (hM : Closed W M) :
    S.T (ind fun x => after1 W a L x ∧ M x) ≤ 2 * S.T (ind fun x => L x ∧ M x) := by
  have quiet : ∀ x, after1 W a L x → W.B x a = false → L x := by
    rintro _ ⟨y, hy, rfl⟩ h
    rw [turn_keeps_silence] at h; unfold turnBy; rw [h]; exact hy
  have pos : ∀ (P : W.V → Prop) x, 0 ≤ ind P x := fun P x => by unfold ind; split <;> omega
  have bound : ∀ f g : W.V → Int, (∀ x, f x ≤ g x) → S.T f ≤ S.T g := by
    intro f g h
    have p := S.nonneg (fun x => g x + - f x) (fun x => by have := h x; show 0 ≤ g x + - f x; omega)
    rw [S.add, T_neg] at p; omega
  by_cases ex : ∃ h, (after1 W a L h ∧ M h) ∧ W.B h a = true
  · obtain ⟨h, ⟨hh, mh⟩, ho⟩ := ex
    have := bound (ind fun x => after1 W a L x ∧ M x) (fun x => ind (fun x => L x ∧ M x) x + ind (fun x => L x ∧ M x) (W.add x h)) (by
      intro x
      show _ ≤ ind (fun x => L x ∧ M x) x + ind (fun x => L x ∧ M x) (W.add x h)
      by_cases hx : after1 W a L x ∧ M x
      · rw [ind_yes (P := fun x => after1 W a L x ∧ M x) hx]
        cases b : W.B x a
        · rw [ind_yes (P := fun x => L x ∧ M x) ⟨quiet x hx.1 b, hx.2⟩]; have := pos (fun x => L x ∧ M x) (W.add x h); omega
        · have c : W.B (W.add x h) a = false := by rw [W.Badd, b, ho]; rfl
          rw [ind_yes (P := fun x => L x ∧ M x) (x := W.add x h) ⟨quiet _ (after1_closed W a hL _ _ hx.1 hh) c, hM _ _ hx.2 mh⟩]
          have := pos (fun x => L x ∧ M x) x; omega
      · rw [ind_no (P := fun x => after1 W a L x ∧ M x) hx]
        have := pos (fun x => L x ∧ M x) x; have := pos (fun x => L x ∧ M x) (W.add x h); omega)
    rw [S.add, S.shift] at this; omega
  · have := bound (ind fun x => after1 W a L x ∧ M x) (ind fun x => L x ∧ M x) (by
      intro x
      by_cases hx : after1 W a L x ∧ M x
      · have b : W.B x a = false := by cases b : W.B x a; rfl; exact absurd ⟨x, hx, b⟩ ex
        rw [ind_yes (P := fun x => after1 W a L x ∧ M x) hx, ind_yes (P := fun x => L x ∧ M x) ⟨quiet x hx.1 b, hx.2⟩]; omega
      · rw [ind_no (P := fun x => after1 W a L x ∧ M x) hx]; exact pos _ x)
    have p := S.nonneg (ind fun x => L x ∧ M x) (pos _)
    omega

def afterAll (W : Wd) (L : W.V → Prop) : List W.V → W.V → Prop
  | [] => L
  | a :: l => after1 W a (afterAll W L l)
/-- **The least number of acts.** If k acts turn L into M, where M has 2^s words and L and M have 2^c in common, then s ≤ c + k. So
k is at least the number of facts in which the two differ, and by `an_act_settles_one_difference` that many are enough. -/
theorem least_number_of_acts {W : Wd} (S : Sum W) (L M : W.V → Prop) (hL : Closed W L) (hM : Closed W M) (acts : List W.V)
    (reach : ∀ x, afterAll W L acts x ↔ M x) (s c : Nat) (size : S.T (ind M) = 2 ^ s) (common : S.T (ind fun x => L x ∧ M x) = 2 ^ c) :
    s ≤ c + acts.length := by
  have grow : ∀ l : List W.V, Closed W (afterAll W L l) ∧ S.T (ind fun x => afterAll W L l x ∧ M x) ≤ 2 ^ (c + l.length) := by
    intro l; induction l with
    | nil => exact ⟨hL, by simp only [afterAll, List.length_nil, Nat.add_zero]; rw [common]; exact Int.le_refl _⟩
    | cons a l ih =>
        refine ⟨after1_closed W a ih.1, ?_⟩
        have h := one_act_at_most_doubles S a (afterAll W L l) M ih.1 hM
        have p : (2 : Int) ^ (c + (a :: l).length) = 2 * 2 ^ (c + l.length) := by
          rw [List.length_cons, ← Nat.add_assoc, Int.pow_succ, Int.mul_comm]
        rw [p]; have := ih.2; simp only [afterAll]; omega
  have e : (ind fun x => afterAll W L acts x ∧ M x) = ind M := by
    funext x; by_cases hx : M x
    · rw [ind_yes hx, ind_yes (P := fun x => afterAll W L acts x ∧ M x) ⟨(reach x).mpr hx, hx⟩]
    · rw [ind_no hx, ind_no (P := fun x => afterAll W L acts x ∧ M x) (fun h => hx h.2)]
  have h := (grow acts).2
  rw [e, size] at h
  have h' : (2 : Nat) ^ s ≤ 2 ^ (c + acts.length) := by exact_mod_cast h
  exact (Nat.pow_le_pow_iff_right (by decide)).mp h'
end NeverKnownAway
#print axioms NeverKnownAway.sum_exists
#print axioms NeverKnownAway.sum_over_what_is_left
#print axioms NeverKnownAway.odd_world_keeps_a_witness
#print axioms NeverKnownAway.even_world_leaves_nothing
#print axioms NeverKnownAway.odd_world_leaves_one_witness
#print axioms NeverKnownAway.closed_gap_has_one_new_fact
#print axioms NeverKnownAway.built_nothing_hidden
#print axioms NeverKnownAway.double_silence
#print axioms NeverKnownAway.gap_always_has_a_new_fact
#print axioms NeverKnownAway.open_gap_has_four
#print axioms NeverKnownAway.representative
#print axioms NeverKnownAway.sum_exact
#print axioms NeverKnownAway.size_of_span
#print axioms NeverKnownAway.number_of_facts_exact
#print axioms NeverKnownAway.open_gap_has_no_fifth
#print axioms NeverKnownAway.one_act_at_most_doubles
#print axioms NeverKnownAway.least_number_of_acts
