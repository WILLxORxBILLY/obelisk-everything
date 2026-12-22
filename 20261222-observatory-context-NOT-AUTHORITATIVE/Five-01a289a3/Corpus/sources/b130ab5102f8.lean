import FaceLaw

/-! Classify the attained lateral interface. Requiring only that two
on-interface words compose to another on-interface word gives precisely
one of the four graph subgroups in QuaternionBoundaries. No chosen
embedding or marking of the two depths is part of the test. -/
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
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

def FlatProduct (P : Chart) := ∀ u v, Diagonal P u → Diagonal P v → Diagonal P (u++v)
def Graph (i : Fin 4) (g : G) := g = emb i (pq g)
def On (P : Chart) (g : G) := Diagonal P (spell g)
def Shape (P : Chart) (i : Fin 4) := ∀ u, Diagonal P u ↔ Graph i (home u)

theorem same_home (C : Coordinates P k) (l : home u = home v) : P u = P v :=
  (ext P u v).mpr ⟨(C.1 _ _).mpr (congrArg (project k) l),
    (C.2 _ _).mpr (congrArg (project (!k)) l)⟩

theorem on_home (C : Coordinates P k) (u : Path) : On P (home u) ↔ Diagonal P u := by
  unfold On Diagonal left right
  rw [same_home C (reach (home u))]

theorem single (C : Coordinates P k) (g h : G) (a : On P g) (b : On P h)
    (l : project k g = project k h) : g = h := by
  have p := C.1 (spell g) (spell h)
  have q := C.2 (spell g) (spell h)
  rw [reach,reach] at p q
  exact (paired k g h).mp ⟨l,q.mp (Eq.trans (Eq.symm a) ((p.mpr l).trans b))⟩

theorem hit (C : Coordinates P k) (d : Feet P) (x : E) : ∃ g, On P g ∧ project k g = x := by
  obtain ⟨v,a,b⟩ := ((feet_iff _).mp d (spell (Joint.sec x))).1
  have l := (C.1 _ _).mp a
  rw [reach,section_law.2.1] at l
  exact ⟨_,(on_home C v).mpr (a.trans b.symm),l⟩

theorem closed_on (C : Coordinates P k) (p : FlatProduct P) (g h : G) (a : On P g) (b : On P h) :
    On P (gmul g h) := by
  have j := (on_home C _).mpr (p _ _ a b)
  rwa [(Joint.append true (wired false) _ _).1,reach,reach] at j

theorem graph_mul (a b : G) (h : Graph i a) (l : Graph i b) : Graph i (gmul a b) := by
  unfold Graph at *
  conv => lhs; rw [h,l,graphs.1]
  conv => rhs; rw [h,l,graphs.1,graphs.2]

theorem generators : ∀ k g h, project k g = 1 → project k h = 4 →
    ∃ i, Graph i g ∧ Graph i h := by unfold Graph; decide +kernel

theorem graph_single : ∀ i k g h, Graph i g → Graph i h → project k g = project k h → g = h := by
  unfold Graph; decide +kernel

theorem graph_from (k : Bool) (sat : ∀ u, On P (home u) ↔ Diagonal P u)
    (cl : ∀ g h, On P g → On P h → On P (gmul g h))
    (sur : ∀ a, ∃ g, On P g ∧ project k g = a) (off : OpenPair P) :
    ∃ i, Shape P i := by
  obtain ⟨g,a,l⟩ := sur 1
  obtain ⟨h,b,n⟩ := sur 4
  obtain ⟨i,u,v⟩ := generators k g h l n
  let B := fun x => ∃ z, On P z ∧ Graph i z ∧ project k z = x
  have join (x y) (f : B x) (e : B y) : B (H x y) := by
    obtain ⟨r,w,t,rfl⟩ := f
    obtain ⟨s,o,m,rfl⟩ := e
    exact ⟨_,cl _ _ w o,graph_mul _ _ t m,section_law.2.2.2.2.2 _ _ _⟩
  have one : B 1 := ⟨g,a,u,l⟩
  have four : B 4 := ⟨h,b,v,n⟩
  have zero : B 0 := join _ _ (join _ _ one one) (join _ _ one one)
  have cover := Joint.span true B zero join one four (by decide)
  refine ⟨i,fun w => ?_⟩
  rw [← sat]
  obtain ⟨z,f,e,t⟩ := cover (project k (home w))
  refine ⟨fun j => ?_,fun j => (graph_single _ _ _ _ e j t) ▸ f⟩
  by_cases eq : z = home w
  · exact eq ▸ e
  obtain ⟨w',bad⟩ := off
  obtain ⟨y,r,l⟩ := sur (project k (home w'))
  have iden : ∀ k z g y b, project k z = project k g → z ≠ g → project k y = project k b →
      b = y ∨ b = gmul (gmul (Joint.rev z) g) y := by
    intro k z g y b a n u
    have step : ∀ k z g, project k z = project k g → z ≠ g →
        gmul (Joint.rev z) g = (if k then gmul TwistStudy.z tt else tt) := by decide +kernel
    rw [step k z g a n]
    exact (by decide +kernel : ∀ k y b, project k y = project k b →
      b = y ∨ b = gmul (if k then gmul TwistStudy.z tt else tt) y) k y b u
  apply False.elim
  apply bad
  rw [← sat]
  rcases iden _ _ _ _ _ t eq l with he|he
  · rw [he]; exact r
  · rw [he]; exact cl _ _ (cl _ _ (cl _ _ (cl _ _ f f) f) j) r

theorem graph_eq (C : Coordinates P k) (d : Feet P) (p : FlatProduct P) (n : OpenPair P) :
    ∃ i, Shape P i := graph_from k (on_home C) (closed_on C p) (hit C d) n

theorem graph_unique (g : Shape P i) {j : Fin 4} (h : Shape P j) : i = j := by
  have l (w : G) : Graph i w ↔ Graph j w := by
    have e := (g (spell w)).symm.trans (h _)
    rwa [reach] at e
  exact (by unfold Graph; decide +kernel : ∀ i j,
    (Graph i 1 ↔ Graph j 1) → (Graph i 2 ↔ Graph j 2) → i = j) i j (l 1) (l 2)

theorem of_graph (h : Shape P i) : FlatProduct P := by
  intro u v a b
  rw [h,(Joint.append true (wired false) _ _).1]
  exact graph_mul _ _ ((h u).mp a) ((h v).mp b)

#print axioms same_home
#print axioms on_home
#print axioms single
#print axioms hit
#print axioms closed_on
#print axioms graph_mul
#print axioms generators
#print axioms graph_single
#print axioms graph_from
#print axioms graph_eq
#print axioms graph_unique
#print axioms of_graph
end TwistStudy.Memory.React.Formation.Handoff.Meridian
