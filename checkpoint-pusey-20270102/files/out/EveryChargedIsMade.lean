/-! # Step 62 for every size: in a world grown from one witness, firing makes every charged meaning.
Lean 4.15.0 core, no Mathlib. This replaces the scan (up to four disclosures) and the cited classification.
A world is a set of meanings with fusion `add`, comparison `B` and charge `q` (F7, F8, step 23). -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace EveryChargedIsMade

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

/-- What firing makes from a start (steps 51 to 53). -/
inductive Made (W : Wd) (start : W.V → Prop) : W.V → Prop
  | base {v} : start v → Made W start v
  | fire {a x} : Made W start a → Made W start x → W.B a x = true → Made W start (W.add a x)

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
def pairStart (x : pair.V) : Prop := x = (true, false) ∨ x = (false, true)

/-- **Worlds grown from one witness.** Each step picks any charged meaning m to disclose and any old meaning w for what else the
reader reads, with w silent to m (so that the reader tells the trace from its twin). The new start items are the trace t = m + r and
the reader w + ρ, and ρ's charge is the one that makes the reader charged. -/
inductive Grown : (W : Wd) → (W.V → Prop) → Prop
  | one : Grown pair pairStart
  | disclose {W : Wd} {start : W.V → Prop} (h : Grown W start) (m w : W.V) (hm : W.q m = true) (hw : W.B m w = false) :
      Grown (ext W (!(W.q w))) (fun x => (start x.1 ∧ x.2 = (false, false)) ∨ x = (m, true, false) ∨ x = (w, false, true))

/-- The three facts that carry the induction. -/
structure Good (W : Wd) : Prop where
  some : ∃ v, W.q v = true
  hasOther : ∀ v, W.q v = true → ∃ y, W.q y = true ∧ W.B v y = true
  hasSilent : ∀ x, W.q x = false → x ≠ W.z → ∃ p, W.q p = true ∧ W.B p x = false
  between : ∀ p p', W.q p = true → W.q p' = true → p ≠ p' → W.B p p' = false → ∃ u, W.q u = true ∧ W.B u p = true ∧ W.B u p' = true

theorem good_pair : Good pair where
  some := ⟨(true, false), rfl⟩
  hasOther := by
    rintro ⟨a, b⟩ h
    refine ⟨(b, !(a && b)), ?_, ?_⟩ <;> cases a <;> cases b <;> simp_all [pair]
  hasSilent := by rintro ⟨a, b⟩ h k; cases a <;> cases b <;> simp_all [pair]
  between := by rintro ⟨a, b⟩ ⟨c, d⟩ h1 h2 h3 h4; cases a <;> cases b <;> cases c <;> cases d <;> simp_all [pair]

theorem good_ext (W : Wd) (G : Good W) (c : Bool) : Good (ext W c) where
  some := by obtain ⟨v, hv⟩ := G.some; exact ⟨(v, false, false), by simp [ext, hv]⟩
  hasOther := by
    rintro ⟨v, a, b⟩ h
    cases b
    · have hv : W.q v = true := by simpa [ext] using h
      obtain ⟨y, hy, hB⟩ := G.hasOther v hv
      exact ⟨(y, false, false), by simp [ext, hy], by simp [ext, hB]⟩
    · obtain ⟨p, hp⟩ := G.some
      refine ⟨(p, !(W.B v p), false), by simp [ext, hp], ?_⟩
      simp only [ext]; cases W.B v p <;> cases a <;> rfl
  hasSilent := by
    rintro ⟨v, a, b⟩ h hz
    cases b
    · have hv : W.q v = false := by simpa [ext] using h
      by_cases v0 : v = W.z
      · obtain ⟨p, hp⟩ := G.some
        exact ⟨(p, false, false), by simp [ext, hp], by subst v0; simp [ext, W.Bsymm p, W.Bz]⟩
      · obtain ⟨p, hp, hB⟩ := G.hasSilent v hv v0
        exact ⟨(p, false, false), by simp [ext, hp], by simp [ext, hB]⟩
    · obtain ⟨p, hp⟩ := G.some
      refine ⟨(p, W.B p v, false), by simp [ext, hp], ?_⟩
      simp only [ext]; cases W.B p v <;> cases a <;> rfl
  between := by
    rintro ⟨v, a, b⟩ ⟨v', a', b'⟩ h h' ne hB
    cases b <;> cases b'
    · have hv : W.q v = true := by simpa [ext] using h
      have hv' : W.q v' = true := by simpa [ext] using h'
      have hs : W.B v v' = false := by simpa [ext] using hB
      by_cases e : v = v'
      · obtain ⟨y, hy, hy1⟩ := G.hasOther v hv
        subst e
        exact ⟨(y, false, false), by simp [ext, hy], by simp [ext, W.Bsymm y, hy1], by simp [ext, W.Bsymm y, hy1]⟩
      · obtain ⟨u, hu, h1, h2⟩ := G.between v v' hv hv' e hs
        exact ⟨(u, false, false), by simp [ext, hu], by simp [ext, h1], by simp [ext, h2]⟩
    · have hv : W.q v = true := by simpa [ext] using h
      obtain ⟨y, hy, hy1⟩ := G.hasOther v hv
      refine ⟨(y, !(W.B y v'), false), by simp [ext, hy], by simp [ext, W.Bsymm y, hy1], ?_⟩
      simp only [ext]; cases W.B y v' <;> cases a' <;> rfl
    · have hv' : W.q v' = true := by simpa [ext] using h'
      obtain ⟨y, hy, hy1⟩ := G.hasOther v' hv'
      refine ⟨(y, !(W.B y v), false), by simp [ext, hy], ?_, by simp [ext, W.Bsymm y, hy1]⟩
      simp only [ext]; cases W.B y v <;> cases a <;> rfl
    · have key : ∃ y, W.q y = true ∧ W.B y v = W.B y v' := by
        by_cases s0 : W.add v v' = W.z
        · obtain ⟨p, hp⟩ := G.some; exact ⟨p, hp, by rw [W.same s0]⟩
        · cases hs : W.q (W.add v v')
          · obtain ⟨p, hp, hB'⟩ := G.hasSilent _ hs s0
            refine ⟨p, hp, ?_⟩
            rw [W.BaddR] at hB'; cases h1 : W.B p v <;> cases h2 : W.B p v' <;> simp_all
          · refine ⟨_, hs, ?_⟩
            have k := W.Bself (W.add v v')
            rw [W.BaddR] at k; cases h1 : W.B (W.add v v') v <;> cases h2 : W.B (W.add v v') v' <;> simp_all
      obtain ⟨y, hy, e⟩ := key
      refine ⟨(y, !(W.B y v), false), by simp [ext, hy], ?_, ?_⟩
      · simp only [ext]; cases W.B y v <;> cases a <;> rfl
      · simp only [ext, ← e]; cases W.B y v <;> cases a' <;> rfl

theorem grown_is_good {W : Wd} {start : W.V → Prop} (h : Grown W start) : Good W := by
  induction h with
  | one => exact good_pair
  | disclose _ m w _ _ ih => exact good_ext _ ih _

/-- **Every charged meaning is made, for every number of disclosures, whatever is disclosed and however it is read.** -/
theorem every_charged_is_made {W : Wd} {start : W.V → Prop} (h : Grown W start) : ∀ x, W.q x = true → Made W start x := by
  induction h with
  | one =>
      have hu : Made pair pairStart (true, false) := .base (Or.inl rfl)
      have hv : Made pair pairStart (false, true) := .base (Or.inr rfl)
      rintro ⟨a, b⟩ hq
      cases a <;> cases b
      · simp [pair] at hq
      · exact hv
      · exact hu
      · exact Made.fire hu hv rfl
  | @disclose W start hG m w hm hw ih =>
      have G := grown_is_good hG
      let S : (ext W (!(W.q w))).V → Prop := fun x => (start x.1 ∧ x.2 = (false, false)) ∨ x = (m, true, false) ∨ x = (w, false, true)
      -- the old world stays made
      have old : ∀ v, Made W start v → Made (ext W (!(W.q w))) S (v, false, false) := by
        intro v hv
        induction hv with
        | base hs => exact .base (Or.inl ⟨hs, rfl⟩)
        | @fire a x _ _ hB iha ihx =>
            have := Made.fire iha ihx (by simp [ext, hB])
            simpa [ext] using this
      have t : Made (ext W (!(W.q w))) S (m, true, false) := .base (Or.inr (Or.inl rfl))
      have wr : Made (ext W (!(W.q w))) S (w, false, true) := .base (Or.inr (Or.inr rfl))
      -- v + r for v other to m
      have near : ∀ v, W.q v = true → W.B m v = true → Made (ext W (!(W.q w))) S (v, true, false) := by
        intro v hv hB
        have hq : W.q (W.add m v) = true := by rw [W.charge, hm, hv, hB]; rfl
        have := Made.fire t (old _ (ih _ hq)) (by simp [ext, W.BaddR, W.Bself, hB])
        simpa [ext, W.cancel] using this
      -- v + r for every charged v
      have withR : ∀ v, W.q v = true → Made (ext W (!(W.q w))) S (v, true, false) := by
        intro v hv
        by_cases e : m = v
        · subst e; exact t
        · cases hB : W.B m v
          · obtain ⟨u, hu, h1, h2⟩ := G.between m v hm hv e hB
            have hq : W.q (W.add u v) = true := by rw [W.charge, hu, hv, h2]; rfl
            have := Made.fire (near u hu (by rw [W.Bsymm]; exact h1)) (old _ (ih _ hq)) (by simp [ext, W.BaddR, W.Bself, h2])
            simpa [ext, W.cancel] using this
          · exact near v hv hB
      have plain : ∀ v a, W.q v = true → Made (ext W (!(W.q w))) S (v, a, false) := by
        intro v a hv; cases a
        · exact old _ (ih _ hv)
        · exact withR v hv
      rintro ⟨x, a, b⟩ hq
      cases b
      · exact plain x a (by simpa [ext] using hq)
      · -- x + a·r + ρ, reached from the reader w + ρ
        have ha : a = xor (W.q x) (W.q w) := by
          simp only [ext] at hq; cases h1 : W.q x <;> cases h2 : W.q w <;> cases a <;> simp_all
        have hd : W.q (W.add w x) = xor a (W.B w x) := by
          rw [W.charge, ha]; cases W.q x <;> cases W.q w <;> cases W.B w x <;> rfl
        cases hqd : W.q (W.add w x)
        · by_cases d0 : W.add w x = W.z
          · have e := W.same d0; subst e
            have : a = false := by rw [ha]; cases W.q w <;> rfl
            subst this; exact wr
          · obtain ⟨p, hp, hB⟩ := G.hasSilent _ hqd d0
            have hp2 : W.q (W.add p (W.add w x)) = true := by rw [W.charge, hp, hqd, hB]; rfl
            have s1 := Made.fire wr (plain p (!(W.B w p)) hp) (by simp only [ext]; cases W.B w p <;> rfl)
            have s2 := Made.fire s1 (plain (W.add p (W.add w x)) (xor a (!(W.B w p))) hp2) (by
              rw [hqd] at hd
              simp only [ext, W.Badd, W.BaddR, W.Bself] at hB ⊢
              rw [W.Bsymm p w] at hB ⊢
              revert hd hB
              cases W.B w p <;> cases W.B w x <;> cases W.B p x <;> cases a <;> simp)
            have e : W.add (W.add w p) (W.add p (W.add w x)) = x := by
              rw [W.assoc, W.cancel, W.cancel]
            have key : (ext W (!(W.q w))).add ((ext W (!(W.q w))).add (w, false, true) (p, !(W.B w p), false))
                (W.add p (W.add w x), xor a (!(W.B w p)), false) = (x, a, true) := by
              simp only [ext, e]; cases W.B w p <;> cases a <;> rfl
            rw [key] at s2; exact s2
        · have s := Made.fire wr (plain (W.add w x) a hqd) (by
            rw [hqd] at hd; simp only [ext, W.BaddR, W.Bself]; revert hd; cases W.B w x <;> cases a <;> simp)
          have key : (ext W (!(W.q w))).add (w, false, true) (W.add w x, a, false) = (x, a, true) := by
            simp only [ext, W.cancel]; cases a <;> rfl
          rw [key] at s; exact s
end EveryChargedIsMade
#print axioms EveryChargedIsMade.grown_is_good
#print axioms EveryChargedIsMade.every_charged_is_made
