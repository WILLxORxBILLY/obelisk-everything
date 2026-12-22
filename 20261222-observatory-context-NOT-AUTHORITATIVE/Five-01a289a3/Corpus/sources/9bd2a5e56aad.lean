import PortBond

/-! The two placements of a change are tested by sharing both exterior
ports. A common assignment is a property of a closed diagram. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Bond
open Context Circuit Circuit.Routes
set_option maxHeartbeats 6000000
abbrev blank : Rec := (false,false)
abbrev markBit : Rec := (true,false)
abbrev signBit : Rec := (false,true)

theorem unit (v : Rec) : plusR v blank = v ∧ plusR blank v = v := by
  cases v; simp [plusR]

theorem cancel (x y z : Rec) : plusR x y = plusR x z ↔ y = z := by
  rcases x with ⟨a,b⟩; rcases y with ⟨c,d⟩; rcases z with ⟨e,f⟩
  exact (by decide : ∀ a b c d e f : Bool,
    plusR (a,b) (c,d) = plusR (a,b) (e,f) ↔ (c,d) = (e,f)) _ _ _ _ _ _

theorem assocR (x y z : Rec) : plusR (plusR x y) z = plusR x (plusR y z) := by
  simp only [plusR,Bool.xor_assoc]

theorem commR (x y : Rec) : plusR x y = plusR y x := by
  simp only [plusR,Bool.xor_comm]

-- Coordinates for a relation, not a time evolution.
def edge (g : G) (v : Rec) : Rel := fun x y => y = plusR (parity.act g x) v

theorem realised (xs : List I) (v : Rec) :
    edge (history xs) v = join (chain xs) (slip v) := by
  funext u w; apply propext
  simp [edge,join,chain_law,slip_law]

theorem glue (g h : G) (v w : Rec) :
    join (edge g v) (edge h w) = edge (gmul g h) (plusR (parity.act h v) w) := by
  funext x y; apply propext
  simp only [join,edge,parity.compose,exists_eq_left,additive,assocR]
  rw [commute parity parity h g]

theorem same_ports (g : G) (u v : Rec) :
    compatible (edge g u) (edge g v) ↔ u = v := by
  constructor
  · rintro ⟨x,y,h,k⟩
    exact (cancel _ _ _).mp (h.symm.trans k)
  · rintro rfl
    exact ⟨blank,_,rfl,rfl⟩

theorem rigid (g : G) (u v : Rec) : edge g u = edge g v ↔ u = v := by
  constructor
  · intro h
    apply (same_ports _ _ _).mp
    rw [h]
    exact (same_ports _ _ _).mpr rfl
  · intro h; rw [h]

theorem switched (g : G) (v : Rec) : rev (edge g v) = edge g (parity.act g v) := by
  funext u w; apply propext
  change u = plusR (parity.act g w) v ↔ w = plusR (parity.act g u) (parity.act g v)
  have h (x : Rec) : parity.act g (parity.act g x) = x := by
    rw [normal,normal,invol]
  constructor
  · intro e
    rw [e,additive,h,assocR]
    have c (x : Rec) : plusR x x = blank := by simp [plusR,blank]
    rw [c,(unit _).1]
  · intro e
    rw [e,additive,h,h,assocR]
    have c (x : Rec) : plusR x x = blank := by simp [plusR,blank]
    rw [c,(unit _).1]

theorem place (xs : List I) (v : Rec) :
    join (slip v) (chain xs) = edge (history xs) (parity.act (history xs) v) := by
  have e := switched (history xs) v
  rw [realised xs v,reflect,show rev (chain xs) = _ from flip_chain xs,
    show rev (slip v) = _ from slip_sym v] at e
  exact e

def split (xs : List I) (v : Rec) : Prop :=
  ¬ compatible (join (slip v) (chain xs)) (join (chain xs) (slip v))

theorem closed_test (xs : List I) (v : Rec) :
    split xs v ↔ aa (history xs) = 1 ∧ v.1 = true := by
  rw [split,place,← realised,same_ports,normal,sides.2.2]
  obtain ⟨m,d⟩ := v
  exact (by decide +kernel : ∀ g m d,
    shear (aa g == 1) (m,d) ≠ (m,d) ↔ aa g = 1 ∧ m = true) _ _ _

theorem reversal_test (xs : List I) (v : Rec) : split xs.reverse v ↔ split xs v := by
  unfold split
  rw [unoriented]

-- A common port assignment has no distinguished initial value. The two
-- diagrams have the same single-port projections even when they disagree.
theorem marginals (g : G) (v : Rec) (x : Rec) :
    (∃ y, edge g v x y) ∧ (∃ y, edge g v y x) := by
  refine ⟨⟨_,rfl⟩,?_⟩
  change ∃ y, rev (edge g v) x y
  rw [switched]
  exact ⟨_,rfl⟩

theorem triangle : split [2,1,0] markBit ∧ split [0,1,2] markBit ∧
    history [2,1,0] = tt ∧ history [0,1,2] = gmul z tt ∧
    chain [2,1,0] = chain [0,1,2] := by
  rw [closed_test,closed_test,show chain [2,1,0] = chain [0,1,2] from unoriented [0,1,2]]
  exact ⟨by decide,by decide,by decide,by decide,rfl⟩

-- Reflection exchanges the two placements. It leaves their incompatibility
-- unchanged, and precludes a reflection-invariant choice of one of them.
theorem no_preferred_end (xs : List I) (v : Rec) (h : split xs v)
    (P : Rel) (hp : P = join (slip v) (chain xs) ∨ P = join (chain xs) (slip v)) :
    rev P ≠ P := by
  have ne : join (slip v) (chain xs) ≠ join (chain xs) (slip v) := by
    rw [place,← realised,Ne,rigid]
    unfold split at h
    rwa [place,← realised,same_ports] at h
  rcases hp with rfl|rfl <;>
    rw [reflect, show rev (chain xs) = _ from flip_chain xs,
      show rev (slip v) = _ from slip_sym v]
  · exact Ne.symm ne
  · exact ne

#print axioms glue
#print axioms switched
#print axioms closed_test
#print axioms marginals
#print axioms triangle
#print axioms no_preferred_end
end TwistStudy.Bond
