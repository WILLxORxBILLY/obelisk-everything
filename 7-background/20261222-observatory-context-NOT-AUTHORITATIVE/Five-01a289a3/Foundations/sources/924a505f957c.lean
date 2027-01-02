import Obelisk
import Past

/-!
  An arbitrary reusable program interface. Operations are functions. A contact
  query tests whether the two possible orders differ on some input. We store
  its logical complement, so true below means that the two orders agree.
-/
namespace Internal
open Obelisk
variable {X I : Type}
abbrev Op (X : Type) := X → X
def Comm (a b : Op X) : Prop := ∀ x, a (b x) = b (a x)
def Silent (s : I → Op X) (z : Op X) := ∀ i, Comm z (s i)

inductive Expr (I : Type) where
  | blank
  | known (i : I)
  | box
  | mul (u v : Expr I)

def eval (s : I → Op X) (r : Op X) : Expr I → Op X
  | .blank => id
  | .known i => s i
  | .box => r
  | .mul u v => eval s r u ∘ eval s r v

def record (s : I → Op X) (r : Op X) (u v : Expr I) :=
  Comm (eval s r u) (eval s r v)

theorem symm {u v : Op X} (h : Comm u v) : Comm v u := fun x => (h x).symm

theorem comp {x y z : Op X} (p : Comm x z) (q : Comm y z) :
    Comm (x ∘ y) z := fun t => (congrArg x (q t)).trans (p (y t))

theorem extendsToWords {s : I → Op X} {z u : Op X} (h : Silent s z)
    (hu : Comm z u) (t : Expr I) : Comm z (eval s u t) := by
  induction t with
  | blank => exact fun _ => rfl
  | known i => exact h i
  | box => exact hu
  | mul x y i j => exact symm (comp (symm i) (symm j))

/-- Corrections built from z commute with every operation commuting with z. -/
def Correction (z a : Op X) :=
  Function.Injective a ∧ ∀ f, Comm z f → Comm a f

theorem factor {s : I → Op X} {r c z : Op X} (e : r = z ∘ c)
    (sz : Silent s z) (zc : Comm z c) (inj : Function.Injective z) (u : Expr I) :
    ∃ p, Correction z p ∧ eval s r u = p ∘ eval s c u := by
  have unit : Correction z id := ⟨fun _ _ h => h,fun _ _ _ => rfl⟩
  induction u with
  | blank => exact ⟨id,unit,rfl⟩
  | known _ => exact ⟨id,unit,rfl⟩
  | box => exact ⟨z,⟨inj,fun _ h => h⟩,e⟩
  | mul u v i j =>
    obtain ⟨p,hp,ep⟩ := i
    obtain ⟨q,hq,eq⟩ := j
    refine ⟨p ∘ q,⟨fun _ _ k => hq.1 (hp.1 k),fun f h => comp (hp.2 f h) (hq.2 f h)⟩,?_⟩
    rw [eval,eval,ep,eq]
    funext t
    exact congrArg p ((hq.2 _ (extendsToWords sz zc u) (eval s c v t)).symm)

theorem cancellation {z a b p q : Op X} (hp : Correction z p) (hq : Correction z q)
    (ha : Comm z a) (hb : Comm z b) :
    Comm (p ∘ a) (q ∘ b) ↔ Comm a b := by
  have pq := hp.2 q (symm (hq.2 z (fun _ => rfl)))
  have pb := hp.2 b hb
  have qa := hq.2 a ha
  have red (x : X) : (p ∘ a) ((q ∘ b) x) = (q ∘ b) ((p ∘ a) x) ↔
      a (b x) = b (a x) := by
    simp only [Function.comp_apply]
    rw [← qa,← pb,← pq]
    exact ⟨fun e => hq.1 (hp.1 e),fun e => congrArg (p ∘ q) e⟩
  exact ⟨fun k x => (red x).mp (k x),fun k x => (red x).mpr (k x)⟩

def Undo (c d : Op X) := (∀ x, d (c x) = x) ∧ (∀ x, c (d x) = x)

/-- One executable undo operation reduces equality of *all* contexts to the
    single residual's comparisons with the generators. -/
theorem residual (s : I → Op X) (i j : I) (undo : Undo (s i) (s j))
    (r : Op X) (inj : Function.Injective r) :
    record s r = record s (s i) ↔ Silent s (r ∘ s j) := by
  constructor
  · intro h k
    have same := congrFun (congrFun h (.mul .box (.known j))) (.known k)
    change Comm (r ∘ s j) (s k) = Comm (s i ∘ s j) (s k) at same
    rw [same]
    intro x
    exact (undo.2 _).trans (congrArg (s k) (undo.2 x)).symm
  · intro h
    let z := r ∘ s j
    have e : r = z ∘ s i := funext fun x => congrArg r (undo.1 x).symm
    have iz : Function.Injective z := by
      intro x y h'
      exact (undo.2 x).symm.trans ((congrArg (s i) (inj h')).trans (undo.2 y))
    funext u v
    apply propext
    obtain ⟨p,hp,ep⟩ := factor e h (h i) iz u
    obtain ⟨q,hq,eq⟩ := factor e h (h i) iz v
    unfold record
    rw [ep,eq]
    exact cancellation hp hq (extendsToWords h (h i) u) (extendsToWords h (h i) v)

/-- A single point in a transitive component and the comparisons above
    determine the operation. No inverse of the unknown operation is used. -/
def Covers (s : I → Op X) (x : X) := ∀ y, ∃ i, s i x = y

theorem fromPoint (s : I → Op X) {z : Op X} (h : Silent s z)
    (x : X) (all : Covers s x) (hx : z x = x) : z = id := by
  funext y
  obtain ⟨k,rfl⟩ := all y
  exact (h k x).trans (congrArg (s k) hx)

theorem exact (s : I → Op X) (i j : I) (undo : Undo (s i) (s j))
    (r : Op X) (x : X) (all : Covers s x) :
    r = s i ↔ Silent s (r ∘ s j) ∧ r (s j x) = x := by
  constructor
  · rintro rfl
    exact ⟨fun k t => (undo.2 _).trans (congrArg (s k) (undo.2 t)).symm,undo.2 _⟩
  · rintro ⟨hz,k⟩
    have e := fromPoint s hz x all k
    funext t
    exact (congrArg r (undo.1 t)).symm.trans (congrFun e (s i t))

def Decodes {U V W : Type} (f : U → V) (g : U → W) :=
  ∃ decoder : {v // ∃ u, f u = v} → W, ∀ u, decoder ⟨f u,u,rfl⟩ = g u

theorem repair {J Y : Type} (s : I → Op X) (p : J → Op X)
    (name : J → I) (named : ∀ x, s (name x) = p x)
    (back : J → I) (undo : ∀ x, Undo (s (name x)) (s (back x)))
    (extra : J → Y) :
    Decodes (fun x => (record s (p x),extra x)) p ↔
      ∀ x y, Silent s (p x ∘ s (back y)) → p x ≠ p y → extra x ≠ extra y := by
  have k (x y : J) : record s (p x) = record s (p y) ↔ Silent s (p x ∘ s (back y)) := by
    have inj : Function.Injective (p x) := by
      rw [← named x]
      intro a b e
      exact ((undo x).1 a).symm.trans ((congrArg (s (back x)) e).trans ((undo x).1 b))
    exact (congrArg (fun f => record s (p x) = record s f) (named y).symm).to_iff.trans
      (residual s _ _ (undo y) _ inj)
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f x y h ne e => ne (f x y (Prod.ext ((k x y).mpr h) e))
  · intro sep x y e
    obtain ⟨r,t⟩ := Prod.mk.inj e
    exact Classical.byContradiction fun ne => sep x y ((k x y).mp r) ne t

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms symm
#print axioms comp
#print axioms extendsToWords
#print axioms factor
#print axioms cancellation
#print axioms residual
#print axioms fromPoint
#print axioms exact
#print axioms repair
end Internal

namespace Internal
open Transport (Built)
variable {X Y T : Type}

/-- Each slot is acted on by the SAME function, with no conditional choice. -/
def panel (f : Op X) (t : T → X) := f ∘ t
def Stable (read : X → Y) (f : Op X) := Decodes read (read ∘ f)

theorem fibres (read : X → Y) (f : Op X) :
    Stable read f ↔ ∀ x y, read x = read y → read (f x) = read (f y) :=
  Obelisk.recovery_iff_constant_on_fibres _ _

theorem chain {read : X → Y} {f g : Op X} (hf : Stable read f) (hg : Stable read g) :
    Stable read (f ∘ g) := by
  rw [fibres] at *
  exact fun x y e => hf _ _ (hg x y e)

def Flat (t : T → X) := ∀ x y, t x = t y
def Safe (a b r : Op X) :=
  ∀ (V : Type) (read : Op X → V),
    Stable read (panel a) → Stable read (panel b) → Stable read (panel r)

theorem internalSafe {a b r : Op X} (p : Built a b r) : Safe a b r := by
  intro V read h k
  induction p with
  | empty => exact (fibres _ _).mpr fun _ _ e => e
  | first => exact h
  | second => exact k
  | @combine f g _ _ i j => exact chain (f:=panel f) (g:=panel g) i j

/-- Collapse one forward-closed set, keep each remaining input separately. -/
noncomputable def pool (U : X → Prop) (x : X) : Option X := by
  classical
  exact if U x then none else some x

theorem poolTest (U : X → Prop) (x y : X) :
    pool U x = pool U y ↔ x = y ∨ (U x ∧ U y) := by
  classical
  by_cases e : U x <;> by_cases h : U y <;> simp [pool,e,h] <;> grind

theorem preservePool {U : X → Prop} {f : Op X} (closed : ∀ x, U x → U (f x)) :
    Stable (pool U) f := by
  rw [fibres]
  intro x y e
  rw [poolTest] at e ⊢
  exact e.imp (congrArg f) (fun c => ⟨closed _ c.1,closed _ c.2⟩)

def old (a b t : Op X) := Built a b t ∨ Flat t
theorem oldStable {a b f : Op X} (p : Built a b f) :
    Stable (pool (old a b)) (panel f) := by
  apply preservePool
  intro x h
  exact h.imp (fun t => Built.combine p t) (fun flat i j => congrArg f (flat i j))

/-- Internal composition from preservation of reusable distinctions, with
    exactly the constant-action exception. The test does not depend on r. -/
theorem noNewSplit (a b r : Op X) : Safe a b r ↔ Built a b r ∨ Flat r := by
  constructor
  · intro safe
    by_cases h : Flat r
    · exact .inr h
    have xy : ∃ x y, r x ≠ r y := by
      apply Classical.byContradiction
      exact fun k => h (fun x y => Classical.byContradiction (fun bad => k ⟨x,y,bad⟩))
    obtain ⟨x,y,ne⟩ := xy
    have k := safe _ (pool (old a b)) (oldStable .first) (oldStable .second)
    have e := (fibres _ _).mp k id (fun _ => x)
      ((poolTest _ _ _).mpr (.inr ⟨.inl .empty,.inr fun _ _ => rfl⟩))
    rcases (poolTest _ _ _).mp e with equ|both
    · exact (ne (congrFun equ y).symm).elim
    · exact both.1
  · rintro (p|c)
    · exact internalSafe p
    · intro V read _ _
      rw [fibres]
      exact fun _ _ _ => congrArg read (funext fun _ => c _ _)

theorem triangleBridge {p : Substitution.S → Op X} {w : Op X} {q : Substitution.S → Bool}
    (meas : Transport.Measured w p q) (seed : Cancellation.Seed q)
    (stable : Safe (p Substitution.a) (p Substitution.b) (p Substitution.ab))
    (live : ¬Flat (p Substitution.ab)) :
    q Substitution.ab = false ∧ q Substitution.c = true :=
  Transport.firstBridge meas seed (((noNewSplit _ _ _).mp stable).resolve_right live)

def tagged (f : Op X) (t : Op X × Bool) := (f ∘ t.1,t.2)
def TaggedSafe (a b r : Op X) :=
  ∀ (V : Type) (read : Op X × Bool → V),
    Stable read (tagged a) → Stable read (tagged b) → Stable read (tagged r)

theorem marked (a b r : Op X) : TaggedSafe a b r ↔ Built a b r := by
  constructor
  · intro h
    let U : Op X × Bool → Prop := fun t => Built a b t.1
    have z {t : Op X} (p : Built a b t) : Stable (pool U) (tagged t) :=
      preservePool (fun x e => Built.combine (r:=x.1) p e)
    have k := h _ (pool U) (z .first) (z .second)
    have e := (fibres _ _).mp k (id,false) (id,true)
      ((poolTest _ _ _).mpr (.inr ⟨.empty,.empty⟩))
    rcases (poolTest _ _ _).mp e with eq|both
    · exact (Bool.false_ne_true (congrArg Prod.snd eq)).elim
    · exact both.1
  · intro p V read h k
    induction p with
    | empty => exact (fibres _ _).mpr fun _ _ e => e
    | first => exact h
    | second => exact k
    | @combine f g _ _ i j => exact chain (f:=tagged f) (g:=tagged g) i j

theorem constantException :
    Safe (id : Op Bool) id (fun _ => false) ∧
    ¬TaggedSafe (id : Op Bool) id (fun _ => false) := by
  have law {a b r : Op Bool} (p : Built a b r) (ha : a = id) (hb : b = id) : r = id := by
    induction p with
    | empty => rfl
    | first => exact ha
    | second => exact hb
    | combine _ _ i j => rw [i,j]; rfl
  refine ⟨(noNewSplit _ _ _).mpr (.inr fun _ _ => rfl),fun h => ?_⟩
  exact Bool.false_ne_true (congrFun (law ((marked _ _ _).mp h) rfl rfl) true)

#print axioms fibres
#print axioms chain
#print axioms internalSafe
#print axioms poolTest
#print axioms preservePool
#print axioms oldStable
#print axioms noNewSplit
#print axioms triangleBridge
#print axioms marked
#print axioms constantException
end Internal

namespace Internal
open Transport (Built)
variable {X : Type}

def Test (f : Op X) (P : Op X → Prop) := ∀ t, P (f ∘ t) ↔ P t

/-- A single binary relation suffices when both generators can be undone. -/
theorem invariant (a b r : Op X) (undoable : ∀ f, Built a b f →
    ∃ d, Built a b d ∧ Undo f d) :
    Built a b r ↔ ∀ P, Test a P → Test b P → Test r P := by
  constructor
  · intro p P ha hb
    induction p with
    | empty => exact fun _ => Iff.rfl
    | first => exact ha
    | second => exact hb
    | @combine f g _ _ h k => exact fun t => (h (g ∘ t)).trans (k t)
  · intro h
    have lift (f : Op X) (e : Built a b f) : Test f (Built a b) := by
      obtain ⟨d,ed,law⟩ := undoable f e
      intro t
      refine ⟨fun k => ?_,fun k => Built.combine e k⟩
      have eq : d ∘ (f ∘ t) = t := funext fun x => law.1 _
      exact eq ▸ (show Built a b (d ∘ (f ∘ t)) from Built.combine ed k)
    exact (h _ (lift a .first) (lift b .second) id).mpr .empty

theorem undoInvolutions {a b : Op X} (ha : Undo a a) (hb : Undo b b) :
    ∀ f, Built a b f → ∃ d, Built a b d ∧ Undo f d := by
  intro f p
  induction p with
  | empty => exact ⟨id,.empty,fun _ => rfl,fun _ => rfl⟩
  | first => exact ⟨a,.first,ha⟩
  | second => exact ⟨b,.second,hb⟩
  | @combine u v _ _ i j =>
    obtain ⟨s,ps,p⟩ := i
    obtain ⟨t,pt,q⟩ := j
    refine ⟨t ∘ s,.combine pt ps,?_,?_⟩ <;> intro x <;> simp [p.1,p.2,q.1,q.2]

#print axioms invariant
#print axioms undoInvolutions
namespace Prism
abbrev State := Fin 3 × Bool
def A (x : State) : State := (Transport.flip 0 1 x.1,!x.2)
def B (x : State) : State := (Transport.flip 1 2 x.1,!x.2)
def C : Op State := A ∘ (B ∘ A)
def R (x : State) : State := (Transport.flip 0 2 x.1,x.2)
def Z (x : State) : State := (x.1,!x.2)
def H : Fin 4 → Op State
  | 0 => A
  | 1 => B
  | 2 => C
  | _ => R
def pick (i : Bool) : Op State := if i then R else C
def raw (i : Bool) := record H (pick i)

theorem calibration :
    Undo A A ∧ Undo B B ∧ Undo C C ∧ Undo R R ∧
    (R ∘ C = Z) ∧ Silent H Z ∧ (∀ x, Z x ≠ x) ∧
    ¬Comm A B ∧ ¬Comm A C ∧ ¬Comm B C := by
  have e : R ∘ C = Z := by funext x; revert x; simp only [Prod.forall]; decide
  refine ⟨?_,?_,?_,?_,e,?_,?_,?_,?_,?_⟩ <;>
    simp only [Undo,Silent,Comm,Prod.forall] <;> decide +kernel

theorem lost : raw true = raw false := by
  obtain ⟨_,_,hc,hr,e,hz,_⟩ := calibration
  apply (residual H 2 2 hc R (fun _ _ eq =>
    (hr.1 _).symm.trans ((congrArg R eq).trans (hr.1 _)))).mpr
  change Silent H (R ∘ C)
  rwa [e]

def orientation (p : State × State) : Bool :=
  if p.1.1 = p.2.1 then false
  else xor p.1.2 (decide ((p.1.1.val + 1) % 3 ≠ p.2.1.val))
def both (f : Op State) (p : State × State) := (f p.1,f p.2)
def Holds (f : Op State) := ∀ p, orientation (both f p) = orientation p
def seed : State × State := ((0,false),(1,false))
def probe (p : State × State) : State × State :=
  (p.1,p.2.1,xor p.2.2 (orientation p))

theorem pairFacts :
    Holds A ∧ Holds B ∧ ¬Holds R ∧
    (∀ p, probe (probe p) = p) ∧
    Comm probe (both A) ∧ Comm probe (both B) ∧ ¬Comm probe (both R) ∧
    (∀ i, orientation (both (pick i) seed) = i) := by
  simp only [Comm,Holds,Prod.forall]; decide +kernel

theorem distinction :
    Built A B C ∧ ¬ Built A B R ∧ ¬Safe A B R ∧ ¬TaggedSafe A B R := by
  have k : ∀ f, Built A B f → Holds f := by
    intro f h
    induction h with
    | empty => exact fun _ => rfl
    | first => exact pairFacts.1
    | second => exact pairFacts.2.1
    | @combine u v _ _ i j => exact fun p => (i (both v p)).trans (j p)
  have ne : ¬ Built A B R := fun p => pairFacts.2.2.1 (k _ p)
  have live : ¬ Flat R := fun f => (by decide : R (0,false) ≠ R (1,false)) (f _ _)
  exact ⟨.combine .first (.combine .second .first),ne,
    fun h => ne (((noNewSplit _ _ _).mp h).resolve_right live),
    fun h => ne ((marked _ _ _).mp h)⟩

theorem firstWidth :
    (∀ p : State → Prop, (∀ x, p (A x) ↔ p x) → (∀ x, p (B x) ↔ p x) →
      ∀ x, p (R x) ↔ p x) ∧ Holds A ∧ Holds B ∧ ¬Holds R := by
  refine ⟨?_,pairFacts.1,pairFacts.2.1,pairFacts.2.2.1⟩
  have reach : ∀ x, R x = x ∨ R x = A (B x) ∨ R x = B (A x) := by
    simp only [Prod.forall]; decide
  intro p u v x
  rcases reach x with e|e|e
  · rw [e]
  · rw [e,u,v]
  · rw [e,v,u]

theorem obstruction : ¬ Decodes raw id := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  exact fun f => Bool.false_ne_true (f false true lost.symm)

theorem price {Y : Type} (extra : Bool → Y) :
    Decodes (fun i => (raw i,extra i)) id ↔ extra false ≠ extra true := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f e => Bool.false_ne_true (f false true (Prod.ext lost.symm e))
  · intro k i j e
    have eq := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact (k eq).elim
    · exact (k eq.symm).elim
    · rfl

theorem attaining :
    Decodes (fun i => (raw i,orientation (both (pick i) seed))) id ∧
    Decodes (fun i => (raw i,((pick i) (C seed.1) = seed.1))) id := by
  constructor
  · exact (price _).mpr (by decide)
  · apply (price _).mpr
    intro bad
    have e : R (C seed.1) = seed.1 := Eq.mp bad (show C (C seed.1) = seed.1 by decide)
    exact (by decide : R (C seed.1) ≠ seed.1) e

theorem sixStates : Covers (fun f : {f : Op State // Built A B f} => f.val) seed.1 := by
  have reach : ∀ x : State, x = seed.1 ∨ x = A seed.1 ∨ x = B seed.1 ∨
       x = A (B seed.1) ∨ x = B (A seed.1) ∨ x = C seed.1 := by
    simp only [Prod.forall]; decide
  intro x
  rcases reach x with rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨⟨id,.empty⟩,rfl⟩
  · exact ⟨⟨A,.first⟩,rfl⟩
  · exact ⟨⟨B,.second⟩,rfl⟩
  · exact ⟨⟨A ∘ B,.combine .first .second⟩,rfl⟩
  · exact ⟨⟨B ∘ A,.combine .second .first⟩,rfl⟩
  · exact ⟨⟨C,distinction.1⟩,rfl⟩

#print axioms calibration
#print axioms lost
#print axioms pairFacts
#print axioms distinction
#print axioms firstWidth
#print axioms obstruction
#print axioms price
#print axioms attaining
#print axioms sixStates
end Prism
end Internal

namespace Internal.Port
open Obelisk.Readings.ClosureMemory
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

-- Use the actual actions on the two port bits, including the marked seam.
def inv (a : E) : E :=
  if a = 1 then 3 else if a = 3 then 1 else a
def cls (a : E) : E := ⟨a.val % 2 + 4*(a.val/4), by omega⟩
def raw (a : E) := record act (act a)
def select (a : E) := inv (cls a)
def fixed (cs : List E) (a : E) := (raw a,fun c : {c // c ∈ cs} => ask a c.val)
def chosen (a : E) := (raw a,ask a (select a))
def four : List E := [0,1,4,5]

theorem laws : (∀ i, Undo (act i) (act (inv i))) ∧
    (∀ i j, Silent act (act i ∘ act (inv j)) ↔ cls i = cls j) := by
  simp only [Undo,Silent,Comm,Prod.forall]
  decide +kernel

theorem fibresOfPort (i j : E) : raw i = raw j ↔ cls i = cls j := by
  have inj : Function.Injective (act i) := fun x y e =>
    ((laws.1 i).1 x).symm.trans ((congrArg (act (inv i)) e).trans ((laws.1 i).1 y))
  exact (residual act j _ (laws.1 j) _ inj).trans (laws.2 i j)

theorem hiddenLoop : raw (code []) = raw (code [false,true,false,true]) ∧
    ¬ Same [] [false,true,false,true] ∧ ¬ Decodes raw id := by
  refine ⟨(fibresOfPort _ _).mpr (by decide),?_,?_⟩
  · rw [quotient]; decide
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    exact fun k => (by decide : (0:E) ≠ 2) (k 0 2 ((fibresOfPort _ _).mpr (by decide)))

theorem singleLoop :
    Decodes raw select ∧ Decodes chosen id ∧
    ∀ u v, chosen (code u) = chosen (code v) ↔ Same u v := by
  have pick : Decodes raw select := by
    rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    exact fun i j h => congrArg inv ((fibresOfPort i j).mp h)
  have d : Decodes chosen id := by
    rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    intro i j h
    obtain ⟨r,q⟩ := Prod.mk.inj h
    exact (by decide +kernel : ∀ i j, cls i = cls j → ask i (select i) = ask j (select j) →
      i = j) i j ((fibresOfPort i j).mp r) q
  refine ⟨pick,d,fun u v => ?_⟩
  rw [quotient]
  exact ⟨(Obelisk.recovery_iff_constant_on_fibres _ _).mp d _ _,congrArg chosen⟩

theorem loopRealized (u : Word) (c : E) :
    Shut (u ++ word c) ↔ ask (code u) c = true := by
  rw [closure,concat,words]; rfl

theorem fixedPrice (cs : List E) :
    Decodes (fixed cs) id ↔ four ⊆ cs.map cls := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k hk
    have table : ∀ t ∈ four, ∃ i j : E, cls i = cls j ∧ i ≠ j ∧
        ∀ c : E, ask i c ≠ ask j c → cls c = t := by decide +kernel
    obtain ⟨i,j,e,n,w⟩ := table k hk
    apply Classical.byContradiction
    intro bad
    apply n
    apply h i j
    refine Prod.ext ((fibresOfPort _ _).mpr e) ?_
    funext c
    exact Classical.byContradiction fun ne =>
      bad (List.mem_map.mpr ⟨c.val,c.property,w _ ne⟩)
  · intro full i j eq
    obtain ⟨r,q⟩ := Prod.mk.inj eq
    have table : ∀ i j : E, cls i = cls j → i ≠ j →
        ∃ t ∈ four, ∀ c : E, cls c = t → ask i c ≠ ask j c := by decide +kernel
    apply Classical.byContradiction
    intro ne
    obtain ⟨t,ht,w⟩ := table i j ((fibresOfPort i j).mp r) ne
    obtain ⟨c,hc,h⟩ := List.mem_map.mp (full ht)
    exact w _ h (congrFun q ⟨c,hc⟩)

theorem fixedMinimum :
    (∀ cs, Decodes (fixed cs) id → 4 ≤ cs.length) ∧
    Decodes (fixed [0,1,4,5]) id := by
  constructor
  · intro cs h
    have k := (by decide : four.Nodup).length_le_of_subset ((fixedPrice cs).mp h)
    simpa only [List.length_map,show four.length = 4 from rfl] using k
  · rw [fixedPrice]; decide +kernel

#print axioms laws
#print axioms fibresOfPort
#print axioms hiddenLoop
#print axioms singleLoop
#print axioms loopRealized
#print axioms fixedPrice
#print axioms fixedMinimum
end Internal.Port

namespace Internal
open Transport (Built)
variable {X : Type}

/-- The same old action on each slot. This witness only rearranges the slots,
    on a set constructed by forward closure from the identity panel. -/
noncomputable def swap (a b : Op X) (t : Op X) : Op X := by
  classical
  exact if Built a b t then t ∘ a else t

theorem swapUndo (a b : Op X) (ha : Undo a a) : Undo (swap a b) (swap a b) := by
  have law (t : Op X) : swap a b (swap a b t) = t := by
    by_cases h : Built a b t
    · have k := Built.combine h (Built.first (u:=a) (v:=b))
      simp only [swap,h,k,↓reduceIte]
      exact funext fun x => congrArg t (ha.1 x)
    · simp [swap,h]
  exact ⟨law,law⟩

theorem swapBridge (a b r : Op X) (ha : a ≠ id)
    (undoable : ∀ f, Built a b f → ∃ d, Built a b d ∧ Undo f d)
    (inj : Function.Injective r) :
    Comm (swap a b) (panel a) ∧ Comm (swap a b) (panel b) ∧
    (Comm (swap a b) (panel r) ↔ Built a b r) := by
  have quiet (f : Op X) (p : Built a b f) : Comm (swap a b) (panel f) := by
    obtain ⟨d,pd,u⟩ := undoable f p
    intro t
    by_cases h : Built a b t
    · simp only [panel,swap,h,Built.combine p h,↓reduceIte]; rfl
    · have nf : ¬ Built a b (f ∘ t) := by
        intro e
        have eq : d ∘ (f ∘ t) = t := funext fun x => u.1 _
        exact h (eq ▸ (show Built a b (d ∘ (f ∘ t)) from Built.combine pd e))
      simp only [panel,swap,h,nf,↓reduceIte]
  refine ⟨quiet _ .first,quiet _ .second,?_,quiet _⟩
  intro comm
  apply Classical.byContradiction
  intro ne
  have k := comm id
  change swap a b r = r ∘ swap a b id at k
  simp only [swap,ne,(show Built a b id from .empty),↓reduceIte] at k
  exact ha (funext fun x => inj (congrFun k.symm x))

#print axioms swapUndo
#print axioms swapBridge
end Internal

namespace Internal.Four
open Transport (Built)
set_option maxHeartbeats 10000000
set_option maxRecDepth 6000
abbrev S := Fin 4 × Bool
def A (p : S) : S := (if p.1 = 0 then 1 else if p.1 = 1 then 0 else p.1,!p.2)
def B (p : S) : S := (if p.1 = 0 then 0 else if p.1 = 3 then 1 else p.1+1,p.2)
def C : Op S := B ∘ (A ∘ (B ∘ B))
def Z (p : S) : S := (p.1,!p.2)
def R : Op S := Z ∘ C
def H : Fin 4 → Op S
  | 0 => A
  | 1 => B
  | 2 => C
  | _ => R
def base : S := (0,false)
def menu : Fin 12 → Op S
  | 0 => id
  | 1 => B
  | 2 => B ∘ B
  | 3 => A ∘ B ∘ A
  | 4 => B ∘ A ∘ B ∘ A
  | 5 => A ∘ B ∘ B ∘ A
  | 6 => A ∘ B ∘ A ∘ B
  | 7 => B ∘ B ∘ A ∘ B ∘ A
  | 8 => B ∘ A ∘ B ∘ B ∘ A
  | 9 => A ∘ B ∘ B ∘ A ∘ B
  | 10 => A ∘ B ∘ A ∘ B ∘ B
  | 11 => B ∘ A ∘ B ∘ B ∘ A ∘ B
theorem menuBuilt : ∀ i, Built A B (menu i)
  | 0 => .empty
  | 1 => .second
  | 2 => .combine (p:=B) (r:=B) .second (.second)
  | 3 => .combine (p:=A) (r:=B ∘ A) .first (.combine (p:=B) (r:=A) .second (.first))
  | 4 => .combine (p:=B) (r:=A ∘ B ∘ A) .second (.combine (p:=A) (r:=B ∘ A) .first (.combine (p:=B) (r:=A) .second (.first)))
  | 5 => .combine (p:=A) (r:=B ∘ B ∘ A) .first (.combine (p:=B) (r:=B ∘ A) .second (.combine (p:=B) (r:=A) .second (.first)))
  | 6 => .combine (p:=A) (r:=B ∘ A ∘ B) .first (.combine (p:=B) (r:=A ∘ B) .second (.combine (p:=A) (r:=B) .first (.second)))
  | 7 => .combine (p:=B) (r:=B ∘ A ∘ B ∘ A) .second (.combine (p:=B) (r:=A ∘ B ∘ A) .second (.combine (p:=A) (r:=B ∘ A) .first (.combine (p:=B) (r:=A) .second (.first))))
  | 8 => .combine (p:=B) (r:=A ∘ B ∘ B ∘ A) .second (.combine (p:=A) (r:=B ∘ B ∘ A) .first (.combine (p:=B) (r:=B ∘ A) .second (.combine (p:=B) (r:=A) .second (.first))))
  | 9 => .combine (p:=A) (r:=B ∘ B ∘ A ∘ B) .first (.combine (p:=B) (r:=B ∘ A ∘ B) .second (.combine (p:=B) (r:=A ∘ B) .second (.combine (p:=A) (r:=B) .first (.second))))
  | 10 => .combine (p:=A) (r:=B ∘ A ∘ B ∘ B) .first (.combine (p:=B) (r:=A ∘ B ∘ B) .second (.combine (p:=A) (r:=B ∘ B) .first (.combine (p:=B) (r:=B) .second (.second))))
  | 11 => .combine (p:=B) (r:=A ∘ B ∘ B ∘ A ∘ B) .second (.combine (p:=A) (r:=B ∘ B ∘ A ∘ B) .first (.combine (p:=B) (r:=B ∘ A ∘ B) .second (.combine (p:=B) (r:=A ∘ B) .second (.combine (p:=A) (r:=B) .first (.second)))))

theorem pointwise : ∀ x y, ∃ f, Built A B f ∧ f x = R x ∧ f y = R y := by
  have test : ∀ x y, ∃ i, menu i x = R x ∧ menu i y = R y := by
    simp only [Prod.forall]; decide +kernel
  intro x y
  obtain ⟨i,t⟩ := test x y
  exact ⟨_,menuBuilt i,t⟩

theorem covers : ∀ x, ∃ f, Built A B f ∧ f base = x := by
  have t : ∀ x, ∃ i, menu i base = x ∨ menu i (A base) = x := by
    simp only [Prod.forall]; decide +kernel
  intro x
  obtain ⟨i,h|h⟩ := t x
  · exact ⟨_,menuBuilt i,h⟩
  · exact ⟨_,Built.combine (menuBuilt i) .first,h⟩

theorem data : Silent H Z ∧ Z ≠ id ∧ Undo C C ∧ Undo R R ∧
    ¬ Comm A B ∧ ¬ Comm A R ∧ ¬ Comm B R ∧ Built A B C := by
  have ne : Z ≠ id := fun h => (by decide : Z base ≠ base) (congrFun h base)
  refine ⟨?_,ne,?_,?_,?_,?_,?_,.combine .second (.combine .first (.combine .second .second))⟩
  all_goals simp only [Silent,Comm,Undo,Prod.forall]; decide +kernel

/-- Unique even among irreversible, otherwise unrestricted unary actions. -/
theorem unique (w : Op S) :
    (Comm w A ∧ Comm w B ∧ w ≠ id) ↔ w = Z := by
  constructor
  · rintro ⟨a,b,n⟩
    have k : B (w base) = w base := (b base).symm
    have t : ∀ x, B x = x → x = base ∨ x = Z base := by
      simp only [Prod.forall]; decide +kernel
    have lift (g : Op S) (ga : Comm g A) (gb : Comm g B) (e : w base = g base) : w = g := by
      funext x
      obtain ⟨f,h,rfl⟩ := covers x
      exact (Transport.inheritQuiet a b h base).trans
        ((congrArg f e).trans (Transport.inheritQuiet ga gb h base).symm)
    rcases t _ k with h|h
    · exact (n (lift id (fun _ => rfl) (fun _ => rfl) h)).elim
    · exact lift Z (data.1 0) (data.1 1) h
  · rintro rfl
    exact ⟨data.1 0,data.1 1,data.2.1⟩

theorem unary (w : Op S) (a : Comm w A) (b : Comm w B) : Comm w R := by
  by_cases e : w = id
  · rw [e]; exact fun _ => rfl
  rw [(unique w).mp ⟨a,b,e⟩]
  exact data.1 3

theorem sameContext : record H R = record H C := by
  have c := data.2.2.1
  have r := data.2.2.2.1
  apply (residual H 2 2 c R (fun _ _ eq =>
    (r.1 _).symm.trans ((congrArg R eq).trans (r.1 _)))).mpr
  have e : R ∘ C = Z := funext fun x => congrArg Z (c.1 x)
  change Silent H (R ∘ C)
  rw [e]
  exact data.1

def finish : Fin 4 → Fin 4 → Fin 4 × Fin 4
  | 0,1 => (2,3)
  | 0,2 => (3,1)
  | 0,3 => (1,2)
  | 1,0 => (3,2)
  | 1,2 => (0,3)
  | 1,3 => (2,0)
  | 2,0 => (1,3)
  | 2,1 => (3,0)
  | 2,3 => (0,1)
  | 3,0 => (2,1)
  | 3,1 => (0,2)
  | 3,2 => (1,0)
  | _,_ => (0,0)
def missing (x y : S) : Fin 4 :=
  let p := finish x.1 y.1
  if x.2 then p.2 else p.1
def W (t : S × S) : S × S :=
  if t.1.1 = t.2.1 ∨ t.1.2 ≠ t.2.2 then t
  else ((missing t.1 t.2,!t.1.2),Z t.2)
def two (f : Op S) (p : S × S) := (f p.1,f p.2)
def good (x y z : S) := x.1 ≠ y.1 ∧ missing x y = z.1
def holds (f : Op S) := ∀ x y z, good (f x) (f y) (f z) ↔ good x y z

theorem twoSlots :
    Undo W W ∧ Comm W (two A) ∧ Comm W (two B) ∧ ¬Comm W (two R) := by
  simp only [Undo,Comm,Prod.forall]; decide +kernel

theorem threeSlots : holds A ∧ holds B ∧ ¬holds R := by
  simp only [holds,good,Prod.forall]; decide +kernel

theorem outside : ¬Built A B R ∧ ¬Built A B Z := by
  have all (f : Op S) (h : Built A B f) : holds f := by
    induction h with
    | empty => exact fun _ _ _ => Iff.rfl
    | first => exact threeSlots.1
    | second => exact threeSlots.2.1
    | combine _ _ i j => exact fun _ _ _ => (i _ _ _).trans (j _ _ _)
  have bad : ¬Built A B R := fun h => threeSlots.2.2 (all _ h)
  exact ⟨bad,fun h => bad (.combine h data.2.2.2.2.2.2.2)⟩

def pick (i : Bool) := if i then R else C
def raw (i : Bool) := record H (pick i)
def detect (i : Bool) := Comm W (two (pick i))

theorem price {Y : Type} (extra : Bool → Y) :
    Decodes (fun i => (raw i,extra i)) id ↔ extra false ≠ extra true := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f e => Bool.false_ne_true (f false true (Prod.ext sameContext.symm e))
  · intro k i j e
    have eq := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact (k eq).elim
    · exact (k eq.symm).elim
    · rfl

theorem minimum : ¬Decodes raw id ∧ Decodes (fun i => (raw i,detect i)) id := by
  constructor
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    exact fun h => Bool.false_ne_true (h false true sameContext.symm)
  · apply (price _).mpr
    have c : Comm W (two C) := by simp only [Comm,Prod.forall]; decide +kernel
    exact fun eq => twoSlots.2.2.2 (Eq.mp eq c)

#print axioms menuBuilt
#print axioms pointwise
#print axioms covers
#print axioms data
#print axioms unique
#print axioms unary
#print axioms sameContext
#print axioms twoSlots
#print axioms threeSlots
#print axioms outside
#print axioms price
#print axioms minimum
end Internal.Four

namespace Internal
open Transport (Built)
variable {X : Type}

/-- Only order tests on involutions. The universal quantifier includes a
    particular conditional permutation of slots constructed from a and b. -/
theorem contactCriterion (a b r : Op X) (ha : a ≠ id) (self : Undo a a)
    (undoable : ∀ f, Built a b f → ∃ d, Built a b d ∧ Undo f d)
    (inj : Function.Injective r) :
    Built a b r ↔ ∀ w : Op (Op X), Undo w w → Comm w (panel a) → Comm w (panel b) →
      Comm w (panel r) := by
  constructor
  · intro p w _ i j
    clear inj
    induction p with
    | empty => exact fun _ => rfl
    | first => exact i
    | second => exact j
    | @combine f g _ _ u v => exact symm (comp (x:=panel f) (y:=panel g) (symm u) (symm v))
  · intro h
    obtain ⟨i,j,k⟩ := swapBridge a b r ha undoable inj
    exact k.mp (h _ (swapUndo _ _ self) i j)

#print axioms contactCriterion
namespace Four

/-- In any reusable library that implements the two constituents, including
    the candidate is equivalent to including the uniquely specified flip. -/
theorem available (K : Op S → Prop) (ka : K A) (kb : K B)
    (closed : ∀ f g, K f → K g → K (f ∘ g)) : K R ↔ K Z := by
  have kc : K C := closed _ _ kb (closed _ _ ka (closed _ _ kb kb))
  have eq : R ∘ C = Z := funext fun x => congrArg Z (data.2.2.1.1 x)
  exact ⟨fun h => eq ▸ closed _ _ h kc,fun h => closed _ _ h kc⟩

/-- Unary silence already cuts the candidate down to exactly two alternatives.
    This statement needs no injectivity hypothesis on the unknown. -/
theorem onlyTwo (r : Op S) :
    (Comm (r ∘ C) A ∧ Comm (r ∘ C) B) ↔ r = C ∨ r = R := by
  have h := data.2.2.1
  have rev : (r ∘ C) ∘ C = r := funext fun x => congrArg r (h.1 x)
  constructor
  · rintro ⟨a,b⟩
    by_cases e : r ∘ C = id
    · exact .inl (rev.symm.trans (congrArg (fun f : Op S => f ∘ C) e))
    · have eq := (unique _).mp ⟨a,b,e⟩
      exact .inr (rev.symm.trans (congrArg (fun f : Op S => f ∘ C) eq))
  · rintro (rfl|rfl)
    · have eq : C ∘ C = id := funext h.1
      rw [eq]
      exact ⟨fun _ => rfl,fun _ => rfl⟩
    · have eq : R ∘ C = Z := funext fun x => congrArg Z (h.1 x)
      rw [eq]
      exact ⟨data.1 0,data.1 1⟩

theorem exactFibre (r : Op S) : record H r = record H C ↔ r = C ∨ r = R := by
  constructor
  · intro eq
    have q (i : Fin 4) : Comm (r ∘ C) (H i) := by
      have e := congrFun (congrFun eq (.mul .box (.known 2))) (.known i)
      change Comm (r ∘ C) (H i) = Comm (C ∘ C) (H i) at e
      rw [e,show C ∘ C = id from funext data.2.2.1.1]
      exact fun _ => rfl
    exact (onlyTwo _).mp ⟨q 0,q 1⟩
  · rintro (rfl|rfl)
    · rfl
    · exact sameContext

#print axioms available
#print axioms onlyTwo
#print axioms exactFibre
end Four
end Internal

namespace Internal.Four
abbrev Candidate := {r : Op S // record H r = record H C}
def reference : Candidate := ⟨C,rfl⟩
def alternative : Candidate := ⟨R,sameContext⟩
theorem priceOnFibre {Y : Type} (extra : Candidate → Y) :
    Decodes (fun r : Candidate => (record H r.val,extra r)) Subtype.val ↔
    extra reference ≠ extra alternative := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  have t (x : Candidate) : x = reference ∨ x = alternative :=
    ((exactFibre _).mp x.property).imp (fun e => Subtype.ext e) (fun e => Subtype.ext e)
  constructor
  · intro f h
    have eq : C = R := f reference alternative (Prod.ext sameContext.symm h)
    exact outside.1 (eq ▸ data.2.2.2.2.2.2.2)
  · intro n x y e
    obtain h := (Prod.mk.inj e).2
    rcases t x with rfl|rfl <;> rcases t y with rfl|rfl
    · rfl
    · exact (n h).elim
    · exact (n h.symm).elim
    · rfl

theorem binaryDecoder :
    Decodes (fun r : Candidate => (record H r.val,Comm W (two r.val))) Subtype.val := by
  apply (priceOnFibre _).mpr
  have c : Comm W (two C) := by simp only [Comm,Prod.forall]; decide +kernel
  exact fun eq => twoSlots.2.2.2 (Eq.mp eq c)

#print axioms priceOnFibre
#print axioms binaryDecoder
end Internal.Four

namespace Internal.Four
open Transport (Built)
/-- Compare two authorization rules for the identical gates. The independent
    control is retained by the intervention in the second model. -/
inductive Can (independent a b : Bool) : Op S → Prop where
  | empty : Can independent a b id
  | first : a = true → Can independent a b A
  | second : b = true → Can independent a b B
  | flip : (independent = true ∨ (a = true ∧ b = true)) → Can independent a b Z
  | combine {f g} : Can independent a b f → Can independent a b g →
      Can independent a b (f ∘ g)

def intact (i : Bool) := Can i true true
def isolated (side i : Bool) := ∃ f, Can i side (!side) f ∧ f base = Z base

theorem unchanged (i j : Bool) : intact i = intact j := by
  have same (k l : Bool) (f : Op S) (h : Can k true true f) : Can l true true f := by
    induction h with
    | empty => exact .empty
    | first e => exact .first e
    | second e => exact .second e
    | flip _ => exact .flip (.inr ⟨rfl,rfl⟩)
    | combine _ _ x y => exact .combine x y
  funext f
  exact propext ⟨same i j f,same j i f⟩

theorem joint (i : Bool) : intact i R ∧ intact i Z := by
  have h : Can i true true Z := .flip (.inr ⟨rfl,rfl⟩)
  exact ⟨.combine h (.combine (.second rfl)
    (.combine (.first rfl) (.combine (.second rfl) (.second rfl)))),h⟩

def region (side : Bool) (x : S) := x = base ∨ (side = true ∧ x = A base)

theorem isolation (side i : Bool) : isolated side i ↔ i = true := by
  constructor
  · rintro ⟨f,h,e⟩
    cases i
    · have closed : ∀ x, region side x → region side (f x) := by
        clear e
        induction h with
        | empty => exact fun _ k => k
        | first a =>
          subst side
          simp only [region,Prod.forall]; decide +kernel
        | second b =>
          cases side
          · simp only [region,Prod.forall]; decide +kernel
          · contradiction
        | flip q => cases side <;> simp at q
        | combine _ _ u v => exact fun x k => u _ (v x k)
      have bad := closed base (.inl rfl)
      rw [e] at bad
      exact False.elim ((by unfold region; decide : ∀ s, ¬region s (Z base)) side bad)
    · rfl
  · intro e
    exact ⟨Z,.flip (.inl e),rfl⟩

theorem controlPrice {Y : Type} (extra : Bool → Y) :
    Decodes (fun i => (intact i,extra i)) id ↔ extra false ≠ extra true := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f e => Bool.false_ne_true (f false true (Prod.ext (unchanged _ _) e))
  · intro k i j e
    have eq := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact (k eq).elim
    · exact (k eq.symm).elim
    · rfl

theorem removal (side : Bool) :
    ¬ Decodes intact id ∧ Decodes (fun i => (intact i,isolated side i)) id := by
  constructor
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    exact fun h => Bool.false_ne_true (h false true (unchanged _ _))
  · apply (controlPrice _).mpr
    intro e
    exact Bool.false_ne_true ((isolation side false).mp
      (Eq.mpr e ((isolation side true).mpr rfl)))

#print axioms unchanged
#print axioms joint
#print axioms isolation
#print axioms controlPrice
#print axioms removal
end Internal.Four

namespace Internal
open Transport (Built)
variable {X : Type}

def NoContact (a b r : Op X) := ∀ w, Comm w a → Comm w b → Comm w r
def PowerQuiet (a b r : Op X) :=
  ∀ T : Type, NoContact (panel (T:=T) a) (panel b) (panel r)

-- A panel with one slot per state and two additional slots of the same type.
abbrev Rack (X : Type) := (X ⊕ Bool) → X
def initial (x y : X) : Rack X := Sum.elim id (fun i => if i then y else x)
def core (p : Rack X) (x : X) := p (.inl x)
def turn (p : Rack X) : Rack X := Sum.elim (core p) (fun i => p (.inr (!i)))
noncomputable def switch (a b : Op X) (p : Rack X) : Rack X := by
  classical
  exact if Built a b (core p) then turn p else p

theorem switchUndo (a b : Op X) : Undo (switch a b) (switch a b) := by
  have law (p : Rack X) : switch a b (switch a b p) = p := by
    have eq : core (turn p) = core p := rfl
    by_cases h : Built a b (core p)
    · simp only [switch,h,↓reduceIte,eq]
      funext i
      cases i with
      | inl => rfl
      | inr i => cases i <;> rfl
    · simp [switch,h]
  exact ⟨law,law⟩

def Reversible (a b : Op X) := ∀ f, Built a b f → ∃ d, Built a b d ∧ Undo f d

theorem switchQuiet {a b f : Op X} (rev : Reversible a b) (gen : Built a b f) :
    Comm (switch a b) (panel f) := by
  intro p
  obtain ⟨d,k,u⟩ := rev _ gen
  have eq : core (panel f p) = f ∘ core p := rfl
  by_cases h : Built a b (core p)
  · simp only [switch,h,eq,Built.combine gen h,↓reduceIte]
    funext i
    cases i <;> rfl
  · have nf : ¬Built a b (f ∘ core p) := by
      intro e
      have q : d ∘ (f ∘ core p) = core p := funext fun _ => u.1 _
      exact h (q ▸ (show Built a b (d ∘ (f ∘ core p)) from Built.combine k e))
    simp only [switch,h,eq,nf,↓reduceIte]

theorem switchCriterion (a b r : Op X) (rev : Reversible a b) :
    Comm (switch a b) (panel r) ↔ Built a b r ∨ Flat r := by
  constructor
  · intro comm
    by_cases h : Built a b r
    · exact .inl h
    right
    intro x y
    have eq := comm (initial x y)
    have e : core (initial x y) = id := rfl
    have f : core (panel r (initial x y)) = r := rfl
    simp only [switch,e,f,h,show Built a b id from .empty,↓reduceIte] at eq
    exact congrFun eq (.inr false)
  · rintro (h|c)
    · exact switchQuiet rev h
    · intro p
      have t : turn (panel r p) = panel r p := by
        funext i
        cases i with
        | inl => rfl
        | inr => exact c _ _
      have u : panel r p = panel r (switch a b p) := funext fun _ => c _ _
      unfold switch at *
      split <;> simp_all

theorem powerCriterion (a b r : Op X) (rev : Reversible a b) :
    PowerQuiet a b r ↔ Built a b r ∨ (Flat r ∧ NoContact a b r) := by
  constructor
  · intro h
    have test := h (X ⊕ Bool) (switch a b) (switchQuiet rev .first) (switchQuiet rev .second)
    rcases (switchCriterion a b r rev).mp test with p|c
    · exact .inl p
    refine .inr ⟨c,?_⟩
    intro w i j x
    have q (f : Op X) (k : Comm w f) : Comm (panel (T:=Unit) w) (panel f) :=
      fun _ => funext fun _ => k _
    exact congrFun (h Unit (panel w) (q a i) (q b j) (fun _ => x)) ()
  · rintro (p|⟨c,h⟩) T w i j
    · induction p with
      | empty => exact fun _ => rfl
      | first => exact i
      | second => exact j
      | @combine f g _ _ u v =>
        exact symm (comp (x:=panel f) (y:=panel g) (symm u) (symm v))
    · intro p
      funext k
      let g : Op X := fun x => w (fun _ => x) k
      have q (f : Op X) (e : Comm w (panel (T:=T) f)) : Comm g f :=
        fun x => congrFun (e (fun _ => x)) k
      have e : panel r p = (fun _ => r (p k)) := funext fun _ => c _ _
      rw [e]
      exact (h g (q a i) (q b j) (p k)).trans (c _ _)

theorem nonconstant (a b r : Op X) (rev : Reversible a b) (live : ¬Flat r) :
    Built a b r ↔ ∀ w : Op (Rack X), Undo w w → Comm w (panel a) →
      Comm w (panel b) → Comm w (panel r) := by
  constructor
  · intro p w _ i j
    exact (powerCriterion a b r rev).mpr (.inl p) _ _ i j
  · intro h
    have e := h _ (switchUndo a b) (switchQuiet rev .first) (switchQuiet rev .second)
    exact ((switchCriterion a b r rev).mp e).resolve_right live

#print axioms switchUndo
#print axioms switchQuiet
#print axioms switchCriterion
#print axioms powerCriterion
#print axioms nonconstant
end Internal

namespace Internal
open Transport (Built flip)
variable {X : Type}

-- This tag is fixed by every candidate and toggled only by the probe.
noncomputable def light (a b : Op X) (u : Op X × Bool) : Op X × Bool := by
  classical
  exact (u.1,if Built a b u.1 then !u.2 else u.2)

theorem lightUndo (a b : Op X) : Undo (light a b) (light a b) := by
  have k (t : Op X × Bool) : light a b (light a b t) = t := by
    by_cases h : Built a b t.1 <;> simp [light,h]
  exact ⟨k,k⟩

theorem oneBit (a b r : Op X) (rev : Reversible a b) :
    Comm (light a b) (tagged r) ↔ Built a b r := by
  constructor
  · intro k
    have e := congrArg Prod.snd (k (id,false))
    by_cases h : Built a b r
    · exact h
    · have f : r ∘ id = r := rfl
      simp [light,tagged,f,h,show Built a b id from .empty] at e
  · intro p t
    obtain ⟨d,q,h⟩ := rev _ p
    have e : Built a b (r ∘ t.1) ↔ Built a b t.1 := by
      refine ⟨fun k => ?_,Built.combine p⟩
      have eq : d ∘ (r ∘ t.1) = t.1 := funext fun _ => h.1 _
      exact eq ▸ (show Built a b (d ∘ (r ∘ t.1)) from Built.combine q k)
    by_cases k : Built a b t.1
    · simp [light,tagged,k,e.mpr k]
    · simp [light,tagged,k,mt e.mp k]

abbrev U := Fin 3
def P : Op U := flip 0 1
def Q : Op U := flip 1 2
def reset : Op U := fun _ => 0

theorem resetLimit : ¬Comm P Q ∧ ¬ Built P Q reset ∧ PowerQuiet P Q reset ∧
    Comm (light P Q) (tagged P) ∧ Comm (light P Q) (tagged Q) ∧
    ¬ Comm (light P Q) (tagged reset) := by
  have rev : Reversible P Q := undoInvolutions
    ⟨Transport.twice 0 1,Transport.twice 0 1⟩ ⟨Transport.twice 1 2,Transport.twice 1 2⟩
  have ne : ¬ Built P Q reset := by
    intro p
    obtain ⟨d,_,h⟩ := rev _ p
    exact (by decide : (0 : U) ≠ 1) ((h.1 0).symm.trans (h.1 1))
  refine ⟨by unfold Comm; decide,ne,(powerCriterion P Q reset rev).mpr (.inr ⟨fun _ _ => rfl,?_⟩),
    (oneBit P Q _ rev).mpr .first,(oneBit P Q _ rev).mpr .second,
    fun k => ne ((oneBit P Q _ rev).mp k)⟩
  intro w _ b x
  have h : Q (w 0) = w 0 := (b 0).symm
  exact (by decide : ∀ y, Q y = y → y = 0) (w 0) h

#print axioms lightUndo
#print axioms oneBit
#print axioms resetLimit
end Internal
