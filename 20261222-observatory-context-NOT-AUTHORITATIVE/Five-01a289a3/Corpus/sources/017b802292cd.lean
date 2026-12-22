import Panel

/-! A common trivialization on each graph, a relative boundary label,
and the exact link between a finite junction test and subgroup detection. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul c3 δ2 one)
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
namespace TwistStudy
set_option maxHeartbeats 6000000

theorem restricted_gauge (f g : Bulk) (h : Matches f g) (A : G → Bool) :
    TrivialOn gmul A f ↔ TrivialOn gmul A g := by
  obtain ⟨η, hη⟩ := h
  constructor
  · rintro ⟨j, hj⟩
    refine ⟨fun p q r => j p q r - η p q r, fun p q r s hp hq hr hs => ?_⟩
    obtain ⟨m, hm⟩ := hj p q r s hp hq hr hs
    obtain ⟨n, hn⟩ := hη p q r s rfl rfl rfl rfl
    refine ⟨m - n, ?_⟩
    simp only [cob3] at *
    push_cast
    grind
  · rintro ⟨j, hj⟩
    refine ⟨fun p q r => j p q r + η p q r, fun p q r s hp hq hr hs => ?_⟩
    obtain ⟨m, hm⟩ := hj p q r s hp hq hr hs
    obtain ⟨n, hn⟩ := hη p q r s rfl rfl rfl rfl
    refine ⟨m + n, ?_⟩
    simp only [cob3] at *
    push_cast
    grind

theorem exact_boundary (f : Bulk) (hf : Blind f) (d : G) (hd : Central d)
    (ha : aa d = 1) (i : Fin 4) (A : G → Bool) (h0 : A 0 = true)
    (cl : ∀ g h, A g = true → A h = true → A (gmul g h) = true) :
    ¬ TrivialOn gmul A f ↔ A = univ ∧ Panel f d i (fun _ => True) := by
  rw [panel_iff f hf d hd ha i]
  constructor
  · intro hn
    have hm := (cases_bulk f hf).resolve_left
      (fun h => hn ((restricted_gauge _ _ h A).mpr (flat A)))
    exact ⟨(local_global A h0 cl i).1.mp (fun h => hn ((restricted_gauge _ _ hm A).mpr h)), hm⟩
  · rintro ⟨rfl, hm⟩ h
    exact controls.2.2 ((restricted_gauge _ _ hm _).mp h)

-- A graph may need a nonzero base label. Relative labels 0 and beta
-- have the same coboundary in that frame.
def graph (i : Fin 4) (g : G) := emb i (pq g) == g
def Label (f : Bulk) (i : Fin 4) (ψ : Phase) :=
  ∀ p q r s : Q, ∃ m : Int,
    f (emb i p) (emb i q) (emb i r) (emb i s) - cob3 mul ψ p q r s = m

theorem beta_closed (p q r s : Q) : ∃ n : Int, cob3 mul beta p q r s = n := by
  let v : Int := (c3 q r s : Int) - c3 (mul p q) r s + c3 p (mul q r) s -
    c3 p q (mul r s) + c3 p q r
  have h : v = 2*(v/2) := by
    have := QuaternionClass.c3_cocycle p q r s
    unfold v
    omega
  have hc := congrArg (fun n : Int => (n : Rat)) h
  refine ⟨v/2, ?_⟩
  generalize v / 2 = m at hc ⊢
  simp only [v, cob3, beta, QuaternionClass.half] at hc ⊢
  push_cast at hc
  grind

theorem pair_labels (f : Bulk) (hf : Blind f) (i : Fin 4) :
    ∃ ψ, Label f i ψ ∧ Label f i (fun p q r => ψ p q r + beta p q r) := by
  have laws : ∀ j, graph j 0 = true ∧ graph j tt = false ∧
      (∀ p, graph j (emb j p) = true) ∧
      (∀ g h, graph j g = true → graph j h = true → graph j (gmul g h) = true) := by
    decide +kernel
  obtain ⟨h0, hout, hin, cl⟩ := laws i
  have ht : TrivialOn gmul (graph i) f := by
    apply Classical.byContradiction
    intro hn
    have he := ((exact_boundary f hf tt QuaternionDomainWall.tt_central
      (by decide) i _ h0 cl).mp hn).1
    rw [he] at hout
    contradiction
  obtain ⟨η, hη⟩ := ht
  let ψ : Phase := fun p q r => η (emb i p) (emb i q) (emb i r)
  have base : Label f i ψ := by
    intro p q r s
    simpa only [ψ, cob3, graphs.1] using hη _ _ _ _ (hin p) (hin q) (hin r) (hin s)
  refine ⟨ψ, base, fun p q r s => ?_⟩
  obtain ⟨m, hm⟩ := base p q r s
  obtain ⟨n, hn⟩ := beta_closed p q r s
  refine ⟨m - n, ?_⟩
  simp only [cob3] at hm hn ⊢
  push_cast
  grind

theorem literal_pair :
    Label zero 0 (fun _ _ _ => 0) ∧ Label zero 0 beta ∧
    Label twist 0 (fun _ _ _ => 0) ∧ Label twist 0 beta := by
  have aux (f : Bulk) (h : ∀ p q r s, f (emb 0 p) (emb 0 q) (emb 0 r) (emb 0 s) = 0) :
      Label f 0 (fun _ _ _ => 0) ∧ Label f 0 beta := by
    constructor
    · intro p q r s
      exact ⟨0, by rw [h]; simp [cob3]; grind⟩
    · intro p q r s
      obtain ⟨n, hn⟩ := beta_closed p q r s
      exact ⟨-n, by rw [h, hn]; push_cast; grind⟩
  have hz := aux zero (fun _ _ _ _ => rfl)
  refine ⟨hz.1, hz.2, aux twist ?_⟩
  have e : ∀ p, aa (emb 0 p) = 0 := by decide
  intro p q r s
  simp [twist, half4, om, e]
  grind

theorem wall_mod_one (f g : Bulk) (h : Matches f g) (d : G) (hd : Central d) (i : Fin 4) :
    ∃ m : Int, wall f d i - wall g d i = m := by
  obtain ⟨j, hj⟩ := gauge f g h d hd i
  obtain ⟨m, hm⟩ := QuaternionClass.pair3_int (slide f d i)
    (fun p q r => slide g d i p q r + δ2 mul one j p q r) QuaternionClass.cyc
    (fun p q r => by
      obtain ⟨n, hn⟩ := hj p q r
      exact ⟨n, by grind⟩)
  rw [QuaternionDomainWall.pair3_add, QuaternionClass.pair_delta,
      QuaternionClass.pair2_perm _ QuaternionClass.cyc_closed, QuaternionClass.pair2_cancel] at hm
  refine ⟨m, ?_⟩
  unfold wall
  grind

theorem observed_half (f : Bulk) (hf : Blind f) (i : Fin 4)
    (hp : Panel f tt i (fun _ => True)) (d : G) (hd : Central d) (j : Fin 4) :
    ∃ n : Int, wall f d j = (if aa d = 1 then (1 : Rat)/2 else 0) + n := by
  have hm := (panel_iff f hf tt QuaternionDomainWall.tt_central (by decide) i).mp hp
  obtain ⟨m, h⟩ := wall_mod_one f twist hm d hd j
  rw [signed d hd j] at h
  split <;> rename_i he
  · simp only [he, ↓reduceIte] at h
    exact ⟨m+1, by push_cast; grind⟩
  · simp only [he, ↓reduceIte] at h
    exact ⟨m, by grind⟩

#print axioms wall_mod_one
#print axioms observed_half
#print axioms exact_boundary
#print axioms pair_labels
#print axioms literal_pair
end TwistStudy
