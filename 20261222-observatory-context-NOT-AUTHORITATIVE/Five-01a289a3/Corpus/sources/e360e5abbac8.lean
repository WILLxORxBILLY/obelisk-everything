import Obelisk.Recovery
import ObeliskV6.Bridges.ComparisonTheorem
import ObeliskV6.Bridges.QuaternionBoundaries
import ObeliskV6.Bridges.QuaternionDomainWall

/-!
# Recovery by a common junction table

**Stated choice.** Compare a central crossing on one of the four quaternion graphs.
Allow one shared rational junction phase per ordered pair on the selected rows
of the integral cycle. The record is feasibility modulo integral turns. The
bulk is a rational four-cocycle trivial on Mi and Mj. No causal record update
or access to individual cochain values is assumed.
-/
namespace ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul x y c3 cyc pair3 half δ2 one)
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000

abbrev Bulk := G → G → G → G → Rat
def zero : Bulk := fun _ _ _ _ => 0
def twist : Bulk := half4 om
def Blind (f : Bulk) := CocycleQZ gmul f ∧ TrivialOn gmul Mi f ∧ TrivialOn gmul Mj f

theorem flat (A : G → Bool) : TrivialOn gmul A zero := by
  refine ⟨fun _ _ _ => 0, fun _ _ _ _ _ _ _ _ => ⟨0, ?_⟩⟩
  simp [zero, cob3]; grind

theorem controls : Blind zero ∧ Blind twist ∧ ¬ TrivialOn gmul univ twist := by
  refine ⟨⟨?_, flat _, flat _⟩, ⟨QuaternionResolution.cocycleQZ_half om om_cocycle,
    trivial_of_halfTriv gmul om Mi Mi _ (fun _ h => h) restrict_i,
    trivial_of_halfTriv gmul om Mj Mj _ (fun _ h => h) restrict_j⟩, not_coboundary⟩
  intro a b c d e
  exact ⟨0, by simp [zero, cob4]; grind⟩

abbrev z : G := 4
abbrev Phase := Q → Q → Q → Rat
def beta : Phase := half c3
def Central (d : G) := ∀ g, gmul d g = gmul g d
theorem centers : ∀ d : G, (∀ g, gmul d g = gmul g d) ↔
    d = 0 ∨ d = z ∨ d = tt ∨ d = gmul z tt := by decide +kernel

theorem graphs : (∀ i p q, gmul (emb i p) (emb i q) = emb i (mul p q)) ∧
    (∀ i p, pq (emb i p) = p) := by decide +kernel

def slide (f : Bulk) (d : G) (i : Fin 4) (p q r : Q) : Rat :=
  let u := emb i p
  let v := emb i q
  let w := emb i r
  f d u v w - f u d v w + f u v d w - f u v w d

def wall (f : Bulk) (d : G) (i : Fin 4) := pair3 (slide f d i) cyc

theorem agrees (f : Bulk) : wall f tt 0 = QuaternionDomainWall.sp f := rfl

theorem response (d : G) (hd : Central d) (i : Fin 4) :
    slide twist d i = if aa d = 1 then (fun p q r => -beta p q r) else (fun _ _ _ => 0) := by
  have coord : ∀ g : G, (∀ h, gmul g h = gmul h g) → x (pq g) = 0 ∧ y (pq g) = 0 := by
    decide +kernel
  obtain ⟨hx, hy⟩ := coord d hd
  funext p q r
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (aa_le d) with e | e <;>
    simp [slide, twist, half4, om, beta, half, c3, graphs.2, hx, hy, e] <;> grind

-- Pulling a bulk change of gauge through the four local moves gives a pair phase.
def correction (η : G → G → G → Rat) (d : G) (i : Fin 4) (p q : Q) : Rat :=
  -(η d (emb i p) (emb i q) - η (emb i p) d (emb i q) + η (emb i p) (emb i q) d)

theorem correction_law (η : G → G → G → Rat) (d : G) (hd : Central d)
    (i : Fin 4) (p q r : Q) :
    slide (cob3 gmul η) d i p q r = δ2 mul one (correction η d i) p q r := by
  unfold Central at hd
  simp only [slide, cob3, hd, graphs.1, δ2, one, correction]
  push_cast
  grind

def Matches (f g : Bulk) := TrivialOn gmul univ (fun u v w s => f u v w s - g u v w s)
def Removable (α : Phase) := ∃ j : Q → Q → Rat, ∀ p q r : Q, ∃ n : Int,
  α p q r - δ2 mul one j p q r = n

-- α is the difference of two boundary labels, measured in a shared frame.
-- Moving d through three inputs contributes four oppositely oriented bulk moves.
def Glue (f : Bulk) (d : G) (i : Fin 4) (α : Phase) :=
  Removable (fun p q r => α p q r + slide f d i p q r)

-- A central crossing can join two previously inequivalent labels.
def Changes (f : Bulk) (d : G) (i : Fin 4) :=
  ∃ α : Phase, ¬ Removable α ∧ Glue f d i α

theorem beta_distinct : ¬ Removable beta := QuaternionClass.not_coboundary
theorem beta_local (A : Q → Bool) (h : ∀ p q, A p = true → A q = true → mul p q = mul q p) :
    ∃ j : Q → Q → Rat, ∀ p q r, A p = true → A q = true → A r = true →
      ∃ n : Int, beta p q r - δ2 mul one j p q r = n := QuaternionClass.abelian_blind A h

theorem gauge (f g : Bulk) (hg : Matches f g) (d : G) (hd : Central d) (i : Fin 4) :
    Removable (fun p q r => slide f d i p q r - slide g d i p q r) := by
  obtain ⟨η, h⟩ := hg
  refine ⟨correction η d i, fun p q r => ?_⟩
  rw [← correction_law η d hd i]
  let u := emb i p
  let v := emb i q
  let w := emb i r
  obtain ⟨n₀, h₀⟩ := h d u v w rfl rfl rfl rfl
  obtain ⟨n₁, h₁⟩ := h u d v w rfl rfl rfl rfl
  obtain ⟨n₂, h₂⟩ := h u v d w rfl rfl rfl rfl
  obtain ⟨n₃, h₃⟩ := h u v w d rfl rfl rfl rfl
  refine ⟨n₀ - n₁ + n₂ - n₃, ?_⟩
  simp only [slide, u, v, w] at *
  push_cast
  grind

theorem transport (f g : Bulk) (hg : Matches f g) (d : G) (hd : Central d)
    (i : Fin 4) (α : Phase) : Glue f d i α ↔ Glue g d i α := by
  obtain ⟨k, hk⟩ := gauge f g hg d hd i
  constructor
  · rintro ⟨j,hj⟩
    refine ⟨fun p q => j p q - k p q, fun p q r => ?_⟩
    obtain ⟨m, hm⟩ := hj p q r
    obtain ⟨n, hn⟩ := hk p q r
    refine ⟨m - n, ?_⟩
    simp only [δ2, one] at *
    push_cast at *
    grind
  · rintro ⟨j,hj⟩
    refine ⟨fun p q => j p q + k p q, fun p q r => ?_⟩
    obtain ⟨m, hm⟩ := hj p q r
    obtain ⟨n, hn⟩ := hk p q r
    refine ⟨m + n, ?_⟩
    simp only [δ2, one] at *
    push_cast at *
    grind

theorem no_move (f : Bulk) (d : G) (i : Fin 4)
    (h : slide f d i = fun _ _ _ => 0) (α : Phase) : Glue f d i α ↔ Removable α := by
  have e : (fun p q r => α p q r + slide f d i p q r) = α := by
    funext p q r
    rw [h]
    grind
  unfold Glue
  rw [e]

theorem flat_glue (d : G) (i : Fin 4) (α : Phase) :
    Glue zero d i α ↔ Removable α :=
  no_move _ _ _ (by funext p q r; simp only [slide, zero]; grind) _

theorem joins (d : G) (hd : Central d) (i : Fin 4) (ha : aa d = 1) :
    Glue twist d i beta := by
  refine ⟨fun _ _ => 0, fun p q r => ⟨0, ?_⟩⟩
  simp only [response d hd i, ite_eq_left ha, δ2, one]
  push_cast
  grind

theorem to_zero (f : Bulk) : Matches f zero ↔ TrivialOn gmul univ f := by
  have e : (fun u v w s => f u v w s - zero u v w s) = f := by
    funext u v w s
    unfold zero
    grind
  unfold Matches
  rw [e]

theorem cases_bulk (f : Bulk) (hf : Blind f) : Matches f zero ∨ Matches f twist :=
  (ComparisonTheorem.only_blind f hf.1 hf.2.1 hf.2.2).imp (to_zero f).mpr id

theorem exclude_flat (f : Bulk) (d : G) (hd : Central d) (i : Fin 4)
    (change : Changes f d i) : ¬ TrivialOn gmul univ f := by
  rintro hz
  obtain ⟨α, hα, h⟩ := change
  exact hα ((flat_glue d i α).mp ((transport f zero ((to_zero f).mpr hz) d hd i α).mp h))

theorem detect (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (i : Fin 4) :
    Changes f d i ↔ aa d = 1 ∧ Matches f twist := by
  constructor
  · intro change
    have hm := (cases_bulk f hf).resolve_left
      (fun h => exclude_flat f d hd i change ((to_zero f).mp h))
    refine ⟨?_, hm⟩
    apply Classical.byContradiction
    intro h
    obtain ⟨α, hα, hgl⟩ := change
    exact hα ((no_move twist d i (by rw [response d hd i, ite_eq_right h]) α).mp
      ((transport f twist hm d hd i α).mp hgl))
  · rintro ⟨ha, hm⟩
    exact ⟨beta, beta_distinct, (transport f twist hm d hd i beta).mpr (joins d hd i ha)⟩

theorem single_test (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (i : Fin 4) :
    Glue f d i beta ↔ aa d = 1 ∧ Matches f twist := by
  constructor
  · exact fun h => (detect f hf d hd i).mp ⟨beta, beta_distinct, h⟩
  · exact fun ⟨ha, hm⟩ => (transport f twist hm d hd i beta).mpr (joins d hd i ha)

set_option maxHeartbeats 6000000
set_option maxRecDepth 6000

abbrev Row := Int × Q × Q × Q
def row (k : Fin 11) : Row := cyc.get k
def atRow (α : Phase) (k : Fin 11) := α (row k).2.1 (row k).2.2.1 (row k).2.2.2
def Panel (f : Bulk) (d : G) (i : Fin 4) (keep : Fin 11 → Prop) :=
  ∃ j : Q → Q → Rat, ∀ k, keep k → ∃ n : Int,
    atRow beta k + atRow (slide f d i) k - atRow (δ2 mul one j) k = n

theorem restrict_panel (f : Bulk) (d : G) (i : Fin 4) (h : Glue f d i beta)
    (keep : Fin 11 → Prop) : Panel f d i keep := by
  obtain ⟨j, hj⟩ := h
  exact ⟨j, fun k _ => hj (row k).2.1 (row k).2.2.1 (row k).2.2.2⟩

theorem integral_on (F H : Phase) (L : List Row)
    (h : ∀ t ∈ L, ∃ n : Int, F t.2.1 t.2.2.1 t.2.2.2 - H t.2.1 t.2.2.1 t.2.2.2 = n) :
    ∃ m : Int, pair3 F L - pair3 H L = m := by
  induction L with
  | nil => exact ⟨0, by simp [pair3]; grind⟩
  | cons t L ih =>
    obtain ⟨m, hm⟩ := ih (fun u hu => h u (List.mem_cons_of_mem _ hu))
    obtain ⟨n, hn⟩ := h t (by simp)
    refine ⟨t.1 * n + m, ?_⟩
    simp only [pair3, List.map_cons, List.sum_cons] at hm ⊢
    push_cast
    rw [← hn, ← hm]
    grind

theorem panel_excludes (f : Bulk) (d : G) (hd : Central d) (i : Fin 4)
    (h : Panel f d i (fun _ => True)) : ¬ TrivialOn gmul univ f := by
  intro hf
  obtain ⟨j, hj⟩ := h
  obtain ⟨k, hk⟩ := gauge f zero ((to_zero f).mpr hf) d hd i
  let l : Q → Q → Rat := fun p q => j p q - k p q
  obtain ⟨m, hm⟩ : ∃ m : Int, pair3 beta cyc - pair3 (δ2 mul one l) cyc = m := by
    apply integral_on
    intro t ht
    obtain ⟨idx, rfl⟩ := List.mem_iff_get.mp ht
    obtain ⟨u, hu⟩ := hj idx trivial
    obtain ⟨v, hv⟩ := hk (row idx).2.1 (row idx).2.2.1 (row idx).2.2.2
    have hz : slide zero d i = fun _ _ _ => 0 := by
      funext p q r
      simp only [slide, zero]
      grind
    rw [hz] at hv
    refine ⟨u - v, ?_⟩
    simp only [l, atRow, row, δ2, one] at hu hv ⊢
    push_cast at hu hv ⊢
    grind
  rw [beta, QuaternionClass.cyc_pairing, QuaternionClass.pair_delta,
    QuaternionClass.pair2_perm _ QuaternionClass.cyc_closed, QuaternionClass.pair2_cancel] at hm
  exact QuaternionDomainWall.not_int_of_three_halves _ m 0 (by push_cast; grind) hm

theorem panel_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d)
    (ha : aa d = 1) (i : Fin 4) :
    Panel f d i (fun _ => True) ↔ Matches f twist := by
  constructor
  · intro hp
    exact (cases_bulk f hf).resolve_left
      (fun h => panel_excludes f d hd i hp ((to_zero f).mp h))
  · intro hm
    exact restrict_panel _ _ _ ((single_test f hf d hd i).mpr ⟨ha, hm⟩) _

def mask (k : Fin 11) : Nat :=
  [2052,2053,33589760,34816,33721856,33587712,17213458944,2048,2309,165888,33589248][k.val]!
def bit (k : Fin 11) (p q : Q) := (mask k >>> (8*p.val + q.val)) % 2
def repair (k : Fin 11) (p q : Q) : Rat := (bit k p q : Rat) / 2
def residual (k : Fin 11) (p q r : Q) : Int :=
  (c3 p q r : Int) - bit k q r + bit k (mul p q) r - bit k p (mul q r) + bit k p q

theorem repairs : ∀ k l : Fin 11, l ≠ k →
    residual k (row l).2.1 (row l).2.2.1 (row l).2.2.2 % 2 = 0 := by decide +kernel

theorem smaller (keep : Fin 11 → Prop) (k : Fin 11) (missing : ¬ keep k)
    (d : G) (i : Fin 4) : Panel zero d i keep := by
  refine ⟨repair k, fun l hl => ?_⟩
  have h := repairs k l (fun e => missing (e ▸ hl))
  let p := (row l).2.1
  let q := (row l).2.2.1
  let r := (row l).2.2.2
  let m := residual k p q r / 2
  have he : residual k p q r = 2*m := by
    change residual k p q r % 2 = 0 at h
    unfold m
    omega
  have cast := congrArg (fun n : Int => (n : Rat)) he
  refine ⟨m, ?_⟩
  change beta p q r + slide zero d i p q r - δ2 mul one (repair k) p q r = m
  simp only [beta, half, δ2, one, repair, residual, slide, zero] at cast ⊢
  push_cast at cast ⊢
  grind


abbrev Candidates := {f : Bulk // Blind f}
def result (f : Candidates) := Matches f.val twist
def record (d : G) (i : Fin 4) (keep : Fin 11 → Prop) (f : Candidates) :=
  Panel f.val d i keep

theorem eleven (d : G) (hd : Central d) (ha : aa d = 1) (i : Fin 4)
    (keep : Fin 11 → Prop) :
    (∃ decode : {y // ∃ f, record d i keep f = y} → Prop,
      ∀ f, decode ⟨record d i keep f,f,rfl⟩ = result f) ↔ ∀ k, keep k := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k
    apply Classical.byContradiction
    intro miss
    have a := smaller keep k miss d i
    have b := restrict_panel twist d i (joins d hd i ha) keep
    have eq := h ⟨zero,controls.1⟩ ⟨twist,controls.2.1⟩
      (propext (iff_of_true a b))
    have ht := (single_test twist controls.2.1 d hd i).mp (joins d hd i ha)
    have hz : Matches zero twist := Eq.mpr eq ht.2
    exact panel_excludes zero d hd i ((panel_iff _ controls.1 d hd ha i).mpr hz) (flat _)
  · intro all f g eq
    have e : keep = fun _ => True := funext fun k => propext (iff_true_intro (all k))
    subst keep
    unfold record at eq
    unfold result
    rwa [← panel_iff _ f.property d hd ha i, ← panel_iff _ g.property d hd ha i]

/-- A single central history and graph, with one feasible twist and a flat
control that becomes feasible on every deletion. -/
theorem deletion_witness :
    Central tt ∧ aa tt = 1 ∧ Blind twist ∧ Blind zero ∧
    Panel twist tt 0 (fun _ => True) ∧ ¬ Panel zero tt 0 (fun _ => True) ∧
    ∀ k, Panel zero tt 0 (fun l => l ≠ k) := by
  have c : Central tt := by unfold Central; decide
  exact ⟨c,rfl,controls.2.1,controls.1,restrict_panel _ _ _ (joins tt c 0 rfl) _,
    fun h => panel_excludes zero tt c 0 h (flat _),
    fun k => smaller _ k (fun h => h rfl) tt 0⟩

end ObeliskV6.Bridges.GluingRecovery
