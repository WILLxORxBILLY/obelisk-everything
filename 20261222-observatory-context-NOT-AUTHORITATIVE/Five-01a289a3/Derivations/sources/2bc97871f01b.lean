import DepthPairs

/-! An inhabited pair on the existing sixteen-state machine for every preparation. Even the one-letter coincidence tests and all letter squares agree. Fixing the seam on distinct pairs has a different consequence. -/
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
variable {k : Bool} {i : Fin 4}


theorem same_port_same_image {Q : Chart} {d : Wiring}
    (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1) (ha : Decorates F z₀ a₀ l₀ A)
    (r : Reuse m x) (J : Join m x A P c e) (K : Join m x A Q c e)
    (p : FaithfulPoint m x P) (q : FaithfulPoint m x Q) (l : Feet P) (y : Feet Q)
    (b : SameSeam P d) (g : SameSeam Q d) : Rectangle P ↔ Rectangle Q := by
  have u := (same_port hf hz a ha r J p (.inl l) b).2.2.2.2.2.1
  have v := (same_port hf hz a ha r K q (.inl y) g).2.2.2.2.2.1
  rw [pair_failure_iff hf hz a ha r J p l u (seam_cut b),
      pair_failure_iff hf hz a ha r K q y v (seam_cut g)]
  have eq (w : Path) : EqualFeet P w ↔ EqualFeet Q w := (b w).trans (g w).symm
  simp only [PairFailure,eq]

theorem small_words :
    (EqualFeet (direct false) [] ↔ EqualFeet (squareChart false 1) []) ∧
    (∀ i, ¬EqualFeet (direct false) [i] ∧ ¬EqualFeet (squareChart false 1) [i] ∧
      EqualFeet (direct false) [i,i] ∧ EqualFeet (squareChart false 1) [i,i]) ∧
    EqualFeet (direct false) [1,2] ∧ ¬EqualFeet (squareChart false 1) [1,2] := by
  have b : Good 1 := by unfold Good; decide
  have eq (w : Path) := direct_shape false w
  simp only [together,eq,gate_eq false b,Graph]
  decide +kernel

open Return in
theorem fixed_example (x : Point) :
    Reuse example16 x ∧ Excludes example16 ∧
    ∃ A c e, Decorates twist tt 0 0 A ∧ Table A H ∧ Both example16 c e ∧
      Candidate example16 x A c e (direct false) ∧ ¬Rectangle (direct false) ∧
      Cost (direct false) 8 2 ∧
      Candidate example16 x A c e (squareChart false 1) ∧ Rectangle (squareChart false 1) ∧
      Cost (squareChart false 1) 4 4 ∧
      ∀ u v w z, ∃ Q, FullRival example16 x A c e Q ∧
        CheckAt (left Q) u v ∧ CheckAt (left Q) w z := by
  obtain ⟨_,A,_,_,_,ha,_,T,_⟩ := wired_kits
  have reg := example16.regular_iff.mp realized
  have r := reuse_test realized x
  obtain ⟨c,e,j,l,h⟩ := model_join reg x T 0
  have q : Quotients c e false := ⟨fun u v => (l u v).symm.trans ((coord_model 0).1 u v),
    fun u v => (h u v).symm.trans ((coord_model 0).2 u v)⟩
  have b := direct_candidate reg x T q j.first j.second
  obtain ⟨y,g⟩ := full_candidate (rival reg x T q j.first j.second (r := 1) (by unfold Good; decide))
  have count {U : Chart} (a : Candidate example16 x A c e U) :=
    cost_cases (t := true) r a.1 T a.2.1 a.2.2.1 a.2.2.2.1
  exact ⟨r,(excludes_iff r).mpr reg,A,c,e,ha,T,quotient_pair reg q,b,direct_gap _,
    ((count b).resolve_left (fun f => direct_gap _ f.1)).2,y,g,
    ((count y).resolve_right (fun f => f.1 g)).2,two_insufficient reg x T q j.first j.second⟩

/- Simultaneously relabel the visible axes on both readings. Toggling
the parity coordinate over nonzero classes preserves both quotient
relations. It need not preserve the group law. -/
def permute (j : Key) (b : Bool) (g : G) : G :=
  let a := (mark j).val % 4
  let v := g.val % 4
  let y := if v = a then 3 else if v = 3 then a else v
  let p := if b ∧ v ≠ 0 then 1-aa g else aa g
  ⟨(y + 4*(g.val/4%2) + 8*p)%16,by omega⟩

def reroute (j : Key) (b : Bool) (w : Path) := spell (permute j b (home w))
def exampleBand (k : Bool) (j : Key) (b : Bool) : Chart :=
  fun w => squareChart k 1 (reroute j b w)

theorem permute_twice (j : Key) (b : Bool) (g : G) :
    permute j b (permute j b g) = g := by revert j b g; decide +kernel

theorem respects (j : Key) (b k : Bool) (g h : G) (e : project k g = project k h) :
    project k (permute j b g) = project k (permute j b h) := by
  revert j b k g h; decide +kernel

theorem band_join (reg : m.Regular) (x : Point) (q : Quotients c e k)
    (a : Joint.Legal A c) (y : Joint.Legal A e) (j : Key) (b : Bool) :
    Join m x A (exampleBand k j b) c e ∧ FaithfulPoint m x (exampleBand k j b) ∧
    Feet (exampleBand k j b) ∧ Rectangle (exampleBand k j b) := by
  have ok : Good 1 := by unfold Good; decide
  have J := square_join reg x q a y ok
  have h u v := (exact_square reg x k ok u v).trans (Joint.same m (m.regular_iff.mpr reg) x u v)
  have p : FaithfulPoint m x (exampleBand k j b) := by
    intro u v
    rw [exampleBand,exampleBand,h,reroute,reroute,reach,reach,Joint.same m (m.regular_iff.mpr reg)]
    exact ⟨fun l => (permute_twice _ _ _).symm.trans
      ((congrArg (permute j b) l).trans (permute_twice _ _ _)),congrArg _⟩
  have lift (w : Path) : ∃ v, exampleBand k j b v = squareChart k 1 w := by
    refine ⟨reroute j b w,(h _ _).mpr ?_⟩
    rw [reroute,reach,reroute,reach,permute_twice]
  obtain ⟨feet,rect,_⟩ := square_all k ok
  refine ⟨⟨fun w => J.bounds (reroute j b w),fun u v => (p _ _).mpr,a,y,?_,?_⟩,p,?_,?_⟩
  · intro u v l
    apply J.radial (reroute j b u) (reroute j b v)
    rw [q.1,reroute,reroute,reach,reach]
    exact respects _ _ _ _ _ ((q.1 _ _).mp l)
  · intro u v l
    apply J.vertical (reroute j b u) (reroute j b v)
    rw [q.2,reroute,reroute,reach,reach]
    exact respects _ _ _ _ _ ((q.2 _ _).mp l)
  · intro w
    obtain ⟨⟨u,l⟩,⟨v,t⟩⟩ := feet (reroute j b w)
    obtain ⟨_,a⟩ := lift u; obtain ⟨_,z⟩ := lift v
    exact ⟨⟨_,a.trans l⟩,⟨_,z.trans t⟩⟩
  · intro u v
    obtain ⟨w,l,t⟩ := rect (reroute j b u) (reroute j b v)
    obtain ⟨z,q⟩ := lift w
    exact ⟨z,(congrArg Obelisk.pairX q).trans l,(congrArg Obelisk.pairY q).trans t⟩

theorem band_model (k : Bool) (j : Key) (b : Bool) : Band (exampleBand k j b) j b := by
  intro w
  change Diagonal (squareChart k 1) (reroute j b w) ↔ _
  rw [gate_eq k (by unfold Good; decide),reroute,reach]
  exact (by unfold band; decide +kernel : ∀ j b g, gateCode 1 (permute j b g) = 0 ↔ band j b g) _ _ _

def bandCode (j : Key) (b : Bool) (g : G) : E :=
  let v := (Context.visible g).val
  let a := (Context.visible (mark j)).val
  let x := if a = 2 then v / 2 else v % 2
  let y := if v = 0 ∨ v = a then 0 else 4
  ⟨(2*((aa g + b.toNat*x)%2)+y)%8,by omega⟩

theorem band_port {j : Key} {b : Bool} (h : Band P j b) :
    FlatProduct P ∧ ∃ d, SameSeam P d := by
  let d : Wiring := fun i => word (bandCode j b (mark i))
  have mult : ∀ j b i g, D (bandCode j b (mark i)) (bandCode j b g) =
      bandCode j b (gmul (mark i) g) := by decide +kernel
  have hit (w : Path) : away false (labels d) w = bandCode j b (home w) := by
    induction w with
    | nil => exact (by decide : ∀ j b, (0 : E) = bandCode j b 0) _ _
    | cons i w ih =>
      have l : labels d i = bandCode j b (mark i) := words _
      rw [away,ih,home,l]; exact mult _ _ _ _
  constructor
  · intro u v a t
    rw [h,(Joint.append true (wired false) _ _).1]
    exact (by unfold band; decide +kernel : ∀ j b g l, band j b g → band j b l →
      band j b (gmul g l)) _ _ _ _ ((h _).mp a) ((h _).mp t)
  · refine ⟨d,fun w => ?_⟩
    rw [together,h,Memory.closure,compiled,hit]
    exact (by unfold band; decide +kernel : ∀ j b g,
      band j b g ↔ yes (bandCode j b g) = true) _ _ _

theorem six_attained (reg : m.Regular) (x : Point) (tab : Table A H) (q : Quotients c e k)
    (a : Joint.Legal A c) (y : Joint.Legal A e) (j : Key) (b : Bool) :
    Candidate m x A c e (exampleBand k j b) ∧ Rectangle (exampleBand k j b) ∧
      Band (exampleBand k j b) j b := by
  obtain ⟨J,p,d,rect⟩ := band_join reg x q a y j b
  have h := band_model k j b
  obtain ⟨cl,w,g⟩ := band_port h
  have mr := (marked_iff (t := true) J tab).mpr ⟨(relation g _).mpr rfl,cl⟩
  have um := (unmarked_iff (t := true) J tab mr).mpr (seam_cut g)
  refine ⟨⟨J,p,d,cl,⟨[0],[1],?_⟩,⟨[0],[1],?_⟩,um,w,g⟩,rect,h⟩
  · change left (squareChart k 1) (reroute j b [0,1]) ≠ left (squareChart k 1) (reroute j b [1,0])
    rw [(square_coords _ _ _).1,(square_coords _ _ _).1,Ne,equal4,reroute,reroute,reach,reach]
    exact (by decide +kernel : ∀ k j b, rowAt k 1 (permute j b (home [0,1])) ≠
      rowAt k 1 (permute j b (home [1,0]))) _ _ _
  · change right (squareChart k 1) (reroute j b [0,1]) ≠ right (squareChart k 1) (reroute j b [1,0])
    rw [(square_coords _ _ _).2,(square_coords _ _ _).2,Ne,equal4,reroute,reroute,reach,reach]
    exact (by decide +kernel : ∀ k j b, colAt k 1 (permute j b (home [0,1])) ≠
      colAt k 1 (permute j b (home [1,0]))) _ _ _

#print axioms same_port_same_image
#print axioms small_words
#print axioms fixed_example
#print axioms permute_twice
#print axioms respects
#print axioms band_join
#print axioms band_model
#print axioms band_port
#print axioms six_attained
end TwistStudy.Memory.React.Formation.Handoff.Meridian
