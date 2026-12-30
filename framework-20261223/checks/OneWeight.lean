import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Module.Rat
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
/-! # One weight. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 136)
Step 134 finds two ways to weigh, on one pair. Here: every finite frame, any start. The weights are positive numbers. Written with their logarithms: a weight in a group A in which one
can divide by whole numbers (a module over the rationals, for example the reals), where the weight of [u, v] is that of u plus that of v plus a rule b on the two meanings. If every turn
by a charged item keeps b, up to names, then b is only names. So the weight is what the start items add, and nothing else. -/
namespace OneWeight
set_option linter.unusedSectionVars false
structure Frame where
  V : Type
  add : V → V → V
  B : V → V → Bool
  q : V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
variable (W : Frame) {A : Type} [AddCommGroup A] [Module ℚ A]
def turn (a v : W.V) : W.V := if W.B v a then W.add v a else v
def names (c : W.V → A) (p r : W.V) : A := c p + c r - c (W.add p r)
/-- two charged meanings that fire -/
def Fire (p r : W.V) : Prop := W.q p = true ∧ W.q r = true ∧ W.B p r = true
def SinglesNone (b : W.V → W.V → A) : Prop :=
  ∀ a, W.q a = true → ∃ c : W.V → A, ∀ p r, Fire W p r → b (turn W a p) (turn W a r) = b p r + names W c p r
theorem turn_turn (a v : W.V) : turn W a (turn W a v) = v := by
  unfold turn; cases h : W.B v a
  · simp [h]
  · simp [W.Badd, W.Bself, h, W.back]
theorem turn_add (a p r : W.V) : turn W a (W.add p r) = W.add (turn W a p) (turn W a r) := by
  unfold turn; rw [W.Badd]
  have e1 : W.add (W.add p r) a = W.add p (W.add r a) := W.assoc _ _ _
  have e2 : W.add (W.add p r) a = W.add (W.add p a) r := by rw [W.assoc, W.assoc, W.comm r a]
  have e3 : W.add (W.add p a) (W.add r a) = W.add p r := by rw [W.comm r a, ← W.assoc, W.back]
  cases W.B p a <;> cases W.B r a
  · rfl
  · exact e1
  · exact e2
  · exact e3.symm
theorem turn_B (a p r : W.V) : W.B (turn W a p) (turn W a r) = W.B p r := by
  have R : ∀ x y w, W.B w (W.add x y) = xor (W.B w x) (W.B w y) := fun x y w => by rw [W.Bsymm, W.Badd, W.Bsymm x, W.Bsymm y]
  unfold turn; cases h : W.B p a <;> cases k : W.B r a <;> simp [W.Badd, R, h, k, W.Bself, W.Bsymm a r, W.Bsymm a p]
theorem turn_q (a v : W.V) (qa : W.q a = true) : W.q (turn W a v) = W.q v := by
  unfold turn; cases h : W.B v a <;> simp [W.charge, h, qa]
/-- the changes of place that keep the frame, and keep b up to names -/
def Keep (b : W.V → W.V → A) : Subgroup (Equiv.Perm W.V) where
  carrier := { g | (∀ p r, g (W.add p r) = W.add (g p) (g r)) ∧ (∀ p r, W.B (g p) (g r) = W.B p r) ∧ (∀ p, W.q (g p) = W.q p) ∧
    ∃ c : W.V → A, ∀ p r, Fire W p r → b (g p) (g r) = b p r + names W c p r }
  one_mem' := ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ => rfl, fun _ => 0, fun p r _ => by simp [names]⟩
  mul_mem' := by
    rintro g h ⟨g1, g2, g3, c, gc⟩ ⟨h1, h2, h3, d, hd⟩
    refine ⟨fun p r => by simp [h1, g1], fun p r => by simp [h2, g2], fun p => by simp [h3, g3], fun v => d v + c (h v), fun p r f => ?_⟩
    have f' : Fire W (h p) (h r) := ⟨by rw [h3]; exact f.1, by rw [h3]; exact f.2.1, by rw [h2]; exact f.2.2⟩
    show b (g (h p)) (g (h r)) = _
    rw [gc _ _ f', hd _ _ f]; simp only [names, h1]; abel_nf
  inv_mem' := by
    rintro g ⟨g1, g2, g3, c, gc⟩
    have i1 : ∀ p r, g⁻¹ (W.add p r) = W.add (g⁻¹ p) (g⁻¹ r) := fun p r => by
      apply g.injective; rw [g1]; simp
    have i2 : ∀ p r, W.B (g⁻¹ p) (g⁻¹ r) = W.B p r := fun p r => by rw [← g2]; simp
    have i3 : ∀ p, W.q (g⁻¹ p) = W.q p := fun p => by rw [← g3]; simp
    refine ⟨i1, i2, i3, fun v => - c (g⁻¹ v), fun p r f => ?_⟩
    have k := gc (g⁻¹ p) (g⁻¹ r) ⟨by rw [i3]; exact f.1, by rw [i3]; exact f.2.1, by rw [i2]; exact f.2.2⟩
    simp only [Equiv.Perm.apply_inv_self] at k
    rw [k]; simp only [names, i1]; abel
def turnE (a : W.V) : Equiv.Perm W.V := ⟨turn W a, turn W a, turn_turn W a, turn_turn W a⟩
theorem turn_keeps (b : W.V → W.V → A) (h : SinglesNone W b) (a : W.V) (qa : W.q a = true) : turnE W a ∈ Keep W b :=
  ⟨turn_add W a, turn_B W a, fun p => turn_q W a p qa, h a qa⟩
/-! ## The mean over all of them -/
section Mean
variable [Fintype W.V] [DecidableEq W.V]
open Classical in
/-- the mean of b over all changes of place that keep the frame and keep b up to names -/
noncomputable def mean (b : W.V → W.V → A) (p r : W.V) : A := ((Fintype.card (Keep W b) : ℚ))⁻¹ • ∑ g : Keep W b, b (g.1 p) (g.1 r)
theorem mean_same (b : W.V → W.V → A) (h : Equiv.Perm W.V) (hk : h ∈ Keep W b) (p r : W.V) : mean W b (h p) (h r) = mean W b p r := by
  classical
  unfold mean; congr 1
  exact Fintype.sum_equiv (Equiv.mulRight (⟨h, hk⟩ : Keep W b)) _ _ (fun g => rfl)
/-- the mean differs from b by names only -/
theorem mean_names (b : W.V → W.V → A) : ∃ c : W.V → A, ∀ p r, Fire W p r → mean W b p r = b p r + names W c p r := by
  classical
  have ch : ∀ g : Keep W b, ∃ c : W.V → A, ∀ p r, Fire W p r → b (g.1 p) (g.1 r) = b p r + names W c p r := fun g => g.2.2.2.2
  choose c hc using ch
  refine ⟨fun v => ((Fintype.card (Keep W b) : ℚ))⁻¹ • ∑ g, c g v, fun p r f => ?_⟩
  have n0 : (Fintype.card (Keep W b) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  unfold mean names
  rw [Finset.sum_congr rfl (fun g _ => hc g p r f), Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, smul_add, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ n0, one_smul]
  unfold names; rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, smul_sub, smul_add]
end Mean
/-- charged meanings joined by a run of other pairs -/
inductive Linked : W.V → W.V → Prop
  | here (p : W.V) : Linked p p
  | step (p r s : W.V) : Linked p r → W.q s = true → W.B r s = true → Linked p s
section Forced
variable [Fintype W.V] [DecidableEq W.V]
theorem mean_swap (b : W.V → W.V → A) (h : SinglesNone W b) (p r : W.V) (f : Fire W p r) : mean W b r p = mean W b p r := by
  obtain ⟨qp, qr, o⟩ := f
  have qa : W.q (W.add p r) = true := by rw [W.charge, qp, qr, o]; rfl
  have o' : W.B r p = true := by rw [W.Bsymm]; exact o
  have e1 : turn W (W.add p r) p = r := by
    unfold turn; rw [W.Bsymm p, W.Badd, W.Bself, o', W.comm p (W.add p r), W.comm p r, W.back]; rfl
  have e2 : turn W (W.add p r) r = p := by
    unfold turn; rw [W.Bsymm r, W.Badd, W.Bself, o, W.comm r (W.add p r), W.back]; rfl
  have k := mean_same W b (turnE W (W.add p r)) (turn_keeps W b h _ qa) p r
  rw [show turnE W (W.add p r) p = r from e1, show turnE W (W.add p r) r = p from e2] at k; exact k
theorem mean_one_turn (b : W.V → W.V → A) (h : SinglesNone W b) (p r r' : W.V) (f : Fire W p r) (f' : Fire W p r') (l : W.B r r' = true) :
    mean W b p r' = mean W b p r := by
  obtain ⟨_, qr, o⟩ := f
  obtain ⟨_, qr', o'⟩ := f'
  have qa : W.q (W.add r r') = true := by rw [W.charge, qr, qr', l]; rfl
  have e1 : turn W (W.add r r') p = p := by unfold turn; rw [W.Bsymm p, W.Badd, W.Bsymm r p, W.Bsymm r' p, o, o']; rfl
  have e2 : turn W (W.add r r') r = r' := by
    unfold turn; rw [W.Bsymm r, W.Badd, W.Bself, W.Bsymm r' r, l, W.comm r (W.add r r'), W.comm r r', W.back]; rfl
  have k := mean_same W b (turnE W (W.add r r')) (turn_keeps W b h _ qa) p r
  rw [show turnE W (W.add r r') p = p from e1, show turnE W (W.add r r') r = r' from e2] at k; exact k
theorem mean_shared (b : W.V → W.V → A) (h : SinglesNone W b) (p r r' : W.V) (f : Fire W p r) (f' : Fire W p r') : mean W b p r' = mean W b p r := by
  cases l : W.B r r' with
  | true => exact mean_one_turn W b h p r r' f f' l
  | false =>
    obtain ⟨qp, qr, o⟩ := f
    obtain ⟨_, qr', o'⟩ := f'
    have q2 : W.q (W.add r p) = true := by rw [W.charge, qr, qp, W.Bsymm r p, o]; rfl
    have o2 : W.B p (W.add r p) = true := by rw [W.Bsymm, W.Badd, W.Bself, W.Bsymm r p, o]; rfl
    have l1 : W.B r (W.add r p) = true := by rw [W.Bsymm, W.Badd, W.Bself, W.Bsymm p r, W.Bsymm r p, o]; rfl
    have l2 : W.B (W.add r p) r' = true := by rw [W.Badd, l, o']; rfl
    rw [mean_one_turn W b h p (W.add r p) r' ⟨qp, q2, o2⟩ ⟨qp, qr', o'⟩ l2, mean_one_turn W b h p r (W.add r p) ⟨qp, qr, o⟩ ⟨qp, q2, o2⟩ l1]
theorem mean_linked (b : W.V → W.V → A) (h : SinglesNone W b) (p r : W.V) (f : Fire W p r) (p' : W.V) (l : Linked W p p') :
    W.q p' = true ∧ ∀ r', Fire W p' r' → mean W b p' r' = mean W b p r := by
  induction l with
  | here => exact ⟨f.1, fun r' f' => mean_shared W b h p r r' f f'⟩
  | step m s _ qs os ih =>
    refine ⟨qs, fun r' f' => ?_⟩
    have fm : Fire W m s := ⟨ih.1, qs, os⟩
    have fs : Fire W s m := ⟨qs, ih.1, by rw [W.Bsymm]; exact os⟩
    rw [mean_shared W b h s m r' fs f', mean_swap W b h m s fm, ih.2 s fm]
theorem linked_trans {a b c : W.V} (l1 : Linked W a b) (l2 : Linked W b c) : Linked W a c := by
  induction l2 with
  | here => exact l1
  | step m s _ q o ih => exact .step _ m s ih q o
theorem linked_back {x y : W.V} (qx : W.q x = true) (l : Linked W x y) : W.q y = true ∧ Linked W y x := by
  induction l with
  | here => exact ⟨qx, .here _⟩
  | step m s _ q o ih => exact ⟨q, linked_trans W (.step s s m (.here s) ih.1 (by rw [W.Bsymm]; exact o)) ih.2⟩
/-- **1. The rule is only names,** on all that is linked to a charged p, in every finite frame. -/
theorem only_names (b : W.V → W.V → A) (h : SinglesNone W b) (p : W.V) (qp : W.q p = true) :
    ∃ c : W.V → A, ∀ p' r', Linked W p p' → Fire W p' r' → b p' r' = names W c p' r' := by
  obtain ⟨c, hc⟩ := mean_names W b
  by_cases ex : ∃ p₀ r₀, Linked W p p₀ ∧ Fire W p₀ r₀
  · obtain ⟨p₀, r₀, l₀, f₀⟩ := ex
    refine ⟨fun v => mean W b p₀ r₀ - c v, fun p' r' l f => ?_⟩
    have k : mean W b p' r' = mean W b p₀ r₀ := (mean_linked W b h p₀ r₀ f₀ p' (linked_trans W (linked_back W qp l₀).2 l)).2 r' f
    have e := hc p' r' f
    rw [k] at e
    have e' : b p' r' = mean W b p₀ r₀ - names W c p' r' := by rw [e]; abel
    rw [e']; unfold names; abel
  · exact ⟨0, fun p' r' l f => absurd ⟨p', r', l, f⟩ ex⟩
/-! ## Things, from any start -/
variable {ι : Type}
/-- the things: start items i, and [u, v] -/
inductive Thing (ι : Type) where
  | start (i : ι) : Thing ι
  | made (u v : Thing ι) : Thing ι
/-- the meaning, when start item i means μ i -/
def mn (μ : ι → W.V) : Thing ι → W.V
  | .start i => μ i
  | .made u v => W.add (mn μ u) (mn μ v)
/-- what firing makes from the start items -/
inductive Made (μ : ι → W.V) : Thing ι → Prop
  | start (i : ι) : Made μ (.start i)
  | fire (u v : Thing ι) : Made μ u → Made μ v → W.B (mn W μ u) (mn W μ v) = true → Made μ (.made u v)
/-- the weight of a thing (its logarithm): w i for start item i, and it builds up along firing, with a rule b on the two meanings -/
def weight (μ : ι → W.V) (w : ι → A) (b : W.V → W.V → A) : Thing ι → A
  | .start i => w i
  | .made u v => weight μ w b u + weight μ w b v + b (mn W μ u) (mn W μ v)
/-- how often start item i went in -/
def count [DecidableEq ι] (i : ι) : Thing ι → ℕ
  | .start j => if j = i then 1 else 0
  | .made u v => count i u + count i v
theorem made_linked (μ : ι → W.V) (p : W.V) (st : ∀ i, W.q (μ i) = true ∧ Linked W p (μ i)) (d : Thing ι) (m : Made W μ d) :
    W.q (mn W μ d) = true ∧ Linked W p (mn W μ d) := by
  induction m with
  | start i => exact st i
  | fire u v _ _ o iu iv =>
    have q : W.q (W.add (mn W μ u) (mn W μ v)) = true := by rw [W.charge, iu.1, iv.1, o]; rfl
    exact ⟨q, .step _ (mn W μ u) _ iu.2 q (by show W.B (mn W μ u) (W.add (mn W μ u) (mn W μ v)) = true; rw [W.Bsymm, W.Badd, W.Bself, W.Bsymm (mn W μ v), o]; rfl)⟩
/-- **2. One weight.** Every finite frame, any start of charged items that are linked (of any meanings, also several of one meaning, independent or not). The weight of a thing is what
its start items add, each as often as it went in, up to a scale c for each meaning. No sign, and nothing else of how it was made. -/
theorem one_weight [Fintype ι] [DecidableEq ι] (μ : ι → W.V) (w : ι → A) (b : W.V → W.V → A) (h : SinglesNone W b) (p : W.V) (qp : W.q p = true)
    (st : ∀ i, W.q (μ i) = true ∧ Linked W p (μ i)) :
    ∃ c : W.V → A, ∀ d, Made W μ d → weight W μ w b d = (∑ i, count i d • (w i + c (μ i))) - c (mn W μ d) := by
  obtain ⟨c, hc⟩ := only_names W b h p qp
  refine ⟨c, fun d m => ?_⟩
  induction m with
  | start j =>
    show w j = (∑ i, (if j = i then 1 else 0) • (w i + c (μ i))) - c (μ j)
    rw [Finset.sum_eq_single j (fun i _ n => by simp [Ne.symm n]) (fun n => absurd (Finset.mem_univ j) n)]; simp
  | fire u v mu mv o iu iv =>
    have lu := made_linked W μ p st u mu
    have lv := made_linked W μ p st v mv
    show weight W μ w b u + weight W μ w b v + b (mn W μ u) (mn W μ v) = (∑ i, (count i u + count i v) • (w i + c (μ i))) - c (W.add (mn W μ u) (mn W μ v))
    rw [iu, iv, hc _ _ lu.2 ⟨lu.1, lv.1, o⟩]
    simp only [add_nsmul, Finset.sum_add_distrib, names]; abel
/-! ## Any start, charged or not (the Maldacena session's repair, Dec 30)
Step 130 lets the start hold items of any charge. Add one meaning that is silent to all and charged. Then every meaning m has a charged companion with the same comparisons: m itself if m is
charged, and m with the silent one if not. Two others have companions that add up to the companion of their sum. So nothing changes in what fires, and `one_weight` holds. -/
/-- the frame with one more meaning, silent to all and charged -/
def wider : Frame where
  V := W.V × Bool
  add x y := (W.add x.1 y.1, xor x.2 y.2)
  B x y := W.B x.1 y.1
  q x := xor (W.q x.1) x.2
  assoc a b c := by simp [W.assoc]
  comm a b := by simp [W.comm a.1, Bool.xor_comm a.2]
  back a b := by simp [W.back]
  Bsymm x y := W.Bsymm _ _
  Badd x y w := W.Badd _ _ _
  Bself x := W.Bself _
  charge x y := by simp only [W.charge]; cases W.q x.1 <;> cases W.q y.1 <;> cases W.B x.1 y.1 <;> cases x.2 <;> cases y.2 <;> rfl
def up (m : W.V) : (wider W).V := (m, !W.q m)
theorem up_q (m : W.V) : (wider W).q (up W m) = true := by show xor (W.q m) (!W.q m) = true; cases W.q m <;> rfl
theorem up_add (p r : W.V) (o : W.B p r = true) : (wider W).add (up W p) (up W r) = up W (W.add p r) := by
  show (W.add p r, xor (!W.q p) (!W.q r)) = (W.add p r, !W.q (W.add p r)); rw [W.charge, o]; cases W.q p <;> cases W.q r <;> rfl
/-- every turn keeps b up to names, the turns by uncharged items too -/
def SinglesNoneAny (b : W.V → W.V → A) : Prop := ∀ a, ∃ c : W.V → A, ∀ p r, W.B p r = true → b (turn W a p) (turn W a r) = b p r + names W c p r
/-- joined by a run of other pairs, whatever the charges -/
inductive Joined : W.V → W.V → Prop
  | here (p : W.V) : Joined p p
  | step (p r s : W.V) : Joined p r → W.B r s = true → Joined p s
theorem up_joined {p m : W.V} (l : Joined W p m) : Linked (wider W) (up W p) (up W m) := by
  induction l with
  | here => exact .here _
  | step r s _ o ih => exact .step _ (up W r) _ ih (up_q W s) o
/-- **3. One weight, for any start.** As `one_weight`, with start items of any charge: any finite set of start items that hang together. -/
theorem one_weight_any [Fintype ι] [DecidableEq ι] (μ : ι → W.V) (w : ι → A) (b : W.V → W.V → A) (h : SinglesNoneAny W b) (p : W.V) (st : ∀ i, Joined W p (μ i)) :
    ∃ c : W.V → A, ∀ d, Made W μ d → weight W μ w b d = (∑ i, count i d • (w i + c (μ i))) - c (mn W μ d) := by
  haveI : Fintype (wider W).V := inferInstanceAs (Fintype (W.V × Bool))
  haveI : DecidableEq (wider W).V := inferInstanceAs (DecidableEq (W.V × Bool))
  let b' : (wider W).V → (wider W).V → A := fun x y => b x.1 y.1
  have h' : SinglesNone (wider W) b' := by
    intro a _; obtain ⟨c, hc⟩ := h a.1
    have t : ∀ x : (wider W).V, (turn (wider W) a x).1 = turn W a.1 x.1 := fun x => by
      unfold turn; show (if W.B x.1 a.1 = true then ((W.add x.1 a.1, xor x.2 a.2) : W.V × Bool) else x).1 = _; split_ifs <;> rfl
    refine ⟨fun x => c x.1, fun x y f => ?_⟩
    show b (turn (wider W) a x).1 (turn (wider W) a y).1 = _; rw [t, t, hc _ _ f.2.2]; rfl
  obtain ⟨c, hc⟩ := one_weight (wider W) (fun i => up W (μ i)) w b' h' (up W p) (up_q W p) fun i => ⟨up_q W _, up_joined W (st i)⟩
  have m1 : ∀ d, Made W μ d → mn (wider W) (fun i => up W (μ i)) d = up W (mn W μ d) := by
    intro d m; induction m with
    | start i => rfl
    | fire u v _ _ o iu iv => show (wider W).add _ _ = _; rw [iu, iv, up_add W _ _ o]; rfl
  have m2 : ∀ d, Made W μ d → Made (wider W) (fun i => up W (μ i)) d := by
    intro d m; induction m with
    | start i => exact .start i
    | fire u v mu mv o iu iv => exact .fire u v iu iv (by rw [m1 u mu, m1 v mv]; exact o)
  have m3 : ∀ d, Made W μ d → weight (wider W) (fun i => up W (μ i)) w b' d = weight W μ w b d := by
    intro d m; induction m with
    | start i => rfl
    | fire u v mu mv _ iu iv => show _ + _ + b' _ _ = _ + _ + b _ _; rw [iu, iv, m1 u mu, m1 v mv]; rfl
  refine ⟨fun m => c (up W m), fun d m => ?_⟩
  rw [← m3 d m, hc d (m2 d m), m1 d m]
end Forced
end OneWeight
#print axioms OneWeight.only_names
#print axioms OneWeight.one_weight
#print axioms OneWeight.one_weight_any
