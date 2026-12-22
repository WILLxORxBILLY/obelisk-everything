import Vacancy
import Concrete
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Seed.closed
#print axioms PortPairs.Line.rational_model
#print axioms Vacancy.exactlyFour
#print axioms Vacancy.bySource

-- Pair
namespace Paired
open Vacancy FirstVisit Relational BoundaryFoundation
open CommonOnly (idx I)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 18000
abbrev L := Fin 4
def flip (a u : L) : L := ⟨(a.val ^^^ u.val)%4,Nat.mod_lt _ (by decide)⟩
def walk (u : L) (b : Bool) := flip (if b then 2 else 1) u
def point (w : W) : L := w.foldl walk 0
def incoming (b : Bool) : L := if b then 1 else 3
def Matching (p : L → L) := ∀ i, p i≠i ∧ p (p i)=i

theorem step (w : W) (b : Bool) : point (w++[b])=walk (point w) b := by
  simp only [point,List.foldl_append,List.foldl_cons,List.foldl_nil]

theorem pure : (∀ b, Matching (fun i => walk i b)) ∧
    (∀ i, walk i false≠walk i true) ∧
    (∀ i, walk (walk i false) true=walk (walk i true) false) := by
  unfold Matching
  decide +kernel

def view (q : Q) : L := ⟨q.val%4,Nat.mod_lt _ (by decide)⟩
theorem bridge (w : W) : point w=view (C w) := by
  have t : ∀ q : Q, ∀ b : Bool, walk (view q) b=view (Receiver.shift q b) := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w b ih =>
    rw [step,ih,t]
    unfold C
    rw [BoundaryFoundation.join,Receiver.multiplication]
    simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]

def loc (i : I) := point (Vacancy.rep i)
theorem position (w : W) : point w=loc (idx w) := by
  rw [loc,bridge,bridge,productRep w]

def table (a b c d : L) (i : L) : L := match i.val with
  | 0 => a | 1 => b | 2 => c | _ => d
theorem flips (p : L → L) (h : Matching p) : p 0 ≠ 0 ∧ p=flip (p 0) := by
  have q : ∀ a b c d : L, Matching (table a b c d) →
      ∀ i, table a b c d i=flip a i := by unfold Matching; decide +kernel
  have v : table (p 0) (p 1) (p 2) (p 3)=p := by
    funext i
    rcases (by decide : ∀ j : L, j=0 ∨ j=1 ∨ j=2 ∨ j=3) i with rfl|rfl|rfl|rfl <;> rfl
  exact ⟨(h _).1, v.symm.trans (funext (q (p 0) (p 1) (p 2) (p 3) (v.symm ▸ h)))⟩

-- The event is a comparison on an edge. No persistence or square law assumed.
def mismatch (p : L → L) (w : W) (c : Bool) := p (point w) != incoming c
def seen (p : L → L) (w : W) : Bool :=
  (w.foldl (fun z c => (walk z.1 c,z.2 || (p z.1 != incoming c))) ((0 : L),false)).2
theorem run (p : L → L) (w : W) :
    w.foldl (fun z c => (walk z.1 c,z.2 || (p z.1 != incoming c))) ((0 : L),false)
    =(point w,seen p w) := by
  refine Prod.ext ?_ rfl
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w b ih =>
    simp only [List.foldl_append,List.foldl_nil,List.foldl_cons,step] at *
    rw [ih]
theorem next (p : L → L) (w : W) (b : Bool) :
    seen p (w++[b])=(seen p w || mismatch p w b) := by
  rw [seen,List.foldl_append,run]
  rfl

-- Predicted records for all three perfect matchings.
def label (t : L) (i : I) : Bool :=
  if t=1 then lamp 1 i else if t=2 then i != 0 else i != 0 && i != 1

theorem classes (p : L → L) (h : Matching p) (w : W) :
    seen p w=label (p 0) (idx w) := by
  obtain ⟨a,k⟩ := flips _ h
  have q : ∀ t : L, t≠0 → ∀ i : I, ∀ b,
      (label t i || (flip t (loc i) != incoming b))=label t (action i b) := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => exact (by decide +kernel : ∀ t : L, false=label t 0) _
  | append_singleton w b ih =>
    rw [next,ih,mismatch,position,CommonOnly.splits w [b]]
    rw [congrFun k (loc (idx w))]
    exact q _ a _ _

theorem squares (p : L → L) (h : Matching p) : Doubles (seen p) := by
  have e (u v : W) (d : idx u=idx v) : seen p u=seen p v := by
    rw [classes p h u,classes p h v,d]
  intro u
  exact ⟨funext (fun t => e _ _ (congrFun (CommonOnly.valid u).1 t)),
    funext (fun t => e _ _ (congrFun (CommonOnly.valid u).2 t))⟩

theorem keeps (p : L → L) : Holds (seen p) := by
  intro u v k
  induction v using List.reverseRecOn with
  | nil => simpa using k
  | append_singleton v b ih => rw [← List.append_assoc,next,ih];rfl

def left (t : L) : W := if t=3 then B else A
def right (t : L) : W := if t=1 then BAB else if t=2 then B else AB
def cover (m : M) (S : W → Prop) :=
  ∀ w, m w=true ↔ ∃ v, S v ∧ After v w

def ExactPair (m : M) (a b : W) :=
  a≠b ∧ cover m (fun w => w=a ∨ w=b) ∧
    (∀ S, cover m S → S a ∧ S b) ∧ ¬OneSource m

def fromRow (v : W) (i : I) : Bool :=
  let w := Vacancy.rep i
  let u := CommonOnly.bb++w.drop 2
  idx (v++w.drop v.length)==i || idx (v++u.drop v.length)==i

theorem liftWord (v w : W) (h : fromRow v (idx w)=true) : After v w := by
  simp only [fromRow,Bool.or_eq_true,beq_iff_eq] at h
  rcases h with h|h
  · exact ⟨_,(exactSame _ _).mpr h.symm⟩
  · exact ⟨_,(exactSame _ _).mpr h.symm⟩

theorem generated (p : L → L) (h : Matching p) :
    cover (seen p) (fun w => w=left (p 0) ∨ w=right (p 0)) := by
  have a := (flips _ h).1
  have z : ∀ t : L, t≠0 →
      label t (idx (left t))=true ∧ label t (idx (right t))=true ∧
      ∀ i : I, label t i=true → fromRow (left t) i=true ∨ fromRow (right t) i=true :=
    by decide +kernel
  obtain ⟨l,r,j⟩ := z (p 0) a
  intro w
  constructor
  · intro g
    rw [classes p h] at g
    rcases j (idx w) g with k|k
    · exact ⟨_,Or.inl rfl,liftWord _ _ k⟩
    · exact ⟨_,Or.inr rfl,liftWord _ _ k⟩
  · rintro ⟨v,e,t,s⟩
    have g : seen p v=true := by
      rw [classes p h]
      rcases e with rfl|rfl
      · exact l
      · exact r
    exact (s _ (squares p h)).trans (keeps p v t g)

def isolated (t : L) (u : W) :=
  (idx u).val<8 ∧ ∀ j : Fin u.length, label t (idx (u.take j.val))=false
theorem indispensable (p : L → L) (h : Matching p) (S : W → Prop) (e : cover (seen p) S)
    (u : W) (i : isolated (p 0) u) (g : seen p u=true) : S u := by
  obtain ⟨v,j,t,s⟩ := (e u).mp g
  have a := (uniqueSpelling u).mpr i.1 _ s
  have k := (e v).mpr ⟨v,j,[],(exactSame _ _).mpr (by rw [List.append_nil])⟩
  rw [classes p h] at k
  have l := congrArg List.length a
  rw [List.length_append] at l
  by_cases b : t=[]
  · rw [a,b,List.append_nil];exact j
  · have d : t.length>0 := List.length_pos_iff.mpr b
    have z := i.2 ⟨v.length,by omega⟩
    simp only [a,List.take_left] at z
    exact Bool.noConfusion (k.symm.trans z)

theorem twoSources (p : L → L) (h : Matching p) :
    ExactPair (seen p) (left (p 0)) (right (p 0)) := by
  have f : ∀ t : L, t≠0 → left t≠right t ∧ isolated t (left t) ∧ isolated t (right t) := by
    unfold isolated; decide +kernel
  obtain ⟨d,l,r⟩ := f (p 0) (flips _ h).1
  have k := generated p h
  have m (S : W → Prop) (g : cover (seen p) S) : S (left (p 0)) ∧ S (right (p 0)) :=
    ⟨indispensable p h S g _ l ((k _).mpr ⟨_,Or.inl rfl,[],(exactSame _ _).mpr (by simp)⟩),
     indispensable p h S g _ r ((k _).mpr ⟨_,Or.inr rfl,[],(exactSame _ _).mpr (by simp)⟩)⟩
  refine ⟨d,k,m,?_⟩
  rintro ⟨v,vh,g⟩
  have c : cover (seen p) (fun w => w=v) := by
    intro w
    constructor
    · exact fun j => ⟨v,rfl,g w j⟩
    · rintro ⟨_,rfl,t,e⟩
      exact (e _ (squares p h)).trans (keeps p _ _ vh)
  have q := m _ c
  exact d (q.1.trans q.2.symm)
end Paired
#print axioms Paired.step
#print axioms Paired.pure
#print axioms Paired.bridge
#print axioms Paired.position
#print axioms Paired.flips
#print axioms Paired.run
#print axioms Paired.next
#print axioms Paired.classes
#print axioms Paired.squares
#print axioms Paired.keeps
#print axioms Paired.liftWord
#print axioms Paired.generated
#print axioms Paired.indispensable
#print axioms Paired.twoSources

-- Fiber
namespace Paired
open Vacancy FirstVisit Relational BoundaryFoundation
open CommonOnly (idx I aa abab)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 3900000
set_option maxRecDepth 18000

def unsigned (m : M) (w : W) := (point w,m w)
def test (m : M) (w : W) := m (w++B)
def unsignedRow (k : K) (i : I) := (loc i, lamp k i)
theorem projected (k : K) (w : W) :
    unsigned (latch k) w=unsignedRow k (idx w) :=
  Prod.ext (position w) rfl

theorem readsUnsigned (k : K) (a : k≠3) :
    Reads (unsigned (latch k)) (Future (latch k)) := by
  have t : ∀ j : K, j≠3 → ∀ i v : I, unsignedRow j i=unsignedRow j v →
      ∀ c : Bool, unsignedRow j (action i c)=unsignedRow j (action v c) := by decide +kernel
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  rw [projected,projected] at e
  funext w
  have h : unsignedRow k (idx (u++w))=unsignedRow k (idx (v++w)) := by
    induction w using List.reverseRecOn with
    | nil => simpa using e
    | append_singleton w c ih =>
      rw [← List.append_assoc,← List.append_assoc,CommonOnly.splits (u++w) [c],
        CommonOnly.splits (v++w) [c]]
      exact t k a _ _ ih c
  exact congrArg Prod.snd h

-- A single B comparison is already a complete test of descent in this family.
theorem blindForcesTwo (m : M) (h : Admissible m) (f : Reads (unsigned m) (test m)) :
    ¬OneSource m := by
  intro o
  rw [(bySource h).mp o] at f
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at f
  exact (by decide +kernel : test expected []≠test expected baba)
    (f [] baba (by decide +kernel))

theorem dichotomy (m : M) (h : Admissible m) :
    (Reads (unsigned m) (test m) ↔ ¬OneSource m) ∧
    (Reads (unsigned m) (Future m) ↔ ¬OneSource m) ∧
    (¬OneSource m → ∃ v, TwoSources m v) := by
  have k : ¬OneSource m → chooseIndex m≠3 := by
    intro ne q
    exact ne ((bySource h).mpr ((classify h).trans ((congrArg latch q).trans late)))
  have s : ¬OneSource m → Reads (unsigned m) (Future m) := by
    intro n
    rw [classify h]
    exact readsUnsigned _ (k n)
  have j : Reads (unsigned m) (Future m) → Reads (unsigned m) (test m) := by
    simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun g u v e => congrFun (g u v e) B
  refine ⟨⟨blindForcesTwo _ h,fun e => j (s e)⟩,
    ⟨fun g => blindForcesTwo _ h (j g),s⟩,fun n => ?_⟩
  rw [classify h]
  exact ⟨_,(Vacancy.two _ (k n)).1⟩

def sign (w : W) := decide (4 ≤ (C w).val)
theorem minimum :
    Reads (fun w => (unsigned expected w,sign w)) (Future expected) ∧
    ∀ {Y : Type} (g : W → Y),
      Reads (fun w => (unsigned expected w,g w)) (Future expected) → g []≠g baba := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    obtain ⟨e,j⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj e
    rw [bridge,bridge] at a
    have k : ∀ q r : ObeliskV6.Bridges.QuaternionClass.Q,
        view q=view r → decide (4≤q.val)=decide (4≤r.val) → q=r := by decide +kernel
    have eq : State expected u=State expected v := Prod.ext (k _ _ a j) b
    rw [FirstVisit.point,FirstVisit.point] at eq
    exact congrArg (fun f : W → Receiver.Point => fun w => (f w).2)
      ((Receiver.predicts _ _ _).mpr eq)
  · intro Y g f
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at f
    intro e
    have d := congrFun (f [] baba (Prod.ext (by decide +kernel : unsigned expected []=
      unsigned expected baba) e)) B
    exact (by decide +kernel : test expected []≠test expected baba) d

abbrev original := flip 1
def record : M := seen original
theorem mechanical : record=latch 1 := by
  funext w
  exact classes original (pure.1 false) w
theorem exchange :
    ExactPair record A BAB ∧ Doubles record ∧ Admissible record ∧
    (∀ w : W, original (point w)=point (w++A)) ∧
    (∀ n, Turn4 record n ↔ n=0) ∧
    path record 4=[true,false,true,true] ∧
    record B=false ∧ record BA=false ∧ record BAB=true ∧
    ¬Break record := by
  refine ⟨twoSources original (pure.1 false),squares _ (pure.1 false),?_,
    fun w => (step w false).symm,?_,?_,?_,?_,?_,?_⟩
  · rw [mechanical];exact laws 1
  · intro n
    rw [mechanical,hits]
    change n+1=1 ↔ n=0
    omega
  · decide +kernel
  · rfl
  · rfl
  · rfl
  · intro e
    apply e
    funext t
    change record (abab++t)=record (baba++t)
    have a : Holds record := keeps original
    exact (a abab t (by decide +kernel)).trans (a baba t (by decide +kernel)).symm
end Paired
#print axioms Paired.projected
#print axioms Paired.readsUnsigned
#print axioms Paired.blindForcesTwo
#print axioms Paired.dichotomy
#print axioms Paired.minimum
#print axioms Paired.mechanical
#print axioms Paired.exchange

-- Ports
namespace Paired
open Vacancy BoundaryFoundation FirstVisit Obelisk.One
set_option autoImplicit false
set_option maxHeartbeats 2600000
set_option maxRecDepth 16000
noncomputable section
open Classical
variable {P : Type} {H : Op P}
-- Three selected roles give the fourth port by the exchange itself.
def quartet (H : Op P) (o a x : P) (i : L) : P :=
  match i.val with
  | 0 => o
  | 1 => a
  | 2 => s H o a x
  | _ => x
def mate (H : Op P) (o a x z : P) := s H x (s H o a x) (s H o a z)
theorem portMatching (h : Axiom H) (o a x : P) (oa : o≠a) (ox : o≠x) (ax : a≠x) :
    Function.Injective (quartet H o a x) ∧
    ∀ i : L, mate H o a x (quartet H o a x i)=quartet H o a x (original i) := by
  obtain ⟨yo,ya,yx,k,d,j,_⟩ := h.fourth o a x oa ox ax
  have l := (axiom_iff _).mp h
  have f := l.fixed (of_triple oa ox ax) o a oa
  have g := l.fixed (of_triple oa ox ax) x (s H o a x) yx.symm
  have four : ∀ i : L, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide
  constructor
  · intro i v e
    rcases four i with rfl|rfl|rfl|rfl <;> rcases four v with rfl|rfl|rfl|rfl <;>
      first | rfl | simp [quartet,oa,oa.symm,ox,ox.symm,ax,ax.symm,yo,yo.symm,ya,ya.symm,yx,yx.symm] at e
  · intro i
    rcases four i with rfl|rfl|rfl|rfl
    · change s H x (s H o a x) (s H o a o)=a
      rw [(f _).mpr (.inl rfl),d]
    · change s H x (s H o a x) (s H o a a)=o
      rw [(f _).mpr (.inr rfl),j]
    · change s H x (s H o a x) (s H o a (s H o a x))=x
      rw [k,(g _).mpr (.inl rfl)]
    · exact (g _).mpr (.inr rfl)

def portCompare (H : Op P) (o a x : P) (i : L) (b : Bool) :=
  decide (mate H o a x (quartet H o a x i) ≠ quartet H o a x (incoming b))
def onPorts (H : Op P) (o a x : P) (w : W) :=
  (w.foldl (fun z c => (walk z.1 c,z.2 || portCompare H o a x z.1 c)) ((0 : L),false)).2

theorem onTriple (h : Axiom H) (o a x : P) (oa : o≠a) (ox : o≠x) (ax : a≠x) :
    onPorts H o a x=record ∧ ExactPair (onPorts H o a x) A BAB ∧
    Doubles (onPorts H o a x) ∧ Admissible (onPorts H o a x) := by
  obtain ⟨e,k⟩ := portMatching h o a x oa ox ax
  have r : portCompare H o a x = fun i b => original i != incoming b := by
    funext i b
    apply Bool.eq_iff_iff.mpr
    rw [portCompare,decide_eq_true_iff,k,bne_iff_ne,ne_eq,ne_eq,e.eq_iff]
  have q : onPorts H o a x=record := by
    funext w
    rw [onPorts,r]
    rfl
  rw [q]
  exact ⟨rfl,exchange.1,exchange.2.1,exchange.2.2.1⟩

-- Here the guarded axiom has an actual model, including the three distinct roles.
theorem inhabited :
    ∃ (H : Op PortPairs.Line.Pt) (o a x : PortPairs.Line.Pt), Axiom H ∧
       o≠a ∧ o≠x ∧ a≠x ∧ ExactPair (onPorts H o a x) A BAB ∧
       Admissible (onPorts H o a x) ∧ ¬ OneSource (onPorts H o a x) := by
  have e : (some (0 : ℚ))≠some 1 := by simp
  obtain ⟨_,p,_,q⟩ := onTriple PortPairs.Line.rational_model none (some 0) (some 1)
    (by simp) (by simp) e
  exact ⟨PortPairs.Line.table,none,some 0,some 1,PortPairs.Line.rational_model,
    by simp,by simp,e,p,q,p.2.2.2⟩

-- With only two names the ternary term language cannot furnish such a frame.
theorem terms (h : Axiom H) (o a : P) (oa : o≠a) (t : Seed.Term) :
    Seed.eval H o a t=o ∨ Seed.eval H o a t=a := Seed.closed h oa t
end
end Paired
#print axioms Paired.portMatching
#print axioms Paired.onTriple
#print axioms Paired.inhabited
#print axioms Paired.terms

-- Device
namespace PairedDevice
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver BoundaryFoundation FirstVisit
open Native (Seed packAt embed picture tracePoint)
open Charge (choose chooseLaw)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 6200000
set_option maxRecDepth 24000

-- One displacement and two charges. The tracking flag is not an argument.
def compare (x y v l r a : H) (s : Space) : H × H × Space × Bool :=
  let u := put l v y
  let z := put r x y
  let w := put z u y
  let t := checkL a w s
  (undo u v y,undo (undo w u y) x y,t)
def ref (x y v : V) := xor (F x y) (F (F v y) y)
theorem translated : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∀ v : V, ref x y v=xor (F x y) v ∧ ref x y v≠v ∧ ref x y (ref x y v)=v := by
  decide +kernel
theorem clean (x y v l r a : H) (s : Space) (hl : l.1=0) (hr : r.1=0) (hs : Free s) :
    compare x y v l r a s=(l,r,s,mask a.1 (ref x.1 y.1 v.1) != 0) := by
  simp only [compare,leftOK _ _ _ hs,revoke]
  simp only [put,push,hl,hr,Pulse.zero,ref]

def test (s : Seed) (z : Box) (b : Bool) : Kit × Bool :=
  let g := drive s.x s.y z.2.1 (Native.gate b)
  let k := g.2
  let t := compare s.x s.y z.1.v k.c k.ar g.1.1 k.work
  ({k with c:=t.1,ar:=t.2.1,work:=t.2.2.1},t.2.2.2)
def readout (x y : V) (q : Q) (m b : Bool) :=
  let p := picture x y (q,m)
  let a := (SelfRoute.pair x y (Native.gate b)).1
  mask a (ref x y p.v.1) != 0
theorem testLaw (s : Seed) (z : Point) (b : Bool) :
    test s (embed s z) b=(s.k,readout s.x.1 s.y.1 z.1 z.2 b) := by
  have d := driveOK s.x s.y s.k s.lit s.free (Native.gate b)
  have a := (Prod.mk.inj d.2).1
  simp only [test,embed,packAt,pack,d.1,
    clean _ _ _ _ _ _ _ s.free.1 s.free.2.1 s.free.2.2.2.2.2.2,a]
  rfl

theorem successor : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
    ref x y (picture x y (q,m)).v.1=(picture x y (Receiver.shift q false,m)).v.1 := by
  decide +kernel

def ok (z : Point) := z.2=true ∨ z.1=0 ∨ z.1=2 ∨ z.1=7
def mark (z : Point) (b : Bool) :=
  z.2 || (Paired.original (Paired.view z.1) != Paired.incoming b)
def pre (z : Point) (b : Bool) : Point := (z.1,mark z b)
def advance (z : Point) (b : Bool) : Point := (Receiver.shift z.1 b,mark z b)
def hit (x y : V) (q : Q) (m b : Bool) : Bool :=
  (picture x y (q,m)).e.1==0 && readout x y q m b
theorem frame : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool, ok (q,m) →
    ∀ b : Bool, let z : Point := (q,m)
    let z' := pre z b
    let p := picture x y z'
    Native.ink x y (hit x y q m b) (picture x y z)=p ∧
    Native.control x y (some b) p=(b,false) ∧
    move first z' b=advance z b ∧ ok (advance z b) ∧
    Native.pause (picture x y z)=true ∧
    (m=false → ref x y (picture x y z).v.1≠0) := by
  unfold ok
  decide +kernel

def load (s : Seed) (b : Bool) (z : Box) : Box :=
  let r := test s z b
  (Native.stamp s.x s.y (z.1.e.1==0 && r.2) z.1,r.1,z.2.2)
def pulse (s : Seed) (req : Option Bool) (z : Box) :=
  if Native.pause z.1 then
    let g := choose s z
    let c := req.getD g.2
    Native.contact s.x s.y (load s c (z.1,g.1,z.2.2)) c
  else Native.muted s none z
def hold (s : Seed) := pulse s none
def sendOne (s : Seed) (z : Box) (b : Bool) :=
  run (hold s) 7 (pulse s (some b) z)
def walk (s : Seed) (w : W) :=
  w.foldl (sendOne s) (Native.startBox s)

theorem loadLaw (s : Seed) (b : Bool) (z : Point) (h : ok z) :
    load s b (embed s z)=embed s (pre z b) := by
  let e := hit s.x.1 s.y.1 z.1 z.2 b
  let p := picture s.x.1 s.y.1 z
  rw [load,testLaw]
  change (Native.stamp s.x s.y e (tint s.dirt p),s.k,
    (color s.x.1 (sense s.x.1 s.y.1 p.v.2),s.j))=_
  rw [Native.printLaw]
  have eq : Native.ink s.x.1 s.y.1 e p=picture s.x.1 s.y.1 (pre z b) :=
    (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h b).1
  rw [eq]
  rfl
theorem launch (s : Seed) (b : Bool) (z : Point) (h : ok z) :
    pulse s (some b) (embed s z)=
      Native.tick s.x s.y (some b) (embed s (pre z b)) := by
  have f := frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h b
  have a : Native.pause (embed s z).1=true := f.2.2.2.2.1
  simp only [pulse,a,ite_true,chooseLaw,Option.getD_some]
  change Native.contact s.x s.y (load s b (embed s z)) b=_
  rw [loadLaw _ _ _ h]
  have e := Native.probeLaw s.x s.y s.k s.lit s.free s.j s.dirt
    (some b) (picture s.x.1 s.y.1 (pre z b))
  rw [f.2.1] at e
  change Native.probes s.x s.y (some b) (embed s (pre z b))=(s.k,b,false) at e
  rw [Native.tick,e]
  rfl
theorem inside (s : Seed) (p : Ports) (h : Native.pause p=false) :
    hold s (packAt s p)=Native.tick s.x s.y none (packAt s p) := by
  rw [← Charge.inside _ true _ h]
  have a : Native.pause (packAt s p).1=false := h
  simp only [hold,pulse,Charge.hold,Charge.pulse,a,Bool.false_eq_true,ite_false]

theorem routing (s : Seed) (z : Point) (h : ok z) (b : Bool) :
    sendOne s (embed s z) b=embed s (advance z b) := by
  let t := pre z b
  have f := (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h b).2.2.1
  let p := tracePoint s.x.1 s.y.1 t b
  have e : embed s t=packAt s (p 0) := congrArg (packAt s) (Native.oriented s t b).1.symm
  rw [sendOne,launch _ _ _ h,← f]
  change run (hold s) 7 (Native.tick s.x s.y (some b) (embed s t))=_
  rw [e]
  apply Native.eight (hold s) (Native.tick s.x s.y (some b)) (fun i => packAt s (p i))
  intro i
  have k := Native.stage s t b i
  by_cases hi : i=0
  · rw [ite_eq_left hi] at k ⊢
    exact k
  · rw [ite_eq_right hi] at k ⊢
    have d : Native.pause (p i)=false := (Native.boundary _ _ s.lit.1 s.lit.2.1
      s.lit.2.2 t.1 t.2 b i).trans (by simp [hi])
    rw [inside _ _ d]
    exact k

abbrev snap (w : W) := FirstVisit.State Paired.record w
theorem update (w : W) (b : Bool) : snap (w++[b])=advance (snap w) b := by
  unfold snap FirstVisit.State Paired.record
  rw [Paired.next, Paired.mismatch, Paired.bridge]
  apply Prod.ext
  · change C (w++[b])=Receiver.shift (C w) b
    unfold C
    rw [BoundaryFoundation.join,Receiver.multiplication]
    simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]
  · rfl
theorem valid (w : W) : ok (snap w) := by
  induction w using List.reverseRecOn with
  | nil => exact Or.inr (Or.inl rfl)
  | append_singleton w c ih =>
    rw [update]
    exact (frame 1 2 (by decide) (by decide) (by decide) _ _ ih c).2.2.2.1
theorem allWords (s : Seed) (w : W) :
    walk s w=embed s (snap w) := by
  induction w using List.reverseRecOn with
  | nil => exact Native.blank s
  | append_singleton w b ih =>
    have eq : walk s (w++[b])=sendOne s (walk s w) b := by
      simp only [walk,List.foldl_append,List.foldl_nil,List.foldl_cons]
    rw [eq,ih,routing _ _ (valid _),update]

theorem physical (s : Seed) (n : Nat) :
    run (hold s) (n*8) (Native.startBox s)=
      embed s (snap (path Paired.record n)) := by
  induction n with
  | zero => exact Native.blank s
  | succ n ih =>
    let z := snap (path Paired.record n)
    have a : hold s (embed s z)=pulse s (some (Native.next z)) (embed s z) := by
      simp only [hold,pulse,chooseLaw,Option.getD_some,Option.getD_none]
    rw [Nat.succ_mul,Encounter.add,ih,show 8=1+7 by decide,Encounter.add]
    change run (hold s) 7 (hold s (embed s z))=_
    rw [a,path,update]
    exact routing s z (valid _) _

def observed (s : Seed) (w : W) := (walk s w).1.e.1 != 0
theorem complete (s : Seed) :
    observed s=Paired.record ∧ Paired.ExactPair (observed s) A BAB ∧
    Doubles (observed s) ∧ (∀ n, Turn4 (observed s) n ↔ n=0) ∧
    path (observed s) 4=[true,false,true,true] := by
  have k : observed s=Paired.record := by
    funext w
    rw [observed,allWords]
    have a : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool,
        ((picture x y (q,b)).e.1 != 0)=b := by decide +kernel
    exact a _ _ s.lit.1 s.lit.2.1 s.lit.2.2 (C w) (Paired.record w)
  rw [k]
  exact ⟨rfl,Paired.exchange.1,Paired.exchange.2.1,Paired.exchange.2.2.2.2.1,
    Paired.exchange.2.2.2.2.2.1⟩
end PairedDevice
#print axioms PairedDevice.translated
#print axioms PairedDevice.clean
#print axioms PairedDevice.testLaw
#print axioms PairedDevice.successor
#print axioms PairedDevice.frame
#print axioms PairedDevice.loadLaw
#print axioms PairedDevice.launch
#print axioms PairedDevice.inside
#print axioms PairedDevice.routing
#print axioms PairedDevice.update
#print axioms PairedDevice.valid
#print axioms PairedDevice.allWords
#print axioms PairedDevice.physical
#print axioms PairedDevice.complete

-- Final
namespace Bound
open Vacancy FirstVisit BoundaryFoundation
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 19000

-- The ten possible forward writes, plus the identity for padding.
-- Fixed inputs x,v,f on the left and y on the right. Blank targets L,R.
abbrev Gate := Fin 11
def act (x y v f : V) (z : V × V) (g : Gate) : V × V :=
  let l := fun a b => (xor z.1 (F a b),z.2)
  let r := fun a => (z.1,xor z.2 (F a y))
  match g.val with
  | 0 => l x y | 1 => l v y | 2 => l f y
  | 3 => l x z.2 | 4 => l v z.2 | 5 => l f z.2
  | 6 => r x | 7 => r v | 8 => r f | 9 => r z.1
  | _ => z
def output (x y : V) (q : Q) (g : List Gate) :=
  let p := Native.picture x y (q,false)
  let f := Pulse.color x (Pulse.sense x y p.v.2)
  (g.foldl (act x y p.v.1 f) (0,0)).2
def meets (x y : V) (g : List Gate) :=
  ∀ b : Bool,
   (compare x y (output x y 0 g) b=Paired.record [b]) ∧
   (compare x y (output x y 2 g) b=Paired.record (B++[b])) ∧
   (compare x y (output x y 7 g) b=Paired.record (BA++[b]))
theorem threeWrites (x y : V) (hx : x≠0) (hy : y≠0) (ne : x≠y) :
    (∀ g : List Gate, meets x y g → 3≤g.length) ∧
    meets x y [1,6,9] ∧
    (∀ q : Q, output x y q [1,6,9]=PairedDevice.ref x y (Native.picture x y (q,false)).v.1) := by
  have bad : ∀ i j : V, i≠0 → j≠0 → i≠j → ∀ a b : Gate, ¬meets i j [a,b] := by
    unfold meets
    decide +kernel
  have good : ∀ i j : V, i≠0 → j≠0 → i≠j → meets i j [1,6,9] ∧
      (∀ q : Q, output i j q [1,6,9]=PairedDevice.ref i j (Native.picture i j (q,false)).v.1) := by
    unfold meets
    decide +kernel
  refine ⟨?_,good x y hx hy ne⟩
  intro g h
  cases g with
  | nil => exact (bad x y hx hy ne 10 10 h).elim
  | cons a g =>
    cases g with
    | nil => exact (bad x y hx hy ne a 10 h).elim
    | cons b t =>
      cases t with
      | nil => exact (bad x y hx hy ne a b h).elim
      | cons => simp

open Obelisk.One
theorem joint {P : Type} {H : Op P} (h : Axiom H) (o a x : P)
    (oa : o≠a) (ox : o≠x) (ax : a≠x) (s : Native.Seed) :
    Paired.onPorts H o a x=PairedDevice.observed s ∧
    Admissible (PairedDevice.observed s) ∧
    Paired.ExactPair (PairedDevice.observed s) A BAB ∧
    (∀ n, Encounter.run (PairedDevice.hold s) (n*8) (Native.startBox s) =
      Native.embed s (FirstVisit.State (Paired.onPorts H o a x) (path (Paired.onPorts H o a x) n))) := by
  obtain ⟨e,_,_,d⟩ := Paired.onTriple h o a x oa ox ax
  obtain ⟨g,k,_⟩ := PairedDevice.complete s
  have r := e.trans g.symm
  refine ⟨r,r ▸ d,k,fun n => ?_⟩
  rw [e]
  exact PairedDevice.physical s n

theorem countermodel :
    ∃ (H : Op PortPairs.Line.Pt) (o a x : PortPairs.Line.Pt),
      Axiom H ∧ o≠a ∧ o≠x ∧ a≠x ∧
      Paired.onPorts H o a x=PairedDevice.observed Native.seed ∧
      Admissible (Paired.onPorts H o a x) ∧
      Paired.ExactPair (Paired.onPorts H o a x) A BAB ∧
      ¬OneSource (Paired.onPorts H o a x) := by
  obtain ⟨H,o,a,x,h,b,c,d,e,f,g⟩ := Paired.inhabited
  exact ⟨H,o,a,x,h,b,c,d,(joint h o a x b c d Native.seed).1,f,e,g⟩
end Bound
#print axioms Bound.threeWrites
#print axioms Bound.joint
#print axioms Bound.countermodel
