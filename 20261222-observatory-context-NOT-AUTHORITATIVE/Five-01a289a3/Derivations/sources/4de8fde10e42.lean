import DepthOptimum

/-! Comparing the two feet alone. Under product closure and cut invariance a full square is detected by a pair of distinct mismatched letters whose product is still mismatched. -/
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


def PairFailure (P : Chart) := ∃ i j : Key, i ≠ j ∧
  ¬EqualFeet P [i] ∧ ¬EqualFeet P [j] ∧ ¬EqualFeet P [i,j]

theorem short_repairs (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (cut : Cut P)
    (pass : ∀ i j, ¬Diagonal P [i] → ¬Diagonal P [j] → Diagonal P [i,j]) :
    OneCorrection P := by
  have idle := idle_of_feet J tab d cl
  have init (w) : Diagonal P w ↔ startAt P w = startAt P [] := by
    rw [base_fixed J tab cl idle,stepAt,List.append_nil]
  have letter (w) : ¬Diagonal P w → ∃ i, ¬Diagonal P [i] ∧ startAt P w = startAt P [i] := by
    induction w with
    | nil => exact fun h => False.elim (h idle)
    | cons i w ih =>
      intro off
      have eq : startAt P (i::w) = carry P [i] (startAt P w) := (stepAt (P := P) [i] w).symm
      by_cases a : Diagonal P w
      · rw [(init w).mp a,stepAt,List.append_nil] at eq
        exact ⟨i,fun h => off ((init _).mpr (eq.trans ((init _).mp h))),eq⟩
      obtain ⟨j,b,e⟩ := ih a
      by_cases l : Diagonal P [i]
      · exact ⟨j,b,eq.trans (((base_free J tab cl idle cut _ _).mp l).trans e)⟩
      rw [e,stepAt] at eq
      exact False.elim (off ((init _).mpr (eq.trans ((init _).mp (pass _ _ l b)))))
  obtain ⟨w,h⟩ := has_off r J tab p
  obtain ⟨i,b,_⟩ := letter w h
  refine ⟨[i],fun v n => ?_⟩
  obtain ⟨j,a,l⟩ := letter v n
  exact Eq.mpr (congrFun (congrArg Subtype.val l) [i]) (pass _ _ b a)

theorem distinct_tests (reg : m.Regular) (J : Join m x A P c e) (cl : FlatProduct P)
    (h : ¬PairFailure P) (i j : Key) (a : ¬Diagonal P [i]) (b : ¬Diagonal P [j]) :
    Diagonal P [i,j] := by
  have test (i j : Key) (n : i ≠ j) (l : ¬Diagonal P [i]) (y : ¬Diagonal P [j]) :
      Diagonal P [i,j] := Classical.byContradiction fun q =>
    h ⟨i,j,n,mt (together _ _).mp l,mt (together _ _).mp y,mt (together _ _).mp q⟩
  by_cases ne : i ≠ j
  · exact test _ _ ne a b
  have sq (u : Path) (g : Diagonal P u) (e : home [i,j] = home (u++u)) : Diagonal P [i,j] := by
    have k := J.state _ _ ((Joint.same m (m.regular_iff.mpr reg) _ _ _).mpr e)
    unfold Diagonal left right; rw [k]; exact cl _ _ g g
  have eq : i = j := by grind
  by_cases z : ∃ k, Diagonal P [k]
  · obtain ⟨k,l⟩ := z
    apply sq [k] l
    rw [eq]; exact (by decide +kernel : ∀ i k, home [i,i] = home ([k]++[k])) _ _
  · have g := test 0 1 (by decide) (fun u => z ⟨_,u⟩) (fun u => z ⟨_,u⟩)
    apply sq [0,1] g
    rw [eq]; exact (by decide +kernel : ∀ i, home [i,i] = home ([0,1]++[0,1])) _

theorem pair_failure_iff (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (cut : Cut P) :
    Rectangle P ↔ PairFailure P := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  have reg := ((options_iff F hf z₀ hz a a₀ l₀ ha r).mp
    (by_cut r J tab p cut (.inl d))).1
  constructor
  · intro rect
    exact Classical.byContradiction fun n => (one_step r J tab p d cl).2.mpr
      (short_repairs r J tab p d cl cut (distinct_tests reg J cl n)) rect
  · rintro ⟨i,j,_,l,y,u⟩
    apply Classical.byContradiction; intro n
    have T := (forced_data hf hz a ha r J (wide_faithful r p) d n).2.2.2.1
    obtain ⟨_,_,z⟩ := exact_gap r J T p d cl n
    obtain ⟨k,g⟩ := graph_eq z d cl (has_off r J tab p)
    rw [together,g] at l y u
    exact u ((by unfold Graph; decide +kernel : ∀ k i j,
      ¬ Graph k (home [i]) → ¬ Graph k (home [j]) → Graph k (home [i,j])) _ _ _ l y)

/- The six cyclic subgroups above a single visible direction. -/
def band (j : Key) (b : Bool) (g : G) :=
  (Context.visible g = 0 ∧ aa g = 0) ∨
  (Context.visible g = Context.visible (mark j) ∧ aa g = b.toNat)

def Band (P : Chart) (j : Key) (b : Bool) :=
  ∀ w, Diagonal P w ↔ band j b (home w)

def powWord (w : Path) (i : Fin 4) : Path :=
  if i = 0 then [] else if i = 1 then w else if i = 2 then w++w else cube w

def powVal (g : G) (i : Fin 4) : G :=
  if i = 0 then 0 else if i = 1 then g else if i = 2 then gmul g g else gmul (gmul g g) g

theorem powers (w : Path) (i : Fin 4) : home (powWord w i) = powVal (home w) i := by
  unfold powWord powVal
  split
  · rfl
  split
  · rfl
  split
  · exact (Joint.append true (wired false) _ _).1
  · rw [cube,(Joint.append true (wired false) _ _).1,(Joint.append true (wired false) _ _).1]

theorem four_powers (g : G) (n : Context.visible g ≠ 0) :
    (∀ i j, powVal g i = powVal g j → i = j) ∧
    ∃ j b, ∀ z, (∃ i, powVal g i = z) ↔ band j b z := by
  unfold band; revert g; decide +kernel

theorem active_foot (r : Reuse m x) (J : Join m x A P c e) (tab : Table A H)
    (p : FaithfulPoint m x P) (d : Feet P) : ∃ w, Diagonal P w ∧ visibleAt w ≠ 0 := by
  have noncentral {c : Kit} {s : Send} {f : Depth}
      (q : Models c true s) (h : FromKit c f) (j : ReadsState m x f) (o : OrderTest f)
      (arm : f = left P ∨ f = right P) : ∃ w, Diagonal P w ∧ visibleAt w ≠ 0 := by
    obtain ⟨k,y⟩ := (Privilege.branch q (orders r q (shared r q h j ⟨[],o⟩))).mpr rfl
    apply Classical.byContradiction; intro no
    apply fewer_sixteen _ d (wide_faithful r p)
    refine ⟨f [],f [0,0],fun w a => ?_⟩
    have v : visibleAt w = 0 := Classical.byContradiction fun n => no ⟨w,a,n⟩
    have l : left P w = f w := by rcases arm with rfl|rfl; exact rfl; exact a
    rw [l]
    rcases (by decide +kernel : ∀ k g, Context.visible g = 0 →
      project k g = project k (home []) ∨ project k g = project k (home [0,0])) k _ v with b|b
    · exact .inl (h _ _ ((y _ _).mpr b))
    · exact .inr (h _ _ ((y _ _).mpr b))
  obtain ⟨u,v,g⟩ := test_of_faithful p
  by_cases l : left P (u++v) = left P (v++u)
  · obtain ⟨_,q⟩ := (realizations (t := true) tab).1 e J.second
    exact noncentral q J.vertical (states J).2
      ⟨u,v,fun h => g ((ext _ _ _).mpr ⟨l,h⟩)⟩ (.inr rfl)
  · obtain ⟨_,q⟩ := (realizations (t := true) tab).1 c J.first
    exact noncentral q J.radial (states J).1 ⟨u,v,l⟩ (.inl rfl)

theorem full_band (reg : m.Regular) (r : Reuse m x) (J : Join m x A P c e) (tab : Table A H)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (rect : Rectangle P) :
    ∃ j b, Band P j b := by
  obtain ⟨w,l,n⟩ := active_foot r J tab p d
  obtain ⟨inj,j,b,g⟩ := four_powers (home w) n
  have diag (i : Fin 4) : Diagonal P (powWord w i) := by
    unfold powWord; split
    · exact idle_of_feet (t := true) J tab d cl
    split
    · exact l
    split
    · exact cl _ _ l l
    · exact cl (w++w) w (cl _ _ l l) l
  obtain ⟨_,⟨f,y⟩⟩ := ((depth_data (t := true) r J tab p d cl).resolve_right
    (fun h => h.1 rect)).2.1
  have same u v := (p u v).trans (Joint.same m (m.regular_iff.mpr reg) x u v)
  have join u v (a : Diagonal P u) (b : Diagonal P v) (t : f u = f v) : home u = home v := by
    have k := criterion.mp y _ _ t
    exact (same _ _).mp ((ext _ _ _).mpr ⟨k,(Eq.symm a).trans (k.trans b)⟩)
  have onto := onto_fin (fun i => f (powWord w i)) (fun i j e => inj i j (by
    rw [← powers,← powers]; exact join _ _ (diag i) (diag j) e))
  refine ⟨j,b,fun u => ?_⟩
  rw [← g]
  constructor
  · intro a
    obtain ⟨i,t⟩ := onto (f u)
    exact ⟨i,(powers w i).symm.trans (join _ _ (diag i) a t)⟩
  · rintro ⟨i,h⟩
    have e := (same _ _).mpr ((powers w i).trans h)
    unfold Diagonal left right; rw [← e]; exact diag i

def Arrives (P : Chart) (i : Key) :=
  ∃ w, EqualFeet P w ∧ visibleAt w = Context.visible (mark i)

theorem band_axis {j : Key} {b : Bool} (h : Band P j b) (l : Key) :
    Arrives P l ↔ l = j := by
  constructor
  · rintro ⟨w,a,n⟩
    have e := (h w).mp ((together _ _).mp a)
    exact (by unfold band; decide +kernel : ∀ j b g l, band j b g →
      Context.visible g = Context.visible (mark l) → l = j) _ _ _ _ e n
  · intro e; subst l
    obtain ⟨g,a,n⟩ := (by unfold band; decide +kernel : ∀ j b,
      ∃ g, band j b g ∧ Context.visible g = Context.visible (mark j)) j b
    exact ⟨spell g,(together _ _).mpr ((h _).mpr (by rwa [reach])),by rwa [visibleAt,reach]⟩

theorem band_unique {j l : Key} {a b : Bool} (h : Band P j a) (k : Band P l b) :
    j = l ∧ a = b := by
  have eq (g : G) : band j a g ↔ band l b g := by
    have t := (h (spell g)).symm.trans (k _)
    rwa [reach] at t
  exact (by unfold band; decide +kernel : ∀ j l a b,
    (∀ g, band j a g ↔ band l b g) → j = l ∧ a = b) _ _ _ _ eq

theorem all_axes (h : Shape P i) (j : Key) : Arrives P j := by
  obtain ⟨g,a,n⟩ := (by unfold Graph; decide +kernel : ∀ i j,
    ∃ g, Graph i g ∧ Context.visible g = Context.visible (mark j)) i j
  exact ⟨spell g,(together _ _).mpr ((h _).mpr (by rwa [reach])),by rwa [visibleAt,reach]⟩

theorem six_or_four (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (cut : Cut P) :
    (Rectangle P ∧ Cost P 4 4 ∧ ∃ j b, Band P j b ∧ ∀ l, Arrives P l ↔ l = j) ∨
    (¬Rectangle P ∧ Cost P 8 2 ∧ (∀ l, Arrives P l) ∧ ∃ i, Shape P i) := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨reg,w⟩ := (options_iff F hf z₀ hz a a₀ l₀ ha r).mp
    (by_cut r J tab p cut (.inl d))
  have T := ((end_iff F hf z₀ hz a a₀ l₀).2 A ha).2.1.mpr w
  rcases cost_cases r J tab p d cl with ⟨rect,b⟩|⟨gap,b⟩
  · obtain ⟨j,g,h⟩ := full_band reg r J T p d cl rect
    exact .inl ⟨rect,b,j,g,h,band_axis h⟩
  · obtain ⟨_,_,z⟩ := exact_gap r J T p d cl gap
    obtain ⟨_,h⟩ := graph_eq z d cl (has_off r J tab p)
    exact .inr ⟨gap,b,all_axes h,_,h⟩

theorem two_directions (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (cut : Cut P) :
    ¬Rectangle P ↔ ∃ i j, i ≠ j ∧ Arrives P i ∧ Arrives P j := by
  rcases six_or_four hf hz a ha r J p d cl cut with
    ⟨rect,_,_,_,_,axis⟩|⟨gap,_,all,_⟩
  · refine ⟨fun n => False.elim (n rect),?_⟩
    rintro ⟨i,j,n,u,v⟩
    exact False.elim (n (((axis i).mp u).trans ((axis j).mp v).symm))
  · exact ⟨fun _ => ⟨0,1,by decide,all 0,all 1⟩,fun _ => gap⟩

#print axioms short_repairs
#print axioms distinct_tests
#print axioms pair_failure_iff
#print axioms powers
#print axioms four_powers
#print axioms active_foot
#print axioms full_band
#print axioms band_axis
#print axioms band_unique
#print axioms all_axes
#print axioms six_or_four
#print axioms two_directions
end TwistStudy.Memory.React.Formation.Handoff.Meridian
