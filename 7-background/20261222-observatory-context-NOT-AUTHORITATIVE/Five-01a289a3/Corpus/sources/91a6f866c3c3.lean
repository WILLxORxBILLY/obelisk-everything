import RefKernel

/-! Use just the projections of two distinct single writes on one chosen arm. The reference is fitted at these two preparations. No other geometric labels enter the test. -/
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
def Fits (c e : Kit) (L : Path → Path) (r : Path) :=
  parity r = false ∧ SharedEven c e r (L [0]) ∧ SharedEven c e r (L [1])

def Unanimous (c e : Kit) (L : Path → Path) (w : Path) :=
  ∀ r, Fits c e L r → SharedEven c e r w

def InSpan (L : Path → Path) (w : Path) :=
  ∀ t, Two.chi (visibleAt (L [0])) t = false →
       Two.chi (visibleAt (L [1])) t = false → Two.chi (visibleAt w) t = false

def FitsIndex (L : Path → Path) (i : Fin 4) :=
  Graph i (home (L [0])) ∧ Graph i (home (L [1]))

theorem ref_index (q : Quotients c e k) (p : parity r = false) :
    ∃ i, ∀ w, SharedEven c e r w ↔ Graph i (home w) := by
  obtain ⟨i,y⟩ := every_probe (project k (home r))
  exact ⟨i,fun w => (common_test q p w).trans (y k _)⟩

theorem index_ref (q : Quotients c e k) (i : Fin 4) :
    ∃ r, parity r = false ∧ ∀ w, SharedEven c e r w ↔ Graph i (home w) := by
  refine ⟨_,even_sec (probeAt i),fun w => ?_⟩
  rw [common_test q (even_sec _),reach,section_law.2.1,probe_graph]

theorem fit_iff (q : Quotients c e k) (L : Path → Path) (w : Path) :
    Unanimous c e L w ↔ ∀ i, FitsIndex L i → Graph i (home w) := by
  constructor
  · intro h i t
    obtain ⟨r,p,g⟩ := index_ref q i
    exact (g w).mp (h r ⟨p,(g _).mpr t.1,(g _).mpr t.2⟩)
  · intro h r t
    obtain ⟨i,g⟩ := ref_index q t.1
    exact (g w).mpr (h i ⟨(g _).mp t.2.1,(g _).mp t.2.2⟩)

theorem fit_exists (q : Quotients c e k) (u : FitsIndex L i) : ∃ r, Fits c e L r := by
  obtain ⟨r,p,g⟩ := index_ref q i
  exact ⟨r,p,(g _).mpr u.1,(g _).mpr u.2⟩

theorem as_character (i : Fin 4) (w : Path) :
    Graph i (home w) ↔ character i (visibleAt w) = parity w := by
  rw [visibleAt,parity_home]
  exact (by unfold Graph; decide +kernel : ∀ i g, Graph i g ↔
    character i (Context.visible g) = decide (aa g = 1)) _ _

theorem graph_samples (a : Leg P f L) (shape : Shape P i) (C : Coordinates P k) :
    (∀ w, visibleAt (L w) = visibleAt w) ∧
    (∀ t, FitsIndex L t ↔ t = i) ∧ ∀ w, InSpan L w := by
  have v (w) : visibleAt (L w) = visibleAt w := by
    have eq := (a.2 w).2
    rcases a.1 with rfl|rfl
    · exact vis_of_output (k := k) ((C.1 _ _).mp eq)
    · exact vis_of_output (k := !k) ((C.2 _ _).mp eq)
  have hit (w) := (shape _).mp (a.2 w).1
  have iden (w) := (as_character i _).mp (hit w)
  refine ⟨v,fun t => ⟨fun z => ?_,fun e => e.symm ▸
    (show FitsIndex L i from ⟨hit _,hit _⟩)⟩,fun w => ?_⟩
  · have l := (as_character t _).mp z.1
    have r := (as_character t _).mp z.2
    rw [← iden,v] at l r
    exact (by decide : ∀ t i, character t (visibleAt [0]) = character i (visibleAt [0]) →
      character t (visibleAt [1]) = character i (visibleAt [1]) → t = i) _ _ l r
  · unfold InSpan
    rw [v,v]
    exact (by decide : ∀ x t, Two.chi (visibleAt [0]) t = false →
      Two.chi (visibleAt [1]) t = false → Two.chi x t = false) _

theorem band_samples (a : Leg P f L) (B : Band P j b) {s : Fin 4} (n : ¬onLine j s)
    (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w)) :
    (∀ t, FitsIndex L t ↔ character t (axis j) = b) ∧
    (∀ w, InSpan L w ↔ sideBit j w = false) := by
  have cover : visibleAt (L [0]) = axis j ∨ visibleAt (L [1]) = axis j := by
    rw [fold,fold]
    exact (by unfold onLine; decide : ∀ j s, ¬onLine j s →
      foldTo j s (visibleAt [0]) = axis j ∨ foldTo j s (visibleAt [1]) = axis j) _ _ n
  have hit w := (B _).mp (a.2 w).1
  have active (w) (h : visibleAt (L w) = axis j) (t) (l : Graph t (home (L w))) :
      character t (axis j) = b := by
    rw [← h,(as_character t _).mp l,parity_home]
    exact (by unfold band axis; decide +kernel : ∀ j b g, band j b g →
      Context.visible g = axis j → decide (aa g = 1) = b) _ _ _ (hit w) h
  have all (t) (h : character t (axis j) = b) (w) : Graph t (home (L w)) :=
    (by unfold band Graph; decide +kernel : ∀ j b i g, character i (axis j) = b →
      band j b g → Graph i g) _ _ _ _ h (hit w)
  refine ⟨fun t => ⟨fun e => cover.elim (fun l => active _ l t e.1) (fun l => active _ l t e.2),
    fun h => ⟨all t h _,all t h _⟩⟩,fun w => ?_⟩
  unfold InSpan sideBit
  rw [fold,fold]
  exact (by unfold onLine; decide +kernel : ∀ j s x, ¬onLine j s →
    ((∀ t, Two.chi (foldTo j s (visibleAt [0])) t = false →
      Two.chi (foldTo j s (visibleAt [1])) t = false → Two.chi x t = false) ↔
        Two.chi x (axis j) = false)) _ _ _ n

#print axioms ref_index
#print axioms index_ref
#print axioms fit_iff
#print axioms fit_exists
#print axioms as_character
#print axioms graph_samples
#print axioms band_samples
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
