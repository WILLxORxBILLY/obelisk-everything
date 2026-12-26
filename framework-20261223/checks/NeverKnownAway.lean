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
end NeverKnownAway
#print axioms NeverKnownAway.sum_exists
#print axioms NeverKnownAway.sum_over_what_is_left
#print axioms NeverKnownAway.odd_world_keeps_a_witness
#print axioms NeverKnownAway.even_world_leaves_nothing
#print axioms NeverKnownAway.odd_world_leaves_one_witness
#print axioms NeverKnownAway.closed_gap_has_one_new_fact
