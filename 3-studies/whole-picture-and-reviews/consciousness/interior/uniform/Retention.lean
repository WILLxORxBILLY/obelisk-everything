import Obelisk
import AccessArrow
set_option autoImplicit false
noncomputable section
namespace Retention
open Interior Reciprocal AccessArrow ObeliskSearch

-- An uninitialized auxiliary device with no back-action cannot retain the sign.
-- E is its complete reversible evolution, possibly different on each history.
def old {M : Type} (r n : Nat) (E : Bool → Tape → M ≃ M) (x : Bool × Tape × M) :=
  (snapshot r x.2.1 (index x.1 n), E x.1 x.2.1 x.2.2)
theorem auxiliary {M L : Type} (r n : Nat) (lt : r < n) (E : Bool → Tape → M ≃ M)
    (tag : Bool × Tape × M → L) :
    (Recovers (fun x => (old r n E x,tag x)) Prod.fst →
      ∀ (b : Tape) (z : M), tag (true,b,(E true b).symm z) ≠
        tag (false,reflectedBits n b,(E false (reflectedBits n b)).symm z)) ∧
    Recovers (fun x => (old r n E x,x.1)) Prod.fst := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h b z same
    have e0 := h (true,b,(E true b).symm z)
      (false,reflectedBits n b,(E false (reflectedBits n b)).symm z)
    apply Bool.false_ne_true
    symm
    apply e0
    apply Prod.ext _ same
    exact Prod.ext (mimic r n lt b) (by simp [old])
  · exact fun _ _ h => congrArg Prod.snd h

theorem dirtyFails {M : Type} [Nonempty M] (r n : Nat) (lt : r < n)
    (E : Bool → Tape → M ≃ M) : ¬ Recovers (old r n E) Prod.fst := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  obtain ⟨z⟩ := ‹Nonempty M›
  let a := zeroBits
  let b := reflectedBits n a
  apply Bool.false_ne_true
  symm
  exact h (true,a,(E true a).symm z) (false,b,(E false b).symm z)
    (Prod.ext (mimic r n lt a) (by simp [old]))

-- A globally reversible extension over a reversible base automatically
-- acts by bijections on the fibres, including for infinite auxiliary sets.
theorem fibreBij {X M : Type} (f : X ≃ X) (g : X × M ≃ X × M)
    (proj : ∀ x m, (g (x,m)).1 = f x) (x : X) :
    Function.Bijective (fun m => (g (x,m)).2) := by
  constructor
  · intro a b h
    exact congrArg Prod.snd (g.injective (Prod.ext ((proj x a).trans (proj x b).symm) h))
  · intro m
    obtain ⟨⟨y,z⟩,eq⟩ := g.surjective (f x,m)
    have h : y=x := f.injective ((proj y z).symm.trans (congrArg Prod.fst eq))
    subst y
    exact ⟨z,congrArg Prod.snd eq⟩

-- Each contact pair is represented literally, left then right. Inward
-- channels at distance i+1 are (d[-1-i], e[i]), outward ones (e[-1-i], d[i]).
abbrev Pair := Bool × Bool
abbrev Trio := Pair × Pair × Pair
abbrev Core := Bool × Trio × Trio
abbrev Port := Core × Pair
def flat (a : Bool) : Pair := (a,a)
def cross (a : Bool) : Pair := (a,!a)
def add (x y : Pair) : Pair := (x.1 ^^ y.1,x.2 ^^ y.2)
def adjust (x : Pair) (a : Bool) : Pair := (x.1 ^^ a,x.2 ^^ a)
def J (s : Core) : Core := (s.1,s.2.2,s.2.1)
def mirror3 (v : Trio) : Trio := (v.1.swap,v.2.1.swap,v.2.2.swap)
def space (z : Port) : Port :=
  ((z.1.1,mirror3 z.1.2.1,mirror3 z.1.2.2),z.2.swap)
def total (v : Trio) := add v.1 (add v.2.1 v.2.2)
def rim (s : Core) := adjust (add (total s.2.1) (total s.2.2)) s.1
def through (z : Port) := add (rim z.1) z.2
theorem jj (s : Core) : J (J s)=s := rfl
theorem rimJ (s : Core) : rim (J s)=rim s := by
  unfold rim J
  simp only [add,Bool.xor_comm]
theorem twiceSpace (z : Port) : space (space z) = z := rfl

-- No new slot. These are particular configurations of the six old pairs.
def meeting (u a b : Bool) : Core :=
  let t := (cross u, flat a, flat b)
  (false,t,t)
def moving (a b c : Bool) (z : Pair) : Core :=
  (true,(flat a,flat a,flat b),(flat (!c),flat c,adjust z (a ^^ c)))
def steadyCode (a b c d : Bool) := moving a b c (flat d)
def firstTurn (u a b c : Bool) := moving a b c (cross u)

inductive Route where
  | enter (u a b c : Bool)
  | release (u a b c : Bool) (d : Bool)
  | carry (a b c d : Bool) (v : Bool)
def src : Route → Port
 | .enter u a b c => (meeting u a b,flat c)
 | .release u a b c d => (firstTurn u a b c,flat d)
 | .carry a b c d v => (steadyCode a b c d,flat v)
def dst : Route → Port
 | .enter u a b c => (J (firstTurn u a b c),cross (u ^^ (a ^^ b)))
 | .release u a b c d => (J (steadyCode a b c d),cross u)
 | .carry a b c d v => (J (steadyCode b c d v),flat a)
def reflectRoute : Route → Route
 | .enter u a b c => .enter (!u) a b c
 | .release u a b c d => .release (!u) a b c d
 | .carry a b c d v => .carry a b c d v
theorem spatial (w : Route) : space (src w)=src (reflectRoute w) ∧
    space (dst w)=dst (reflectRoute w) := by
  cases w <;> simp [src,dst,J,space,mirror3,reflectRoute,meeting,steadyCode,
    firstTurn,moving,flat,cross,adjust]
theorem conserve (w : Route) : through (src w) = through (dst w) := by
  cases w with
  | enter u a b c => revert u a b c; decide +kernel
  | release u a b c d => revert u a b c d; decide +kernel
  | carry a b c d v => revert a b c d v; decide +kernel

theorem movingInj (a b c e f g : Bool) (z w : Pair) :
    moving a b c z = moving e f g w ↔ a=e ∧ b=f ∧ c=g ∧ z=w := by
  constructor
  · intro h
    have ha : a=e := congrArg (fun s : Core => s.2.1.1.1) h
    have hb : b=f := congrArg (fun s : Core => s.2.1.2.2.1) h
    have hc : c=g := congrArg (fun s : Core => s.2.2.2.1.1) h
    subst e; subst f; subst g
    have hz : adjust z (a ^^ c) = adjust w (a ^^ c) :=
      congrArg (fun s : Core => s.2.2.2.2) h
    have right : ∀ u : Pair, adjust (adjust u (a ^^ c)) (a ^^ c) = u := by
      intro u; simp [adjust]
    exact ⟨rfl,rfl,rfl,(right z).symm.trans ((congrArg (fun y => adjust y (a ^^ c)) hz).trans (right w))⟩
  · rintro ⟨rfl,rfl,rfl,rfl⟩; rfl
theorem jEq (s t : Core) : J s = J t ↔ s=t := ⟨fun h => congrArg J h,fun h => congrArg J h⟩
theorem disjoint (s t : Route) : src s ≠ dst t := by
  intro h
  have f : ∀ w, (src w).1.1 = true → (src w).1.2.1.1 = (src w).1.2.1.2.1 := by
    intro w; cases w <;> simp [src,meeting,firstTurn,steadyCode,moving]
  have g : ∀ w, (dst w).1.1 = true ∧ (dst w).1.2.1.1 ≠ (dst w).1.2.1.2.1 := by
    intro w; cases w <;> simp [dst,J,firstTurn,steadyCode,moving,flat]
  have m := f s
  rw [h] at m
  exact (g t).2 (m (g t).1)
theorem srcInj : Function.Injective src := by
  intro s t h
  cases s <;> cases t <;>
    simp only [src,steadyCode,firstTurn,Prod.mk.injEq,movingInj] at h <;>
    simp [flat,cross,meeting,moving] at h <;> grind
theorem dstInj : Function.Injective dst := by
  intro s t h
  cases s <;> cases t <;>
    simp only [dst,steadyCode,firstTurn,Prod.mk.injEq,jEq,movingInj] at h <;>
    simp [flat,cross] at h <;> grind

open Classical in
def K (z : Port) : Port :=
  if h : ∃ w, src w=z then dst (Classical.choose h)
  else if g : ∃ w, dst w=z then src (Classical.choose g)
  else z

theorem enterK (w : Route) : K (src w) = dst w := by
  have h : ∃ t, src t = src w := ⟨w,rfl⟩
  rw [K,dite_eq_left h,srcInj (Classical.choose_spec h)]
theorem leaveK (w : Route) : K (dst w) = src w := by
  have h : ¬∃ t, src t = dst w := fun ⟨t,ht⟩ => disjoint t w ht
  have g : ∃ t, dst t = dst w := ⟨w,rfl⟩
  rw [K,dite_eq_right h,dite_eq_left g,dstInj (Classical.choose_spec g)]
theorem Kall (z : Port) : K (K z)=z ∧ through (K z)=through z ∧ K (space z)=space (K z) := by
  by_cases hl : ∃ w, src w=z
  · obtain ⟨w,rfl⟩ := hl
    rw [enterK,leaveK,(spatial w).1,(spatial w).2,enterK]
    exact ⟨rfl,(conserve w).symm,rfl⟩
  by_cases hr : ∃ w, dst w=z
  · obtain ⟨w,rfl⟩ := hr
    rw [leaveK,enterK,(spatial w).1,(spatial w).2,leaveK]
    exact ⟨rfl,conserve w,rfl⟩
  have p : K z=z := by rw [K,dite_eq_right hl,dite_eq_right hr]
  have u : ¬∃ w, src w=space z := by
    rintro ⟨w,h⟩; apply hl; exact ⟨_,(spatial w).1.symm.trans (congrArg space h)⟩
  have v : ¬∃ w, dst w=space z := by
    rintro ⟨w,h⟩; apply hr; exact ⟨_,(spatial w).2.symm.trans (congrArg space h)⟩
  rw [p,p,K,dite_eq_right u,dite_eq_right v]
  exact ⟨rfl,rfl,rfl⟩


-- The exterior is the same infinite array of inward and outward bond pairs.
abbrev Stream := Nat → Pair
def headTail (s : Stream) : Stream := fun n => s (n+1)
def emit (x : Pair) (s : Stream) : Stream
 | 0 => x
 | n+1 => s n
theorem etaStream (s : Stream) : emit (s 0) (headTail s) = s := by
  funext n; cases n <;> rfl
structure World where
  q : Core
  i : Stream
  o : Stream
def turnTime (w : World) : World := ⟨J w.q,w.o,w.i⟩
def step (w : World) : World :=
  let v := K (w.q,w.i 0)
  ⟨J v.1,headTail w.i,emit v.2 w.o⟩
def undo (w : World) := turnTime (step (turnTime w))
theorem reflectTime (w : World) : turnTime (turnTime w)=w := rfl
theorem undoStep (w : World) : undo (step w)=w := by
  cases w with
  | mk q i o =>
    change World.mk (K (K (q,i 0))).1 (emit (K (K (q,i 0))).2 (headTail i)) o = _
    rw [(Kall _).1]
    exact congrArg (fun v => World.mk q v o) (etaStream i)
theorem stepUndo (w : World) : step (undo w)=w := by
  exact congrArg turnTime (undoStep (turnTime w))
theorem reversed (w : World) : turnTime (step w) = undo (turnTime w) := rfl
def spatialFlip (w : World) : World :=
  ⟨(space (w.q,flat false)).1,fun n => (w.i n).swap,fun n => (w.o n).swap⟩
theorem sameLaw (w : World) : spatialFlip (step w) = step (spatialFlip w) := by
  have e0 : ∀ t s, (fun n => (emit t s n).swap) = emit t.swap (fun n => (s n).swap) := by
    intro t s; funext n; cases n <;> rfl
  change World.mk (J (space (K (w.q,w.i 0))).1) _
      (fun n => (emit (K (w.q,w.i 0)).2 w.o n).swap) =
    World.mk (J (K (space (w.q,w.i 0))).1) _
      (emit (K (space (w.q,w.i 0))).2 (fun n => (w.o n).swap))
  rw [(Kall _).2.2,e0]; rfl

def exterior (b : Tape) (j : Nat) : Stream := fun k => flat (b (j+k))
def origin (b : Tape) : World :=
  ⟨meeting (!(b 0)) (b 1) (b 2),exterior b 3,exterior b 3⟩
theorem initialFixed (b : Tape) : turnTime (origin b) = origin b := rfl
theorem streamStep (b : Tape) (j : Nat) :
    headTail (exterior b j) = exterior b (j+1) := by
  funext k; unfold headTail exterior
  rw [show j+(k+1)=j+1+k by omega]
theorem arrival (b : Tape) :
    step (origin b) =
      ⟨firstTurn (!(b 0)) (b 1) (b 2) (b 3),exterior b 4,
       emit (cross (!(b 0) ^^ (b 1 ^^ b 2))) (exterior b 3)⟩ := by
  change World.mk (J (K (src (.enter (!(b 0)) (b 1) (b 2) (b 3)))).1)
    (headTail (exterior b 3)) (emit (K (src (.enter (!(b 0)) (b 1) (b 2) (b 3)))).2 _) = _
  rw [enterK,streamStep]; rfl

def stage (a b c d : Bool) (s t : Stream) : World := ⟨steadyCode a b c d,s,t⟩
theorem circulate (a b c d v : Bool) (s t : Stream) :
    step (stage a b c d (emit (flat v) s) t) =
      stage b c d v s (emit (flat a) t) := by
  change World.mk (J (K (src (.carry a b c d v))).1) s
    (emit (K (src (.carry a b c d v))).2 t) = _
  rw [enterK]; rfl
def orbit (b : Tape) (n : Nat) := step^[n] (origin b)
theorem settled (b : Tape) (k : Nat) :
    ∃ t, orbit b (k+2) = stage (b (k+1)) (b (k+2)) (b (k+3)) (b (k+4))
      (exterior b (k+5)) t := by
  induction k with
  | zero =>
    refine ⟨emit (cross (!(b 0))) (emit (cross (!(b 0) ^^ (b 1 ^^ b 2))) (exterior b 3)),?_⟩
    change step (step (origin b)) = _
    rw [arrival]
    let w := Route.release (!(b 0)) (b 1) (b 2) (b 3) (b 4)
    change World.mk (J (K (src w)).1) (headTail (exterior b 4))
      (emit (K (src w)).2 _) = _
    rw [enterK,streamStep]; rfl
  | succ k ih =>
    obtain ⟨t,h⟩ := ih
    refine ⟨emit (flat (b (k+1))) t,?_⟩
    change step^[k+2+1] (origin b) = _
    rw [Function.iterate_succ_apply']
    unfold orbit at h
    rw [h]
    have q := etaStream (exterior b (k+5))
    rw [streamStep] at q
    rw [← q,show exterior b (k+5) 0 = flat (b (k+5)) by rfl,circulate]


-- Positive and negative are names for two diagrams of the same experiment.
def branch (f : Bool) (b : Tape) (n : Nat) :=
  if f then orbit b n else turnTime (orbit b n)
def go (f : Bool) := if f then step else undo
theorem genuine (f : Bool) (b : Tape) (n : Nat) :
    branch f b n = (go f)^[n] (origin b) := by
  cases f
  · induction n with
    | zero => exact initialFixed b
    | succ n ih =>
      rw [Function.iterate_succ_apply',← ih]
      change turnTime (step^[n+1] _) = undo (turnTime (step^[n] _))
      rw [Function.iterate_succ_apply',reversed]
  · rfl
theorem retreat (f : Bool) (b : Tape) (n : Nat) :
    go (!f) (branch f b (n+1)) = branch f b n := by
  rw [genuine,genuine,Function.iterate_succ_apply']
  cases f
  · exact stepUndo _
  · exact undoStep _
theorem advance (f : Bool) (b : Tape) (n : Nat) :
    go f (branch f b n) = branch f b (n+1) := by
  rw [genuine,genuine,Function.iterate_succ_apply']
theorem opposite (f : Bool) (b : Tape) (n : Nat) :
    turnTime (branch f b n) = branch (!f) b n := by cases f <;> rfl

def localize (f : Bool) (q : Core) := if f then q else J q
def view (f : Bool) (b : Tape) (n : Nat) := (branch f b n).q
def agrees (q : Core) := !(q.2.1.1.1 ^^ q.2.1.2.1.1)
def companion (q : Core) := !(q.2.1.1.2 ^^ q.2.1.2.1.2)
def observes (q : Core) := if q.1 then some (agrees q) else none
theorem atFirst (f : Bool) (b : Tape) :
    view f b 1 = localize f (firstTurn (!(b 0)) (b 1) (b 2) (b 3)) := by
  change (if f then step (origin b) else turnTime (step (origin b))).q = _
  rw [arrival]; cases f <;> rfl
theorem exactView (f : Bool) (b : Tape) (k : Nat) :
    view f b (k+2) = localize f (steadyCode (b (k+1)) (b (k+2)) (b (k+3)) (b (k+4))) := by
  obtain ⟨t,ht⟩ := settled b k
  unfold view branch
  rw [ht]; cases f <;> rfl
theorem sign (f a b c : Bool) (z : Pair) :
    let q := localize f (moving a b c z)
    q.1 = true ∧ agrees q = f ∧ companion q = f ∧ agrees (J q) = !f := by
  cases f <;> simp [localize,moving,agrees,companion,J,flat]
theorem retention (f : Bool) (b : Tape) (n : Nat) :
    let q := view f b (n+1)
    q.1 = true ∧ agrees q = f ∧ companion q = f ∧ agrees (J q) = !f := by
  cases n with
  | zero => rw [atFirst]; exact sign _ _ _ _ _
  | succ n => rw [exactView]; exact sign _ _ _ _ _
theorem noSignBefore (f : Bool) (b : Tape) : observes (view f b 0) = none := by
  cases f <;> rfl

-- Queries may ask which of either two prospective directions keeps the
-- distinction for all steps, and whether each later outward comparison agrees.
def safe (w : World) (g : Bool) := ∀ k : Nat, ((go g)^[k] w).q.1 = true
theorem forLater (f : Bool) (b : Tape) (n k : Nat) :
    (go f)^[k] (branch f b n) = branch f b (n+k) := by
  rw [genuine,genuine, Nat.add_comm n k, Function.iterate_add_apply]
theorem turnBack (f : Bool) (b : Tape) (n : Nat) :
    (go (!f))^[n] (branch f b n) = origin b := by
  induction n with
  | zero => rw [genuine]; rfl
  | succ n ih => rw [Function.iterate_succ_apply,retreat,ih]
theorem safeIff (f : Bool) (b : Tape) (n : Nat) (g : Bool) :
    safe (branch f b (n+1)) g ↔ g = f := by
  constructor
  · intro h
    by_contra hn
    have eq : g = !f := by cases f <;> cases g <;> simp_all
    subst g
    have q := h (n+1)
    rw [turnBack] at q
    exact Bool.false_ne_true q
  · intro he; subst g; intro k
    rw [forLater,show n+1+k=n+k+1 by omega]
    exact (retention f b (n+k)).1
theorem operational (f : Bool) (b : Tape) (n : Nat) :
    let w := branch f b (n+1)
    (∀ g, safe w g ↔ g = agrees w.q) ∧
    (∀ k : Nat, observes (((go f)^[k] w).q) = some f) := by
  constructor
  · intro g
    change safe (branch f b (n+1)) g ↔ g = agrees (view f b (n+1))
    rw [safeIff,(retention f b n).2.1]
  · intro k
    rw [forLater,show n+1+k=n+k+1 by omega]
    change observes (view f b (n+k+1)) = _
    rw [observes,(retention f b _).1,(retention f b _).2.1]; rfl

def endpoint (f : Bool) (b : Tape) (n : Nat) (g : Bool) :=
    safe (branch f b (n+1)) g
theorem guardedDirection (f : Bool) (b : Tape) (n : Nat) :
    SameFuture (pairs (I:=Bool)) (select (endpoint f b n))
      (select (fun g => g=agrees (view f b (n+1)))) := by
  have irr : Irredundant (pairs (I:=Bool)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have eq : endpoint f b n = (fun g => g=agrees (view f b (n+1))) :=
    funext (fun g => propext ((operational f b n).1 g))
  rw [eq,memory_iff irr]
  intro i; exact Iff.rfl


-- The admissible preparation uses the old free sequence without further tests.
def raw (s : Int → Bool) (k : Nat) : Pair := (s (-1-(k:Int)),s k)
def load (s : Int → Bool) : World :=
  let u := (raw s 0,raw s 1,raw s 2)
  ⟨(false,u,u),fun j => raw s (3+j),fun j => raw s (3+j)⟩
theorem inherited (b : Tape) : load (pairedTape b) = origin b := by
  have h : (fun j => raw (pairedTape b) (3+j))=exterior b 3 := by
    funext j
    simp only [raw,pairLeft,pairRight,decide_eq_false (show 3+j ≠ 0 by omega),
      Bool.xor_false,exterior,flat]
  unfold load origin
  dsimp only
  rw [h]
  have e0 : raw (pairedTape b) 0 = cross (!(b 0)) := by
    unfold raw; rw [pairLeft,pairRight]; cases b 0 <;> rfl
  have e1 : raw (pairedTape b) 1 = flat (b 1) := by unfold raw; rw [pairLeft,pairRight]; simp [flat]
  have e2 : raw (pairedTape b) 2 = flat (b 2) := by unfold raw; rw [pairLeft,pairRight]; simp [flat]
  rw [e0,e1,e2]; rfl

def profileQ (k : Nat) (x : Bool × Tape) := fun j : Nat => view x.1 x.2 (k+j+2)
theorem blindToPrefix (k : Nat) (x y : Bool × Tape) :
    profileQ k x = profileQ k y ↔
    x.1=y.1 ∧ suffix (k+1) x.2 = suffix (k+1) y.2 := by
  rcases x with ⟨f,a⟩; rcases y with ⟨g,b⟩
  change profileQ k (f,a) = profileQ k (g,b) ↔ f=g ∧ suffix (k+1) a = suffix (k+1) b
  constructor
  · intro h
    have hf : f=g := (retention f a (k+1)).2.1.symm.trans
        ((congrArg agrees (congrFun h 0)).trans (retention g b (k+1)).2.1)
    subst g
    refine ⟨rfl,?_⟩
    funext j
    have q := congrFun h j
    simp only [profileQ,exactView] at q
    unfold suffix
    rw [show k+1+j=k+j+1 by omega]
    cases f
    · exact congrArg (fun s : Core => s.2.2.1.1) q
    · exact congrArg (fun s : Core => s.2.1.1.1) q
  · rintro ⟨hf,hb⟩
    subst g
    have q : ∀ j ≥ k+1, a j = b j := by
      intro j hj
      have z := congrFun hb (j-(k+1))
      simpa only [suffix,Nat.add_sub_of_le hj] using z
    funext j
    simp only [profileQ,exactView]
    rw [q (k+j+1) (by omega),q (k+j+2) (by omega),q (k+j+3) (by omega),
      q (k+j+4) (by omega)]
theorem completeRepair {M : Type} (k : Nat) (tag : Bool × Tape → M) :
    (Recovers (fun x => (profileQ k x,tag x)) id →
      ∀ f s, Function.Injective (fun w : Word (k+1) => tag (f,prepend w s))) ∧
    Recovers (fun x => (profileQ k x,lost (k+1) x.2)) id := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h f s u v eq
    have q := (blindToPrefix k (f,prepend u s) (f,prepend v s)).mpr
      ⟨rfl,(cut u s).1.trans (cut v s).1.symm⟩
    have e0 := congrArg Prod.snd (h _ _ (Prod.ext q eq))
    exact (cut u s).2.symm.trans ((congrArg (lost (k+1)) e0).trans (cut v s).2)
  · intro a b h
    have z := (blindToPrefix k a b).mp (congrArg Prod.fst h)
    have w : lost (k+1) a.2 = lost (k+1) b.2 := congrArg Prod.snd h
    refine Prod.ext z.1 ?_
    change a.2 = b.2
    rw [← restore (k+1) a.2,← restore (k+1) b.2,z.2,w]
theorem temporalRead :
    Recovers (fun x : Bool × Tape × Nat => view x.1 x.2.1 (x.2.2+1))
      (fun x => endpoint x.1 x.2.1 x.2.2) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have e0 := (retention x.1 x.2.1 x.2.2).2.1.symm.trans
    ((congrArg agrees h).trans (retention y.1 y.2.1 y.2.2).2.1)
  funext g; apply propext
  unfold endpoint
  rw [safeIff,safeIff,e0]

-- Exact lower bound in binary digits on replacing the old six independent
-- visible data by an oriented, locally reflection-fixed pattern.
abbrev Triple := Bool × Bool × Bool
abbrev Six := Triple × Triple
def diagonal (a : Triple) : Six := (a,a)
def reverseSix (s : Six) : Six := s.swap
theorem atMost28 {X : Type} [Fintype X] (c : X → Six) (inj : Function.Injective c)
    (apart : ∀ x y, c x ≠ reverseSix (c y)) : Fintype.card X ≤ 28 := by
  let m : Sum (Bool × X) Triple → Six
    | .inl (true,x) => c x
    | .inl (false,x) => reverseSix (c x)
    | .inr a => diagonal a
  have no : ∀ x a, c x ≠ diagonal a := by
    intro x a q; apply apart x x; rw [q]; rfl
  have rev : Function.Injective reverseSix := fun _ _ h => congrArg reverseSix h
  have rn : ∀ x a, reverseSix (c x) ≠ diagonal a :=
    fun x a h => no x a (congrArg reverseSix h)
  have hi : Function.Injective m := by
    rintro (⟨_|_,x⟩|u) (⟨_|_,y⟩|v) eq <;> simp only [m] at eq
    · rw [inj (rev eq)]
    · exact (apart y x eq.symm).elim
    · exact (rn x v eq).elim
    · exact (apart x y eq).elim
    · rw [inj eq]
    · exact (no x v eq).elim
    · exact (rn y u eq.symm).elim
    · exact (no y u eq.symm).elim
    · rw [show u=v from congrArg Prod.fst eq]
  have h := Fintype.card_le_of_injective m hi
  simp [Six,Triple] at h
  omega


-- A direction test on SIX reflection-fixed pairs. Any proposed retaining
-- rule gives such a code once all dependence on the original handedness
-- has left the observed region. This bound even allows non-dynamical codes.
def signed (c : Six → Six) (x : Bool × Six) :=
  if x.1 then c x.2 else reverseSix (c x.2)
theorem lowerDigits {M : Type} [Fintype M] (c : Six → Six) (tag : Bool × Six → M)
    (reads : Recovers (signed c) Prod.fst)
    (repairs : Recovers (fun x => (signed c x,tag x)) id) : 3 ≤ Fintype.card M := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at reads repairs
  let t : Six := diagonal (false,false,false)
  have nondiag : ∀ x, signed c x ≠ t := by
    rintro ⟨f,w⟩ eq
    have h : c w = t := by
      cases f
      · exact congrArg reverseSix eq
      · exact eq
    exact Bool.false_ne_true (reads (false,w) (true,w)
      (show reverseSix (c w)=c w by rw [h]; rfl))
  let enc : Sum (Bool × Six) Unit → Six × M
    | .inl x => (signed c x, tag x)
    | .inr _ => (t,tag (true,t))
  have inj : Function.Injective enc := by
    rintro (x|⟨⟩) (y|⟨⟩) q
    · exact congrArg Sum.inl (show x=y from repairs x y q)
    · exact (nondiag x (congrArg Prod.fst q)).elim
    · exact (nondiag y (congrArg Prod.fst q.symm)).elim
    · rfl
  have h := Fintype.card_le_of_injective _ inj
  simp [Six,Triple] at h
  omega
def project (q : Core) : Six :=
  ((q.2.1.1.1,q.2.1.2.1.1,q.2.1.2.2.1),(q.2.2.1.1,q.2.2.2.1.1,q.2.2.2.2.1))
def encode (w : Six) : Six := project (steadyCode w.1.2.2 w.2.1 w.2.2.1 w.2.2.2)
def save (w : Six) : Bool × Bool := (w.1.1,w.1.2.1)
def readSign (v : Six) := !(v.1.1 ^^ v.1.2.1)
def decode (z : Six) (tag : Bool × Bool) : Bool × Six :=
  let f := readSign z
  let v := if f then z else reverseSix z
  let a := v.1.1
  let c := v.2.2.1
  (f, (tag.1,tag.2,a), v.1.2.2, c, v.2.2.2 ^^ (a ^^ c))
theorem codeOK (x : Bool × Six) :
    readSign (signed encode x)=x.1 ∧ decode (signed encode x) (save x.2)=x := by
  rcases x with ⟨_|_,⟨e,f,a⟩,b,c,d⟩ <;>
    simp [readSign,signed,encode,decode,project,reverseSix,steadyCode,moving,flat,adjust,save]
theorem twoDigits :
    Recovers (signed encode) Prod.fst ∧
    Recovers (fun x => (signed encode x,save x.2)) id ∧
    ∀ c : Six → Six, Recovers (signed c) Prod.fst →
      ∀ t : Bool × Six → Bool, ¬ Recovers (fun x => (signed c x,t x)) id := by
  constructor
  · rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    intro x y h
    exact (codeOK x).1.symm.trans ((congrArg readSign h).trans (codeOK y).1)
  constructor
  · rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    intro x y h
    exact (codeOK x).2.symm.trans ((congrArg (fun u => decode u.1 u.2) h).trans (codeOK y).2)
  · intro c r t h
    have z := lowerDigits c t r h
    simp at z
def sixAt (b : Tape) (k : Nat) : Six :=
  ((b k,b (k+1),b (k+2)),b (k+3),b (k+4),b (k+5))
theorem attained (b : Tape) (f : Bool) (k : Nat) :
    project (view f b (k+3)) = signed encode (f,sixAt b k) := by
  rw [show k+3=k+1+2 by omega,exactView]; cases f <;> rfl
theorem allSix (z : Six) (k : Nat) : ∃ b : Tape, sixAt b k = z := by
  let b : Tape := fun n => match n-k with
    | 0 => z.1.1
    | 1 => z.1.2.1
    | 2 => z.1.2.2
    | 3 => z.2.1
    | 4 => z.2.2.1
    | _ => z.2.2.2
  exact ⟨b,by simp [sixAt,b]⟩


-- Compare entire inherited and new outward records at the same age k+3.
def fresh (k : Nat) (f : Bool) (a : Tape) := profileQ (k+1) (f,a)
def twoOld (k : Nat) (a : Tape) := (a k,a (k+1))
def vary (k : Nat) (z : Pair) : Tape := fun i =>
  if i=k then z.1 else if i=k+1 then z.2 else false
theorem watchCost {M : Type} (k : Nat) (f : Bool) (tag : Tape → M) :
    (Recovers (fun b => (fresh k f b,tag b)) (away 3 f k) →
      Function.Injective (fun z => tag (vary k z))) ∧
    Recovers (fun b => (fresh k f b,twoOld k b)) (away 3 f k) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h z w eq
    have r : fresh k f (vary k z) = fresh k f (vary k w) := by
      apply (blindToPrefix _ _ _).mpr
      refine ⟨rfl,?_⟩
      change suffix (k+2) (vary k z) = suffix (k+2) (vary k w)
      funext j
      simp [suffix,vary,show k+2+j≠k by omega,show k+2+j≠k+1 by omega]
    have hs := ((outwardExact 3 (by decide) _ _ _ _ _).mp (h _ _ (Prod.ext r eq))).2
    apply Prod.ext
    · simpa [suffix,vary] using congrFun hs 0
    · simpa [suffix,vary] using congrFun hs 1
  · intro a b eq
    have hs : suffix (k+2) a = suffix (k+2) b :=
      ((blindToPrefix (k+1) (f,a) (f,b)).mp (congrArg Prod.fst eq)).2
    have hz : twoOld k a = twoOld k b := congrArg Prod.snd eq
    refine (outwardExact 3 (by decide) _ _ _ _ _).mpr ⟨Iff.rfl,?_⟩
    funext j
    match j with
    | 0 => exact congrArg Prod.fst hz
    | 1 => exact congrArg Prod.snd hz
    | j+2 =>
      unfold suffix
      rw [show k+(j+2)=k+2+j by omega]
      exact congrFun hs j

-- The original identifying bit travels in the exterior, for either sign.
theorem carried (b : Tape) (k : Nat) :
    (orbit b (k+2)).o k = cross (!(b 0)) := by
  induction k with
  | zero =>
    change (step (step (origin b))).o 0 = _
    rw [arrival]
    change (K (src (.release (!(b 0)) (b 1) (b 2) (b 3) (b 4)))).2 = _
    rw [enterK]; rfl
  | succ k ih =>
    change (step^[k+2+1] (origin b)).o (k+1) = _
    rw [Function.iterate_succ_apply']; exact ih

theorem fullyActive (f : Bool) (b : Tape) (k : Nat) (side : Bool) :
    tests (view f b (k+1)).1 side = tests true side := by
  rw [guarded]; exact (retention f b k).1

-- A pair of active orientations cannot be collapsed to a single anonymous
-- record. One comparison inside the core attains the binary repair.
def level (x : Bool × Tape × Nat) := (view x.1 x.2.1 (x.2.2+1)).1
def relation (x : Bool × Tape × Nat) := agrees (view x.1 x.2.1 (x.2.2+1))
theorem oneBit {M : Type} (tag : Bool × Tape × Nat → M) :
    (Recovers (fun x => (level x,tag x)) Prod.fst →
      ∀ a b m n, tag (false,a,m) ≠ tag (true,b,n)) ∧
    Recovers (fun x => (level x,relation x)) Prod.fst := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a b m n eq
    exact Bool.false_ne_true (h (false,a,m) (true,b,n)
      (Prod.ext ((retention false a m).1.trans (retention true b n).1.symm) eq))
  · intro x y h
    have q : relation x = relation y := congrArg Prod.snd h
    unfold relation at q
    rwa [(retention _ _ _).2.1,(retention _ _ _).2.1] at q

-- AXIOMS
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms auxiliary
#print axioms dirtyFails
#print axioms fibreBij
#print axioms jj
#print axioms rimJ
#print axioms twiceSpace
#print axioms spatial
#print axioms conserve
#print axioms movingInj
#print axioms jEq
#print axioms disjoint
#print axioms srcInj
#print axioms dstInj
#print axioms enterK
#print axioms leaveK
#print axioms Kall
#print axioms etaStream
#print axioms reflectTime
#print axioms undoStep
#print axioms stepUndo
#print axioms reversed
#print axioms sameLaw
#print axioms initialFixed
#print axioms streamStep
#print axioms arrival
#print axioms circulate
#print axioms settled
#print axioms genuine
#print axioms retreat
#print axioms advance
#print axioms opposite
#print axioms atFirst
#print axioms exactView
#print axioms sign
#print axioms retention
#print axioms noSignBefore
#print axioms forLater
#print axioms turnBack
#print axioms safeIff
#print axioms operational
#print axioms guardedDirection
#print axioms inherited
#print axioms blindToPrefix
#print axioms completeRepair
#print axioms temporalRead
#print axioms atMost28
#print axioms lowerDigits
#print axioms codeOK
#print axioms twoDigits
#print axioms attained
#print axioms allSix
#print axioms watchCost
#print axioms carried
#print axioms fullyActive
#print axioms oneBit
end Retention
