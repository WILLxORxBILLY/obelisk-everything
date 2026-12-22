namespace Endpoint
open C76Gauging ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open QuaternionFourClass (gmul tt univ)
def blind (s : Fin 2) := ((∀ A : G16 → Bool, Sub A → A ≠ univ → TrivialOn gmul A (bulk s)), readClass s)
def click {I : Type} (v : Bool → I → ℤ) (s : Fin 2) : Prop := ∃ i, v (decide (s = 1)) i ≠ 0
theorem joined {I : Type} [Fintype I] {m l n : ℕ} (v : Bool → I → ℤ)
    (common : ∀ i, v false i = v true i)
    (net : Routing m l n (∑ i, (v false i : F)))
    (a : Fin 4) (b c : Fin 3) (ψ : CosetLoops.Phase) (x y z r : ℤ) :
    let record := fun s => (blind s, click v s)
    ¬ (∃ d : {p // ∃ s, record s = p} → Fin 2, ∀ s, d ⟨record s,s,rfl⟩ = s) := by
  intro record
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have ha := (TwistedGaugingStage5.stage5B_c76_total_blindness_and_irreducible_repair a b c ψ x y z r).1
  obtain ⟨i,hi⟩ := shared_row v common net
  have hc (s : Fin 2) : click v s := ⟨i,hi _⟩
  exact (by decide +kernel : (0:Fin 2) ≠ 1) (h 0 1 (Prod.ext ha (propext ⟨fun _ => hc 1,fun _ => hc 0⟩)))

noncomputable section
variable {V A D : Type} [AddCommGroup V] [Module (ZMod 5) V] [Finite V]
theorem bounded (L : A → D → Lin V) (s : Set V) (w : List A)
    (cap : V →ₗ[ZMod 5] ZMod 5) (h : ∀ v ∈ w.foldl (branches L) s, cap v = 0) :
    ∃ u : List A, u.length < Nat.card (Submodule (ZMod 5) V) ∧
      ∀ v ∈ u.foldl (branches L) s, cap v = 0 := by
  classical
  let _ := Fintype.ofFinite (Submodule (ZMod 5) V)
  obtain ⟨u,hu,he⟩ := finite_cutoff (step L) (Submodule.span (ZMod 5) s)
    (fun t => t ≤ LinearMap.ker cap) w ((terminal L s w cap).mpr h)
  exact ⟨u,by rw [Nat.card_eq_fintype_card]; exact hu,(terminal L s u cap).mp he⟩
end

noncomputable section
open ObeliskUnified
variable {V A D : Type} [AddCommGroup V] [Module (ZMod 5) V]
local notation "SubV" => Submodule (ZMod 5) V
def back (L : A → D → Lin V) (a : A) (B : SubV) : SubV :=
  ⨅ d, Submodule.comap (L a d) B
theorem dual (L : A → D → Lin V) (a : A) (S B : SubV) :
    step L S a ≤ B ↔ S ≤ back L a B := by
  simp only [step,back,iSup_le_iff,le_iInf_iff,Submodule.map_le_iff_le_comap]
theorem profile (L : A → D → Lin V) (B S : SubV) (w : List A) :
    futureView (step L) (fun T => T ≤ B) S w ↔ S ≤ w.foldr (back L) B := by
  induction w generalizing S with
  | nil => rfl
  | cons a w ih => rw [futureView,ih,dual,List.foldr_cons]

theorem minimum {Code : Type} (L : A → D → Lin V) (B : SubV) (r : SubV → Code) :
    (∃ d : {c // ∃ s, r s = c} → (List A → Prop),
      ∀ s, d ⟨r s,s,rfl⟩ = futureView (step L) (fun t => t ≤ B) s) ↔
    ∀ s t, r s = r t → ∀ w : List A, (s ≤ w.foldr (back L) B ↔ t ≤ w.foldr (back L) B) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t he w
    rw [←profile,←profile,h s t he]
  · intro h s t he
    funext w
    exact propext ((profile L B s w).trans ((h s t he w).trans (profile L B t w).symm))

-- A family of upper bounds on all reachable backward kernels is complete.
-- Retaining its maximal members suffices for existential reachability.
theorem certificate (L : A → D → Lin V) (B S : SubV) :
    (∀ w : List A, ¬ S ≤ w.foldr (back L) B) ↔
    ∃ P : Set (SubV), B ∈ P ∧ (∀ U ∈ P, ¬ S ≤ U) ∧
      ∀ U ∈ P, ∀ a, ∃ T ∈ P, back L a U ≤ T := by
  constructor
  · intro h
    refine ⟨Set.range (fun w : List A => w.foldr (back L) B),⟨[],rfl⟩,?_,?_⟩
    · rintro _ ⟨w,rfl⟩
      exact h w
    · rintro _ ⟨w,rfl⟩ a
      exact ⟨_,⟨a::w,rfl⟩,le_rfl⟩
  · rintro ⟨P,hb,hn,hc⟩ w h
    have hbound : ∃ T ∈ P, w.foldr (back L) B ≤ T := by
      clear h
      induction w with
      | nil => exact ⟨B,hb,le_rfl⟩
      | cons a w ih =>
        obtain ⟨U,hu,he⟩ := ih
        obtain ⟨T,ht,hi⟩ := hc U hu a
        exact ⟨T,ht,le_trans (iInf_mono fun _ => Submodule.comap_mono he) hi⟩
    obtain ⟨T,ht,hi⟩ := hbound
    exact hn T ht (le_trans h hi)
end
