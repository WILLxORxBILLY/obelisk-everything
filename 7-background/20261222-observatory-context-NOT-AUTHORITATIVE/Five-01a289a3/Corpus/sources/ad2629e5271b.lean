import FaceDecoder

/-! Derive product closure for the original bond test. An apparent
failure would put two opposite reflections in its image. One such
reflection sends every rejected word to the interface, but misses
the idle point. This contradicts the sixteen-state count. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}

def slot (b : Bool) (a : E) : Fin 16 := ⟨a.val + if b then 8 else 0,by split <;> omega⟩

theorem misses_slot (r : Reuse m x) (J : Join m x A P c e) (p : Models c t s)
    (z : FaithfulPoint m x P) (idle : Diagonal P []) (u : Path)
    (hit : ∀ w, ¬Diagonal P w → Diagonal P (u++w)) :
    ∃ w, ¬Diagonal P w ∧ P (u++w) = P [] := by
  classical
  let tag w := decide (¬Diagonal P w)
  let place w := if Diagonal P w then w else u++w
  have onface w : Diagonal P (place w) := by
    unfold place; split
    · assumption
    · exact hit _ (by assumption)
  have unique (v w) (b : Diagonal P v) (k : Diagonal P w) (l : away t s v = away t s w) :
      P v = P w := by
    have a := J.radial _ _ ((p _ _).mpr l)
    exact (ext _ _ _).mpr ⟨a,(Eq.symm b).trans (a.trans k)⟩
  have inj : ∀ i j a b, slot i a = slot j b → i = j ∧ a = b := by decide +kernel
  have cancel (w v : Path) (h : Joint.actual m x (u++w) = Joint.actual m x (u++v)) :
      P w = P v := by
    obtain ⟨d,l⟩ := onto r (Joint.actual m x u) x
    have inv (w) : Joint.actual m x (d++(u++w)) = Joint.actual m x w := by
      rw [← List.append_assoc]
      exact (Return.fibres _ _).mp r (d++u,w) ([],w)
        (Prod.ext (by change Joint.actual m x (d++u) = x; rw [at_append]; exact l) rfl)
    apply J.state; rw [← inv w,← inv v,at_append m x d (u++w),at_append m x d (u++v),h]
  obtain ⟨L,k⟩ := wide_faithful r z
  let code i := slot (tag (L i)) (away t s (place (L i)))
  have mono (i j) (b : code i = code j) : i = j := by
    obtain ⟨l,d⟩ := inj _ _ _ _ b
    have e := unique _ _ (onface _) (onface _) d
    apply k
    simp only [tag,decide_eq_decide] at l
    by_cases a : Diagonal P (L i)
    · have f : Diagonal P (L j) := Classical.byContradiction fun n => (l.mpr n) a
      simpa only [place,ite_eq_left a,ite_eq_left f] using e
    · have f := l.mp a
      simp only [place,ite_eq_right a,ite_eq_right f] at e
      exact cancel _ _ ((z _ _).mp e)
  obtain ⟨i,h⟩ := onto_fin code mono (slot true (away t s []))
  obtain ⟨a,g⟩ := inj _ _ _ _ h
  have bad : ¬Diagonal P (L i) := of_decide_eq_true a
  have e := unique _ _ (onface _) idle g
  exact ⟨_,bad,by simpa only [place,ite_eq_right bad] using e⟩

theorem seam_product {d : Wiring} (r : Reuse m x) (J : Join m x A P c e)
    (tab : Table A (prod t)) (z : FaithfulPoint m x P)
    (h : SameSeam P d) (quiet : ¬ Active false (labels d)) : FlatProduct P := by
  intro u v a b
  apply Classical.byContradiction; intro n
  obtain ⟨_,p⟩ := (realizations tab).1 c J.first
  have idle : Diagonal P [] := (relation h _).mpr rfl
  have hit (w : Path) (l : ¬Diagonal P w) : Diagonal P (u++w) := by
    have comm : away false (labels d) (u++w) = away false (labels d) (w++u) :=
      Classical.byContradiction fun k => quiet ⟨u,w,k⟩
    have bad := mt (relation h _).mpr n
    rw [(Joint.append _ _ _ _).2] at bad
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at comm
    rw [relation h,(Joint.append _ _ _ _).2]
    exact (by decide +kernel : ∀ i j k, yes i = true → yes j = true → ¬yes (D i j) = true →
      D i k = D k i → ¬yes k = true → yes (D i k) = true) _ _ _
      ((relation h _).mp a) ((relation h _).mp b) bad comm (mt (relation h _).mpr l)
  obtain ⟨w,bad,eq⟩ := misses_slot r J p z idle u hit
  have l : P (u++(u++w)) = P u := J.state _ _ (by
    rw [at_append,(z _ _).mp eq]; rfl)
  have onface : Diagonal P (u++(u++w)) := by unfold Diagonal left right; rw [l]; exact a
  have q := (relation h _).mp onface
  rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at q
  exact bad ((relation h _).mpr ((by decide : ∀ i j, yes i = true →
    yes (D i (D i j)) = true → yes j = true) _ _ ((relation h _).mp a) q))

#print axioms misses_slot
#print axioms seam_product
end TwistStudy.Memory.React.Formation.Handoff.Meridian
