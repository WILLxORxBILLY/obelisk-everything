import FirstContact
namespace Rigidity
open Twin Extension Dihedral
variable {H : Type} (F : Bool → H × Registers → H × Registers)
  (h : Return.involutions F) (free : ∀ b x, F b x ≠ x)
def empty (x : H × Registers) := x.2 = blank
-- With any choice of finite path per state, no intrinsic blank can be lost.
include free in
theorem noBoundary (T : H × Registers → H × Registers)
    (r : Function.Bijective T) (reach : ∀ x, ∃ w, eval F h w x = T x)
    (intr : Flow.intrinsic F empty) :
    (∀ p, (T p).2 = blank ↔ p.2 = blank) ∧
    (¬∃ z, marked T z) ∧ Function.Bijective (baseMap T) ∧ Return.solve (baseMap T) id := by
  have law := Anonymity.adaptive F h free empty intr T reach
  have back (p) : (T p).2 = blank → p.2 = blank := (law p).mp
  have no : ¬∃ z, marked T z := by
    rintro ⟨z,a⟩;exact a ((law _).mpr rfl)
  have inj := not_not.mp (mt (feedback T r back).mpr no)
  have onto : Function.Surjective (baseMap T) := by
    intro y
    obtain ⟨x,⟨e,_⟩,_⟩ := oneBlank T r back y
    exact ⟨x,e⟩
  refine ⟨law,no,⟨inj,onto⟩,?_⟩
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres];exact inj
-- If the completed turn writes irreversibly, each individual pairing resets infinitely often.
include h in
theorem price (safe : ∀ p, (Encounter.turn F p).2 = blank → p.2 = blank)
    (loss : ¬Return.solve (baseMap (Encounter.turn F)) id) (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => (Encounter.turn F)^[n] y) ∧
      ∀ n, let p := (Encounter.turn F)^[n] y
           p.2 ≠ blank ∧ (F b p).2 = blank := by
  unfold Return.solve at loss
  rw [Obelisk.recovery_iff_constant_on_fibres] at loss
  obtain ⟨z,e⟩ := (feedback _ (Encounter.bijective F h) safe).mpr loss
  let P : H × Registers → Prop := fun x => x.2 ≠ blank
  have a : Direction.arrow P (Encounter.turn F) :=
    ⟨fun p r g => r (safe p g),⟨(z,blank),fun c => c rfl,e⟩⟩
  obtain ⟨y,i,t⟩ := Direction.pairings P F h a b
  exact ⟨y,i,fun n => ⟨(t n).1,not_not.mp (t n).2⟩⟩
theorem realised (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => system^[n] y) ∧
      ∀ n, let p := system^[n] y
           p.2 ≠ blank ∧ (lift b p).2 = blank := by
  have r : ∀ x, (system x).2 = blank → x.2 = blank :=
    origin system send send (fun x => lawful x)
  have loss : ¬ Return.solve (baseMap system) id := by
    unfold Return.solve
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact (feedback system reversible r).mp ⟨_,concrete.1⟩
  exact price lift (fun c => (pairing c).1) r loss b
theorem notIntrinsic : ¬ Flow.intrinsic lift empty := by
  intro i
  have a := noBoundary lift (fun c => (pairing c).1) (fun c => (pairing c).2)
    system reversible (fun x => ⟨[true,false],rfl⟩) i
  exact a.2.1 ⟨_,concrete.1⟩
-- The colour-blind port axiom already has both guarded two-port interpretations.
theorem portControl : (∀ b, Obelisk.One.Axiom (Seed.rule b)) ∧
    (∀ x, Obelisk.One.s (Seed.rule false) false true x = x) ∧
    (∀ x, Obelisk.One.s (Seed.rule true) false true x ≠ x) := Return.seedCases
