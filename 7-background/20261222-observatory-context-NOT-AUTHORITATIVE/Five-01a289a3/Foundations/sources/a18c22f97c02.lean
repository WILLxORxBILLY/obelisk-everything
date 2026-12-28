import CarrySharp

/-! The two actual fields determine every continuation. One current hit on each arm forces the full boundary through any local process. In the countermodels each arm's maximal reusable signal supplies precisely the missing information of the other. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {P : Chart} {j : Key} {b o : Bool} {L R : Path → Path} {s : Fin 4}

variable {m : Return.Machine} {x : Point} {c e : Kit} {A : Dec}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

theorem joint_cut (D : Data P k) (S : Path → Y → Prop) (v w : Path) :
    (delivers S (hit (left P) v) ∧ delivers S (hit (right P) w)) ↔
      total S ∧ keeps S P := by
  rw [retain (attained D.first v),retain (attained D.second w),decoder,decoder,decoder]
  have both (u v) : output k u = output k v ∧ output (!k) u = output (!k) v ↔ P u = P v :=
    (paired k (home u) (home v)).trans (D.point u v).symm
  exact ⟨fun g => ⟨g.1.1,fun u v y d e =>
    (both u v).mp ⟨g.1.2 _ _ y d e,g.2.2 _ _ y d e⟩⟩,
    fun g => ⟨⟨g.1,fun u v y d e => ((both u v).mpr (g.2 _ _ y d e)).1⟩,
      ⟨g.1,fun u v y d e => ((both u v).mpr (g.2 _ _ y d e)).2⟩⟩⟩

theorem result (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : OrderTest (left P)) (y : OrderTest (right P)) :
    runs (wire (Joint.actual m x)) ∧ forecasts (Joint.actual m x) (left P) ∧
    forecasts (Joint.actual m x) (right P) ∧
    ∀ v w : Path, ∀ (Y : Type) (S : Path → Y → Prop),
      ((delivers S (hit (left P) v) ∧ delivers S (hit (right P) w)) ↔
        total S ∧ keeps S P) ∧
      (runs S → keeps S (hit (left P) v) → keeps S (hit (right P) w) →
        keeps S P ∧ ∀ l r : Path, keeps S (fun u => P (l++u++r))) := by
  obtain ⟨reg,_,_,k,q⟩ := responsive_data hf hz a ha r J p l y
  have D := observed reg J q p
  refine ⟨actual_runs _ _,raw (states J).1,raw (states J).2,fun v w Y S =>
    ⟨joint_cut D S v w,fun run a b => ?_⟩⟩
  have keep := ((joint_cut D S v w).mp ⟨passes run a,passes run b⟩).2
  refine ⟨keep,fun l r => decoder.mpr fun u v y s t => ?_⟩
  have eq := (D.point u v).mp (decoder.mp keep _ _ y s t)
  apply (D.point _ _).mpr
  simp only [(Joint.append true (wired false) _ _).1,eq]

def monitors (f : Depth) (z : Path → Y) :=
  ∀ i, Recovers (fun w => (f w,z w)) (stays f i)

theorem watch (h : Reads k f) (z : Path → Y) (w : Path) :
    monitors f z ↔ delivers (wire (fun v => (f v,z v))) (hit f w) := by
  rw [wired_iff,terminal_iff h (attained h w)]
  exact short_iff h (criterion.mpr fun _ _ e => congrArg Prod.fst e)

theorem shared (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P)
    (h : FeetAt P L R) (fit : Fits c e L w) {z : Path → Y} (com : Common c e z) :
    Patch P c e w z ↔ monitors (left P) z ∧ monitors (right P) z := by
  obtain ⟨reg,_,_,k,q,_⟩ := axis_criterion hf hz a ha r u
  have D := observed reg u.1 q u.2.1
  rw [(recovery_bridge hf hz a ha r u h fit com).2]
  have t {g : Depth} {o : Bool} (d : Reads o g) :
      monitors g z ↔ forecasts (fun v => (g v,z v)) g :=
    short_iff d (criterion.mpr fun _ _ e => congrArg Prod.fst e)
  rw [t D.first,t D.second]
  exact ⟨fun p => ⟨fun i => (p i).1,fun i => (p i).2⟩,fun p i => ⟨p.1 i,p.2 i⟩⟩

def limited (f : Depth) (j i : Key) :=
  let q := part j (axis i)
  ¬forecasts f f ∧ Recovers f q ∧ runs (wire q) ∧
  q [] ≠ q [j] ∧ (∀ u, q u = q [] ∨ q u = q [j]) ∧
  (∀ u v, q (u++v) = Circuit.xor (q u) (q v)) ∧
  (∀ (Y : Type) (a : Path → Y), available f a ↔ Recovers q a) ∧
  exposes f i ∧ (∀ l, l ≠ i → ∀ w, stays f l w = false) ∧
  ∀ (Y : Type) (r : Path → Y), Recovers r f →
    (Recovers r (stays f i) ↔ forecasts r f)

theorem limit (D : Data P k) (l : Leg P f L) (h : Reads o f) (B : Band P j b)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w)) :
    ∃ i, axis i = s ∧ limited f j i := by
  obtain ⟨i,rfl⟩ := (by unfold onLine; decide : ∀ j s, ¬onLine j s → ∃ i, axis i = s) _ _ n
  exact ⟨i,rfl,band_bad D l h B n fold,projects D l fold,part_runs n,
    (two_values n).1,(two_values n).2,part_mul n,fun _ _ => maximum D l h B n fold,
    sensitive_letter D l h B n fold rfl⟩

theorem two_letters (D : Data P k) (h : FeetAt P L R) (B : Band P j b)
    (rect : Rectangle P) :
    ∃ i l, i ≠ l ∧ i ≠ j ∧ l ≠ j ∧ limited (left P) j i ∧ limited (right P) j l := by
  obtain ⟨s,t,n,m,ne,fold⟩ := grid_rank D h B rect
  obtain ⟨i,p,v⟩ := limit D (legs h).1 D.first B n (fun u => (fold u).1)
  obtain ⟨l,q,w⟩ := limit D (legs h).2 D.second B m (fun u => (fold u).2)
  exact ⟨i,l,fun e => ne (p.symm.trans ((congrArg axis e).trans q)),
    fun e => n (.inr (p.symm.trans (congrArg axis e))),
    fun e => m (.inr (q.symm.trans (congrArg axis e))),v,w⟩

open Return in
theorem controls (x : Point) :
    Reuse example16 x ∧ ∃ A c e, Decorates twist tt 0 0 A ∧ Table A H ∧
      (∀ i, Candidate example16 x A c e (model i) ∧
        ∀ n (t : Fin n → Path) w, Recovers (menu t (hit (left (model i)) w)) (output false) →
          7 ≤ n) ∧
      ∀ j b, let P := exampleBand false j b
        Candidate example16 x A c e P ∧
        ∃ i l, i ≠ l ∧ i ≠ j ∧ l ≠ j ∧ limited (left P) j i ∧ limited (right P) j l := by
  obtain ⟨reuse,_,A,c,e,d,T,q,g,y⟩ := same_machine x
  refine ⟨reuse,A,c,e,d,T,fun i => ⟨(g i).1,fun _ t w => seven_needed (k := false) (coord_model i).1 w t⟩,?_⟩
  intro j b
  have C := (y j b).1
  have reg := example16.regular_iff.mp realized
  obtain ⟨_,_,feet,rect⟩ := band_join reg x q C.1.first C.1.second j b
  obtain ⟨L,R,h⟩ := selections feet
  exact ⟨C,two_letters (observed reg C.1 q C.2.1) h (band_model false j b) rect⟩

/-- For two independently variable depths, any signal of the other arm that
completes this arm must reveal the other arm's entire reusable part. -/
def supplies (f g : Depth) (q : Path → Fin 4) :=
  ∀ (Y : Type) (a : Path → Y), Recovers g a →
    (forecasts (fun w => (f w,a w)) f ↔ Recovers a q)

theorem cross_iff {g : Depth} {t : Fin 4}
    (D : Data P k) (l : Leg P f L) (r : Leg P g R) (h : Reads o f)
    (rect : ∀ u v, ∃ w, f w = f u ∧ g w = g v)
    (n : ¬onLine j s) (m : ¬onLine j t) (ne : s ≠ t)
    (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    (other : ∀ w, visibleAt (R w) = foldTo j t (visibleAt w)) :
    supplies f g (part j t) := by
  have p := projects D l fold
  have q := projects D r other
  intro Y a read
  rw [recover_output h]
  constructor
  · intro good
    apply criterion.mpr
    intro u v e
    obtain ⟨w,z,y⟩ := rect u v
    have t := criterion.mp good w u (Prod.ext z ((criterion.mp read w v y).trans e.symm))
    exact (congrArg (foldTo _ _) (vis_of_output t).symm).trans (criterion.mp q w v y)
  · intro give
    apply criterion.mpr
    intro u v e
    have a1 := criterion.mp p u v (congrArg Prod.fst e)
    have a2 := criterion.mp give u v (congrArg Prod.snd e)
    have inj : ∀ j s t x y, ¬onLine j s → ¬onLine j t → s ≠ t →
        foldTo j s x = foldTo j s y → foldTo j t x = foldTo j t y → x = y := by
      unfold onLine foldTo; decide +kernel
    exact h.sign u v (inj _ _ _ _ _ n m ne a1 a2) (congrArg Prod.fst e)

theorem nonconstant {g : Depth} {i : Key} (weak : limited g j i)
    (link : supplies f g (part j (axis i))) {a : Path → Y} (use : available g a) :
    forecasts (fun w => (f w,a w)) f ↔ ∃ u v, a u ≠ a v := by
  let q := part j (axis i)
  obtain ⟨_,_,_,d,t,_,opt,_⟩ := weak
  have c := (opt Y a).mp use
  rw [link Y a (use [])]
  constructor
  · exact fun h => ⟨[],[j],fun e => d (criterion.mp h _ _ e)⟩
  · rintro ⟨x,y,e⟩
    have val (u) : q u = q [] ∧ a u = a [] ∨ q u = q [j] ∧ a u = a [j] := by
      rcases t u with h|h
      · exact .inl ⟨h,criterion.mp c _ _ h⟩
      · exact .inr ⟨h,criterion.mp c _ _ h⟩
    apply criterion.mpr
    intro u v b
    change q u = q v
    have xc := val x
    have yc := val y
    have uc := val u
    have vc := val v
    grind

theorem reciprocal (D : Data P k) (h : FeetAt P L R) (B : Band P j b)
    (rect : Rectangle P) :
    ∃ i l, i ≠ l ∧ limited (left P) j i ∧ limited (right P) j l ∧
      supplies (left P) (right P) (part j (axis l)) ∧
      supplies (right P) (left P) (part j (axis i)) ∧
      ∀ w, sideBit j w = decide (part j (axis i) w ≠ part j (axis l) w) := by
  obtain ⟨s,t,n,m,ne,fold⟩ := grid_rank D h B rect
  obtain ⟨i,p,v⟩ := limit D (legs h).1 D.first B n (fun u => (fold u).1)
  obtain ⟨l,q,w⟩ := limit D (legs h).2 D.second B m (fun u => (fold u).2)
  subst s t
  have backwards (u v) : ∃ w, right P w = right P u ∧ left P w = left P v := by
    obtain ⟨y,a,b⟩ := rect v u
    exact ⟨y,b,a⟩
  refine ⟨i,l,fun e => ne (congrArg axis e),v,w,
    cross_iff D (legs h).1 (legs h).2 D.first rect n m ne (fun u => (fold u).1)
      (fun u => (fold u).2),
    cross_iff D (legs h).2 (legs h).1 D.second backwards m n ne.symm (fun u => (fold u).2)
      (fun u => (fold u).1),fun u => ?_⟩
  exact (by unfold onLine foldTo; decide +kernel : ∀ j s t x,
    ¬onLine j s → ¬onLine j t → s ≠ t →
    Two.chi x (axis j) = decide (foldTo j s x ≠ foldTo j t x)) _ _ _ _ n m ne

/-- A field can make some nonconstant part of its present reading composable.
Every such contribution is sufficient for its partner. -/
def contributes (g f : Depth) :=
  (∃ q : Path → Fin 4, Recovers g q ∧ runs (wire q) ∧ ∃ u v, q u ≠ q v) ∧
  ∀ (Y : Type) (a : Path → Y), Recovers g a → runs (wire a) →
    (∃ u v, a u ≠ a v) → forecasts (fun w => (f w,a w)) f

theorem band_input {g : Depth} {i : Key} (weak : limited g j i)
    (link : supplies f g (part j (axis i))) : contributes g f := by
  have preserve := weak
  obtain ⟨_,r,s,d,_,_,_,_,_,_⟩ := preserve
  refine ⟨⟨_,r,s,[],[j],d⟩,fun Y a c p e => ?_⟩
  have use : available g a := by
    intro t
    have h : Recovers a (fun w => a (t++w)) :=
      wire_keeps.mp (leads p (wire_keeps.mpr (criterion.mpr fun _ _ e => e)) t)
    exact criterion.mpr fun u v z => criterion.mp h _ _ (criterion.mp c u v z)
  exact (nonconstant weak link use).mpr e

theorem graph_input {g : Depth} (h : Reads o f)
    (z : ∀ u v, f u = f v ↔ output o u = output o v)
    (gives : ∀ u v, g u = g v ↔ output k u = output k v) : contributes g f := by
  have via : Recovers g visibleAt :=
    criterion.mpr fun _ _ e => vis_of_output ((gives _ _).mp e)
  have loop : runs (wire visibleAt) := by
    apply executable.mpr
    intro i
    refine criterion.mpr fun u v eq => ?_
    exact (by decide +kernel : ∀ i g t, Context.visible g = Context.visible t →
      Context.visible (gmul (mark i) g) = Context.visible (gmul (mark i) t)) i (home u) (home v) eq
  refine ⟨⟨_,via,loop,[],[0],by decide⟩,fun _ _ _ _ _ => ?_⟩
  exact (recover_output h).mpr (criterion.mpr fun _ _ e => (z _ _).mp (congrArg Prod.fst e))

theorem mutual_input (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : OrderTest (left P)) (y : OrderTest (right P))
    (d : Feet P) (cl : FlatProduct P) :
    contributes (right P) (left P) ∧ contributes (left P) (right P) := by
  obtain ⟨reg,_,T,k,q⟩ := responsive_data hf hz a ha r J p l y
  by_cases rect : Rectangle P
  · obtain ⟨j,b,B⟩ := full_band reg r J T p d cl rect
    obtain ⟨_,_,h⟩ := selections d
    obtain ⟨_,_,_,v,w,g,t,_⟩ := reciprocal (observed reg J q p) h B rect
    exact ⟨band_input w g,band_input v t⟩
  · obtain ⟨_,z,C⟩ := exact_gap r J T p d cl rect
    have D := observed reg J z p
    exact ⟨graph_input D.first C.1 C.2,graph_input D.second C.2 C.1⟩

#print axioms joint_cut
#print axioms result
#print axioms watch
#print axioms shared
#print axioms limit
#print axioms two_letters
#print axioms controls
#print axioms cross_iff
#print axioms nonconstant
#print axioms reciprocal
#print axioms band_input
#print axioms graph_input
#print axioms mutual_input
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
