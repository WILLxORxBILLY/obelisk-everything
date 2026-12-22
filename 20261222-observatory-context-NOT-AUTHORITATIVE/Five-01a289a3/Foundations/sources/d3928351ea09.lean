import Wall

/-! Coherence of the two routes through a boundary move. Phases are in turns.
An arbitrary binary junction phase is allowed on each ordered pair.
The criterion is one common table for all triples, with no prescribed value
for any individual bulk move, wall pairing or boundary phase. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul c3 cyc pair3 half δ2 one)
open ObeliskV6.Bridges.QuaternionBoundaries (emb pairing bsign)
namespace TwistStudy
set_option maxHeartbeats 4000000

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

theorem minimal (f : Bulk) (hf : Blind f) (i : Fin 4) :
    (Changes f tt i ↔ Matches f twist) ∧
    (Glue f tt i beta ↔ ¬ TrivialOn gmul univ f) ∧
    (Glue f (U tt) i beta ↔ Glue f tt i beta) ∧
    ¬ Changes f 0 i ∧ ¬ Changes f z i := by
  have hc : Central (U tt) := by unfold Central; decide
  have ht := QuaternionDomainWall.tt_central
  have eq : aa (U tt) = 1 := by decide
  have et : aa tt = 1 := by decide
  refine ⟨by rw [detect f hf tt ht i, and_iff_right et], ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · exact fun h => exclude_flat f tt ht i ⟨beta,beta_distinct,h⟩
  · intro h
    exact (single_test f hf tt ht i).mpr ⟨et, (cases_bulk f hf).resolve_left
      (fun e => h ((to_zero f).mp e))⟩
  · rw [single_test f hf _ hc i, single_test f hf _ ht i, eq, et]
  · exact fun h => (by decide : aa 0 ≠ 1) ((detect f hf 0 (by unfold Central; decide) i).mp h).1
  · exact fun h => (by decide : aa z ≠ 1) ((detect f hf z (by unfold Central; decide) i).mp h).1

theorem doubling (i : Fin 4) :
    ¬ Glue zero tt i beta ∧ ¬ Glue zero (U tt) i beta ∧
    Glue twist tt i beta ∧ Glue twist (U tt) i beta ∧
    pairing (fun _ => 1) (fun _ => 1) (fun _ => 1) = 56 ∧
    pairing (fun _ => 1) bsign (fun _ => 1) = -40 ∧
    pairing (fun _ => 1) (fun _ => 1) bsign = 8 ∧ pairing (fun _ => 1) bsign bsign = 8 :=
  ⟨fun h => beta_distinct ((flat_glue _ _ _).mp h),
   fun h => beta_distinct ((flat_glue _ _ _).mp h),
   joins tt QuaternionDomainWall.tt_central i (by decide),
   joins _ (by unfold Central; decide) i (by decide),
   QuaternionBoundaries.untwisted_pairings.1, QuaternionBoundaries.untwisted_pairings.2,
   QuaternionBoundaries.twisted_pairings⟩

#print axioms beta_local
#print axioms transport
#print axioms exclude_flat
#print axioms detect
#print axioms single_test
#print axioms minimal
#print axioms doubling
end TwistStudy
