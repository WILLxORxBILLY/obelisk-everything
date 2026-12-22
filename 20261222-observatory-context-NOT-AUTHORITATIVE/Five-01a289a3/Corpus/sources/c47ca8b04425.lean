import Saturation
import Pairs

/-! Required pairs, with no assumption that an unspecified pair agrees.
    When a graph is symmetric we can ask about all joins with a common endpoint. -/
set_option autoImplicit false
namespace Endpoint
open CriticalCover
variable {V I : Type} {D : V → V → Prop}

abbrev Edge (D : V → V → Prop) := {p : V × V // D p.1 p.2}
def cut (D : V → V → Prop) (f : V → Bool) (w : Edge D) := xor (f w.val.1) (f w.val.2)
def IsCut (D : V → V → Prop) (u : Edge D → Bool) := ∃ f, u = cut D f

def Proper {A : Type} (D : V → V → Prop) (f : V → A) :=
  ∀ x y, D x y → f x ≠ f y
def Third {A : Type} (D : V → V → Prop) (f : V → A) :=
  ∃ a b c, D a b ∧ D b c ∧ f a ≠ f c

theorem cuts_closed (D : V → V → Prop) : Closed (IsCut D) := by
  rintro _ _ ⟨f,rfl⟩ ⟨g,rfl⟩
  refine ⟨fun x => xor (f x) (g x),?_⟩
  funext w
  simp only [cut]
  cases f w.val.1 <;> cases f w.val.2 <;> cases g w.val.1 <;> cases g w.val.2 <;> rfl

theorem parity_closed (H : V → V → V → Prop) : Closed (Pairs.even H) := by
  intro u v hu hv i j k t
  have a := hu i j k t
  have b := hv i j k t
  revert a b
  simp only [Pairs.add3]
  cases u i <;> cases u j <;> cases u k <;> cases v i <;> cases v j <;> cases v k <;> decide

theorem cut_cover (D : V → V → Prop) (f : V → I → Bool) :
    Covers (fun i => cut D (fun x => f x i)) ↔ Proper D f := by
  have bit (a b : Bool) : xor a b = false ↔ a = b := by cases a <;> cases b <;> decide
  constructor
  · intro cov x y e eq
    apply cov ⟨(x,y),e⟩
    funext i
    exact (bit _ _).mpr (congrFun eq i)
  · intro p w eq
    apply p _ _ w.property
    funext i
    exact (bit _ _).mp (congrFun eq i)

/-- Bit capacity for endpoint inequalities. The zero vertex name is legal. -/
theorem capacity (D : V → V → Prop) (k : ℕ) :
    (∃ m : Fin k → Edge D → Bool, Valid (IsCut D) m ∧ Covers m) ↔
    ∃ f : V → Fin (2 ^ k), Proper D f := by
  have size : Fintype.card (Fin k → Bool) = 2 ^ k := by
    rw [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
  let e := Fintype.equivFinOfCardEq size
  constructor
  · rintro ⟨m,hm,hc⟩
    have ex : ∀ i, ∃ b, m i = cut D b := hm
    choose b hb using ex
    let f := fun x i => b i x
    have p := (cut_cover D f).mp (by rw [funext hb] at hc; exact hc)
    exact ⟨fun x => e (f x),fun x y a => e.injective.ne (p x y a)⟩
  · rintro ⟨f,p⟩
    refine ⟨fun i => cut D (fun x => e.symm (f x) i),fun _ => ⟨_,rfl⟩,?_⟩
    exact (cut_cover D (fun x => e.symm (f x))).mpr
      (fun x y a => e.symm.injective.ne (p x y a))

/-- If no two neighbors ever differ, a Boolean label suffices.
    A temporary ordering of a finite alphabet only constructs the witness. -/
theorem collapse {A : Type} [Fintype A] (sym : ∀ a b, D a b → D b a)
    {f : V → A} (p : Proper D f) (none : ¬ Third D f) :
    ∃ b : V → Bool, Proper D b := by
  classical
  let r := Fintype.equivFin A
  let up := fun x => ∃ y, D x y ∧ r (f x) < r (f y)
  have step (x y : V) (e : D x y) : up x ↔ r (f x) < r (f y) := by
    constructor
    · rintro ⟨z,hz,lt⟩
      have eq : f z = f y := by
        by_contra ne
        exact none ⟨z,x,y,sym _ _ hz,e,ne⟩
      rwa [eq] at lt
    · exact fun lt => ⟨y,e,lt⟩
  refine ⟨fun x => decide (up x), ?_⟩
  intro x y e
  simp only [ne_eq,decide_eq_decide,step x y e,step y x (sym _ _ e)]
  intro same
  rcases lt_or_gt_of_ne (r.injective.ne (p x y e)) with h|h
  · exact lt_asymm h (same.mp h)
  · exact lt_asymm h (same.mpr h)

/-- Exact existential criterion. All length-two joins are considered here.
    If a proper finite labeling exists the right side is nonvacuous. -/
theorem forced_iff (sym : ∀ a b, D a b → D b a) :
    (¬∃ b : V → Bool, Proper D b) ↔
    (∀ (A : Type) [Fintype A] (f : V → A), Proper D f → Third D f) := by
  constructor
  · intro no A _ f p
    by_contra none
    exact no (collapse sym p none)
  · rintro h ⟨b,p⟩
    obtain ⟨x,y,z,e,g,ne⟩ := h Bool b p
    have a := p x y e
    have c := p y z g
    revert a c ne
    cases b x <;> cases b y <;> cases b z <;> decide

end Endpoint
#print axioms Endpoint.cuts_closed
#print axioms Endpoint.parity_closed
#print axioms Endpoint.capacity
#print axioms Endpoint.collapse
#print axioms Endpoint.forced_iff
