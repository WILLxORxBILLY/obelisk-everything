namespace Return
-- One-way records. No reverse operation, second relation or shared carrier.
structure Log where
  Source : Type
  Target : Type
  Record : Type
  src : Record → Source
  dst : Record → Target

namespace Log
variable (L : Log)
def hit (x : L.Source) (y : L.Target) := ∃ r, L.src r = x ∧ L.dst r = y
def allTargets (S : L.Source → Prop) (y : L.Target) :=
  ∀ x, S x → L.hit x y
-- A condition on the same forward records. There are no Target-to-Source records.
def rowContains (T : L.Target → Prop) (x : L.Source) :=
  ∀ y, T y → L.hit x y

theorem static (S : L.Source → Prop) (y : L.Target) :
    L.allTargets (L.rowContains (L.allTargets S)) y ↔ L.allTargets S y := by
  constructor
  · exact fun h x sx => h x (fun z hz => hz x sx)
  · exact fun h x k => k y h
end Log

-- Compare two independent directed tables. No relation between F and G.
variable {X Y : Type} (F : X → Y → Prop) (G : Y → X → Prop)
def common (S : X → Prop) (y : Y) := ∀ x, S x → F x y
def back (x : X) := common G (F x) x
def triple := ∀ S y, common F (common G (common F S)) y ↔ common F S y
def returnsRow := ∀ x y, common F (common G (F x)) y ↔ F x y
def essential (x : X) := ∀ S : X → Prop, (∀ y, common F S y ↔ F x y) → S x

theorem back_iff (x : X) : back F G x ↔ ∀ y, F x y → G y x := Iff.rfl

theorem reciprocity :
    ((∀ x, back F G x) ∧ (∀ y, back G F y)) ↔ ∀ x y, F x y ↔ G y x :=
  ⟨fun h x y => ⟨h.1 x y,h.2 y x⟩,fun h =>
    ⟨fun x y => (h x y).mp,fun y x => (h x y).mpr⟩⟩

theorem sufficient (r : ∀ x y, F x y ↔ G y x) : triple F G := by
  intro S y
  constructor
  · exact fun h x sx => h x (fun z hz => (r x z).mp (hz x sx))
  · exact fun h x k => (r x y).mpr (k y h)

theorem rows (k : triple F G) : returnsRow F G := by
  intro x y
  have a : common F (fun t => t = x) = F x := by
    funext z
    exact propext ⟨fun h => h x rfl,fun h t e => e.symm ▸ h⟩
  have h := k (fun t => t = x) y
  rw [a] at h
  exact h

theorem loss (k : returnsRow F G) {x : X} {y : Y} (e : F x y) (n : ¬ G y x) :
    ∃ S : X → Prop, ¬ S x ∧ ∀ z, common F S z ↔ F x z :=
  ⟨common G (F x),fun h => n (h y e),k x⟩

theorem core (k : returnsRow F G) (l : returnsRow G F)
    {x : X} {y : Y} (u : essential F x) (v : essential G y) :
    F x y ↔ G y x :=
  ⟨u _ (k x) y,v _ (l y) x⟩
end Return
#print axioms Return.Log.static
#print axioms Return.reciprocity
#print axioms Return.loss
#print axioms Return.core

namespace Return
variable {X Y : Type} (F : X → Y → Prop)
-- An adversarial second table, used only in the converse.
def thin (x : X) (y : Y) (a : X) := F a y ∧ (a = x → ∀ b, F b y)

theorem thinTriple {x : X} {S : X → Prop} (n : ¬ S x)
    (r : ∀ y, common F S y ↔ F x y) : triple F (thin F x) := by
  intro A t
  constructor
  · intro h i k
    by_cases e : i = x
    · subst i
      apply (r t).mp
      intro a p
      exact h a (fun y q => ⟨(r y).mpr (q x k) a p,fun g => (n (g ▸ p)).elim⟩)
    · exact h i (fun y q => ⟨q i k,fun g => (e g).elim⟩)
  · intro h i k
    exact (k t h).1

theorem thinOther (x : X) : triple (thin F x) F := by
  intro A i
  constructor
  · intro h t p
    exact h t (fun a q => (q t p).1)
  · intro h t p
    refine ⟨p i h,?_⟩
    intro e b
    exact p b (fun y k => ⟨(h y k).2 e b,fun _ => (h y k).2 e⟩)

theorem universalColumn (G : Y → X → Prop) (k : triple G F) {y : Y}
    (u : ∀ a, F a y) (x : X) : G y x := by
  have h : common G (fun _ => False) x := fun _ e => e.elim
  exact (k _ x).mpr h y (fun a _ => u a)

theorem exactReverse {x : X} {y : Y} (e : F x y) :
    (∀ G : Y → X → Prop, triple F G → triple G F → G y x) ↔
      essential F x ∨ (∀ a, F a y) := by
  constructor
  · intro all
    by_cases u : ∀ a, F a y
    · exact .inr u
    left
    intro S h
    apply Classical.byContradiction
    intro n
    exact u ((all (thin F x) (thinTriple F n h) (thinOther F x)).2 rfl)
  · rintro (p|p) G k l
    · exact p _ (rows F G k x) y e
    · exact universalColumn F G l p x
end Return
#print axioms Return.thinOther
#print axioms Return.exactReverse

namespace Return
variable {X Y : Type} (F : X → Y → Prop)
def inhabitedTriple (G : Y → X → Prop) := ∀ S, (∃ a, S a) →
    ∀ y, common F (common G (common F S)) y ↔ common F S y

def drop (x : X) (y : Y) (a : X) := F a y ∧ a ≠ x

theorem dropTriple {x : X} {S : X → Prop} (n : ¬ S x)
    (r : ∀ y, common F S y ↔ F x y) : triple F (drop F x) := by
  intro A t
  constructor
  · intro h i k
    by_cases e : i = x
    · subst i
      apply (r t).mp
      intro a p
      exact h a (fun y q => ⟨(r y).mpr (q x k) a p,fun g => n (g ▸ p)⟩)
    · exact h i (fun y q => ⟨q i k,e⟩)
  · intro h i k
    exact (k t h).1

theorem dropOther (x : X) : inhabitedTriple (drop F x) F := by
  rintro A ⟨b,k⟩ i
  constructor
  · exact fun h t p => h t (fun a q => (q t p).1)
  · exact fun h t p => ⟨p i h,(h b k).2⟩

theorem exactNonempty {x : X} {y : Y} (e : F x y) :
    (∀ G : Y → X → Prop, inhabitedTriple F G → inhabitedTriple G F → G y x) ↔
      essential F x := by
  constructor
  · intro all S h
    apply Classical.byContradiction
    intro n
    exact (all (drop F x) (fun A _ => dropTriple F n h A) (dropOther F x)).2 rfl
  · intro p G k _
    have a : common F (fun t => t = x) = F x := by
      funext z
      exact propext ⟨fun h => h x rfl,fun h t g => g.symm ▸ h⟩
    have h := k (fun t => t = x) ⟨x,rfl⟩
    rw [a] at h
    exact p _ h y e
end Return
#print axioms Return.exactNonempty
