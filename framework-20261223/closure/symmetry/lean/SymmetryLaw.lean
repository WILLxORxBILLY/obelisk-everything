import Mathlib
/-!
# The symmetry law of selection (Curie's principle, made exact for the register)
Framework session, Jan 1, 2027. Lean 4.15.0, Mathlib v4.15.0. For `closure/symmetry/SYMMETRY-LAW.md`.

A group G of symmetries ("no names", decision 3) acts on states S and on acts M. `P s` is the set of permitted acts at s
(productive sends, or reachable ends); it is respected by the symmetries. A selector is name-free when it commutes with every
symmetry. Nothing here is a new primitive, and no clock, weight or simultaneous occurrence is used.

* `selector_iff`: a name-free selector of one permitted act exists iff every state has a permitted act fixed by its stabilizer.
* `forced_of_unique_fixed`: if exactly one permitted act is fixed by the stabilizer, every name-free selector chooses it.
* `set_law_invariant`, `whole_set_fixed`: a name-free law that enacts a set at once enacts a union of stabilizer orbits; the
  set of all permitted acts is always one.
* `orbit_image`, `label_orbit_ge`: a supplied label that lets a choice land on an act has at least as many images as the act.
* `weight_const_on_orbit`, `one_orbit_uniform`, `uniform_namefree`: a name-free weight is equal within each orbit; with one
  orbit it is one over the number of acts; and the equal weight on all permitted acts is always name-free.
-/
namespace Curie
variable {G S M : Type*} [Group G] [MulAction G S] [MulAction G M]

/-- the permitted acts are respected by the symmetries -/
def Respects (P : S → Set M) : Prop := ∀ (g : G) (s : S) (m : M), m ∈ P s → g • m ∈ P (g • s)

/-- a name-free selector: it chooses a permitted act and commutes with every symmetry -/
def NameFree (P : S → Set M) (sel : S → M) : Prop := (∀ s, sel s ∈ P s) ∧ ∀ (g : G) s, sel (g • s) = g • sel s

/-- **Necessity**: a name-free selector chooses an act fixed by the stabilizer of the state. -/
theorem fixed_of_namefree {P : S → Set M} {sel : S → M} (h : NameFree (G := G) P sel) (s : S) (g : G) (hg : g • s = s) :
    g • sel s = sel s := by
  rw [← h.2 g s, hg]

/-- **The symmetry law of selection**: a name-free selector exists iff every state has a permitted act fixed by its stabilizer. -/
theorem selector_iff (P : S → Set M) (hP : Respects (G := G) P) :
    (∃ sel : S → M, NameFree (G := G) P sel) ↔ ∀ s, ∃ m ∈ P s, ∀ g : G, g • s = s → g • m = m := by
  constructor
  · rintro ⟨sel, h⟩ s
    exact ⟨sel s, h.1 s, fun g hg => fixed_of_namefree h s g hg⟩
  · intro hfix
    classical
    -- a representative of each orbit, a fixed permitted act there, and a symmetry carrying the representative to s
    let rep : S → S := fun s => (Quotient.out (Quotient.mk (MulAction.orbitRel G S) s))
    have hrep : ∀ s, ∃ g : G, g • rep s = s := by
      intro s
      have h := Quotient.mk_out (s := MulAction.orbitRel G S) s
      obtain ⟨g, hg⟩ := h
      refine ⟨g⁻¹, ?_⟩
      have hg' : g • s = rep s := hg
      rw [← hg', inv_smul_smul]
    have rep_eq : ∀ (g : G) s, rep (g • s) = rep s := by
      intro g s
      show Quotient.out (Quotient.mk _ (g • s)) = Quotient.out (Quotient.mk _ s)
      congr 1
      exact Quotient.sound ⟨g, rfl⟩
    choose m hmP hmfix using hfix
    choose gs hgs using hrep
    refine ⟨fun s => gs s • m (rep s), fun s => ?_, fun g s => ?_⟩
    · have := hP (gs s) (rep s) (m (rep s)) (hmP (rep s))
      rwa [hgs s] at this
    · -- well defined: two symmetries carrying the representative to the same state differ by a stabilizer element
      have key : ∀ (a b : G) (r : S), a • r = b • r → ∀ x : M, (∀ g : G, g • r = r → g • x = x) → a • x = b • x := by
        intro a b r hab x hx
        have : (b⁻¹ * a) • r = r := by rw [mul_smul, hab, inv_smul_smul]
        have h2 := hx _ this
        calc a • x = b • ((b⁻¹ * a) • x) := by rw [← mul_smul, mul_inv_cancel_left]
          _ = b • x := by rw [h2]
      show gs (g • s) • m (rep (g • s)) = g • (gs s • m (rep s))
      rw [← mul_smul]
      have hr : rep (g • s) = rep s := rep_eq g s
      rw [hr]
      apply key _ _ (rep s) _ (m (rep s)) (hmfix (rep s))
      rw [mul_smul, hgs s]
      have := hgs (g • s); rw [hr] at this; exact this

/-- **The whole collection is always name-free**: a symmetry of the state maps the set of permitted acts onto itself. -/
theorem whole_set_fixed (P : S → Set M) (hP : ∀ (g : G) s m, m ∈ P s ↔ g • m ∈ P (g • s)) (s : S) (g : G) (hg : g • s = s)
    (m : M) : m ∈ P s ↔ g • m ∈ P s := by
  have := hP g s m; rw [hg] at this; exact this

/-- **A law that enacts a set at once**: if it singles out nothing, every symmetry of the state keeps the set it enacts. -/
theorem set_law_invariant (T : S → Set M) (hT : ∀ (g : G) s m, m ∈ T s ↔ g • m ∈ T (g • s)) (s : S) (g : G) (hg : g • s = s)
    (m : M) : m ∈ T s ↔ g • m ∈ T s := by
  have := hT g s m; rw [hg] at this; exact this

/-- **A unique fixed act is forced**: if exactly one permitted act is fixed by the stabilizer, every name-free selector chooses it. -/
theorem forced_of_unique_fixed {P : S → Set M} {sel : S → M} (h : NameFree (G := G) P sel) (s : S) (m : M)
    (huniq : ∀ m' ∈ P s, (∀ g : G, g • s = s → g • m' = m') → m' = m) : sel s = m :=
  huniq _ (h.1 s) (fun g hg => fixed_of_namefree h s g hg)

/-- **Supplied labels**: if a label set L (acted on by the symmetries) lets a name-free choice pick the act `c l` for label l, then
the label carries the whole stabilizer orbit of the chosen act: whatever a symmetry of the state does to the act, it does to the
label first. In particular a label that is fixed by the stabilizer can only choose a fixed act. -/
theorem label_carries_orbit {L : Type*} [MulAction G L] (s : S) (c : L → M) (hc : ∀ (g : G) l, g • s = s → c (g • l) = g • c l)
    (l : L) (g : G) (hg : g • s = s) (hl : g • l = l) : g • c l = c l := by
  rw [← hc g l hg, hl]
/-- The orbit of the chosen act is the image of the orbit of the label. -/
theorem orbit_image {H L N : Type*} [Group H] [MulAction H L] [MulAction H N] (c : L → N)
    (hc : ∀ (g : H) l, c (g • l) = g • c l) (l : L) : c '' MulAction.orbit H l = MulAction.orbit H (c l) := by
  ext m; constructor
  · rintro ⟨l', ⟨g, rfl⟩, rfl⟩; exact ⟨g, (hc g l).symm⟩
  · rintro ⟨g, rfl⟩; exact ⟨g • l, ⟨g, rfl⟩, hc g l⟩

/-- **The least supplied distinction**: a label that lets a choice commuting with the symmetries H land on an act has at
least as many images under H as that act. With H the stabilizer of the state, a deterministic completion that ends at e
needs a label from a set of at least |H·e| elements: log₂ |H·e| bits. -/
theorem label_orbit_ge {H L N : Type*} [Group H] [MulAction H L] [MulAction H N] (c : L → N)
    (hc : ∀ (g : H) l, c (g • l) = g • c l) (l : L) (hfin : (MulAction.orbit H l).Finite) :
    (MulAction.orbit H (c l)).ncard ≤ (MulAction.orbit H l).ncard := by
  rw [← orbit_image c hc l]; exact Set.ncard_image_le hfin

/-- **Forced indifference**: a weight that every symmetry of the state keeps is the same on all acts of one orbit. -/
theorem weight_const_on_orbit (μ : M → ℝ) (s : S) (hμ : ∀ g : G, g • s = s → ∀ m, μ (g • m) = μ m) (m m' : M)
    (h : ∃ g : G, g • s = s ∧ g • m = m') : μ m' = μ m := by
  obtain ⟨g, hg, rfl⟩ := h; exact hμ g hg m

/-- **One orbit, forced weights**: if the symmetries of the state carry every permitted act to every other, a kept weight
that sums to one over them gives each the share one over their number. No uniform weight is assumed; it is forced. -/
theorem one_orbit_uniform (μ : M → ℝ) (P : Finset M) (s : S) (hμ : ∀ g : G, g • s = s → ∀ m, μ (g • m) = μ m)
    (htrans : ∀ m ∈ P, ∀ m' ∈ P, ∃ g : G, g • s = s ∧ g • m = m') (hsum : ∑ m in P, μ m = 1) (m : M) (hm : m ∈ P) :
    μ m = 1 / P.card := by
  have hconst : ∀ m' ∈ P, μ m' = μ m := fun m' hm' => weight_const_on_orbit μ s hμ m m' (htrans m hm m' hm')
  have hs : ∑ m' in P, μ m' = P.card * μ m := by
    rw [Finset.sum_congr rfl hconst, Finset.sum_const, nsmul_eq_mul]
  have hpos : (P.card : ℝ) ≠ 0 := by
    have : 0 < P.card := Finset.card_pos.mpr ⟨m, hm⟩
    exact_mod_cast this.ne'
  rw [hsum] at hs
  rw [eq_div_iff hpos]
  linear_combination (-1 : ℝ) * hs

open Classical in
/-- **A random law that singles out nothing always exists**: the equal weight on all permitted acts commutes with every
symmetry. -/
theorem uniform_namefree (P : S → Set M) (hP : ∀ (g : G) s m, m ∈ P s ↔ g • m ∈ P (g • s)) (g : G) (s : S) (m : M) :
    (if g • m ∈ P (g • s) then (1 : ℝ) / (P (g • s)).ncard else 0) = (if m ∈ P s then (1 : ℝ) / (P s).ncard else 0) := by
  have himg : P (g • s) = (fun x => g • x) '' P s := by
    ext x; constructor
    · intro h; refine ⟨g⁻¹ • x, ?_, smul_inv_smul g x⟩
      have := (hP g s (g⁻¹ • x)).2; rw [smul_inv_smul] at this; exact this h
    · rintro ⟨y, hy, rfl⟩; exact (hP g s y).1 hy
  have hcard : (P (g • s)).ncard = (P s).ncard := by
    rw [himg]; exact Set.ncard_image_of_injective _ (MulAction.injective g)
  by_cases hm : m ∈ P s
  · rw [if_pos ((hP g s m).1 hm), if_pos hm, hcard]
  · rw [if_neg (fun h => hm ((hP g s m).2 h)), if_neg hm]
end Curie

/-! ## The symmetric tie, decided: the `Disagree` countermodel of the link theorem
Cases 0, 1, 2; questions q0 and q1. A = {0}, B = {1, 2}. Exchange cases 1, 2 and questions q0, q1 together: every answer is kept,
A and B are kept, and the two ends of the link ({1} after q0 first, {2} after q1 first) are exchanged. So no name-free law can
choose an end: the register's own symmetry demands a supplied bit. -/
namespace Tie
def ask : Fin 2 → Fin 3 → Bool
  | 0, 2 => true
  | 1, 1 => true
  | _, _ => false
def σ : Fin 3 → Fin 3 := fun x => if x = 1 then 2 else if x = 2 then 1 else 0
def π : Fin 2 → Fin 2 := fun q => if q = 0 then 1 else 0
def A : Finset (Fin 3) := {0}
def B : Finset (Fin 3) := {1, 2}
def restrictF (R : Finset (Fin 3)) (q : Fin 2) (v : Bool) : Finset (Fin 3) := R.filter (fun x => ask q x = v)
theorem keeps_answers : ∀ q x, ask (π q) (σ x) = ask q x := by decide
theorem keeps_state : A.image σ = A ∧ B.image σ = B := by decide
theorem swaps_ends : (restrictF B 0 false).image σ = restrictF B 1 false ∧ restrictF B 0 false ≠ restrictF B 1 false := by decide
/-- A is sure of both questions (both answers "no"); B is sure of neither. -/
theorem A_sure_B_free : (∀ q, ∀ x ∈ A, ask q x = false) ∧ ∀ q, (∃ x ∈ B, ask q x = true) ∧ ∃ x ∈ B, ask q x = false := by decide
/-- The exchange carries each of A's two sends to the other. -/
theorem swaps_sends : π 0 = 1 ∧ π 1 = 0 := by decide
/-- Each send alone is accepted, and each ends the link: B becomes sure. -/
theorem singles_accepted : restrictF B 0 false = {1} ∧ restrictF B 1 false = {2} := by decide
/-- **Both at once are refused**: the receiver would keep no case (the runtime's refusal). So "all of it" cannot break the tie. -/
theorem joint_refused : restrictF (restrictF B 0 false) 1 false = ∅ := by decide
/-- **No end is fixed**: so no law that singles out nothing can pick an end (by `Curie.fixed_of_namefree`). -/
theorem no_fixed_end : (restrictF B 0 false).image σ ≠ restrictF B 0 false ∧ (restrictF B 1 false).image σ ≠ restrictF B 1 false := by
  decide
/-- **The fair coin**: a weight on the two ends that the exchange keeps, and that sums to one, gives each end one half. -/
theorem fair_coin (w : Finset (Fin 3) → ℝ) (hw : ∀ e, w (e.image σ) = w e)
    (hsum : w (restrictF B 0 false) + w (restrictF B 1 false) = 1) :
    w (restrictF B 0 false) = 1 / 2 ∧ w (restrictF B 1 false) = 1 / 2 := by
  have h := hw (restrictF B 0 false)
  rw [swaps_ends.1] at h
  constructor <;> linarith
end Tie

/-! ## The bare frame (Turok's Common_13): the twin is forced
Things are x, y and [u, v]. s exchanges x and y inside every thing; r reverses the order inside every thing. Both keep the
rules of the bare frame. At the start the two acts [x, y] and [y, x] are exchanged by s, so none is kept. After [x, y] is made,
the world {x, y, [x, y]} is kept by s∘r but by neither s nor r; of the five acts then ready, s∘r keeps only [y, x], the twin.
So a law that may not read the order of making (it commutes with s and r) and makes one act must make the twin next. -/
namespace Bare
inductive Tm | x | y | mk : Tm → Tm → Tm
  deriving DecidableEq
def sw : Tm → Tm
  | .x => .y
  | .y => .x
  | .mk u v => .mk (sw u) (sw v)
def rv : Tm → Tm
  | .x => .x
  | .y => .y
  | .mk u v => .mk (rv v) (rv u)
def xy : Tm := .mk .x .y
def W1 : List Tm := [.x, .y, xy]
def acts1 : List Tm := [.mk .y .x, .mk .x xy, .mk xy .x, .mk .y xy, .mk xy .y]
theorem start_no_kept : sw (.mk .x .y) = .mk .y .x ∧ sw (.mk .y .x) = .mk .x .y := by decide
theorem sr_keeps_W1 : ∀ t ∈ W1, sw (rv t) ∈ W1 := by decide
theorem s_breaks_W1 : sw xy ∉ W1 := by decide
theorem r_breaks_W1 : rv xy ∉ W1 := by decide
theorem only_twin_kept : acts1.filter (fun a => decide (sw (rv a) = a)) = [.mk .y .x] := by decide
end Bare

#print axioms Curie.fixed_of_namefree
#print axioms Curie.selector_iff
#print axioms Curie.whole_set_fixed
#print axioms Curie.forced_of_unique_fixed
#print axioms Curie.label_carries_orbit
#print axioms Tie.keeps_answers
#print axioms Tie.keeps_state
#print axioms Tie.swaps_ends
#print axioms Curie.set_law_invariant
#print axioms Curie.orbit_image
#print axioms Curie.label_orbit_ge
#print axioms Curie.weight_const_on_orbit
#print axioms Curie.one_orbit_uniform
#print axioms Curie.uniform_namefree
#print axioms Tie.A_sure_B_free
#print axioms Tie.swaps_sends
#print axioms Tie.singles_accepted
#print axioms Tie.joint_refused
#print axioms Tie.no_fixed_end
#print axioms Tie.fair_coin
#print axioms Bare.start_no_kept
#print axioms Bare.sr_keeps_W1
#print axioms Bare.s_breaks_W1
#print axioms Bare.r_breaks_W1
#print axioms Bare.only_twin_kept
