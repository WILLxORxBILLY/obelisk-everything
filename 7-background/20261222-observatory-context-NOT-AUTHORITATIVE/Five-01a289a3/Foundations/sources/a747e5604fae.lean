import Obelisk
import Prior

namespace Enact
open Internal
open Transport (Built)
variable {X : Type}

/-- The decision can consult differences between two responses to the same input. -/
def Profile (G : Op X → Prop) (D : X → X → Bool) (x : X)
    (u v : {f : Op X // G f}) := D (u.val x) (v.val x)
def Sym (G : Op X → Prop) (D : X → X → Bool) (p : Op X) :=
  (Function.Injective p ∧ ∀ z, ∃ x, p x = z) ∧ (∀ x y, D (p x) (p y) = D x y) ∧ ∀ f, G f → Comm p f
def Intrinsic (G : Op X → Prop) (D : X → X → Bool) (r : Op X) :=
  ∀ p, Sym G D p → Comm p r
def Policy (G : Op X → Prop) (D : X → X → Bool) (r : Op X) :=
  ∃ choose : {q // ∃ x, Profile G D x = q} → {f // G f},
    ∀ x, (choose ⟨Profile G D x,x,rfl⟩).val x = r x
structure World (G : Op X → Prop) (D : X → X → Bool) : Prop where
  unit : G id
  comp : ∀ f g, G f → G g → G (f ∘ g)
  trans : ∀ x y, ∃ f, G f ∧ f x = y
  sep : ∀ x y, (∀ z, D x z = D y z) → x = y

variable {G : Op X → Prop} {D : X → X → Bool}
theorem sameWords (w : World G D) {x y : X} (e : Profile G D x = Profile G D y)
    (f g : Op X) (a : G f) (b : G g) (k : f x = g x) : f y = g y := by
  apply w.sep
  intro z
  obtain ⟨u,hu,rfl⟩ := w.trans y z
  have eq (v : Op X) (h : G v) : D (v x) (u x) = D (v y) (u y) :=
    congrFun (congrFun e ⟨v,h⟩) ⟨u,hu⟩
  rw [← eq _ a,← eq _ b,k]

theorem orbit (w : World G D) (x y : X) :
    Profile G D x = Profile G D y ↔ ∃ p, Sym G D p ∧ p x = y := by
  constructor
  · intro e
    let u (z : X) := Classical.choose (w.trans x z)
    have eu (z : X) : G (u z) ∧ u z x = z := Classical.choose_spec (w.trans x z)
    let p (z : X) := u z y
    have rule (v : Op X) (h : G v) : p (v x) = v y :=
      sameWords w e _ _ (eu (v x)).1 h (eu (v x)).2
    refine ⟨p,⟨⟨?_,?_⟩,?_,?_⟩,rule id w.unit⟩
    · intro i j h
      exact (eu i).2.symm.trans ((sameWords w e.symm _ _ (eu i).1 (eu j).1 h).trans (eu j).2)
    · intro z
      obtain ⟨v,h,rfl⟩ := w.trans y z
      exact ⟨_,rule v h⟩
    · intro i j
      have k : D (u i x) (u j x) = D (p i) (p j) :=
        congrFun (congrFun e ⟨_,(eu i).1⟩) ⟨_,(eu j).1⟩
      rw [(eu i).2,(eu j).2] at k
      exact k.symm
    · intro f h z
      obtain ⟨v,hv,rfl⟩ := w.trans x z
      exact (rule _ (w.comp f v h hv)).trans (congrArg f (rule _ hv).symm)
  · rintro ⟨p,⟨_,d,h⟩,rfl⟩
    funext u v
    unfold Profile
    rw [← h _ u.2,← h _ v.2,d]

/-- Semantic synthesis. Availability of a selector that can drive an actuator
    is an extra physical hypothesis. -/
theorem routing (w : World G D) (r : Op X) : Intrinsic G D r ↔ Policy G D r := by
  constructor
  · intro sym
    let f (q : {q // ∃ x, Profile G D x = q}) := Classical.choose q.2
    have eq (q : {q // ∃ x, Profile G D x = q}) : Profile G D (f q) = q.val :=
      Classical.choose_spec q.2
    have select (q : {q // ∃ x, Profile G D x = q}) : ∃ g, G g ∧ g (f q) = r (f q) :=
      w.trans _ _
    refine ⟨fun q => ⟨_,(Classical.choose_spec (select q)).1⟩,?_⟩
    intro x
    let q : {q // ∃ x, Profile G D x = q} := ⟨Profile G D x,x,rfl⟩
    obtain ⟨p,h,k⟩ := (orbit w (f q) x).mp (eq q)
    let g := Classical.choose (select q)
    have hg : G g ∧ g (f q) = r (f q) := Classical.choose_spec (select q)
    change g x = r x
    exact (congrArg g k.symm).trans (((h.2.2 _ hg.1 (f q)).symm).trans
      ((congrArg p hg.2).trans ((sym _ h (f q)).trans (congrArg r k))))
  · rintro ⟨pick,h⟩ p hp x
    have e := (orbit w x (p x)).mpr ⟨p,hp,rfl⟩
    have k : pick ⟨Profile G D x,x,rfl⟩ = pick ⟨Profile G D (p x),p x,rfl⟩ :=
      congrArg pick (Subtype.ext e)
    rw [← h x,← h (p x),k]
    exact hp.2.2 _ (pick _).2 x

theorem profilePrice (w : World G D) {Y : Type} (read : X → Y) :
    Decodes read (Profile G D) ↔
    ∀ x y, (¬∃ p, Sym G D p ∧ p x = y) → read x ≠ read y := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y k e => k ((orbit w x y).mp (h _ _ e)),
    fun h x y e => (orbit w x y).mpr (Classical.byContradiction fun k => h _ _ k e)⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms sameWords
#print axioms orbit
#print axioms routing
#print axioms profilePrice
end Enact

namespace Enact.Eight
open Internal Internal.Four
open Transport (Built)
def D (x y : S) := decide (x ≠ y)
def G := Built A B

theorem world : World G D := by
  have ab : Undo A A ∧ Undo B (B ∘ B) := by
    simp only [Undo,Prod.forall]; decide +kernel
  have back (g : Op S) (h : G g) : ∃ d, G d ∧ Undo g d := by
    unfold G at *
    induction h with
    | empty => exact ⟨id,.empty,fun _ => rfl,fun _ => rfl⟩
    | first => exact ⟨_,.first,ab.1⟩
    | second => exact ⟨_,.combine .second .second,ab.2⟩
    | @combine f g _ _ i j =>
      obtain ⟨s,a,p⟩ := i
      obtain ⟨t,b,q⟩ := j
      refine ⟨t ∘ s,.combine b a,?_,?_⟩ <;> intro x <;> simp [p.1,p.2,q.1,q.2]
  refine ⟨.empty,fun _ _ h k => .combine h k,?_,?_⟩
  · intro x y
    obtain ⟨f,h,rfl⟩ := covers x
    obtain ⟨g,k,rfl⟩ := covers y
    obtain ⟨d,m,u⟩ := back _ h
    exact ⟨g ∘ d,.combine k m,congrArg g (u.1 _)⟩
  · intro x y h
    apply Classical.byContradiction
    intro e
    have k := h x
    simp [D,Ne.symm e] at k

theorem flipSym : Sym G D Z := by
  have zz : ∀ x, Z (Z x) = x := by simp only [Prod.forall]; decide
  refine ⟨⟨fun x y h => (zz x).symm.trans ((congrArg Z h).trans (zz y)),
    fun x => ⟨_,zz x⟩⟩,?_,?_⟩
  · simp only [Prod.forall]; decide
  · exact fun _ h => Transport.inheritQuiet (data.1 0) (data.1 1) h

theorem intrinsic (r : Op S) : Intrinsic G D r ↔ Comm Z r := by
  refine ⟨fun h => h _ flipSym,fun k p hp => ?_⟩
  by_cases e : p = id
  · rw [e]; exact fun _ => rfl
  rw [(unique p).mp ⟨hp.2.2 A .first,hp.2.2 B .second,e⟩]
  exact k

theorem gap : Policy G D Z ∧ ¬G Z :=
  ⟨(routing world Z).mp ((intrinsic Z).mpr (fun _ => rfl)),outside.2⟩

theorem columns (x y : S) : Profile G D x = Profile G D y ↔ x.1 = y.1 := by
  rw [orbit world]
  constructor
  · rintro ⟨p,h,rfl⟩
    by_cases e : p = id
    · rw [e]; rfl
    rw [(unique p).mp ⟨h.2.2 A .first,h.2.2 B .second,e⟩]
    rfl
  · intro h
    have split : ∀ i j : S, i.1 = j.1 → i = j ∨ Z i = j := by
      simp only [Prod.forall]; decide
    rcases split x y h with rfl|e
    · exact ⟨id,⟨⟨fun _ _ e => e,fun t => ⟨t,rfl⟩⟩,fun _ _ => rfl,fun _ _ _ => rfl⟩,rfl⟩
    · exact ⟨Z,flipSym,e⟩

#print axioms world
#print axioms flipSym
#print axioms intrinsic
#print axioms gap
#print axioms columns
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four
open Transport (Built)
open Obelisk.Readings
abbrev Pair := S × S
abbrev Col := Fin 4
def onX (f : Op S) (s : Pair) : Pair := (f s.1,s.2)
def onY (f : Op S) (s : Pair) : Pair := (s.1,f s.2)
def shift (a : Col) (x : S) : S := (PortRecovery.xor x.1 a,x.2)
def injectX (f : Op S) (s : Pair) : Pair := (shift (f s.2).1 s.1,s.2)
def injectY (f : Op S) (s : Pair) : Pair := (s.1,shift (f s.1).1 s.2)

theorem matched (x y : Col) :
    PortRecovery.xor x (PortRecovery.F y y) = PortRecovery.xor x y :=
  congrArg (PortRecovery.xor x) (ControlledExchange.menu.2 y)

theorem guarded (x r y : Col) :
    ControlledExchange.write 2 (x,r,y) = (PortRecovery.xor x (PortRecovery.F y y),r,y) ∧
    ControlledExchange.write 3 (x,r,y) = (x,PortRecovery.xor r (PortRecovery.F x y),y) := by
  rw [matched]
  exact ⟨rfl,rfl⟩

theorem shiftBuilt (i : Col) : G (shift i) := by
  have t : ∀ j : Col, ∃ k, ∀ x, menu k x = shift j x := by
    simp only [Prod.forall]; decide +kernel
  obtain ⟨k,h⟩ := t i
  rw [← funext h]
  exact menuBuilt k

def T02 : Op S := C
def T03 : Op S := B ∘ C ∘ (B ∘ B)
def T12 : Op S := A ∘ T02 ∘ A
def T13 : Op S := A ∘ T03 ∘ A

theorem localWords : G T12 ∧ G T13 ∧ G (B ∘ B) := by
  have c : G C := data.2.2.2.2.2.2.2
  have b : G (B ∘ B) := .combine .second .second
  have d : G T03 := .combine .second (.combine c b)
  exact ⟨.combine .first (.combine c .first),.combine .first (.combine d .first),b⟩

/-- Each edge transmits its source column through a matched write. -/
inductive Runs (toX toY : Bool) : Op Pair → Prop where
  | left {f} : G f → Runs toX toY (onX f)
  | right {f} : G f → Runs toX toY (onY f)
  | sendX {f} : toX = true → G f → Runs toX toY (injectX f)
  | sendY {f} : toY = true → G f → Runs toX toY (injectY f)
  | join {f g} : Runs toX toY f → Runs toX toY g → Runs toX toY (f ∘ g)

def P : Op Pair := injectX T13 ∘ injectX id
def Q : Op Pair := injectY (B ∘ B) ∘ injectY T12
def eight : Op Pair := onX T13 ∘ P ∘ Q ∘ P ∘ Q

theorem compile : Runs true true eight := by
  have p : Runs true true P := .join (.sendX rfl localWords.2.1) (.sendX rfl .empty)
  have q : Runs true true Q := .join (.sendY rfl localWords.2.2) (.sendY rfl localWords.1)
  exact .join (.left localWords.2.1) (.join p (.join q (.join p q)))

theorem restored : eight = onX Z := by
  funext s
  revert s
  simp only [Prod.forall]
  decide +kernel

/-- An unrestricted controller can choose any old word conditionally, but the
    source evolves independently. This class includes arbitrary one-way depth. -/
def Source (p : Op Pair) := ∃ g, G g ∧ ∀ x y, (p (x,y)).1 = g x
def Sink (p : Op Pair) :=
  (∃ g, G g ∧ ∀ x y, (p (x,y)).2 = g y) ∧
  (∀ y, ∃ f, G f ∧ ∀ x, (p (x,y)).1 = f x)

theorem sourceJoin {p q : Op Pair} (a : Source p) (b : Source q) : Source (p ∘ q) := by
  obtain ⟨u,h,i⟩ := a
  obtain ⟨v,k,j⟩ := b
  refine ⟨u ∘ v,.combine h k,fun x y => ?_⟩
  exact (i (q (x,y)).1 (q (x,y)).2).trans (congrArg u (j x y))

theorem sinkJoin {p q : Op Pair} (a : Sink p) (b : Sink q) : Sink (p ∘ q) := by
  obtain ⟨⟨u,h,i⟩,a⟩ := a
  obtain ⟨⟨v,k,j⟩,b⟩ := b
  constructor
  · exact ⟨u ∘ v,.combine h k,fun x y =>
      (i (q (x,y)).1 (q (x,y)).2).trans (congrArg u (j x y))⟩
  · intro y
    obtain ⟨r,l,e⟩ := a (v y)
    obtain ⟨s,m,t⟩ := b y
    refine ⟨r ∘ s,.combine l m,fun x => ?_⟩
    have z : q (x,y) = (s x,v y) := Prod.ext (t x) (j x y)
    exact (congrArg (fun w => (p w).1) z).trans (e (s x))

theorem unilateral {l r : Bool} {p : Op Pair} (h : Runs l r p) :
    (l = false → Source p) ∧ (r = false → Sink p) := by
  induction h with
  | @left f k =>
    exact ⟨fun _ => ⟨f,k,fun _ _ => rfl⟩,
      fun _ => ⟨⟨id,.empty,fun _ _ => rfl⟩,fun _ => ⟨f,k,fun _ => rfl⟩⟩⟩
  | @right f k =>
    exact ⟨fun _ => ⟨id,.empty,fun _ _ => rfl⟩,
      fun _ => ⟨⟨f,k,fun _ _ => rfl⟩,fun _ => ⟨id,.empty,fun _ => rfl⟩⟩⟩
  | @sendX f e _ =>
    exact ⟨fun k => (Bool.false_ne_true (k.symm.trans e)).elim,
      fun _ => ⟨⟨id,.empty,fun _ _ => rfl⟩,fun y => ⟨_,shiftBuilt (f y).1,fun _ => rfl⟩⟩⟩
  | sendY e _ =>
    exact ⟨fun _ => ⟨id,.empty,fun _ _ => rfl⟩,
      fun k => (Bool.false_ne_true (k.symm.trans e)).elim⟩
  | join _ _ a b =>
    exact ⟨fun e => sourceJoin (a.1 e) (b.1 e),fun e => sinkJoin (a.2 e) (b.2 e)⟩

theorem oneWay (p : Op Pair) (h : Source p ∨ Sink p) (g : Op S)
    (e : ∀ x y, (p (x,y)).1 = g x) : G g := by
  rcases h with ⟨f,h,k⟩|⟨_,u⟩
  · have q : g = f := funext fun x => (e x base).symm.trans (k x base)
    rwa [q]
  · obtain ⟨f,h,k⟩ := u base
    have q : g = f := funext fun x => (e x base).symm.trans (k x)
    rwa [q]

theorem feedback (l r : Bool) :
    Runs l r (onX Z) ↔ l = true ∧ r = true := by
  constructor
  · intro h
    have bad (k : Source (onX Z) ∨ Sink (onX Z)) : False :=
      outside.2 (oneWay _ k Z (fun _ _ => rfl))
    cases l <;> cases r
    · exact (bad (.inl ((unilateral h).1 rfl))).elim
    · exact (bad (.inl ((unilateral h).1 rfl))).elim
    · exact (bad (.inr ((unilateral h).2 rfl))).elim
    · exact ⟨rfl,rfl⟩
  · rintro ⟨rfl,rfl⟩
    rw [← restored]
    exact compile

def FixedSign (p : Op Pair) :=
  ∃ i j : Bool, ∀ x y, (p (x,y)).1.2 = xor x.2 i ∧ (p (x,y)).2.2 = xor y.2 j

theorem signWord (f : Op S) (h : G f) : ∃ i, ∀ x, (f x).2 = xor x.2 i := by
  induction h with
  | empty => exact ⟨false,fun x => (by simp)⟩
  | first => exact ⟨true,fun _ => rfl⟩
  | second => exact ⟨false,fun x => (by simp [B])⟩
  | @combine f g _ _ a b =>
    obtain ⟨i,s⟩ := a
    obtain ⟨j,t⟩ := b
    refine ⟨xor j i,fun x => ?_⟩
    simp only [Function.comp_apply,s,t]
    cases (x.2) <;> cases i <;> cases j <;> rfl

theorem fixedSign {l r : Bool} {p : Op Pair} (h : Runs l r p) : FixedSign p := by
  induction h with
  | @left f h =>
    obtain ⟨i,e⟩ := signWord f h
    exact ⟨i,false,fun x _ => ⟨e x,by simp [onX]⟩⟩
  | @right f h =>
    obtain ⟨i,e⟩ := signWord f h
    exact ⟨false,i,fun _ y => ⟨by simp [onY],e y⟩⟩
  | sendX _ _ | sendY _ _ => exact ⟨false,false,by simp [injectX,injectY,shift]⟩
  | @join f g _ _ a b =>
    obtain ⟨i,j,s⟩ := a
    obtain ⟨k,m,t⟩ := b
    refine ⟨xor k i,xor m j,fun x y => ?_⟩
    change ((f ((g (x,y)).1,(g (x,y)).2)).1.2 = _ ∧ (f ((g (x,y)).1,(g (x,y)).2)).2.2 = _)
    rw [(s _ _).1,(s _ _).2,(t x y).1,(t x y).2]
    constructor
    · cases x.2 <;> cases k <;> cases i <;> rfl
    · cases y.2 <;> cases m <;> cases j <;> rfl

#print axioms matched
#print axioms guarded
#print axioms shiftBuilt
#print axioms localWords
#print axioms compile
#print axioms restored
#print axioms sourceJoin
#print axioms sinkJoin
#print axioms unilateral
#print axioms oneWay
#print axioms feedback
#print axioms signWord
#print axioms fixedSign
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four
open Transport (Built)
set_option maxHeartbeats 10000000
set_option maxRecDepth 6000

def atX (i : Col) (g : Op S) (p : Pair) :=
  (if p.2.1 = i then g p.1 else p.1,p.2)
def atY (i : Col) (g : Op S) (p : Pair) :=
  (p.1,if p.1.1 = i then g p.2 else p.2)

theorem test (i : Col) : ∃ f, G f ∧ ∀ x, x.1 = i ↔ D (f x) (B (f x)) = false := by
  have all : ∀ j : Col, ∃ k, ∀ x : S, x.1 = j ↔ D (menu k x) (B (menu k x)) = false := by
    simp only [Prod.forall]; decide +kernel
  obtain ⟨k,h⟩ := all i
  exact ⟨_,menuBuilt k,h⟩

/-- An equality of two old responses may route an old word to the other charge. -/
inductive Routed : Op Pair → Prop where
  | left {g} : G g → Routed (onX g)
  | right {g} : G g → Routed (onY g)
  | toX (i : Col) {g} : G g → Routed (atX i g)
  | toY (i : Col) {g} : G g → Routed (atY i g)
  | join {f g} : Routed f → Routed g → Routed (f ∘ g)

def avoid (i : Col) : Op S := if i = 0 then T12 else if i = 1 then C else A
def reply (i : Col) := atX 1 (avoid i) ∘ atX 3 (avoid i)
def send (i : Col) := atY i (shift 1)
def pulse (i : Col) := reply i ∘ send i ∘ reply i ∘ send i
def spot (i : Col) (x : S) : S := (x.1,xor x.2 (decide (x.1 = i)))

theorem pulseLaw : ∀ i, ∀ s, pulse i s = onX (spot i) s := by
  simp only [Prod.forall]; decide +kernel

theorem spotBuilt (i : Col) : Routed (onX (spot i)) := by
  have k : G (avoid i) := by
    unfold avoid
    split
    · exact localWords.1
    · split
      · exact data.2.2.2.2.2.2.2
      · exact .first
  have p : Routed (reply i) := .join (.toX 1 k) (.toX 3 k)
  have q : Routed (send i) := .toY i (shiftBuilt 1)
  rw [← funext (pulseLaw i)]
  exact .join p (.join q (.join p q))

def mask (m : Col → Bool) (x : S) : S := (x.1,xor x.2 (m x.1))
def maybe (i : Col) (e : Bool) : Op S := if e then spot i else id

theorem maskBuilt (m : Col → Bool) : Routed (onX (mask m)) := by
  have t : ∀ a b c d : Bool, ∀ x : S,
      maybe 0 a (maybe 1 b (maybe 2 c (maybe 3 d x))) =
      mask (fun k => if k = 0 then a else if k = 1 then b else if k = 2 then c else d) x := by
    simp only [Prod.forall]; decide +kernel
  have e : m = fun k => if k = 0 then m 0 else if k = 1 then m 1 else if k = 2 then m 2 else m 3 := by
    funext k
    rcases (by decide : ∀ i : Col, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) k with rfl|rfl|rfl|rfl <;> rfl
  have h (i : Col) : Routed (onX (maybe i (m i))) := by
    unfold maybe
    split
    · exact spotBuilt _
    · exact .left .empty
  have eq : onX (mask m) = onX (maybe 0 (m 0)) ∘ onX (maybe 1 (m 1)) ∘
      onX (maybe 2 (m 2)) ∘ onX (maybe 3 (m 3)) := by
    funext s
    exact Prod.ext ((congrArg (fun u => mask u s.1) e).trans (t _ _ _ _ _).symm) rfl
  rw [eq]
  exact .join (h 0) (.join (h 1) (.join (h 2) (h 3)))

def card (i : Fin 12) (s : Bool) : Op S := if s then A ∘ menu i else menu i
def images (f : Op S) (i : Col) := (f (i,false)).1

theorem allColumns (p : Col → Col) (j : Function.Injective p) :
    ∃ g, G g ∧ images g = p := by
  have t : ∀ a b c d : Col, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      ∃ i s, images (card i s) 0 = a ∧ images (card i s) 1 = b ∧
        images (card i s) 2 = c ∧ images (card i s) 3 = d := by decide +kernel
  obtain ⟨i,s,h0,h1,h2,h3⟩ := t (p 0) (p 1) (p 2) (p 3)
    (mt (fun e => j e) (by decide)) (mt (fun e => j e) (by decide))
    (mt (fun e => j e) (by decide)) (mt (fun e => j e) (by decide))
    (mt (fun e => j e) (by decide)) (mt (fun e => j e) (by decide))
  refine ⟨card i s,?_,?_⟩
  · cases s
    · exact menuBuilt i
    · exact Built.combine (p:=A) (r:=menu i) .first (menuBuilt i)
  · funext k
    rcases (by decide : ∀ i : Col, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) k with rfl|rfl|rfl|rfl
    · exact h0
    · exact h1
    · exact h2
    · exact h3

theorem factorMask (r : Op S) (j : Function.Injective r) (z : Comm Z r) :
    ∃ g m, G g ∧ r = g ∘ mask m := by
  have k : Function.Injective (images r) := by
    intro a b e
    have parts : ∀ x y : S, x.1 = y.1 → x = y ∨ Z x = y := by
      simp only [Prod.forall]; decide
    rcases parts (r (a,false)) (r (b,false)) e with h|h
    · exact congrArg Prod.fst (j h)
    · exact congrArg Prod.fst (j ((z _).symm.trans h) : Z (a,false) = (b,false))
  obtain ⟨g,h,e⟩ := allColumns (images r) k
  obtain ⟨u,q⟩ := signWord _ h
  let m : Col → Bool := fun i => xor (r (i,false)).2 u
  have baseCase (a : Col) : r (a,false) = g (mask m (a,false)) := by
    have same : (g (mask m (a,false))).1 = (g (a,false)).1 :=
      (columns _ _).mp ((orbit world _ _).mpr (by
        cases hv : (mask m (a,false)).2
        · have he : mask m (a,false) = (a,false) := Prod.ext rfl hv
          rw [he]
          exact ⟨id,⟨⟨fun _ _ eq => eq,fun t => ⟨t,rfl⟩⟩,fun _ _ => rfl,fun _ _ _ => rfl⟩,rfl⟩
        · have he : mask m (a,false) = Z (a,false) := Prod.ext rfl hv
          rw [he]
          have zz : ∀ t, Z (Z t) = t := by simp only [Prod.forall]; decide
          exact ⟨Z,flipSym,((flipSym.2.2 g h _).trans (congrArg g (zz _)))⟩))
    refine Prod.ext ((congrFun e a).symm.trans same.symm) ?_
    rw [q]
    change (r (a,false)).2 = xor (xor false (xor (r (a,false)).2 u)) u
    cases (r (a,false)).2 <;> cases u <;> rfl
  refine ⟨g,m,h,?_⟩
  funext ⟨i,b⟩
  cases b
  · exact baseCase i
  · have comm : Comm Z (mask m) := by
      rintro ⟨k,c⟩
      simp only [Z,mask]
      cases c <;> cases (m k) <;> rfl
    exact (z (i,false)).symm.trans ((congrArg Z (baseCase i)).trans
      ((flipSym.2.2 g h _).trans (congrArg g (comm _))))

theorem routedComm {f : Op Pair} (h : Routed f) : Comm (onX Z) f := by
  induction h with
  | left p => exact fun s => Prod.ext (flipSym.2.2 _ p s.1) rfl
  | right => exact fun _ => rfl
  | @toX i g p =>
    intro s
    by_cases k : s.2.1 = i
    · simp only [atX,onX,k,↓reduceIte]
      exact Prod.ext (flipSym.2.2 g p s.1) rfl
    · simp only [atX,onX,k,↓reduceIte]
  | toY => exact fun _ => rfl
  | join _ _ a b => exact symm (comp (symm a) (symm b))

theorem complete (r : Op S) (j : Function.Injective r) :
    Routed (onX r) ↔ Intrinsic G D r := by
  rw [intrinsic]
  constructor
  · exact fun h x => congrArg Prod.fst (routedComm h (x,base))
  · intro k
    obtain ⟨g,m,h,rfl⟩ := factorMask r j k
    exact Routed.join (.left h) (maskBuilt m)

#print axioms test
#print axioms pulseLaw
#print axioms spotBuilt
#print axioms maskBuilt
#print axioms allColumns
#print axioms factorMask
#print axioms routedComm
#print axioms complete
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four

theorem additiveComm {l r : Bool} {f : Op Pair} (h : Runs l r f) : Comm (onX Z) f := by
  induction h with
  | left p => exact fun s => Prod.ext (flipSym.2.2 _ p s.1) rfl
  | right => exact fun _ => rfl
  | sendX => exact fun _ => rfl
  | @sendY g _ k =>
    intro s
    simp only [onX,injectY,← flipSym.2.2 g k s.1]
    rfl
  | join _ _ a b => exact symm (comp (symm a) (symm b))

theorem middle (r : Op S) (j : Function.Injective r) :
    Runs true true (onX r) ↔ G r ∨ ∃ f, G f ∧ r = Z ∘ f := by
  constructor
  · intro h
    have z : Comm Z r := fun x => congrArg Prod.fst (additiveComm h (x,base))
    obtain ⟨g,m,k,e⟩ := factorMask r j z
    obtain ⟨u,_,s⟩ := fixedSign h
    obtain ⟨v,t⟩ := signWord g k
    have law (i : Col) : xor (m i) v = u := by
      have a : (r (i,false)).2 = xor false u := (s (i,false) base).1
      rw [e,Function.comp_apply,t] at a
      simpa [mask] using a
    have eq (i : Col) : m i = xor u v :=
      (by decide : ∀ a b c : Bool, xor a c = b → a = xor b c) _ _ _ (law i)
    cases d : xor u v
    · have a : mask m = id := by
        funext ⟨i,b⟩
        simp [mask,eq,d]
      rw [a] at e
      exact .inl (e.symm ▸ k)
    · have a : mask m = Z := by
        funext ⟨i,b⟩
        simp [mask,eq,d,Z]
      rw [a] at e
      exact .inr ⟨g,k,e.trans (funext fun x => (flipSym.2.2 g k x).symm)⟩
  · rintro (h|⟨g,k,rfl⟩)
    · exact .left h
    · exact Runs.join ((feedback true true).mpr ⟨rfl,rfl⟩) (Runs.left k)

theorem spotGap : ¬Runs true true (onX (spot 0)) := by
  intro h
  obtain ⟨i,_,q⟩ := fixedSign h
  have e : true = xor false i := (q (0,false) base).1
  have f : false = xor false i := (q (1,false) base).1
  exact Bool.false_ne_true (f.trans e.symm)

inductive Permission where
  | unilateral
  | matched
  | triggered
  deriving DecidableEq

def menuOf : Permission → Op S → Prop
  | .unilateral => fun r => Runs true false (onX r)
  | .matched => fun r => Runs true true (onX r)
  | .triggered => fun r => Routed (onX r)

theorem firstClass (r : Op S) : menuOf .unilateral r ↔ G r := by
  constructor
  · intro h
    exact oneWay _ (.inr ((unilateral h).2 rfl)) r (fun _ _ => rfl)
  · exact fun h => .left h

def staticRead (_ : Permission) := Profile G D
def probes (i : Permission) := (menuOf i Z,menuOf i (spot 0))
def encoded : Permission → Prop × Prop
  | .unilateral => (False,False)
  | .matched => (True,False)
  | .triggered => (True,True)

theorem answers (i : Permission) : probes i = encoded i := by
  have all : Routed (onX Z) := by
    have e : mask (fun _ => true) = Z := by funext x; simp [mask,Z]
    rw [← e]
    exact maskBuilt _
  cases i
  · have s : ¬G (spot 0) := fun p => spotGap (Runs.left p)
    exact Prod.ext (propext (iff_false_intro (fun h => outside.2 ((firstClass _).mp h))))
      (propext (iff_false_intro (fun h => s ((firstClass _).mp h))))
  · exact Prod.ext (propext (iff_true_intro ((feedback true true).mpr ⟨rfl,rfl⟩)))
      (propext (iff_false_intro spotGap))
  · exact Prod.ext (propext (iff_true_intro all)) (propext (iff_true_intro (spotBuilt 0)))

theorem faithful (i j : Permission) : probes i = probes j ↔ i = j := by
  rw [answers,answers]
  cases i <;> cases j <;> simp [encoded]

theorem collision : ¬Decodes staticRead menuOf := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have h : menuOf .unilateral = menuOf .matched := k _ _ rfl
  exact outside.2 ((firstClass _).mp ((congrFun h Z).symm ▸
    (show menuOf .matched Z from (feedback true true).mpr ⟨rfl,rfl⟩)))

theorem price {Y : Type} (extra : Permission → Y) :
    Decodes (fun i => (staticRead i,extra i)) menuOf ↔ Function.Injective extra := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have t : menuOf i = menuOf j := h i j (Prod.ext rfl e)
    exact (faithful i j).mp (Prod.ext (congrFun t _) (congrFun t _))
  · exact fun h _ _ k => congrArg menuOf (h (Prod.mk.inj k).2)

theorem minimum :
    (∀ e : Permission → Bool, ¬Decodes (fun i => (staticRead i,e i)) menuOf) ∧
    Decodes (fun i => (staticRead i,probes i)) menuOf := by
  refine ⟨fun e h => ?_,(price _).mpr (fun {i j} => (faithful i j).mp)⟩
  have k := (price _).mp h
  have a : e .unilateral ≠ e .matched := fun h => (by decide : Permission.unilateral ≠ .matched) (k h)
  have b : e .unilateral ≠ e .triggered := fun h => (by decide : Permission.unilateral ≠ .triggered) (k h)
  have c : e .matched ≠ e .triggered := fun h => (by decide : Permission.matched ≠ .triggered) (k h)
  exact (by decide : ∀ x y z : Bool, x ≠ y → x ≠ z → y ≠ z → False) _ _ _ a b c

#print axioms additiveComm
#print axioms middle
#print axioms spotGap
#print axioms firstClass
#print axioms answers
#print axioms faithful
#print axioms collision
#print axioms price
#print axioms minimum
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four

/-- The sole interaction in this language. If the sender differs from its
    B-response, let the receiver undergo A. The sender is untouched. -/
def strike (p : Pair) := (if D p.2 (B p.2) then A p.1 else p.1,p.2)
def turn (f : Op Pair) (p : Pair) : Pair := (f p.swap).swap
inductive Real : Op Pair → Prop where
  | x {g} : G g → Real (onX g)
  | y {g} : G g → Real (onY g)
  | hit : Real strike
  | back : Real (turn strike)
  | join {f g} : Real f → Real g → Real (f ∘ g)

theorem mirror {f : Op Pair} (h : Real f) : Real (turn f) := by
  induction h with
  | x k => exact .y k
  | y k => exact .x k
  | hit => exact .back
  | back => exact .hit
  | @join p q _ _ a b => exact Real.join (f:=turn p) (g:=turn q) a b

theorem strikeLaw : strike = onX A ∘ atX 0 A ∧ atX 0 A = onX A ∘ strike := by
  constructor <;> funext s <;> revert s <;> simp only [Prod.forall] <;> decide +kernel

theorem realToRouted {f : Op Pair} (h : Real f) : Routed f := by
  induction h with
  | x k => exact .left k
  | y k => exact .right k
  | hit =>
    rw [strikeLaw.1]
    exact Routed.join (.left .first) (.toX 0 .first)
  | back =>
    rw [strikeLaw.1]
    exact Routed.join (f:=onY A) (g:=atY 0 A) (Routed.right (g:=A) .first) (.toY 0 (g:=A) .first)
  | join _ _ a b => exact .join a b

def anchor : Col → Op S
  | 0 => id
  | 1 => A
  | 2 => C
  | _ => T03

theorem firstHit (i : Col) : Real (atX i A) := by
  have c : G C := data.2.2.2.2.2.2.2
  have h : G (anchor i) := by
    rcases (by decide : ∀ j : Col, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3) i with rfl|rfl|rfl|rfl
    · exact .empty
    · exact .first
    · exact c
    · exact (show G T03 from .combine .second (.combine c localWords.2.2))
  have e : ∀ j, ∀ p, atX j A p = (onY (anchor j) ∘ atX 0 A ∘ onY (anchor j)) p := by
    simp only [Prod.forall]; decide +kernel
  have a : Real (atX 0 A) := by
    rw [strikeLaw.2]
    exact .join (.x .first) .hit
  rw [funext (e i)]
  exact .join (.y h) (.join a (.y h))

theorem secondHit (i : Col) : Real (atX i B) := by
  have eq : ∀ j, ∀ p, atX j B p =
      (atX j A ∘ (onX (B ∘ B) ∘ atX j A ∘ onX B) ∘
        (onX B ∘ atX j A ∘ onX (B ∘ B)) ∘ atX j A) p := by
    simp only [Prod.forall]; decide +kernel
  have t := firstHit i
  have u : Real (onX B) := .x .second
  have v : Real (onX (B ∘ B)) := .x localWords.2.2
  rw [funext (eq i)]
  exact .join t (.join (.join v (.join t u)) (.join (.join u (.join t v)) t))

theorem hitAny (i : Col) {g : Op S} (h : G g) : Real (atX i g) := by
  induction h with
  | empty =>
    have eq : atX i id = onX id := by funext p; simp [atX,onX]
    rw [eq]
    exact .x .empty
  | first => exact firstHit i
  | second => exact secondHit i
  | @combine f g _ _ u v =>
    have eq : atX i (f ∘ g) = atX i f ∘ atX i g := by
      funext p
      by_cases k : p.2.1 = i <;> simp [atX,k]
    rw [eq]
    exact .join u v

theorem oneInteraction (f : Op Pair) : Routed f ↔ Real f := by
  refine ⟨fun h => ?_,realToRouted⟩
  induction h with
  | left k => exact .x k
  | right k => exact .y k
  | toX i k => exact hitAny i k
  | toY i k => exact mirror (hitAny i k)
  | join _ _ a b => exact .join a b

theorem enactment (r : Op S) (j : Function.Injective r) :
    Real (onX r) ↔ Intrinsic G D r :=
  (oneInteraction _).symm.trans (complete r j)

theorem fromRecord (r : Op S) (j : Function.Injective r) :
    Real (onX r) ↔ Policy G D r :=
  (enactment r j).trans (routing world r)

#print axioms mirror
#print axioms strikeLaw
#print axioms realToRouted
#print axioms firstHit
#print axioms secondHit
#print axioms hitAny
#print axioms oneInteraction
#print axioms enactment
#print axioms fromRecord
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four
theorem injectOld {g : Op S} (h : G g) : Function.Injective g := by
  induction h with
  | empty => exact fun _ _ e => e
  | first => exact fun x y => (by simp only [Prod.forall]; decide : ∀ x y : S, A x = A y → x = y) x y
  | second => exact fun x y => (by simp only [Prod.forall]; decide : ∀ x y : S, B x = B y → x = y) x y
  | combine _ _ i j => exact fun _ _ e => j (i e)

theorem injectReal {f : Op Pair} (h : Real f) : Function.Injective f := by
  have t : ∀ s, strike (strike s) = s := by simp only [Prod.forall]; decide +kernel
  have u : ∀ s, turn strike (turn strike s) = s := by simp only [Prod.forall]; decide +kernel
  induction h with
  | x k => exact fun _ _ e => Prod.ext (injectOld k (Prod.mk.inj e).1) (Prod.mk.inj e).2
  | y k => exact fun _ _ e => Prod.ext (Prod.mk.inj e).1 (injectOld k (Prod.mk.inj e).2)
  | hit => exact fun _ _ e => (t _).symm.trans ((congrArg strike e).trans (t _))
  | back => exact fun _ _ e => (u _).symm.trans ((congrArg (turn strike) e).trans (u _))
  | join _ _ a b => exact fun _ _ e => b (a e)

theorem classification (r : Op S) :
    Real (onX r) ↔ Intrinsic G D r ∧ Function.Injective r := by
  constructor
  · intro h
    have j : Function.Injective r := by
      intro x y e
      have t : onX r (x,base) = onX r (y,base) := Prod.ext e rfl
      exact congrArg Prod.fst (injectReal h t)
    exact ⟨(enactment r j).mp h,j⟩
  · exact fun k => (enactment r k.2).mpr k.1

def erase (x : S) : S := (0,x.2)
theorem irreversible : Intrinsic G D erase ∧ Policy G D erase ∧ ¬Real (onX erase) := by
  have k := (intrinsic erase).mpr (fun _ => rfl)
  exact ⟨k,(routing world _).mp k,fun h =>
    (by decide : ((0,false) : S) ≠ (1,false)) (((classification _).mp h).2 rfl)⟩

#print axioms injectOld
#print axioms injectReal
#print axioms classification
#print axioms irreversible
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four
set_option maxHeartbeats 6000000

def put (k : Col → Col) (s : Pair) : Pair := (shift (k s.2.1) s.1,s.2)
def take (s : Pair) : Pair := (s.1,shift s.1.1 s.2)
def exchangeCols (s : Pair) : Pair := ((s.2.1,s.1.2),(s.1.1,s.2.2))

theorem putBuilt (k : Col → Col) : Routed (put k) := by
  let g (i : Col) := atX i (shift (k i))
  have t (i : Col) : Routed (g i) := .toX i (shiftBuilt _)
  have e : put k = g 0 ∘ g 1 ∘ g 2 ∘ g 3 := by
    funext ⟨x,i,h⟩
    rcases (by decide : ∀ j : Col, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3) i with rfl|rfl|rfl|rfl <;> rfl
  rw [e]
  exact .join (t 0) (.join (t 1) (.join (t 2) (t 3)))

theorem exchangeBuilt : Routed exchangeCols := by
  have k : Routed take := realToRouted (mirror ((oneInteraction _).mp (putBuilt id)))
  have eq : exchangeCols = put id ∘ take ∘ put id := by
    funext p; revert p; simp only [Prod.forall]; decide +kernel
  rw [eq]
  exact .join (putBuilt id) (.join k (putBuilt id))

def bitOf (r : Op S) (i : Col) := (r (i,false)).2
def store (r : Op S) := put (images r) ∘ exchangeCols ∘ onX (mask (bitOf r))

theorem recording (r : Op S) (h : Intrinsic G D r) :
    Real (store r) ∧ ∀ x : S, ∀ b : Bool, store r (x,(0,b)) = (r x,(x.1,b)) := by
  refine ⟨(oneInteraction _).mp (.join (putBuilt _) (.join exchangeBuilt (maskBuilt _))),?_⟩
  have k : Comm Z r := (intrinsic _).mp h
  have e : ∀ a : Col, Obelisk.Readings.PortRecovery.xor 0 a = a := by decide
  have bits : ∀ j : Col, ∀ t : Bool, r (j,t) = (images r j,xor t (bitOf r j)) := by
    intro j t
    cases t
    · simp [images,bitOf]
    · rw [show ((j,true) : S) = Z (j,false) from rfl,← k]
      simp [Z,images,bitOf]
  rintro ⟨j,t⟩ b
  change ((Obelisk.Readings.PortRecovery.xor 0 (images r j),xor t (bitOf r j)),j,b) =
    (r (j,t),j,b)
  rw [e,bits j t]

theorem necessarilyStored {p : Op Pair} (h : Real p) (b : Bool) (r : Op S)
    (out : ∀ x, (p (x,(0,b))).1 = r x) :
    Decodes (fun x => (r x,(p (x,(0,b))).2)) id := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have eq : p (x,(0,b)) = p (y,(0,b)) := Prod.ext
    ((out x).trans ((Prod.mk.inj e).1.trans (out y).symm)) (Prod.mk.inj e).2
  exact congrArg Prod.fst (injectReal h eq)

theorem erasePrice {Y : Type} (extra : S → Y) :
    Decodes (fun x => (erase x,extra x)) id ↔
    ∀ b, Function.Injective (fun i : Col => extra (i,b)) := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k b i j e
    exact congrArg Prod.fst (k (i,b) (j,b) (Prod.ext rfl e))
  · rintro k ⟨i,b⟩ ⟨j,c⟩ e
    have h : b = c := congrArg Prod.snd (Prod.mk.inj e).1
    subst c
    exact Prod.ext (k b (Prod.mk.inj e).2) rfl

theorem fourValues :
    ¬Decodes erase id ∧ Decodes (fun x => (erase x,x.1)) id ∧
    ∀ b, ∀ x : S, store erase (x,(0,b)) = (erase x,(x.1,b)) := by
  refine ⟨?_,(erasePrice _).mpr (fun _ _ _ e => e),
    fun b x => (recording _ irreversible.1).2 x b⟩
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => (by decide : ((0,false) : S) ≠ (1,false)) (h _ _ rfl)

theorem unknownColumn {p : Op Pair} (h : Real p) (i j : Col) (b : Bool)
    (k : ∀ x, ∀ c, c = i ∨ c = j → (p (x,(c,b))).1 = erase x) : i = j := by
  have commY : Comm (onY Z) p := by
    have t := routedComm (realToRouted (mirror h))
    exact fun s => congrArg Prod.swap (t s.swap)
  have row (x : S) (c : Col) (d : Bool) (hc : c = i ∨ c = j) :
      (p (x,(c,d))).1 = erase x := by
    by_cases e : d = b
    · rw [e]; exact k x c hc
    · have f : d = !b := by cases d <;> cases b <;> simp_all
      rw [f]
      exact (congrArg Prod.fst (commY (x,(c,b)))).symm.trans (k x c hc)
  have colInj : Function.Injective (fun z : Col × Col =>
      let s := p ((z.1,false),(z.2,false))
      (s.1.1,s.2.1)) := by
    intro u v eq
    let x : Pair := ((u.1,false),(u.2,false))
    let y : Pair := ((v.1,false),(v.2,false))
    let a := xor (p x).1.2 (p y).1.2
    let d := xor (p x).2.2 (p y).2.2
    let fx := fun s => if a then onX Z s else s
    let fy := fun s => if d then onY Z s else s
    have cx := routedComm (realToRouted h)
    have cx' : Comm fx p := by unfold fx; cases a <;> first | exact cx | exact fun _ => rfl
    have cy' : Comm fy p := by unfold fy; cases d <;> first | exact commY | exact fun _ => rfl
    have law : ∀ t v : Pair, t.1.1 = v.1.1 → t.2.1 = v.2.1 →
        (let l := if xor t.1.2 v.1.2 then onX Z t else t
         if xor t.2.2 v.2.2 then onY Z l else l) = v := by
      rintro ⟨⟨c,r⟩,e,s⟩ ⟨⟨c',r'⟩,e',s'⟩ hc he
      change c = c' at hc
      change e = e' at he
      subst c'; subst e'
      cases r <;> cases r' <;> cases s <;> cases s' <;> rfl
    have e : fy (fx (p x)) = p y := law _ _ (Prod.mk.inj eq).1 (Prod.mk.inj eq).2
    have eq' : fy (fx x) = y := injectReal h (((comp cy' cx') x).symm.trans e)
    have z := congrArg (fun t : Pair => (t.1.1,t.2.1)) eq'
    unfold fx fy at z
    generalize a = aa at z
    generalize d = dd at z
    cases aa <;> cases dd <;> exact z
  let f (l : Col) := (p ((l,false),(i,false))).2.1
  have inj : Function.Injective f := by
    intro c e s
    have t := row (c,false) i false (.inl rfl)
    have u := row (e,false) i false (.inl rfl)
    exact congrArg Prod.fst (colInj (a₁:=(c,i)) (a₂:=(e,i))
      (Prod.ext (congrArg (fun q : S => q.1) (t.trans u.symm)) s))
  have finite : ∀ a b c d : Col, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      ∀ e : Col, a = e ∨ b = e ∨ c = e ∨ d = e := by decide +kernel
  let v := (p ((0,false),(j,false))).2.1
  have t : ∃ c, f c = v := by
    have z := finite (f 0) (f 1) (f 2) (f 3)
      (mt (fun e => inj e) (by decide)) (mt (fun e => inj e) (by decide))
      (mt (fun e => inj e) (by decide)) (mt (fun e => inj e) (by decide))
      (mt (fun e => inj e) (by decide)) (mt (fun e => inj e) (by decide)) v
    rcases z with z|z|z|z
    · exact ⟨0,z⟩
    · exact ⟨1,z⟩
    · exact ⟨2,z⟩
    · exact ⟨3,z⟩
  obtain ⟨c,hc⟩ := t
  exact congrArg Prod.snd (colInj (a₁:=(c,i)) (a₂:=(0,j))
    (Prod.ext (congrArg (fun q : S => q.1) ((row (c,false) _ false (.inl rfl)).trans
      (row (0,false) _ false (.inr rfl)).symm)) hc))

#print axioms putBuilt
#print axioms exchangeBuilt
#print axioms recording
#print axioms necessarilyStored
#print axioms erasePrice
#print axioms fourValues
#print axioms unknownColumn
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four
def CanRecord (r : Op S) : Prop :=
  ∃ p, Real p ∧ ∀ x : S, ∀ b : Bool, (p (x,(0,b))).1 = r x

theorem universal (r : Op S) : CanRecord r ↔ Intrinsic G D r := by
  constructor
  · rintro ⟨p,h,e⟩
    apply (intrinsic r).mpr
    intro x
    have t := congrArg Prod.fst (routedComm (realToRouted h) (x,(0,false)))
    exact (congrArg Z (e x false).symm).trans (t.trans (e (Z x) false))
  · intro h
    obtain ⟨k,u⟩ := recording r h
    exact ⟨store r,k,fun x b => congrArg Prod.fst (u x b)⟩

theorem completeRecord (r : Op S) : CanRecord r ↔ Policy G D r :=
  (universal r).trans (routing world r)

def Ready (W : S → Prop) :=
  ∀ r, Intrinsic G D r → ∃ p, Real p ∧ ∀ x y, W y → (p (x,y)).1 = r x

theorem readiness (W : S → Prop) :
    Ready W ↔ ∃ i : Col, ∀ y, W y → y.1 = i := by
  constructor
  · intro ready
    obtain ⟨p,h,t⟩ := ready erase irreversible.1
    by_cases e : ∃ y, W y
    · obtain ⟨y,v⟩ := e
      refine ⟨y.1,fun z w => ?_⟩
      have eq (x c) (s : W c) (b : Bool) : (p (x,(c.1,b))).1 = erase x := by
        have q : Z c = (c.1,b) ∨ c = (c.1,b) := by
          cases c with
          | mk j d => cases d <;> cases b <;> simp [Z]
        rcases q with q|q
        · have u : Comm (onY Z) p :=
            fun z => congrArg Prod.swap (routedComm (realToRouted (mirror h)) z.swap)
          rw [← q]
          exact (congrArg Prod.fst (u (x,c))).symm.trans (t x c s)
        · exact (congrArg (fun d => (p (x,d)).1) q.symm).trans (t x c s)
      apply unknownColumn h z.1 y.1 false
      rintro x i (rfl|rfl)
      · exact eq x z w _
      · exact eq x y v _
    · exact ⟨0,fun y h => False.elim (e ⟨y,h⟩)⟩
  · rintro ⟨i,k⟩ r h
    obtain ⟨p,hp,t⟩ := (universal r).mpr h
    refine ⟨p ∘ onY (shift i),.join hp (.y (shiftBuilt i)),fun x y w => ?_⟩
    have e : shift i y = (0,y.2) := by
      refine Prod.ext ?_ rfl
      change Obelisk.Readings.PortRecovery.xor y.1 i = 0
      rw [k y w]
      exact (by decide : ∀ c : Col, Obelisk.Readings.PortRecovery.xor c c = 0) _
    change (p (x,shift i y)).1 = r x
    rw [e]; exact t _ _

#print axioms universal
#print axioms completeRecord
#print axioms readiness
end Enact.Eight

namespace Enact
open Internal
variable {X Y J V : Type}

/-- A helper must separate both the old input and its own initial uncertainty. -/
theorem productPrice (p : X → Y) (extra : X × J → V) :
    Decodes (fun t : X × J => (p t.1,extra t)) id ↔
    ∀ y, Function.Injective (fun t : {x // p x = y} × J => extra (t.1.val,t.2)) := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro h y ⟨⟨x,hx⟩,i⟩ ⟨⟨u,hu⟩,j⟩ e
    have eq : (x,i) = (u,j) := h (x,i) (u,j) (Prod.ext (hx.trans hu.symm) e)
    exact Prod.ext (Subtype.ext (Prod.mk.inj eq).1) (Prod.mk.inj eq).2
  · rintro h ⟨x,i⟩ ⟨u,j⟩ e
    have t := h (p u) (a₁:=(⟨x,(Prod.mk.inj e).1⟩,i))
      (a₂:=(⟨u,rfl⟩,j)) (Prod.mk.inj e).2
    exact Prod.ext (congrArg Subtype.val (Prod.mk.inj t).1) (Prod.mk.inj t).2

theorem productMinimum (p : X → Y) (J V : Type) :
    (∃ extra : X × J → V, Decodes (fun t : X × J => (p t.1,extra t)) id) ↔
    ∀ y, ∃ f : {x // p x = y} × J → V, Function.Injective f := by
  constructor
  · rintro ⟨extra,h⟩ y
    exact ⟨_,(productPrice p extra).mp h y⟩
  · intro h
    let c := fun y => Classical.choose (h y)
    let extra := fun t : X × J => c (p t.1) (⟨t.1,rfl⟩,t.2)
    refine ⟨extra,(productPrice p extra).mpr ?_⟩
    intro y
    have e : (fun t : {x // p x = y} × J => extra (t.1.val,t.2)) = c y := by
      funext ⟨⟨x,k⟩,j⟩
      subst y
      rfl
    rw [e]
    exact Classical.choose_spec (h y)

#print axioms productPrice
#print axioms productMinimum
end Enact

namespace Enact.Eight
open Internal Internal.Four
set_option maxHeartbeats 3000000

theorem rowFlip (j : Col) : Real (atX j Z) := by
  have e : ∀ i p, atX i Z p =
      (exchangeCols ∘ onX (spot i) ∘ exchangeCols) p := by
    simp only [Prod.forall]; decide +kernel
  rw [funext (e j)]
  exact (oneInteraction _).mp (.join exchangeBuilt (.join (spotBuilt j) exchangeBuilt))

def pureRow (j : Col) (p : Pair) : Pair :=
  (if p.2.1 = j then ((A p.1).1,p.1.2) else p.1,p.2)

theorem bareSwap (j : Col) : Real (pureRow j) := by
  have e : ∀ i p, pureRow i p = (atX i Z ∘ atX i A) p := by
    simp only [Prod.forall]; decide +kernel
  rw [funext (e j)]
  exact .join (rowFlip j) (firstHit j)

#print axioms rowFlip
#print axioms bareSwap
end Enact.Eight

namespace Enact.Eight
open Internal Internal.Four
open Obelisk.Readings
set_option maxHeartbeats 6000000
set_option maxRecDepth 6000

def square (a b c d : Col) : Prop := PortRecovery.xor a b = PortRecovery.xor c d
instance (a b c d : Col) : Decidable (square a b c d) :=
  inferInstanceAs (Decidable (PortRecovery.xor a b = PortRecovery.xor c d))
def flat (a b c d : Pair) :=
  square a.1.1 b.1.1 c.1.1 d.1.1 ∧ square a.2.1 b.2.1 c.2.1 d.2.1
theorem wordSquare {f : Op S} (k : G f) :
    ∀ a b c d : S, square a.1 b.1 c.1 d.1 → square (f a).1 (f b).1 (f c).1 (f d).1 := by
  induction k with
  | empty => exact fun _ _ _ _ h => h
  | first =>
    have t : ∀ a b c d : Col, square a b c d →
        square (A (a,false)).1 (A (b,false)).1 (A (c,false)).1 (A (d,false)).1 := by
      decide +kernel
    exact fun a b c d => t a.1 b.1 c.1 d.1
  | second =>
    have t : ∀ a b c d : Col, square a b c d →
        square (B (a,false)).1 (B (b,false)).1 (B (c,false)).1 (B (d,false)).1 := by
      decide +kernel
    exact fun a b c d => t a.1 b.1 c.1 d.1
  | combine _ _ u v => exact fun a b c d h => u _ _ _ _ (v a b c d h)

theorem addSquare {a b c d w x y z : Col} (h : square a b c d) (k : square w x y z) :
    square (PortRecovery.xor a w) (PortRecovery.xor b x)
      (PortRecovery.xor c y) (PortRecovery.xor d z) := by
  have t : ∀ i j r s : Col, PortRecovery.xor (PortRecovery.xor i r) (PortRecovery.xor j s) =
      PortRecovery.xor (PortRecovery.xor i j) (PortRecovery.xor r s) := by decide +kernel
  unfold square at *
  rw [t a b w x,t c d y z,h,k]

theorem runSquare {l r : Bool} {p : Op Pair} (k : Runs l r p) :
    ∀ a b c d : Pair, flat a b c d → flat (p a) (p b) (p c) (p d) := by
  induction k with
  | left h => exact fun a b c d t =>
      ⟨wordSquare h a.1 b.1 c.1 d.1 t.1,t.2⟩
  | right h => exact fun a b c d t =>
      ⟨t.1,wordSquare h a.2 b.2 c.2 d.2 t.2⟩
  | sendX _ h => exact fun a b c d t =>
      ⟨addSquare t.1 (wordSquare h a.2 b.2 c.2 d.2 t.2),t.2⟩
  | sendY _ h => exact fun a b c d t =>
      ⟨t.1,addSquare t.2 (wordSquare h a.1 b.1 c.1 d.1 t.1)⟩
  | join _ _ u v => exact fun a b c d t => u _ _ _ _ (v a b c d t)

def ask (x : S) := D x (B x)
def report (p : Op Pair) (y x : S) := (p (x,y)).2

theorem reportPrice {p : Op Pair} {l r : Bool} (k : Runs l r p) (y : S) :
    Decodes (report p y) ask ↔ Function.Injective (fun i : Col => report p y (i,false)) := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    let v := fun i : Col => (report p y (i,false)).1
    have flatV : square (v 0) (v 1) (v 2) (v 3) :=
      (runSquare k ((0,false),y) ((1,false),y) ((2,false),y) ((3,false),y) ⟨(by decide : square 0 1 2 3),by unfold square; rfl⟩).2
    obtain ⟨_,_,m⟩ := fixedSign k
    have eq (i j : Col) (e : v i = v j) : report p y (i,false) = report p y (j,false) :=
      Prod.ext e ((m (i,false) y).2.trans (m (j,false) y).2.symm)
    have all : ∀ a b c d : Col, square a b c d → a ≠ b → a ≠ c → a ≠ d →
        b ≠ c ∧ b ≠ d ∧ c ≠ d := by decide +kernel
    have ab : v 0 ≠ v 1 := fun e => Bool.false_ne_true (h _ _ (eq _ _ e))
    have ac : v 0 ≠ v 2 := fun e => Bool.false_ne_true (h _ _ (eq _ _ e))
    have ad : v 0 ≠ v 3 := fun e => Bool.false_ne_true (h _ _ (eq _ _ e))
    obtain ⟨bc,bd,cd⟩ := all _ _ _ _ flatV ab ac ad
    have distinct : ∀ i j : Col, v i = v j → i = j := by
      have list : ∀ i : Col, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
      intro i j
      rcases list i with rfl|rfl|rfl|rfl <;> rcases list j with rfl|rfl|rfl|rfl <;>
        intro t <;> first | rfl | exact (ab t).elim | exact (ab t.symm).elim |
          exact (ac t).elim | exact (ac t.symm).elim | exact (ad t).elim |
          exact (ad t.symm).elim | exact (bc t).elim | exact (bc t.symm).elim |
          exact (bd t).elim | exact (bd t.symm).elim | exact (cd t).elim | exact (cd t.symm).elim
    exact fun {i j} e => distinct i j (congrArg Prod.fst e)
  · intro inj
    have same (i : Col) (b : Bool) : report p y (i,false) = report p y (i,b) := by
      cases b
      · rfl
      · have t := congrArg Prod.snd (additiveComm k ((i,false),y))
        exact t
    rintro ⟨i,b⟩ ⟨j,c⟩ e
    have ij := inj ((same i b).trans (e.trans (same j c).symm))
    subst j
    exact (by decide : ∀ z : Col, ∀ u v : Bool, ask (z,u) = ask (z,v)) i b c

theorem reportMinima :
    ¬Decodes (fun _ : S => base) ask ∧
    (Runs true true (injectY id) ∧ Decodes (report (injectY id) base) ask) ∧
    (Real (turn strike) ∧ Decodes (report (turn strike) base) ask ∧
     ∀ x, turn strike (x,base) = (x,if ask x then A base else base)) := by
  have k : Runs true true (injectY id) := .sendY rfl .empty
  refine ⟨?_,⟨k,(reportPrice k base).mpr ?_⟩,.back,?_,fun _ => rfl⟩
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    exact fun h => Bool.false_ne_true (h (0,false) (1,false) rfl)
  · intro i j
    exact (by decide +kernel : ∀ i j : Col, report (injectY id) base (i,false) =
      report (injectY id) base (j,false) → i = j) _ _
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    simp only [Prod.forall]; decide +kernel

#print axioms wordSquare
#print axioms addSquare
#print axioms runSquare
#print axioms reportPrice
#print axioms reportMinima
end Enact.Eight
