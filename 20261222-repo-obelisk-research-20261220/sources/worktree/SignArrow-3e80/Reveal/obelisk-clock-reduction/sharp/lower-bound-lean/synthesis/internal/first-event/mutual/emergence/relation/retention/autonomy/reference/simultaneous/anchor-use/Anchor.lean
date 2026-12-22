import Synchronization
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms RationalPorts.sentence
#print axioms Witness.repair
#print axioms Landmarks.noTwo

namespace Axis
open RefFrame Tandem Obelisk.One
noncomputable section
variable {P Y : Type} {H : Op P} {l : Aut H}
def sheet (l e : Aut H) : Set (Aut H) := {e,join l e}
def commute (l g : Aut H) := join l g = join g l
def gate (g e : Aut H) (x : P) := e.val (g.val (e.val.symm x))
def post (l g e : Aut H) := sheet l (join g e)
theorem turn (i : invol l) (e : Aut H) : sheet l (join l e)=sheet l e := by
  unfold sheet
  rw [undo i,Set.pair_comm]
theorem eq (i : invol l) (e f : Aut H) : sheet l e=sheet l f ↔ f=e ∨ f=join l e := by
  constructor
  · intro k
    have d : f ∈ sheet l f := Or.inl rfl
    rw [← k] at d
    exact d
  · rintro (rfl|rfl)
    · rfl
    · exact (turn i _).symm
theorem descent (i : invol l) (target : Aut H → Y) :
    Return.solve (sheet l) target ↔ ∀ e, target (join l e)=target e := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun k e => k _ _ (turn i e)
  · intro k e f d
    rcases (eq i e f).mp d with rfl|rfl
    · rfl
    · exact (k e).symm
theorem phasePrice (i : invol l) (d : l ≠ identity H) (tag : Aut H → Y) :
    Return.solve (fun e => (sheet l e,tag e)) id ↔ ∀ e, tag (join l e) ≠ tag e := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k e h
    have w : join l e=join (identity H) e :=
      (k _ _ (Prod.ext (turn i e) h)).trans (RefFrame.ext fun _ => rfl)
    exact d ((cancel e).mp w)
  · intro k e f t
    rcases (eq i _ _).mp (Prod.mk.inj t).1 with rfl|rfl
    · rfl
    · exact (k _ (Prod.mk.inj t).2.symm).elim

theorem gateEq (l g e : Aut H) : gate g (join l e)=gate g e ↔ commute l g := by
  constructor
  · intro u
    apply RefFrame.ext;intro x
    have t := congrFun u (e.val (l.val x))
    simp only [gate,join,Equiv.trans_apply,Equiv.symm_trans_apply,
      Equiv.symm_apply_apply] at t
    exact e.val.injective t.symm
  · intro d
    funext x
    have t := congrArg (fun f : Aut H => f.val (l.val.symm (e.val.symm x))) d
    change g.val (l.val (l.val.symm _)) = l.val (g.val _) at t
    rw [Equiv.apply_symm_apply] at t
    exact congrArg e.val t.symm

theorem postEq (i : invol l) (g e : Aut H) :
    post l g (join l e)=post l g e ↔ commute l g := by
  rw [post,post,eq i]
  constructor
  · rintro (d|d)
    · have t : identity H = l := by
        apply RefFrame.ext;intro x
        obtain ⟨y,rfl⟩ := g.val.surjective x
        exact e.val.injective (congrArg (fun f : Aut H => f.val y) d)
      rw [← t]
      exact RefFrame.ext fun _ => rfl
    · apply RefFrame.ext;intro x
      have k : g.val x=l.val (g.val (l.val x)) :=
        e.val.injective (congrArg (fun f : Aut H => f.val x) d)
      have r := congrArg l.val k
      rw [i _] at r
      exact r.symm
  · intro d
    right
    apply RefFrame.ext;intro x
    have k := congrArg (fun f : Aut H => f.val x) d
    change g.val (l.val x)=l.val (g.val x) at k
    change e.val (g.val x)=e.val (l.val (g.val (l.val x)))
    rw [k,i _]

theorem criterion (i : invol l) (g : Aut H) :
    (Return.solve (sheet l) (gate g) ↔ commute l g) ∧
    (Return.solve (sheet l) (post l g) ↔ commute l g) := by
  rw [descent i,descent i]
  exact ⟨⟨fun k => (gateEq l g _).mp (k (identity H)),
      fun k e => (gateEq l g e).mpr k⟩,
    ⟨fun k => (postEq i g _).mp (k (identity H)),
      fun k e => (postEq i g e).mpr k⟩⟩
theorem exposure (i : invol l) (g : Aut H) (d : ¬commute l g) :
    Return.solve (fun e => (sheet l e,gate g e)) id ∧
    Return.solve (fun e => (sheet l e,post l g e)) id := by
  have n : l ≠ identity H := by
    intro h;apply d;rw [h];exact RefFrame.ext fun _ => rfl
  exact ⟨(phasePrice i n _).mpr (fun e k => d ((gateEq l g e).mp k)),
    (phasePrice i n _).mpr (fun e k => d ((postEq i g e).mp k))⟩

theorem atPair (q : Axiom H) (e : Aut H) (a b x : P) :
    gate (exchange q a b) e x=s H (e.val a) (e.val b) x := by
  change e.val (s H a b (e.val.symm x))=_
  rw [e.property,Equiv.apply_symm_apply]
theorem anchors (q : Axiom H) (m : Room P) (g : Aut H) {a b : P} (d : a ≠ b) :
    commute g (exchange q a b) ↔
      (g.val a=a ∧ g.val b=b) ∨ (g.val a=b ∧ g.val b=a) := by
  rw [← gateEq _ _ (identity H),← rigidPair q m (g.val.injective.ne d) d]
  have w : join g (identity H)=g := RefFrame.ext fun _ => rfl
  rw [w]
  constructor
  · intro u
    apply RefFrame.ext;intro x
    exact (atPair q g a b x).symm.trans (congrFun u x)
  · intro u;funext x;rw [atPair]
    exact congrArg (fun f : Aut H => f.val x) u

theorem easy (q : Axiom H) {a b : P} (ab : a ≠ b) (m : Room P)
    (z : P) :
    Return.solve (sheet (exchange q a b)) (fun e => e.val z) ↔ z=a ∨ z=b := by
  rw [descent (swap q _ _)]
  have f := ((axiom_iff H).mp q).fixed m a b ab z
  exact ⟨fun d => f.mp (d (identity H)),fun d e => congrArg e.val (f.mpr d)⟩

def trace (l : Aut H) (e : Aut H) : List (Aut H) → List (Set (Aut H))
  | [] => [sheet l e]
  | g::gs => sheet l e :: trace l (join g e) gs
theorem allWords (i : invol l) (gs : List (Aut H)) (ok : ∀ g ∈ gs, commute l g) :
    Return.solve (sheet l) (fun e => trace l e gs) := by
  induction gs with
  | nil =>
    rw [descent i];intro e;exact congrArg (fun x => [x]) (turn i e)
  | cons g gs ih =>
    have k := (criterion i g).2.mpr (ok g (by simp))
    have u := ih (fun f h => ok f (List.mem_cons_of_mem _ h))
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u k ⊢
    intro e f t
    rw [trace,trace,t,u _ _ (k _ _ t)]
end
end Axis
#print axioms Axis.turn
#print axioms Axis.eq
#print axioms Axis.descent
#print axioms Axis.phasePrice
#print axioms Axis.gateEq
#print axioms Axis.postEq
#print axioms Axis.criterion
#print axioms Axis.exposure
#print axioms Axis.atPair
#print axioms Axis.anchors
#print axioms Axis.easy
#print axioms Axis.allWords

namespace Shadow
open Axis Pulse RefFrame RationalPorts Price Synchrony
noncomputable section

def key (e : motion) : Pt × Pt := (e.val none,e.val (some 0))
def alg (u v : Pt) := Obelisk.One.s op u v
def rotate (d : Lab) : Lab := (join l d.1,d.2)
def pack (f : Lab → Finset Pt) (d : Lab) := ({f d,f (rotate d)} : Set (Finset Pt))
def selectA (U : Set (Finset Pt)) : Set (Pt × Pt) :=
  {q | ∃ V ∈ U, ∃ a b c, Unlabelled.shape V a b c ∧ q=(a,b)}
def selectB (U : Set (Finset Pt)) : Set (Pt × Pt) :=
  {q | ∃ V ∈ U, ∃ a b c, Unlabelled.shape V a b c ∧
    q=((cook a b c).1,(cook a b c).2.1)}
def query (e : motion) (x : Pt) := alg (key e).1 (key e).2 x
theorem keySame (e : motion) : key (join l e) = key e := by
  have z : l.val none = none := RationalPorts.pole _
  have y : l.val (some 0)=some 0 := by
    change Obelisk.One.s op none (some 0) (some 0)=_
    rw [affine];norm_num
  exact Prod.ext (congrArg e.val z) (congrArg e.val y)
theorem period : Function.Involutive rotate := by
  intro d;exact Prod.ext (Tandem.undo il _) rfl
theorem flipped (f : Lab → Finset Pt) (d : Lab) : pack f (rotate d)=pack f d := by
  unfold pack;rw [period d,Set.pair_comm]
theorem reconstructA (d : Lab) : selectA (pack Raw.L d)={key d.1} := by
  have a (s : Lab) (x y z : Pt) (k : Unlabelled.shape (Raw.L s) x y z) :
      (x,y)=key s.1 := congrArg (fun q : Pt × Pt × Pt => (q.1,q.2.1)) ((Raw.selectL _ _ _ _).mp k)
  ext q;constructor
  · rintro ⟨V,t,x,y,z,u,rfl⟩
    rcases t with rfl|rfl
    · exact a _ _ _ _ u
    · exact (a _ _ _ _ u).trans (keySame d.1)
  · rintro rfl
    exact ⟨Raw.L d,Or.inl rfl,_,_,_,(Raw.selectL _ _ _ _).mpr rfl,rfl⟩
theorem reconstructB (d : Lab) : selectB (pack Raw.R d)={key d.1} := by
  have a (s : Lab) (x y z : Pt) (k : Unlabelled.shape (Raw.R s) x y z) :
      ((cook x y z).1,(cook x y z).2.1)=key s.1 := by
    have j := (Raw.selectR _ _ _ _).mp k
    have v := congrArg (fun t : Pt × Pt × Pt => cook t.1 t.2.1 t.2.2) j
    exact congrArg (fun q : Pt × Pt × Pt => (q.1,q.2.1)) (v.trans (recipe _))
  ext q;constructor
  · rintro ⟨V,t,x,y,z,u,rfl⟩
    rcases t with rfl|rfl
    · exact a _ _ _ _ u
    · exact (a _ _ _ _ u).trans (keySame d.1)
  · rintro rfl
    have k : Unlabelled.shape (Raw.R d) (d.1.val (some 2)) (d.1.val (some 3)) (d.1.val (some 4)) :=
      (Raw.selectR _ _ _ _).mpr rfl
    exact ⟨Raw.R d,Or.inl rfl,_,_,_,k,(a d _ _ _ k).symm⟩

theorem anchors : Return.solve (pack Raw.L) (fun d => key d.1) ∧
    Return.solve (pack Raw.R) (fun d => key d.1) := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d v t
    have z := congrArg selectA t
    rw [reconstructA,reconstructA] at z;simpa using z
  · intro d v t
    have z := congrArg selectB t
    rw [reconstructB,reconstructB] at z;simpa using z
theorem operator (e : motion) : query e=gate l e :=
  funext fun x => (Axis.atPair sentence e none (some 0) x).symm
theorem complete : Return.solve (pack Raw.L) (fun d => gate l d.1) ∧
    Return.solve (pack Raw.R) (fun d => gate l d.1) := by
  have k := anchors
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  have v (d f : Lab) (t : key d.1=key f.1) : gate l d.1=gate l f.1 := by
    rw [← operator,← operator];funext x;unfold query;rw [t]
  exact ⟨fun d f t => v _ _ (k.1 d f t),fun d f t => v _ _ (k.2 d f t)⟩

theorem applied (d : Lab) :
    (Raw.L d).image (query d.1) = Raw.L (rotate d) ∧
    (Raw.R d).image (query d.1) = Raw.R (rotate d) :=
  ⟨(moveSet (Raw.A d.2.1) d.1 none (some 0)).symm,
   (moveSet (Raw.B d.2.2) d.1 none (some 0)).symm⟩
theorem activeBoth (d : Lab) : Raw.L d ≠ Raw.L (rotate d) ∧ Raw.R d ≠ Raw.R (rotate d) := by
  exact ⟨fun k => Witness.movesLeft _ ((equalLeft _ _).mp ((Raw.Lfib _ _).mp k)).1,
    fun k => Witness.movesLeft _ ((equalRight _ _).mp ((Raw.Rfib _ _).mp k)).1⟩
theorem unchanged (d : Lab) :
    (pack Raw.L d,pack Raw.R d,query d.1) =
    (pack Raw.L (rotate d),pack Raw.R (rotate d),query (rotate d).1) := by
  rw [flipped,flipped];unfold query;rw [show key (rotate d).1=key d.1 from keySame d.1]
theorem noOrientation :
    ¬Return.solve (fun d => (pack Raw.L d,pack Raw.R d,query d.1)) Raw.L := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let d : Lab := (identity op,false,false)
  exact (activeBoth d).1 (h _ _ (unchanged d))
end
end Shadow
#print axioms Shadow.keySame
#print axioms Shadow.period
#print axioms Shadow.flipped
#print axioms Shadow.reconstructA
#print axioms Shadow.reconstructB
#print axioms Shadow.anchors
#print axioms Shadow.operator
#print axioms Shadow.complete
#print axioms Shadow.applied
#print axioms Shadow.activeBoth
#print axioms Shadow.unchanged
#print axioms Shadow.noOrientation

namespace PulseBit
open Axis Pulse RefFrame RationalPorts Witness Synchrony
noncomputable section

def application (x : Pt) (w : State) := gate l (right w).1 x
theorem clash (x : Pt) : l.val x ≠ r.val (l.val (r.val x)) := by
  intro h
  have g := congrArg l.val h
  change l.val (l.val x) = p.val (p.val x) at g
  rw [il x] at g
  exact Landmarks.noTwo x g
theorem apart (e : motion) (x : Pt) :
    gate l e x ≠ gate l (join r e) x := by
  intro k
  exact clash (e.val.symm x) (e.val.injective k)
theorem detect (x : Pt) : Return.solve (fun w => (record w,application x w)) id := by
  rw [repair]
  exact fun d => apart d.1 x
theorem moving (q : SeedData → Pt) :
    Return.solve (fun w => (record w,application (q w.1) w)) id := by
  rw [repair]
  exact fun d => apart d.1 (q d)
theorem cost {Y : Type} (x : Pt) (tag : State → Y) :
    Return.solve (fun w => (record w,tag w)) (application x) ↔
      ∀ d : SeedData, tag (d,false) ≠ tag (d,true) := by
  constructor
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro u d h
    exact apart d.1 x (u (d,false) (d,true) (Prod.ext ((fiber _ _).mpr rfl) h))
  · intro k
    have h := (repair tag).mpr k
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
    exact fun a b t => congrArg (application x) (h a b t)
theorem lower (x : Pt) : ¬Return.solve record (application x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let d : SeedData := (identity op,false,false)
  exact apart d.1 x (h (d,false) (d,true) ((fiber _ _).mpr rfl))
theorem upper (x : Pt) :
    Return.solve (fun w => (record w,comparePorts w)) (application x) := by
  rw [cost]
  intro d;simp [bit]

def test (x : Pt) (w : State) : Bool := by
  classical exact decide (gate l (left w).1 x=application x w)
theorem fixed (e : motion) : gate l (join l e)=gate l e :=
  (gateEq _ _ _).mpr rfl
theorem response (x : Pt) (w : State) : test x w = !w.2 := by
  rcases w with ⟨⟨e,i,j⟩,_|_⟩
  · simp [test,application,right,left,atSide]
  · simp [test,application,right,left,atSide,fixed,apart]
theorem internal (x : Pt) :
    Return.solve (fun w => (record w,test x w)) id := by
  rw [repair]
  intro d;simp [response]

-- A separately required fixed reference has a stronger obstruction.
theorem localCollision (x : Pt) :
    ¬Return.solve B (fun w => gate l w.1.1 x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  let w : State := ((identity op,false,false),false)
  let v : State := ((join r (identity op),false,false),true)
  have same : right w=right v := Prod.ext (Tandem.undo ir _).symm rfl
  exact apart _ x (k w v ((rightRaw _ _).mpr same))
theorem corrected (x : Pt) :
    Return.solve (fun w => (B w,w.2)) (fun w => gate l w.1.1 x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨e,i,j⟩,b⟩ ⟨⟨f,k,m⟩,c⟩ t
  obtain ⟨u,d⟩ := Prod.mk.inj t
  change b=c at d
  subst c
  have a := (Prod.mk.inj ((rightRaw _ _).mp u)).1
  change gate l e x=gate l f x
  cases b
  · exact congrArg (fun z => gate l z x) (show e=f from a)
  · have z : join r e=join r f := a
    have t := congrArg (join r) z
    rw [Tandem.undo ir,Tandem.undo ir] at t
    rw [t]
end
end PulseBit
#print axioms PulseBit.clash
#print axioms PulseBit.apart
#print axioms PulseBit.detect
#print axioms PulseBit.moving
#print axioms PulseBit.cost
#print axioms PulseBit.lower
#print axioms PulseBit.upper
#print axioms PulseBit.fixed
#print axioms PulseBit.response
#print axioms PulseBit.internal
#print axioms PulseBit.localCollision
#print axioms PulseBit.corrected

namespace Equalizer
open RationalPorts Obelisk.One RefFrame Capacity
noncomputable section
abbrev Line := Edge Pt
abbrev Input := Set (Set Pt)
def test (D : Input) : Set Pt :=
  {z | ∀ x y : Line, ends x ∈ D → ends y ∈ D → act op x z = act op y z}
def src (x y : Line) : Input := {ends x,ends y}
theorem check (x y : Line) (z : Pt) :
    z ∈ test (src x y) ↔ act op x z=act op y z := by
  constructor
  · exact fun f => f x y (Or.inl rfl) (Or.inr rfl)
  · intro k a b m n
    have t (u : Line) (v : ends u ∈ src x y) : act op u z=act op x z := by
      rcases v with v|v
      · exact congrFun ((faithful sentence Concrete.roomPt _ _).mpr v) _
      · exact (congrFun ((faithful sentence Concrete.roomPt _ _).mpr v) _).trans k.symm
    exact (t a m).trans (t b n).symm

theorem atEnds {u x y : Line} (i : answer op u x) (j : answer op u y) :
    act op x u.a=act op y u.a ∧ act op x u.b=act op y u.b := by
  have a : act op x u.a=u.b := (reciprocal sentence Concrete.roomPt u x).mp i
  have b : act op y u.a=u.b := (reciprocal sentence Concrete.roomPt u y).mp j
  have inv (f : Line) (v : act op f u.a=u.b) : act op f u.b=u.a := by
    rw [← v];exact ((axiom_iff op).mp sentence).twice _ _ _
  exact ⟨a.trans b.symm,(inv x a).trans (inv y b).symm⟩
theorem exactTwo {u x y : Line} (i : answer op u x) (j : answer op u y) (n : ends x ≠ ends y) :
    test (src x y)=ends u := by
  obtain ⟨a,b⟩ := atEnds i j
  ext z
  rw [check]
  constructor
  · intro k
    by_contra h
    have d : u.a ≠ z := fun e => h (.inl e.symm)
    have f : u.b ≠ z := fun e => h (.inr e.symm)
    apply n
    apply (faithful sentence Concrete.roomPt x y).mp
    have p (w : Line) : preserves op (act op w) :=
      (exchange sentence w.a w.b).property
    funext t
    apply Generators.unique (p x) (p y) _ (Generators.triple u.ne d f t)
    intro r l
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at l
    rcases l with rfl|rfl|rfl
    · exact a
    · exact b
    · exact k
  · rintro (rfl|rfl)
    · exact a
    · exact b

structure Model where
  anchor : Line
  fst : Line
  snd : Line
  diff : ends fst ≠ ends snd
  first : answer op anchor fst
  second : answer op anchor snd

def read (z : Model) := src z.fst z.snd
def target (z : Model) := act op z.anchor
theorem solved : Return.solve read target := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro u v k
  apply (faithful sentence Concrete.roomPt _ _).mpr
  exact (exactTwo u.first u.second u.diff).symm.trans
    ((congrArg test k).trans (exactTwo v.first v.second v.diff))

-- No outcome of the one-pair measurement at {1,-1} can identify a unique gate.
def observed : Line := ⟨some 1,some (-1),by norm_num⟩
def candidate (n : ℕ) : Line :=
  ⟨some ((n:ℚ)+2),some (((n:ℚ)+2)⁻¹),by
    have h : (1:ℚ) < (n:ℚ)+2 := by linarith [Nat.cast_nonneg (α:=ℚ) n]
    have l := inv_lt_one_of_one_lt₀ h
    exact fun t => (ne_of_gt (lt_trans l h)) (Option.some.inj t)⟩
theorem consistent (n : ℕ) : answer op (candidate n) observed := by
  apply (harmonic (candidate n).ne _ _).mpr
  have k : (n:ℚ)+2 ≠ 0 := by linarith [Nat.cast_nonneg (α:=ℚ) n]
  simp only [candidate,observed,form,det]
  field_simp
  ring
theorem distinct : Function.Injective (fun n => act op (candidate n)) := by
  intro n m k
  have e := (faithful sentence Concrete.roomPt _ _).mp k
  have j : (candidate n).a ∈ ends (candidate m) :=
    e ▸ (show (candidate n).a ∈ ends (candidate n) from Or.inl rfl)
  rcases j with a|a
  · have t : (n:ℚ)+2=(m:ℚ)+2 := Option.some.inj a
    exact_mod_cast add_right_cancel t
  · have t : (n:ℚ)+2=((m:ℚ)+2)⁻¹ := Option.some.inj a
    have l := inv_lt_one_of_one_lt₀ (show (1:ℚ) < (m:ℚ)+2 by
      linarith [Nat.cast_nonneg (α:=ℚ) m])
    linarith [Nat.cast_nonneg (α:=ℚ) n]

def single := {u : Line // answer op u observed}
def singletonRead (_ : single) := ends observed
def singleGoal (u : single) := act op u.val
theorem onePrice {Y : Type} (tag : single → Y) :
    Return.solve (fun w => (singletonRead w,tag w)) singleGoal ↔
      ∀ u v, tag u=tag v → ends u.val=ends v.val := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => (faithful sentence Concrete.roomPt _ _).mp (h u v (Prod.ext rfl e)),
    fun h u v e => (faithful sentence Concrete.roomPt _ _).mpr (h u v (Prod.mk.inj e).2)⟩
theorem noFinite {Y : Type} [Finite Y] (tag : single → Y) :
    ¬Return.solve (fun w => (singletonRead w,tag w)) singleGoal := by
  rw [onePrice]
  let r := fun n => (⟨candidate n,consistent n⟩ : single)
  intro h
  have j : Function.Injective (tag ∘ r) := fun a b t =>
    distinct ((faithful sentence Concrete.roomPt _ _).mpr (h _ _ t))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
theorem countable :
    ∃ tag : single → ℕ, Return.solve (fun w => (singletonRead w,tag w)) singleGoal := by
  obtain ⟨r,k⟩ := Countable.exists_injective_nat (Pt × Pt)
  refine ⟨fun w => r (w.val.a,w.val.b),(onePrice _).mpr ?_⟩
  intro a b h
  obtain ⟨u,v⟩ := Prod.mk.inj (k h)
  rw [ends,ends,u,v]
end
end Equalizer
#print axioms Equalizer.check
#print axioms Equalizer.atEnds
#print axioms Equalizer.exactTwo
#print axioms Equalizer.solved
#print axioms Equalizer.consistent
#print axioms Equalizer.distinct
#print axioms Equalizer.onePrice
#print axioms Equalizer.noFinite
#print axioms Equalizer.countable

namespace Build
open Equalizer RationalPorts RefFrame Obelisk.One Synchrony Pulse Axis
noncomputable section

def support (D : Equalizer.Input) := {x | ∃ U ∈ D, x ∈ U}
def generate (D : Equalizer.Input) : Set Pt :=
  {z | ∃ a ∈ support D, ∃ b ∈ support D, ∃ c ∈ support D, s op a b c=z}
def roots (D : Equalizer.Input) := generate D ∩ test D
def applyTo (D : Equalizer.Input) (x : Pt) : Set Pt :=
  {v | ∃ a ∈ roots D, ∃ b ∈ roots D, a ≠ b ∧ s op a b x=v}

def edge (e : motion) (x : ℚ) : Set Pt := {e.val (some x),e.val (some (-x))}
def deck (e : motion) (t : ℚ) : Equalizer.Input := {edge e t,edge e (3*t)}
def poles (e : motion) : Set Pt := {e.val none,e.val (some 0)}
theorem member (e : motion) (t : ℚ) (x : Pt) :
    x ∈ support (deck e t) ↔ x=e.val (some t) ∨ x=e.val (some (-t)) ∨
        x=e.val (some (3*t)) ∨ x=e.val (some (-(3*t))) := by
  simp [support,deck,edge,or_assoc]
theorem stable (e : motion) (t : ℚ) : deck (join l e) t=deck e t := by
  have h (x : ℚ) : l.val (some x)=some (-x) := by
    change s op none (some 0) _=_
    simp [affine]
  have k (x : ℚ) : edge (join l e) x=edge e x := by
    change ({e.val (l.val (some x)),e.val (l.val (some (-x)))} : Set Pt)=_
    rw [h,h,neg_neg,Set.pair_comm];rfl
  rw [deck,deck,k,k]

def canon (e : motion) : Line := ⟨e.val none,e.val (some 0),e.val.injective.ne (by simp)⟩
def line (e : motion) (x : ℚ) (d : x ≠ 0) : Line :=
  ⟨e.val (some x),e.val (some (-x)),e.val.injective.ne (fun h => d (by linarith [Option.some.inj h]))⟩
theorem matched (e : motion) (x : ℚ) (d : x ≠ 0) :
    Capacity.answer op (canon e) (line e x d) := by
  change s op (e.val none) (e.val (some 0)) (e.val (some x))=e.val (some (-x))
  rw [← e.property,affine];simp
theorem filter (e : motion) (t : ℚ) (d : t ≠ 0) :
    test (deck e t)=poles e := by
  have j : 3*t ≠ 0 := mul_ne_zero (by norm_num) d
  apply exactTwo (matched e t d) (matched e _ j)
  intro g
  have z : e.val (some t) ∈ edge e (3*t) := show e.val (some t) ∈ Capacity.ends (line e _ j) from
    g ▸ (show e.val (some t) ∈ Capacity.ends (line e _ d) from Or.inl rfl)
  simp only [edge,Set.mem_insert_iff,Set.mem_singleton_iff,e.val.injective.eq_iff] at z
  rcases z with z|z <;> apply d <;> linarith [Option.some.inj z]
theorem makeInfinity (t : ℚ) (d : t ≠ 0) :
    s op (some (-t)) (some (3*t)) (some t) = none := by
  apply (harmonic (fun h => d (by linarith [Option.some.inj h])) _ _).mpr
  simp only [form,det];ring
theorem makeZero (t : ℚ) (d : t ≠ 0) :
    s op (some (-(3*t))) (some t) (some (3*t)) = some 0 := by
  apply (harmonic (fun h => d (by linarith [Option.some.inj h])) _ _).mpr
  simp only [form,det];ring
theorem construct (e : motion) (t : ℚ) (d : t ≠ 0) : roots (deck e t)=poles e := by
  unfold roots;rw [filter e t d]
  apply Set.inter_eq_right.mpr
  have a := (member e t _).mpr (Or.inl rfl)
  have b := (member e t _).mpr (Or.inr (Or.inl rfl))
  have c := (member e t _).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have f := (member e t _).mpr (Or.inr (Or.inr (Or.inr rfl)))
  rintro x (rfl|rfl)
  · exact ⟨_,b,_,c,_,a,by rw [← e.property,makeInfinity _ d]⟩
  · exact ⟨_,f,_,a,_,c,by rw [← e.property,makeZero _ d]⟩
theorem useGate (e : motion) (t : ℚ) (d : t ≠ 0) (x : Pt) :
    applyTo (deck e t) x={gate l e x} := by
  unfold applyTo;rw [construct e t d]
  have z : gate l e x=s op (e.val none) (e.val (some 0)) x := Axis.atPair _ _ _ _ _
  ext y
  constructor
  · rintro ⟨a,u,b,v,k,rfl⟩
    rcases u with rfl|rfl <;> rcases v with rfl|rfl
    · exact (k rfl).elim
    · exact z.symm
    · exact (symmetry _ _ _).trans z.symm
    · exact (k rfl).elim
  · rintro rfl
    exact ⟨_,Or.inl rfl,_,Or.inr rfl,(canon e).ne,z.symm⟩
theorem split (e : motion) :
    Disjoint (support (deck e 1)) (support (deck e 2)) := by
  rw [Set.disjoint_left]
  intro x a b
  rw [member] at a b
  rcases a with rfl|rfl|rfl|rfl <;> norm_num [e.val.injective.eq_iff] at b
theorem common (e : motion) :
    Disjoint (support (deck e 1)) (support (deck e 2)) ∧
    roots (deck e 1)=poles e ∧ roots (deck e 2)=poles e ∧
    (∀ x, applyTo (deck e 1) x={gate l e x} ∧ applyTo (deck e 2) x={gate l e x}) ∧
    deck (join l e) 1=deck e 1 ∧ deck (join l e) 2=deck e 2 ∧
    join l e ≠ e :=
  ⟨split _,construct _ _ one_ne_zero,construct _ _ (by norm_num),
    fun x => ⟨useGate _ _ one_ne_zero _,useGate _ _ (by norm_num) _⟩,
    stable _ _,stable _ _,(Witness.movesLeft e).symm⟩
theorem applicationExact (t : ℚ) (d : t ≠ 0) :
    Return.solve (fun e => deck e t) (gate l) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f h
  funext x
  have k := useGate e t d x
  rw [h,useGate _ _ d] at k;simpa using k.symm
end
end Build
#print axioms Build.member
#print axioms Build.stable
#print axioms Build.matched
#print axioms Build.filter
#print axioms Build.makeInfinity
#print axioms Build.makeZero
#print axioms Build.construct
#print axioms Build.useGate
#print axioms Build.split
#print axioms Build.common
#print axioms Build.applicationExact

namespace Compass
open Build Equalizer RationalPorts RefFrame Pulse Synchrony Axis
noncomputable section
def data (e : motion) := (deck e 1,deck e 2)
def key (e : motion) := Shadow.key e

-- Neither side alone orders its two derived anchors.
def inv (a : ℚ) (h : a ≠ 0) : motion :=
  ⟨inversion.trans (TripleLoss.dilate a⁻¹ (inv_ne_zero h)),
    natural (compose inverted (TripleLoss.dilation _ _))⟩
theorem swap {a : ℚ} (h : a ≠ 0) :
    (inv a h).val none = some 0 ∧ (inv a h).val (some 0)=none := by
  simp [inv,inversion,RationalPorts.flip,TripleLoss.dilate]
theorem flips {a x : ℚ} (h : a ≠ 0) (d : x ≠ 0) :
    (inv a h).val (some x)=some (a/x) := by
  simp [inv,inversion,RationalPorts.flip,TripleLoss.dilate,d,div_eq_mul_inv,mul_comm]
def mirror (t : ℚ) (d : t ≠ 0) := inv (3*t*t) (mul_ne_zero (mul_ne_zero (by norm_num) d) d)
theorem reflect (e : motion) (t : ℚ) (d : t ≠ 0) :
    deck (join (mirror t d) e) t = deck e t := by
  have n : 3*t*t ≠ 0 := by exact mul_ne_zero (mul_ne_zero (by norm_num) d) d
  let g := inv (3*t*t) n
  change deck (join g e) t=_
  have k (x y : ℚ) (h : x ≠ 0) (z : 3*t*t/x=y) : edge (join g e) x=edge e y := by
    change ({e.val ((inv _ n).val (some x)),e.val ((inv _ n).val (some (-x)))} : Set Pt)=_
    rw [flips n h,flips n (neg_ne_zero.mpr h),div_neg_eq_neg_div,z];rfl
  rw [deck,deck,k t (3*t) d (by field_simp),
    k (3*t) t (mul_ne_zero (by norm_num) d) (by field_simp),Set.pair_comm]
theorem ambiguity (e : motion) (t : ℚ) (d : t ≠ 0) :
    ∃ f, deck f t=deck e t ∧ f.val none=e.val (some 0) ∧ f.val (some 0)=e.val none := by
  have n : 3*t*t ≠ 0 := by exact mul_ne_zero (mul_ne_zero (by norm_num) d) d
  let g := inv (3*t*t) n
  exact ⟨join g e,reflect e _ d,congrArg e.val (swap n).1,congrArg e.val (swap n).2⟩
theorem alone (t : ℚ) (d : t ≠ 0) :
    ¬Return.solve (fun e => deck e t) key := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨f,k,h,_⟩ := ambiguity (identity op) _ d
  intro r
  have g : f.val none=none := (Prod.mk.inj (r _ _ k)).1
  rw [g] at h;change none = some (0:ℚ) at h;cases h

-- A single finite relation orders the jointly constructed roots.
def points (U V : Equalizer.Input) (a b : Pt) :=
  ∃ x ∈ support U, Obelisk.One.s op a x b ∈ support V
def orient (U V : Equalizer.Input) :=
  {q : Pt × Pt | q.1 ∈ roots U ∧ q.2 ∈ roots U ∧ q.1 ≠ q.2 ∧ points U V q.1 q.2}
theorem forward (e : motion) : points (deck e 1) (deck e 2) (e.val none) (e.val (some 0)) := by
  refine ⟨e.val (some 1),(member _ _ _).mpr (Or.inl rfl),?_⟩
  rw [← e.property,affine,member]
  norm_num
theorem backward (e : motion) :
    ¬points (deck e 1) (deck e 2) (e.val (some 0)) (e.val none) := by
  rintro ⟨x,u,v⟩
  rw [member] at u
  rcases u with rfl|rfl|rfl|rfl <;>
    rw [← e.property,RationalPorts.midpoint _ (by norm_num),member] at v <;>
    norm_num [e.val.injective.eq_iff] at v
theorem jointKey (e : motion) :
    orient (deck e 1) (deck e 2)={key e} := by
  unfold orient
  rw [construct _ _ one_ne_zero]
  ext q
  rcases q with ⟨a,b⟩
  constructor
  · rintro ⟨(u|u),(v|v),d,g⟩
    · exact (d (u.trans v.symm)).elim
    · exact Prod.ext u v
    · exact (backward e (u ▸ v ▸ g)).elim
    · exact (d (u.trans v.symm)).elim
  · intro w
    change (a,b)=(e.val none,e.val (some 0)) at w
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact ⟨Or.inl rfl,Or.inr rfl,(canon e).ne,forward _⟩

theorem ordered : Return.solve data key := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  have k := congrArg (fun d : Equalizer.Input × Equalizer.Input => orient d.1 d.2) g
  change orient (deck e 1) (deck e 2)=orient (deck f 1) (deck f 2) at k
  rw [jointKey,jointKey] at k;simpa using k

theorem oneMark (t : ℚ) (d : t ≠ 0) :
    ∃ tag : motion → Bool, Return.solve (fun e => (deck e t,tag e)) key := by
  classical
  let pick (D : Equalizer.Input) : Pt := if v : (roots D).Nonempty then v.choose else none
  have mem (e : motion) : pick (deck e t) ∈ poles e := by
    rw [← construct _ _ d]
    have h : (roots (deck e t)).Nonempty := by
      rw [construct _ _ d];exact ⟨_,Or.inl rfl⟩
    simp only [pick,dite_eq_left h];exact h.choose_spec
  refine ⟨fun e => decide (pick (deck e t)=e.val none),?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  obtain ⟨i,k⟩ := Prod.mk.inj g
  have c : poles e=poles f := by rw [← construct _ _ d,← construct f _ d,i]
  have z : e.val none ∈ poles f := c ▸ (show e.val none ∈ poles e from Or.inl rfl)
  have w : e.val (some 0) ∈ poles f := c ▸ (show e.val (some 0) ∈ poles e from Or.inr rfl)
  rcases z with a|a <;> rcases w with b|b
  · exact ((canon e).ne (a.trans b.symm)).elim
  · exact Prod.ext a b
  · change e.val none=f.val (some 0) at a
    change decide (pick (deck e t)=e.val none) = decide (pick (deck f t)=f.val none) at k
    rw [i,a] at k
    have h : f.val none ≠ f.val (some 0) := (canon f).ne
    rcases mem f with v|v
    · simp [v,h] at k
    · change pick (deck f t)=f.val (some 0) at v
      simp [v,h.symm] at k
  · exact ((canon e).ne (a.trans b.symm)).elim
end
end Compass
#print axioms Compass.swap
#print axioms Compass.flips
#print axioms Compass.reflect
#print axioms Compass.ambiguity
#print axioms Compass.alone
#print axioms Compass.forward
#print axioms Compass.backward
#print axioms Compass.jointKey
#print axioms Compass.ordered
#print axioms Compass.oneMark

namespace Resolution
open Build Equalizer Compass RationalPorts RefFrame Pulse Synchrony Axis
noncomputable section

theorem mark (e f : motion) (a : e.val none=f.val none)
    (b : e.val (some 0)=f.val (some 0))
    (c : e.val (some 1)=f.val (some 1)) : e=f :=
  Price.frameEq (x:=(e,false,false)) (y:=(f,false,false))
    (Prod.ext a (Prod.ext b c))
theorem reject (e f : motion) (u : f.val none=e.val none)
    (h : deck f 1=deck e 1) (x : ℚ)
    (k : f.val (some 1)=e.val (some x)) (j : f.val (some (-1))=e.val (some (-x))) :
    x ≠ 3 ∧ x ≠ -3 := by
  have m : f.val (some 3) ∈ support (deck e 1) := by
    rw [← h,member];norm_num
  have t : Obelisk.One.s op none (some 1) (some (-1)) = some 3 := by
    rw [affine];norm_num
  rw [← t,f.property,u,k,j,← e.property,affine,member] at m
  constructor <;> intro d <;> subst x <;> norm_num [e.val.injective.eq_iff] at m
theorem classify (e f : motion) : data e=data f ↔ sheet l e=sheet l f := by
  rw [Axis.eq il]
  constructor
  · intro h
    have w := Compass.ordered
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at w
    obtain ⟨a,b⟩ := Prod.mk.inj (w _ _ h)
    change e.val none=f.val none at a
    change e.val (some 0)=f.val (some 0) at b
    have t : deck f 1=deck e 1 := (Prod.mk.inj h).1.symm
    have z : f.val (some 1) ∈ support (deck e 1) := by
      rw [← t,member];exact Or.inl rfl
    have anti (x : ℚ) (u : f.val (some 1)=e.val (some x)) :
        f.val (some (-1))=e.val (some (-x)) := by
      have v : Obelisk.One.s op none (some 0) (some 1) = some (-1) := by simp [affine]
      rw [← v,f.property,← a,← b,u,← e.property,affine];simp
    rw [member] at z
    rcases z with k|k|k|k
    · exact Or.inl (mark f e a.symm b.symm k)
    · right
      have w : (join l e).val (some 1)=e.val (some (-1)) := by
        change e.val (Obelisk.One.s op none (some 0) (some 1))=_
        rw [affine];simp
      obtain ⟨x,y⟩ := Prod.mk.inj (Shadow.keySame e)
      exact mark _ _ (a.symm.trans x.symm) (b.symm.trans y.symm) (k.trans w.symm)
    · exact ((reject e f a.symm t _ k (anti _ k)).1 (by norm_num)).elim
    · exact ((reject e f a.symm t _ k (anti _ k)).2 (by norm_num)).elim
  · rintro (rfl|rfl)
    · rfl
    · exact Prod.ext (stable _ _).symm (stable _ _).symm

theorem effective :
    Return.solve data (sheet l) ∧ Return.solve (sheet l) data ∧ ¬Return.solve data id := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify]
  exact ⟨fun _ _ d => d,fun _ _ d => d,fun h => Witness.movesLeft (identity op)
    (h _ _ (turn il _).symm)⟩

theorem exactPrice {Y : Type} (tag : motion → Y) :
    Return.solve (fun e => (data e,tag e)) id ↔ ∀ e, tag (join l e) ≠ tag e := by
  have d : l ≠ identity op := by
    intro k;apply Witness.movesLeft (identity op)
    rw [k];exact RefFrame.ext fun _ => rfl
  rw [← phasePrice il d tag]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,classify]

theorem oneBit : ∃ tag : motion → Bool, Return.solve (fun e => (data e,tag e)) id := by
  classical
  let pick (S : Set motion) := if h : S.Nonempty then h.choose else identity op
  let tag := fun e => decide (e=pick (sheet l e))
  refine ⟨tag,(exactPrice _).mpr ?_⟩
  intro e
  have h : (sheet l e).Nonempty := ⟨e,Or.inl rfl⟩
  have k : pick (sheet l e) ∈ sheet l e := by
    simp only [pick,dite_eq_left h];exact h.choose_spec
  unfold tag;rw [turn il]
  rcases k with k|k
  · simp [k,(Witness.movesLeft e).symm]
  · change pick (sheet l e) = join l e at k
    simp [k,Witness.movesLeft e]

theorem invariantImpossible {Y : Type} (tag : motion → Y) (u : Synchrony.scalar tag) :
    ¬Return.solve (fun e => (data e,tag e)) id := by
  rw [exactPrice]
  intro k
  exact k (identity op) (by
    have a : join l (identity op)=join (identity op) l := RefFrame.ext fun _ => rfl
    rw [a,u])

theorem law (g : motion) :
    (Return.solve data (gate g) ↔ commute l g) ∧
    (Return.solve data (fun e => data (join g e)) ↔ commute l g) := by
  have c := criterion il g
  unfold post at c
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify] at c ⊢
  exact c
theorem ifBroken (g : motion) (k : ¬commute l g) :
    Return.solve (fun e => (data e,gate g e)) id ∧
    Return.solve (fun e => (data e,data (join g e))) id := by
  have c := exposure il g k
  unfold post at c
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,classify] at c ⊢
  exact c
end
end Resolution
#print axioms Resolution.mark
#print axioms Resolution.reject
#print axioms Resolution.classify
#print axioms Resolution.effective
#print axioms Resolution.exactPrice
#print axioms Resolution.oneBit
#print axioms Resolution.invariantImpossible
#print axioms Resolution.law
#print axioms Resolution.ifBroken

namespace OrbitLaw
open Axis Pulse RationalPorts Compass RefFrame Synchrony Resolution
noncomputable section
abbrev Packs := Equalizer.Input × Equalizer.Input
def naturalStep (F : motion → Packs) :=
  (∃ g, F (identity op) = data g) ∧
  ∀ a e f, F e = data f → F (join e a) = data (join f a)
def follow (g : motion) := fun e => data (join g e)
theorem form {F : motion → Packs} (h : naturalStep F) :
    ∃ g, F=follow g := by
  obtain ⟨g,k⟩ := h.1
  refine ⟨g,funext fun e => ?_⟩
  have e0 : join (identity op) e=e := RefFrame.ext fun _ => rfl
  simpa only [e0,follow] using h.2 e (identity op) g k
theorem natural (g : motion) : naturalStep (follow g) := by
  refine ⟨⟨g,congrArg data (RefFrame.ext fun _ => rfl)⟩,?_⟩
  intro a e f k
  rw [follow,classify,Axis.eq il] at k ⊢
  rcases k with rfl | rfl
  · exact Or.inl (RefFrame.ext fun _ => rfl)
  · exact Or.inr (RefFrame.ext fun _ => rfl)
theorem classification (F : motion → Packs) :
    naturalStep F ∧ Return.solve data F ↔ ∃ g, commute l g ∧ F=follow g := by
  constructor
  · rintro ⟨h,t⟩
    obtain ⟨g,rfl⟩ := form h
    exact ⟨g,(law g).2.mp t,rfl⟩
  · rintro ⟨g,c,rfl⟩
    exact ⟨natural _,(law g).2.mpr c⟩
theorem reverse {g : motion} (k : commute l g) : commute l (inverse g) := by
  apply RefFrame.ext;intro x
  have d := congrArg (fun f : motion => f.val (g.val.symm x)) k
  change g.val (l.val (g.val.symm x)) = l.val (g.val (g.val.symm x)) at d
  rw [Equiv.apply_symm_apply] at d
  change g.val.symm (l.val x) = l.val (g.val.symm x)
  apply g.val.injective;rw [Equiv.apply_symm_apply,d]
theorem noLoss {F : motion → Packs} (h : naturalStep F) (s : Return.solve data F) :
    Return.solve F data ∧ (∀ e, ∃ f, F f=data e) ∧ ¬Return.solve F id := by
  obtain ⟨g,k,rfl⟩ := (classification F).mp ⟨h,s⟩
  have r := (law _).2.mpr (reverse k)
  have u := effective.2.2
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s r u
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,?_,fun w => u (fun e f t => w _ _ (s _ _ t))⟩
  · intro e f t
    have q := r (join g e) (join g f) t
    have a (x : motion) : join (inverse g) (join g x)=x :=
      RefFrame.ext fun v => congrArg x.val (g.val.apply_symm_apply v)
    rwa [a,a] at q
  · intro e
    exact ⟨join (inverse g) e,congrArg data (RefFrame.ext fun v =>
      congrArg e.val (g.val.symm_apply_apply v))⟩
theorem point (f : motion → Pt) (h : ∀ a e, f (join e a)=a.val (f e)) :
    Return.solve data f ↔ f (identity op)=none ∨ f (identity op)=some 0 := by
  have d : f=(fun e : motion => e.val (f (identity op))) := by
    funext e;have k := h e (identity op)
    rwa [show join (identity op) e=e from RefFrame.ext fun _ => rfl] at k
  have b : Return.solve data f ↔ Return.solve (sheet l) f := by
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify]
  rw [b]
  conv => lhs;arg 2;rw [d]
  exact easy sentence (by simp) Concrete.roomPt _
end
end OrbitLaw
#print axioms OrbitLaw.form
#print axioms OrbitLaw.natural
#print axioms OrbitLaw.classification
#print axioms OrbitLaw.reverse
#print axioms OrbitLaw.noLoss
#print axioms OrbitLaw.point

namespace MotionTest
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Obelisk.One OrbitLaw
noncomputable section
def g : motion := exchange sentence (some 1) (some (-1))
theorem comm : commute l g := by
  apply (anchors sentence Concrete.roomPt l (by norm_num : (some (1:ℚ)) ≠ some (-1))).mpr
  right
  change s op none (some 0) (some 1)=some (-1) ∧ s op none (some 0) (some (-1))=some 1
  norm_num [affine]
theorem flips : g.val none = some 0 ∧ g.val (some 0)=none := by
  change s op (some 1) (some (-1)) none=some 0 ∧ s op (some 1) (some (-1)) (some 0)=none
  norm_num [Unlabelled.arithmetic,Unlabelled.turn]
theorem moves (e : motion) : follow g e ≠ data e := by
  have k := ordered
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  intro h
  have a : e.val (g.val none)=e.val none := (Prod.mk.inj (k _ _ h)).1
  rw [flips.1] at a;exact (canon e).ne a.symm
theorem active : Return.solve data (gate g) ∧ Return.solve data (follow g) ∧
    Return.solve (follow g) data ∧ ¬Return.solve (follow g) id ∧
    ∀ e, follow g e ≠ data e ∧ follow g (join g e)=data e := by
  have h := (Resolution.law g).2.mpr comm
  have u := noLoss (natural g) h
  exact ⟨(Resolution.law g).1.mpr comm,h,u.1,u.2.2,fun e =>
    ⟨moves e,congrArg data (Tandem.undo (a:=g) (Tandem.swap sentence _ _) e)⟩⟩
def inner (D : Equalizer.Input) (a b : Pt) :=
  {x ∈ support D | s op a x (s op a b x) ∈ support D}
theorem select (e : motion) : inner (deck e 1) (e.val none) (e.val (some 0))=edge e 1 := by
  ext x
  constructor
  · rintro ⟨u,v⟩
    rw [member] at u
    rcases u with rfl|rfl|rfl|rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
    · rw [← e.property,← e.property,affine,affine,member] at v
      norm_num [e.val.injective.eq_iff] at v
    · rw [← e.property,← e.property,affine,affine,member] at v
      norm_num [e.val.injective.eq_iff] at v
  · rintro (rfl|rfl) <;> constructor
    · exact (member _ _ _).mpr (Or.inl rfl)
    · rw [← e.property,← e.property,affine,affine,member];norm_num
    · exact (member _ _ _).mpr (Or.inr (Or.inl rfl))
    · rw [← e.property,← e.property,affine,affine,member];norm_num
end
end MotionTest
#print axioms MotionTest.comm
#print axioms MotionTest.flips
#print axioms MotionTest.moves
#print axioms MotionTest.active
#print axioms MotionTest.select

namespace Alphabet
open RefFrame
noncomputable section
variable {P B C Y : Type} {H : Obelisk.One.Op P}
def equivariant (R : Aut H → B) :=
  ∀ a e f, R e=R f → R (join e a)=R (join f a)
def hidden (R : Aut H → B) := {g | R g=R (identity H)}
def values (R : Aut H → B) (T : Aut H → C) :=
  {v : C // ∃ g ∈ hidden R, T g=v}
def delta (e f : Aut H) := join f (inverse e)
theorem back (e f : Aut H) : join (delta e f) e=f :=
  RefFrame.ext fun _ => e.val.apply_symm_apply _
theorem unit (e : Aut H) : delta e e=identity H :=
  RefFrame.ext fun _ => e.val.symm_apply_apply _
theorem kernel {R : Aut H → B} (r : equivariant R) (e f : Aut H) :
    R f=R e ↔ delta e f ∈ hidden R := by
  change _ ↔ R (delta e f)=R (identity H)
  constructor
  · intro t;rw [← unit e];exact r (inverse e) f e t
  · intro t
    have h := r e _ _ t
    rwa [back,show join (identity H) e=e from RefFrame.ext fun _ => rfl] at h
theorem order {R : Aut H → B} {T : Aut H → C} (r : equivariant R) (s : equivariant T) :
    Return.solve R T ↔ hidden R ⊆ hidden T := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun k g m => k g (identity H) m,fun k e f t => (kernel s f e).mpr (k ((kernel r f e).mp t))⟩
theorem price {R : Aut H → B} {T : Aut H → C} (r : equivariant R) (s : equivariant T) :
    (∃ tag : Aut H → Y, Return.solve (fun e => (R e,tag e)) T) ↔
    ∃ code : values R T → Y, Function.Injective code := by
  classical
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨tag,k⟩
    let pick := fun v : values R T => v.property.choose
    have h (v : values R T) : R (pick v)=R (identity H) ∧ T (pick v)=v.val :=
      v.property.choose_spec
    refine ⟨fun v => tag (pick v),?_⟩
    intro u v a
    exact Subtype.ext ((h u).2.symm.trans ((k (pick u) (pick v)
      (Prod.ext ((h u).1.trans (h v).1.symm) a)).trans (h v).2))
  · rintro ⟨code,inj⟩
    let origin (v : B) := if h : ∃ e, R e=v then h.choose else identity H
    have o (e) : R (origin (R e))=R e := by
      have k : ∃ f, R f=R e := ⟨e,rfl⟩
      simp only [origin,dite_eq_left k];exact k.choose_spec
    let index := fun e => delta (origin (R e)) e
    let label := fun e => (⟨T (index e),index e,(kernel r _ _).mp (o e).symm,rfl⟩ : values R T)
    refine ⟨fun e => code (label e),?_⟩
    intro e f h
    obtain ⟨p,q⟩ := Prod.mk.inj h
    have w : T (delta (origin (R e)) e)=T (delta (origin (R f)) f) :=
      congrArg Subtype.val (inj q)
    rw [p] at w
    have d := s (origin (R f)) _ _ w
    rwa [back,back] at d
end
end Alphabet
#print axioms Alphabet.back
#print axioms Alphabet.unit
#print axioms Alphabet.kernel
#print axioms Alphabet.order
#print axioms Alphabet.price

namespace Shared
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Resolution
noncomputable section
variable {B Y I : Type}
def common (C : motion → B) :=
  Return.solve (fun e => deck e 1) C ∧ Return.solve (fun e => deck e 2) C
def paired (e : motion) := (key e,edge e 1)
def step (e : motion) :=
  join (mirror 1 one_ne_zero) (join (mirror 2 (by norm_num)) e)
def walk (e : motion) : ℕ → motion
  | 0 => e
  | n+1 => step (walk e n)
theorem invisible {C : motion → B} (k : common C) (e : motion) : C (step e)=C e := by
  simp only [common,Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  exact (k.1 _ _ (reflect _ _ one_ne_zero)).trans (k.2 _ _ (reflect _ _ (by norm_num)))
theorem unchanged (e : motion) : key (step e)=key e := by
  have a : (3:ℚ)*1*1 ≠ 0 := by norm_num
  have b : (3:ℚ)*2*2 ≠ 0 := by norm_num
  let g := inv _ a
  let f := inv _ b
  change (e.val (f.val (g.val none)),e.val (f.val (g.val (some 0))))=_
  rw [show g.val none=some 0 from (Compass.swap a).1,show g.val (some 0)=none from (Compass.swap a).2,
      show f.val none=some 0 from (Compass.swap b).1,show f.val (some 0)=none from (Compass.swap b).2]
  rfl
theorem commonMissesOrder {C : motion → B} (k : common C) :
    ¬Return.solve C key := by
  have u := k.1
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  intro h
  apply alone _ one_ne_zero
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ w => h _ _ (u _ _ w)
theorem scale (e : motion) (x : ℚ) (d : x ≠ 0) :
    (step e).val (some x)=e.val (some (4*x)) := by
  have a : (3:ℚ)*1*1 ≠ 0 := by norm_num
  have b : (3:ℚ)*2*2 ≠ 0 := by norm_num
  change e.val ((inv _ b).val ((inv _ a).val (some x)))=_
  rw [flips a d,flips b (div_ne_zero a d)]
  congr 2;field_simp;ring
theorem power (e : motion) (n : ℕ) (x : ℚ) (d : x ≠ 0) :
    (walk e n).val (some x)=e.val (some (4^n*x)) := by
  induction n generalizing x with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk,scale _ x d,ih _ (mul_ne_zero (by norm_num) d),pow_succ,mul_assoc]
theorem positive (n : ℕ) : (0:ℚ)<4^n := pow_pos (by norm_num) _
theorem different (e : motion) : Function.Injective (fun n => data (walk e n)) := by
  have inc : StrictMono (fun n : ℕ => (4:ℚ)^n) := by
    apply strictMono_nat_of_lt_succ
    intro n;rw [pow_succ];linarith [positive n]
  intro n m h
  change data (walk e n)=data (walk e m) at h
  rw [classify,Axis.eq il] at h
  rcases h with h|h
  · have w := congrArg (fun f : motion => f.val (some 1)) h
    simp only [power _ _ _ one_ne_zero,mul_one,e.val.injective.eq_iff,Option.some.injEq] at w
    exact inc.injective w.symm
  · have a : l.val (some 1)=some (-1) := by
      change Obelisk.One.s op none (some 0) (some 1)=_;simp [affine]
    have d : (walk e m).val (some 1)=(walk e n).val (l.val (some 1)) :=
      congrArg (fun f : motion => f.val (some 1)) h
    rw [a,power _ _ _ one_ne_zero,power _ _ _ (by norm_num)] at d
    have w := Option.some.inj (e.val.injective d)
    exfalso;linarith [positive m,positive n]

theorem pointCollapse (F : motion → I → Pt)
    (a : ∀ h e i, F (join e h) i=h.val (F e i)) (k : Return.solve data F) :
    Return.solve key F := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  intro e f t
  funext i
  have d : Return.solve data (fun e => F e i) := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ w => congrFun (k _ _ w) i
  have w (g : motion) : F g i=g.val (F (identity op) i) := by
    have u := a g (identity op) i
    rwa [show join (identity op) g=g from RefFrame.ext fun _ => rfl] at u
  rw [w e,w f]
  rcases (OrbitLaw.point _ (fun h e => a h e i)).mp d with p|p
  · rw [p];exact (Prod.mk.inj t).1
  · rw [p];exact (Prod.mk.inj t).2

theorem retained {C : motion → B} (k : common C) (e : motion) (n : ℕ) :
    (C (walk e n),key (walk e n))=(C e,key e) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [walk,invisible k,unchanged,ih]
theorem lower {C : motion → B} (k : common C) [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => ((C e,key e),tag e)) data := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let e := identity op
  have i : Function.Injective (tag ∘ walk e) :=
    fun n m t => different e (h _ _ (Prod.ext ((retained k e n).trans (retained k e m).symm) t))
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem enough : Return.solve data paired ∧ Return.solve paired data := by
  have k := ordered
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e f h
    refine Prod.ext (k _ _ h) ?_
    rw [classify,Axis.eq il] at h
    rcases h with rfl|rfl
    · rfl
    · have a (x : ℚ) : l.val (some x)=some (-x) := by
        change Obelisk.One.s op none (some 0) (some x)=_;simp [affine]
      change edge e 1=({e.val (l.val (some 1)),e.val (l.val (some (-1)))} : Set Pt)
      rw [a,a,neg_neg,Set.pair_comm];rfl
  · intro e f h
    obtain ⟨u,v⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj u
    have z : f.val (some 1) ∈ edge e 1 := by rw [v];exact Or.inl rfl
    rw [classify,Axis.eq il]
    rcases z with z|z
    · exact Or.inl (mark f e a.symm b.symm z)
    · right
      obtain ⟨c,d⟩ := Prod.mk.inj (Shadow.keySame e)
      have w : (join l e).val (some 1)=e.val (some (-1)) := by
        change e.val (Obelisk.One.s op none (some 0) (some 1))=_
        rw [affine];simp
      exact mark _ _ (a.symm.trans c.symm) (b.symm.trans d.symm) (z.trans w.symm)
theorem upper (C : motion → B) :
    ∃ tag : motion → ℕ, Return.solve data tag ∧
      Return.solve (fun e => ((C e,key e),tag e)) data := by
  obtain ⟨code,i⟩ := Countable.exists_injective_nat (Pt × Pt)
  let tag := fun e : motion => min (code (e.val (some 1),e.val (some (-1))))
      (code (e.val (some (-1)),e.val (some 1)))
  refine ⟨tag,?_⟩
  have q := enough.2
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at q
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e f h
    rw [classify,Axis.eq il] at h
    rcases h with rfl|rfl
    · rfl
    · have a (x : ℚ) : l.val (some x)=some (-x) := by
        change Obelisk.One.s op none (some 0) (some x)=_;simp [affine]
      unfold tag
      change _ = min (code (e.val (l.val (some 1)),e.val (l.val (some (-1)))))
        (code (e.val (l.val (some (-1))),e.val (l.val (some 1))))
      rw [a,a,neg_neg,min_comm]
  · intro e f h
    obtain ⟨d,t⟩ := Prod.mk.inj h
    refine q e f (Prod.ext (Prod.mk.inj d).2 ?_)
    unfold tag at t
    rcases min_choice (code (e.val (some 1),e.val (some (-1))))
      (code (e.val (some (-1)),e.val (some 1))) with z|z <;>
      rw [z] at t
    all_goals
      rcases min_choice (code (f.val (some 1),f.val (some (-1))))
        (code (f.val (some (-1)),f.val (some 1))) with w|w <;>
        rw [w] at t
    all_goals
      obtain ⟨j,k⟩ := Prod.mk.inj (i t)
      change edge e 1=edge f 1
      unfold edge
      rw [j,k]
    all_goals exact Set.pair_comm _ _
end
end Shared
#print axioms Shared.invisible
#print axioms Shared.unchanged
#print axioms Shared.commonMissesOrder
#print axioms Shared.scale
#print axioms Shared.power
#print axioms Shared.positive
#print axioms Shared.different
#print axioms Shared.pointCollapse
#print axioms Shared.retained
#print axioms Shared.lower
#print axioms Shared.enough
#print axioms Shared.upper

namespace Unique
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Shared
noncomputable section
def base := identity op
def cov (S : motion → Set Pt) :=
  ∀ (a e : motion) x, a.val x ∈ S (join e a) ↔ x ∈ S e
theorem possible : Shared.common poles ∧ cov poles ∧
    ∀ e, (poles e).Finite ∧ (poles e).Nonempty := by
  have r (t : ℚ) (d : t ≠ 0) : Return.solve (fun e => deck e t) poles := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro e f t'
    rw [← construct _ _ d,← construct f _ d,t']
  refine ⟨⟨r _ one_ne_zero,r _ (by norm_num)⟩,?_,fun e =>
    ⟨Set.finite_singleton _ |>.insert _,_,Or.inl rfl⟩⟩
  intro a e x
  simp [poles,join,a.val.injective.eq_iff]
theorem transport {S : motion → Set Pt} (u : cov S) (e : motion) (x : Pt) :
    e.val x ∈ S e ↔ x ∈ S base := by
  have k := u e base x
  rwa [show join base e=e from RefFrame.ext fun _ => rfl] at k
theorem escape {S : motion → Set Pt} (u : cov S) (c : Shared.common S)
    (fin : (S base).Finite) (x : ℚ) (d : x ≠ 0) : some x ∉ S base := by
  intro h
  have m (n : ℕ) : some (4^n*x) ∈ S base := by
    have y := (transport u (walk base n) (some x)).mpr h
    rw [power _ _ _ d, (Prod.mk.inj (retained c base n)).1] at y
    exact y
  let g : ℕ → S base := fun n => ⟨_,m n⟩
  have inc : StrictMono (fun n : ℕ => (4:ℚ)^n) := by
    apply strictMono_nat_of_lt_succ
    intro n;rw [pow_succ];linarith [Shared.positive n]
  have i : Function.Injective g := by
    intro a b t
    have j : some ((4:ℚ)^a*x)=some (4^b*x) := congrArg Subtype.val t
    exact inc.injective (mul_right_cancel₀ d (Option.some.inj j))
  have : Finite (S base) := fin.to_subtype
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem force {S : motion → Set Pt} (u : cov S) (c : Shared.common S)
    (fin : (S base).Finite) (ne : (S base).Nonempty) : S=poles := by
  have sub (x : Pt) (h : x ∈ S base) : x=none ∨ x=some 0 := by
    cases x with
    | none => exact Or.inl rfl
    | some x =>
      right;exact congrArg some (Classical.byContradiction fun j => escape u c fin x j h)
  have sw : none ∈ S base ↔ some 0 ∈ S base := by
    obtain ⟨f,t,i,_⟩ := ambiguity base _ one_ne_zero
    have a := c.1
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at a
    have g := (transport u f none).symm
    rw [i,a _ _ t] at g;exact g
  have two : none ∈ S base ∧ some 0 ∈ S base := by
    obtain ⟨x,h⟩ := ne
    rcases sub x h with rfl|rfl
    · exact ⟨h,sw.mp h⟩
    · exact ⟨sw.mpr h,h⟩
  funext e;ext x
  obtain ⟨y,rfl⟩ := e.val.surjective x
  rw [transport u]
  simp only [poles,Set.mem_insert_iff,Set.mem_singleton_iff,e.val.injective.eq_iff]
  exact ⟨sub y,by rintro (rfl|rfl);exact two.1;exact two.2⟩
theorem orderPrice : ∃ tag : motion → Bool, Return.solve (fun e => (poles e,tag e)) key := by
  classical
  let pick (D : Set Pt) := if v : D.Nonempty then v.choose else none
  have mem (e : motion) : pick (poles e) ∈ poles e := by
    have h : (poles e).Nonempty := ⟨_,Or.inl rfl⟩
    simp only [pick,dite_eq_left h];exact h.choose_spec
  refine ⟨fun e => decide (pick (poles e)=e.val none),?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  obtain ⟨i,k⟩ := Prod.mk.inj g
  have c : poles e=poles f := i
  have z : e.val none ∈ poles f := c ▸ (show e.val none ∈ poles e from Or.inl rfl)
  have w : e.val (some 0) ∈ poles f := c ▸ (show e.val (some 0) ∈ poles e from Or.inr rfl)
  rcases z with a|a <;> rcases w with b|b
  · exact ((canon e).ne (a.trans b.symm)).elim
  · exact Prod.ext a b
  · change e.val none=f.val (some 0) at a
    change decide (pick (poles e)=e.val none) = decide (pick (poles f)=f.val none) at k
    rw [i,a] at k
    have h : f.val none ≠ f.val (some 0) := (canon f).ne
    rcases mem f with v|v
    · simp [v,h] at k
    · change pick (poles f)=f.val (some 0) at v
      simp [v,h.symm] at k
  · exact ((canon e).ne (a.trans b.symm)).elim
end
end Unique
#print axioms Unique.possible
#print axioms Unique.transport
#print axioms Unique.escape
#print axioms Unique.force
#print axioms Unique.orderPrice

namespace Calls
open Build Compass Unique RationalPorts RefFrame Synchrony
noncomputable section
abbrev ListOfCalls := Set (Pt × Pt)
def orders (e : motion) : ListOfCalls :=
  {(e.val none,e.val (some 0)),(e.val (some 0),e.val none)}
def natural (B : motion → ListOfCalls) :=
  ∀ (a e : motion) x y, (a.val x,a.val y) ∈ B (join e a) ↔ (x,y) ∈ B e
def valid (B : motion → ListOfCalls) :=
  ∀ e, (B e).Nonempty ∧ B e ⊆ orders e
theorem distinct (e : motion) :
    (e.val none,e.val (some 0)) ≠ (e.val (some 0),e.val none) :=
  fun h => (canon e).ne (Prod.mk.inj h).1
theorem coordinate (B : motion → ListOfCalls) (h : natural B) (e : motion) (x y : Pt) :
    (e.val x,e.val y) ∈ B e ↔ (x,y) ∈ B base := by
  have k := h e base x y
  rwa [show join base e=e from RefFrame.ext fun _ => rfl] at k
theorem mandatory {t : ℚ} (d : t ≠ 0) (B : motion → ListOfCalls)
    (h : natural B) (k : valid B) (r : Return.solve (fun e => deck e t) B) :
    B=orders := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at r
  obtain ⟨f,i,v,w⟩ := ambiguity base t d
  have g : (none,some 0) ∈ B base ↔ (some 0,none) ∈ B base := by
    have j := (coordinate _ h f none (some 0)).symm
    rw [r _ _ i,v,w] at j
    exact j
  have both : (none,some 0) ∈ B base ∧ (some 0,none) ∈ B base := by
    obtain ⟨p,m⟩ := (k base).1
    rcases (k base).2 m with rfl|rfl
    · exact ⟨m,g.mp m⟩
    · exact ⟨g.mpr m,m⟩
  funext e;apply Set.Subset.antisymm (k e).2
  rintro p (rfl|rfl)
  · exact (coordinate _ h _ _ _).mpr both.1
  · exact (coordinate _ h _ _ _).mpr both.2
theorem attainable (t : ℚ) (d : t ≠ 0) : natural orders ∧ valid orders ∧
    Return.solve (fun e => deck e t) orders := by
  refine ⟨?_,fun e => ⟨⟨_,Or.inl rfl⟩,Set.Subset.rfl⟩,?_⟩
  · intro a e x y
    simp [orders,join,a.val.injective.eq_iff]
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro e f w
    have p : poles e=poles f := by rw [← construct _ _ d,← construct f _ d,w]
    have z (g : motion) :
        orders g={q : Pt × Pt | q.1 ∈ poles g ∧ q.2 ∈ poles g ∧ q.1 ≠ q.2} := by
      ext q
      constructor
      · rintro (rfl|rfl)
        · exact ⟨Or.inl rfl,Or.inr rfl,(canon g).ne⟩
        · exact ⟨Or.inr rfl,Or.inl rfl,(canon g).ne.symm⟩
      · rintro ⟨(u|u),(v|v),n⟩
        · exact (n (u.trans v.symm)).elim
        · exact Or.inl (Prod.ext u v)
        · exact Or.inr (Prod.ext u v)
        · exact (n (u.trans v.symm)).elim
    rw [z,z,p]
theorem pooled : natural (fun e => {key e}) ∧ valid (fun e => {key e}) ∧
    Return.solve data (fun e => ({key e} : ListOfCalls)) := by
  refine ⟨?_,?_,?_⟩
  · intro a e x y
    simp [key,Shadow.key,join,a.val.injective.eq_iff]
  · intro e;exact ⟨⟨_,rfl⟩,Set.singleton_subset_iff.mpr (Or.inl rfl)⟩
  · have k := ordered
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    exact fun e f w => congrArg (fun q => ({q} : ListOfCalls)) (k e f w)
end
end Calls
#print axioms Calls.distinct
#print axioms Calls.coordinate
#print axioms Calls.mandatory
#print axioms Calls.attainable
#print axioms Calls.pooled
