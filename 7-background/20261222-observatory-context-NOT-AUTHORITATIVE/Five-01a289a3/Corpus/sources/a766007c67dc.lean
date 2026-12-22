import RefSamples

/-! Exact geometric recognition for every word. Test all references that pass the two calibrations, or correct one such test by the span of the observed displacements. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
def Recognizes (P : Chart) (c e : Kit) (L : Path → Path) :=
  (∃ r, Fits c e L r) ∧ (∀ w, EqualFeet P w ↔ Unanimous c e L w) ∧
  ∀ r, Fits c e L r → ∀ w, EqualFeet P w ↔ SharedEven c e r w ∧ InSpan L w

theorem recognize_graph (q : Quotients c e k) (h : Shape P i)
    (a : Leg P f L) (C : Coordinates P k) : Recognizes P c e L ∧
    ∀ r, Fits c e L r → ∀ w, EqualFeet P w ↔ SharedEven c e r w := by
  obtain ⟨_,uniq,span⟩ := graph_samples a h C
  have ex := fit_exists q ((uniq i).mpr rfl)
  have all (r) (g : Fits c e L r) (w) : EqualFeet P w ↔ SharedEven c e r w := by
    obtain ⟨t,z⟩ := ref_index q g.1
    have eq := (uniq t).mp ⟨(z _).mp g.2.1,(z _).mp g.2.2⟩
    rw [z,eq,together,h]
  refine ⟨⟨ex,fun w => ⟨fun e r g => (all r g w).mp e,?_⟩,
    fun r g w => by rw [all r g w,and_iff_left (span w)]⟩,all⟩
  obtain ⟨r,g⟩ := ex
  exact fun e => (all r g w).mpr (e r g)

theorem band_fit (q : Quotients c e k) (h : Band P j b)
    (cal : ∀ i, FitsIndex L i ↔ character i (axis j) = b)
    (p : Fits c e L r) (w : Path) :
    EqualFeet P w ↔ SharedEven c e r w ∧ sideBit j w = false := by
  obtain ⟨i,y⟩ := ref_index q p.1
  have m := (cal i).mp ⟨(y _).mp p.2.1,(y _).mp p.2.2⟩
  rw [together,h,y]
  exact (by unfold band Graph; decide +kernel : ∀ i j b g, character i (axis j) = b →
    (band j b g ↔ Graph i g ∧ Two.chi (Context.visible g) (axis j) = false)) _ _ _ _ m

theorem recognize_band (q : Quotients c e k) (h : Band P j b)
    (a : Leg P f L) {s : Fin 4} (n : ¬onLine j s)
    (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w)) :
    Recognizes P c e L ∧
    ∀ r, Fits c e L r → ∀ w, EqualFeet P w ↔ SharedEven c e r w ∧ sideBit j w = false := by
  obtain ⟨cal,span⟩ := band_samples a h n fold
  have ex : ∃ i, FitsIndex L i := by
    obtain ⟨i,p⟩ := (by decide : ∀ j b, ∃ i, character i (axis j) = b) j b
    exact ⟨i,(cal i).mpr p⟩
  obtain ⟨i,z⟩ := ex
  refine ⟨⟨fit_exists q z,fun w => ?_,fun r p w => ?_⟩,fun r p => band_fit q h cal p⟩
  · rw [together,h,fit_iff q]
    simp only [cal]
    exact (by unfold band Graph; decide +kernel : ∀ j b g, band j b g ↔
      ∀ i, character i (axis j) = b → Graph i g) _ _ _
  · rw [span,band_fit q h cal p]

theorem recognition (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P)
    (h : FeetAt P L R) : Recognizes P c e L ∧ Recognizes P c e R := by
  obtain ⟨reg,_,T,k,q,_⟩ := axis_criterion hf hz a ha r u
  obtain ⟨J,p,d,cl,_,_,um,_⟩ := u
  obtain ⟨l,y⟩ := legs h
  rcases six_or_four hf hz a ha r J p d cl (recut um) with
    ⟨rect,_,j,b,B,_⟩|⟨gap,_,_,i,g⟩
  · obtain ⟨_,_,n,m,_,fold⟩ := grid_rank (observed reg J q p) h B rect
    exact ⟨(recognize_band q B l n (fun w => (fold w).1)).1,
      (recognize_band q B y m (fun w => (fold w).2)).1⟩
  · obtain ⟨_,v,C⟩ := exact_gap r J T p d cl gap
    exact ⟨(recognize_graph v g l C).1,(recognize_graph v g y C).1⟩

#print axioms recognize_graph
#print axioms band_fit
#print axioms recognize_band
#print axioms recognition
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
