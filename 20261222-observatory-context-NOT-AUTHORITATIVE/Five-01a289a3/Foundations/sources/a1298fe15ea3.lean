import Imprint
namespace Imprint
set_option autoImplicit false

def Legal (g i j : Nat) := i ∈ slots ∧ j ∈ slots ∧ allow g i j = true
inductive After (a b : Nat) : Nat → Prop
| write : Legal seed a b → After a b (turn seed a b)
| step {g i j} : After a b g → Legal g i j → After a b (turn g i j)

theorem facts {a b g : Nat} (c : check a b = true) (m : g ∈ ring a b) :
    (∀ i ∈ slots, small g i = (i == b)) ∧ (∃ i j, Legal g i j) ∧
    (∀ i j, Legal g i j → Legal g j i ∧ turn g i j ≠ g ∧ turn g i j ∈ ring a b ∧
      allow (cut g b) i j = false ∧ i ≠ b ∧ j ≠ b) := by
  have p := List.all_eq_true.mp c g m
  simp only [Bool.and_eq_true] at p
  refine ⟨?_,?_,?_⟩
  · intro i hi
    exact beq_iff_eq.mp (List.all_eq_true.mp p.1.1 i hi)
  · obtain ⟨i,hi,t⟩ := List.any_eq_true.mp p.1.2
    obtain ⟨j,hj,u⟩ := List.any_eq_true.mp t
    exact ⟨i,j,hi,hj,u⟩
  · rintro i j ⟨hi,hj,h⟩
    have z := List.all_eq_true.mp (List.all_eq_true.mp p.2 i hi) j hj
    simp [h] at z
    exact ⟨⟨hj,hi,z.1.1.1⟩,z.1.1.2,z.1.2,z.2.1.1,z.2.1.2,z.2.2⟩

theorem invariant {a b g : Nat} (r : After a b g) :
    Legal seed a b ∧ check a b = true ∧ g ∈ ring a b := by
  induction r with
  | write e =>
    have h := List.all_eq_true.mp (List.all_eq_true.mp allChecks a e.1) b e.2.1
    simp [e.2.2] at h
    exact ⟨e,h,by simp [ring]⟩
  | @step g i j _ e ih =>
    exact ⟨ih.1,ih.2.1,((facts ih.2.1 ih.2.2).2.2 i j e).2.2.1⟩

theorem persistent {a b g : Nat} (r : After a b g) :
    (∀ i ∈ slots, small g i = true ↔ i = b) ∧ (∃ i j, Legal g i j) ∧
    ∀ i j, Legal g i j → Legal g j i ∧ turn g i j ≠ g := by
  obtain ⟨_,c,m⟩ := invariant r
  obtain ⟨p,k,q⟩ := facts c m
  exact ⟨fun i hi => by rw [p i hi,beq_iff_eq],k,
    fun i j e => ⟨(q i j e).1,(q i j e).2.1⟩⟩

theorem requiredLinks {a b g i j : Nat} (r : After a b g) (e : Legal g i j) :
    allow (cut g b) i j = false ∧ i ≠ b ∧ j ≠ b := by
  obtain ⟨_,c,m⟩ := invariant r
  exact ((facts c m).2.2 i j e).2.2.2

-- The readout at one arbitrary slot is just its current degree.
structure Case where
  a : Nat
  b : Nat
  g : Nat
  i : Nat
  ok : After a b g
  here : i ∈ slots

theorem selfRead : Rec (fun x : Case => deg (row x.g x.i)) (fun x => x.i = x.b) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  have e : small x.g x.i = small y.g y.i := by unfold small; rw [h]
  apply propext
  rw [← (persistent x.ok).1 x.i x.here,← (persistent y.ok).1 y.i y.here,e]

-- Unrestricted exchanges have an exact eraser.
section
variable {X : Type} [DecidableEq X]
def exchange (r : X → X → Bool) (a b x y : X) :=
  if x = y then r x y else if x = b then r x y ^^ r a y
  else if y = b then r x y ^^ r a x else r x y

theorem undo (r : X → X → Bool) (a b : X) (d : r a a = false) (e : r a b = true) :
    exchange r a b a b = true ∧ exchange (exchange r a b) a b = r := by
  have n : a ≠ b := by intro h; subst b; rw [d] at e; contradiction
  have fix (x : X) : exchange r a b a x = r a x := by
    simp [exchange,n,d]
  refine ⟨(fix b).trans e,?_⟩
  funext x y
  rw [exchange,fix,fix]
  by_cases xy : x = y
  · simp [exchange,xy]
  by_cases xb : x = b
  · simp only [exchange,ite_eq_right xy,ite_eq_left xb]
    simp
  by_cases yb : y = b <;> simp only [exchange,ite_eq_right xy,ite_eq_right xb] <;> simp [yb]

theorem erased (r : X → X → Bool) (a b : Bool → X)
    (d : ∀ i, r (a i) (a i) = false) (e : ∀ i, r (a i) (b i) = true)
    (ne : b false ≠ b true) :
    let read := fun i => exchange (exchange r (a i) (b i)) (a i) (b i)
    (¬ Rec read b) ∧ ∀ (Z : Type) (tag : Bool → Z),
      Rec (fun i => (read i,tag i)) b ↔ tag false ≠ tag true := by
  intro read
  have eq : read false = read true :=
    (undo r _ _ (d false) (e false)).2.trans (undo r _ _ (d true) (e true)).2.symm
  constructor
  · intro h
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ eq)
  intro Z tag
  constructor
  · intro h l
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext eq l))
  · intro l
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    have f : tag i = tag j := (Prod.mk.inj h).2
    cases i <;> cases j
    · rfl
    · exact (l f).elim
    · exact (l f.symm).elim
    · rfl
end

-- A deterministic equivariant selection on an unordered pair must be
-- fixed by every symmetry preserving the pair.
theorem noDirection {X : Type} (swap : X → X) (a b : X)
    (ab : swap a = b) (ba : swap b = a) (ne : a ≠ b) :
    ¬ ∃ x, (x = a ∨ x = b) ∧ swap x = x := by
  rintro ⟨x,h,f⟩
  rcases h with rfl|rfl
  · exact ne (f.symm.trans ab)
  · exact ne (ba.symm.trans f)

#print axioms requiredLinks
#print axioms start
#print axioms allChecks
#print axioms persistent
#print axioms selfRead
#print axioms erased
#print axioms noDirection
end Imprint

namespace Imprint
set_option autoImplicit false
-- A state-only law, with labels on transitions. Later moves need no labels in the reading.
variable {S P : Type}
inductive Path (L : S → P → S → Prop) (x : S) : S → Prop
| nil : Path L x x
| cons {y z : S} {p : P} : L y p z → Path L x y → Path L x z
structure Past (L : S → P → S → Prop) (x : S) where
  first : P
  next : S
  now : S
  event : L x first next
  later : Path L next now

-- Even one first branch returning home destroys persistent recovery:
-- after returning it can take the other branch.
theorem noReturn {L : S → P → S → Prop} {x y z : S} {a b : P}
    (f : L x a y) (g : L x b z) (ne : a ≠ b)
    (recov : Rec (fun h : Past L x => h.now) (fun h => h.first)) :
    ¬ Path L y x := by
  intro back
  let h : Past L x := ⟨a,y,z,f,.cons g back⟩
  let k : Past L x := ⟨b,z,z,g,.nil⟩
  exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp recov h k rfl)
#print axioms noReturn
end Imprint
