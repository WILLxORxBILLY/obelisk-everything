import Obelisk.Recovery
import Isolation
namespace Dependence
open Cross (Rec)
open Reconstruction Detour
variable {V : Type}
def sole (r : Rel V) (x y z : V) :=
  x ≠ z ∧ y ≠ z ∧ r x z ≠ r y z ∧ ∀ i, i ≠ z → r x i = r y i
def survives (r : Rel V) (x y z : V) := ∃ i, i ≠ z ∧ r x i ≠ r y i
def pick (r : Rel V) (x y : V) (b : Bool) := if b then r x else r y
def mask (r : Rel V) (x y : V) (S : V → Prop) (b : Bool) :=
  fun i : Subtype S => pick r x y b i.val

theorem test (r : Rel V) (x y : V) (S : V → Prop) :
    Rec (mask r x y S) id ↔ ∃ i, S i ∧ r x i ≠ r y i := by
  classical
  rw [OrderTrace.test]
  constructor
  · intro h
    apply Classical.byContradiction
    intro n
    exact h (funext fun i => Classical.byContradiction fun d => n ⟨_,i.property,d⟩)
  · rintro ⟨i,a,b⟩ e
    exact b (congrFun e ⟨i,a⟩)

theorem broken (r : Rel V) (x y z : V) (h : sole r x y z) :
    Rec (pick r x y) id ∧ ¬ Rec (mask r x y (· ≠ z)) id := by
  rw [OrderTrace.test,test]
  exact ⟨fun e => h.2.2.1 (congrFun e z), fun ⟨i,a,b⟩ => b (h.2.2.2 i a)⟩

theorem fix {Z : Type} (r : Rel V) (x y z : V) (h : sole r x y z) (a : Bool → Z) :
    Rec (fun w => (mask r x y (· ≠ z) w,a w)) id ↔ a true ≠ a false :=
  OrderTrace.repair _ (broken _ _ _ _ h).2 a

theorem robust (G : Graph V) (x y : V) :
    (∀ S : V → Prop, S x → S y → Rec (mask G.edge x y S) id) ↔ G.edge x y = true := by
  constructor
  · intro h
    obtain ⟨i,t,n⟩ := (test _ _ _ _).mp
      (h (fun i => i = x ∨ i = y) (.inl rfl) (.inr rfl))
    rcases t with e|e <;> subst i <;> simp [G.loop,G.symm y x] at n <;> exact n
  · intro h S _ b
    exact (test _ _ _ _).mpr ⟨y,b,by simp [G.loop,h]⟩

theorem twins (G : Graph V)
    (all : ∀ x y, G.edge x ≠ G.edge y →
      ∀ S : V → Prop, S x → S y → Rec (mask G.edge x y S) id) (e : Move G) :
    ∀ k, tag G.edge e k true false → G.edge e.dst = G.edge k := by
  rintro k ⟨_,_,_,b⟩
  apply Classical.byContradiction
  intro n
  have h := (robust G _ _).mp (all _ _ n)
  rw [b] at h
  contradiction

def strong (G : Graph V) := ∀ x y, G.edge x ≠ G.edge y →
    ∀ S : V → Prop, S x → S y → Rec (mask G.edge x y S) id
theorem noGain (G : Graph V) (all : strong G) (sep : Function.Injective G.edge)
    (e : Move G) : ¬gains G.edge e := by
  rintro ⟨k,h⟩
  exact h.2.1 (sep (twins G all e k h)).symm

theorem silent (G : Graph V) (all : strong G) {x y : V} (h : G.edge x y = false) :
    G.edge x = G.edge y := by
  apply Classical.byContradiction
  intro n
  have t := (robust _ _ _).mp (all _ _ n)
  rw [h] at t
  contradiction

theorem triangleLock (G : Graph V) (all : strong G) (a b c : V)
    (ab : G.edge a b = true) (ac : G.edge a c = true) (bc : G.edge b c = true)
    (e : Move G) : profile G.edge e true true := by
  have one (i j : V) (ij : G.edge i j = true) (k : V) :
      G.edge k i = true ∨ G.edge k j = true := by
    cases p : G.edge k i
    · right; rw [silent G all p,ij]
    · exact .inl rfl
  have hit : ∃ i, G.edge e.src i = true ∧ G.edge e.dst i = true := by
    have s := one a b ab e.src
    have t := one a c ac e.src
    have u := one b c bc e.src
    have v := one a b ab e.dst
    have w := one a c ac e.dst
    have l := one b c bc e.dst
    by_cases h : G.edge e.src a = true ∧ G.edge e.dst a = true
    · exact ⟨a,h⟩
    by_cases g : G.edge e.src b = true ∧ G.edge e.dst b = true
    · exact ⟨b,g⟩
    exact ⟨c,by grind⟩
  obtain ⟨i,p,q⟩ := hit
  exact ⟨i,fun z => by rw [z,G.loop] at p; contradiction,
    fun z => by rw [z,G.loop] at q; contradiction,p,q⟩

variable [DecidableEq V]
theorem single (G H : Graph V) (e : Move G) (change : H.edge = turn G.edge e)
    (gain : gains G.edge e) (all : strong H) (f : Move H) : ¬independent H.edge f := by
  obtain ⟨k,i,j,a,b⟩ := gain
  have x : H.edge e.src e.dst = true := by
    rw [change]; exact (OrderTrace.survives _ G.loop e).mpr e.ok
  have y : H.edge e.src k = true := by
    rw [change]; simp [turn,distinct e,i.symm,j,a]
  have z : H.edge e.dst k = true := by rw [change]; simp [turn,j.symm,a,b]
  intro ok
  exact (isolation _ _).mp ok (triangleLock H all _ _ _ x y z f)

-- Neither subject participates in a step.
def away (x y i : V) := i ≠ x ∧ i ≠ y
inductive remote (x y : V) : Rel V → Rel V → Prop where
  | idle (r) : remote x y r r
  | append {r s : Rel V} {H : Graph V} (m : Move H) :
      remote x y r s → away x y m.src → away x y m.dst → Fires s m →
      remote x y r (turn s m)

def outlet (r : Rel V) (x y z : V) := ∃ w, away x y w ∧ w ≠ z ∧ r z w = true

theorem sealed (x y z : V) {r t : Rel V} (h : sole r x y z)
    (s : ∀ i j, r i j = r j i) (loops : ∀ i, r i i = false) (no : ¬ outlet r x y z) (path : remote x y r t) :
    sole t x y z ∧ (∀ i j, t i j = t j i) ∧ (∀ i, t i i = false) ∧ ¬outlet t x y z := by
  induction path with
  | idle => exact ⟨h,s,loops,no⟩
  | @append v H m _ a b p ih =>
    obtain ⟨d,sym,loopV,blocked⟩ := ih
    have i : m.src ≠ z := by
      intro e
      exact blocked ⟨m.dst,b,e ▸ (distinct m).symm,e ▸ p⟩
    have j : m.dst ≠ z := by
      intro e
      exact blocked ⟨m.src,a,e ▸ distinct m,by rw [← e,sym]; exact p⟩
    have q : v m.src z = false := by
      cases g : v m.src z
      · rfl
      · exact False.elim (blocked ⟨m.src,a,i,(sym _ _).trans g⟩)
    have line : ∀ k, turn v m z k = v z k := by
      intro k
      by_cases t : z = k
      · subst k
        have loop : v z z = false := by
          exact loopV z
        simp [turn,loop]
      · simp [turn,t,j.symm,q]
    have diag : ∀ k, turn v m k k = false := by intro k; simp [turn]
    have symm : ∀ l k, turn v m l k = turn v m k l := by
      intro l k
      have eq := sym l k
      unfold turn
      grind
    have ax := d.1
    have ay := d.2.1
    have bx := b.1
    have byy := b.2
    refine ⟨⟨ax,ay,?_,?_⟩,symm,diag,?_⟩
    · rw [symm x z,symm y z,line,line,sym z x,sym z y]
      exact d.2.2.1
    · intro k t
      have eq := d.2.2.2 k t
      have eq2 := d.2.2.2 m.src i
      have u1 := sym m.src x
      have u2 := sym m.src y
      have v1 := sym x y
      have lx := loopV x
      have ly := loopV y
      have u3 := d.2.2.2 x ax
      have u4 := d.2.2.2 y ay
      unfold turn
      grind
    · rintro ⟨w,hw,n,rw⟩
      exact blocked ⟨w,hw,n,(line w).symm.trans rw⟩

theorem copied (G : Graph V) (x y z w : V) (h : sole G.edge x y z)
    (a : away x y w) (d : w ≠ z) (fire : G.edge z w = true) :
    let m : Move G := ⟨z,w,fire⟩
    let t := turn G.edge m
    remote x y G.edge t ∧ t x z ≠ t y z ∧ t x w ≠ t y w ∧
      turn t m = G.edge := by
  let m : Move G := ⟨z,w,fire⟩
  refine ⟨remote.append m (.idle _) ⟨h.1.symm,h.2.1.symm⟩ a fire,?_,?_,
    OrderTrace.reverseTurn _ G.loop m⟩
  · simp [turn,h.1,h.2.1,a.1.symm,a.2.symm,d.symm,h.2.2.1]
  · have p := h.2.2.2 w d
    have q := h.2.2.1
    simp [turn,a.1.symm,a.2.symm,p,G.symm z x,G.symm z y]
    grind

theorem escape (G : Graph V) (x y z : V) (h : sole G.edge x y z) :
    (∃ t, remote x y G.edge t ∧ Rec (mask t x y (· ≠ z)) id) ↔ outlet G.edge x y z := by
  constructor
  · rintro ⟨t,p,ok⟩
    apply Classical.byContradiction
    intro no
    exact (broken _ _ _ _ (sealed x y z h G.symm G.loop no p).1).2 ok
  · rintro ⟨w,a,d,fire⟩
    have c := copied G x y z w h a d fire
    exact ⟨_,c.1,(test _ _ _ _).mpr ⟨w,d,c.2.2.1⟩⟩

namespace Example
def path (n : Nat) : Graph (Fin n) where
  edge i j := decide (i.val+1 = j.val ∨ j.val+1 = i.val)
  symm i j := by simp [or_comm]
  loop i := by simp
theorem reciprocal : sole (path 4).edge 0 2 3 ∧ sole (path 4).edge 3 1 0 ∧
    ¬outlet (path 4).edge 0 2 3 ∧ ¬outlet (path 4).edge 3 1 0 := by
  unfold sole outlet away
  decide +kernel
theorem five : sole (path 5).edge 2 0 3 ∧ outlet (path 5).edge 2 0 3 := by
  unfold sole outlet away
  decide +kernel
def act : Move (path 5) := ⟨3,4,rfl⟩
theorem pureCopy : independent (path 5).edge act ∧ gains (path 5).edge act ∧
    ¬independent (turn (path 5).edge act) act := by
  rw [isolation,isolation]
  unfold gains profile tag
  decide +kernel
end Example
#print axioms test
#print axioms broken
#print axioms fix
#print axioms robust
#print axioms twins
#print axioms noGain
#print axioms triangleLock
#print axioms single
#print axioms sealed
#print axioms copied
#print axioms escape
#print axioms Example.reciprocal
#print axioms Example.five
#print axioms Example.pureCopy
end Dependence

namespace Dependence
open Reconstruction Detour
variable {V : Type} [DecidableEq V]
def dominates (r : Rel V) (x y : V) := ∀ i, r y i = true → r x i = true

theorem backup {G : Graph V} (e : Move G) (x y : V) (ext : away x y e.dst)
    (d : dominates G.edge x y) (pure : independent G.edge e) :
    dominates (turn G.edge e) x y ∧
    ∀ i, G.edge x i = true → G.edge y i = false →
      turn G.edge e x i = true ∧ turn G.edge e y i = false := by
  have keep := preserve _ G.symm G.loop e ((isolation _ _).mp pure)
  have gain (u i : V) (a : e.dst ≠ u) (no : G.edge u i = false)
      (yes : turn G.edge e u i = true) : i = e.dst ∧ G.edge u e.src = true := by
    simp [turn,a.symm,no,G.symm e.src u] at yes
    grind
  constructor
  · intro i h
    cases p : G.edge y i
    · obtain ⟨eq,g⟩ := gain y i ext.2 p h
      cases a : G.edge x i
      · have b := (G.symm _ _).trans (d e.src g)
        have q := (distinct e).symm
        have l := ext.1
        subst i
        simp [turn,l.symm,a,b]
      · exact keep _ _ a
    · exact keep _ _ (d i p)
  · intro i a b
    refine ⟨keep _ _ a,?_⟩
    cases c : turn G.edge e y i
    · rfl
    obtain ⟨eq,g⟩ := gain y i ext.2 b c
    subst i
    have link : G.edge e.src x = true := (G.symm _ _).trans (d _ g)
    have n : x ≠ e.src := fun eq => by rw [eq,G.loop] at link; contradiction
    exact False.elim ((isolation _ _).mp pure
      ⟨x,n,ext.1.symm,link,(G.symm _ _).trans a⟩)

#print axioms backup
end Dependence

namespace Dependence
open Reconstruction Detour
variable {V : Type} [DecidableEq V]
inductive Chain (x y : V) : Graph V → Graph V → Prop where
  | idle (G) : Chain x y G G
  | next {G H K : Graph V} (e : Move G) : away x y e.dst → independent G.edge e →
      H.edge = turn G.edge e → Chain x y H K → Chain x y G K

theorem permanent {x y : V} {G K : Graph V} (d : dominates G.edge x y)
    (path : Chain x y G K) : dominates K.edge x y ∧
    ∀ i, G.edge x i = true → G.edge y i = false →
    K.edge x i = true ∧ K.edge y i = false := by
  induction path with
  | idle => exact ⟨d, fun _ a b => ⟨a,b⟩⟩
  | @next G H K e ext pure eq _ ih =>
    have p := backup e x y ext d pure
    rw [← eq] at p
    have h := ih p.1
    exact ⟨h.1,fun i a b => h.2 i (p.2 i a b).1 (p.2 i a b).2⟩

theorem firstWitness {G : Graph V} (x y z : V) (h : sole G.edge x y z)
    (a : G.edge x z = true) : dominates G.edge x y := by
  intro i t
  by_cases e : i = z
  · exact e.symm ▸ a
  · exact (h.2.2.2 _ e).trans t

#print axioms firstWitness
#print axioms permanent
#print axioms silent
end Dependence
