import Obelisk.Recovery
import Std

namespace Access
open Obelisk
set_option autoImplicit false
def Recovers {X R T : Type} (r : X → R) (t : X → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x, x, rfl⟩ = t x

variable {X I J M : Type} (B : X → X → Bool)
structure Sym (g : X → X) : Prop where
  onto : ∀ x, ∃ y, g y = x
  inj : ∀ x y, g x = g y → x = y
  preserve : ∀ x y, B (g x) (g y) = B x y

def read (p : I → X) (x : X) (i : I) := B x (p i)
def holds (a : I → X) (g : X → X) := Sym B g ∧ ∀ i, g (a i) = a i
def fixed (a : I → X) (x : X) := ∀ g, holds B a g → g x = x
def allFixed (a : I → X) (x : X) (p : {z // fixed B a z}) := B x p.val

-- Answer transcripts without external names are invariant under moving all arguments.
theorem self_answers (p : I → X → X)
    (natural : ∀ g, Sym B g → ∀ i x, p i (g x) = g (p i x))
    (g : X → X) (sym : Sym B g) (x : X) :
    (fun i => B (g x) (p i (g x))) = (fun i => B x (p i x)) := by
  funext i
  rw [natural g sym i x, sym.preserve]

theorem self_cost (p : I → X → X)
    (natural : ∀ g, Sym B g → ∀ i x, p i (g x) = g (p i x))
    (trans : ∀ x y, ∃ g, Sym B g ∧ g x = y) (m : X → M) :
    Recovers (fun x => ((fun i => B x (p i x)),m x)) id ↔
    ∀ x y, m x = m y → x = y := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same x y eq
    obtain ⟨g,s,h⟩ := trans x y
    have e := self_answers B p natural g s x
    rw [h] at e
    exact same x y (Prod.ext e.symm eq)
  · intro inj x y e
    exact inj x y (Prod.mk.inj e).2

-- A fixed observer asks every probe invariant under all symmetries of its references.
theorem address_iff (a : I → X) :
    Recovers (allFixed B a) id ↔
    ((∀ x y, B x = B y → x = y) ∧
     (∀ g, holds B a g → ∀ x, g x = x)) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same
    constructor
    · intro x y e
      exact same x y (funext fun z => congrFun e z.val)
    · intro g s x
      apply same (g x) x
      funext z
      exact (congrArg (B (g x)) (z.property g s).symm).trans (s.1.preserve x z.val)
  · rintro ⟨sep,trivial⟩ x y e
    apply sep
    funext p
    exact congrFun e ⟨p,fun g h => trivial g h p⟩

theorem repair (q : X → J) (m : X → M) :
    Recovers (fun x => (q x,m x)) id ↔
      ∀ x y, q x = q y → m x = m y → x = y := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e d
    exact h x y (Prod.ext e d)
  · intro h x y e
    exact h x y (Prod.mk.inj e).1 (Prod.mk.inj e).2

-- An equivariantly chosen reversible symmetry cannot pull a fixed probe out of
-- the fixed set. It need not fix the probes individually.
theorem closed (a : I → X) (f : X → X) (sf : Sym B f)
    (comm : ∀ g, holds B a g → ∀ x, f (g x) = g (f x)) :
    Recovers (allFixed B a) (fun x => allFixed B a (f x)) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro x y e
  funext p
  obtain ⟨z,k⟩ := sf.onto p.val
  have hz : fixed B a z := by
    intro g h
    apply sf.inj
    rw [comm g h z,k,p.property g h]
  change B (f x) p.val = B (f y) p.val
  rw [← k,sf.preserve,sf.preserve]
  exact congrFun e ⟨z,hz⟩

-- Also for a smaller basis of probes that determines all fixed-probe answers.
theorem basis_closed (a : I → X)
    (basis : Recovers (read B a) (allFixed B a))
    (f : X → X) (sf : Sym B f)
    (comm : ∀ g, holds B a g → ∀ x, f (g x) = g (f x)) :
    Recovers (read B a) (fun x => read B a (f x)) := by
  have h := closed B a f sf comm
  rw [Recovers,recovery_iff_constant_on_fibres] at basis h ⊢
  intro x y e
  funext i
  exact congrFun (h x y (basis x y e)) ⟨a i, fun _ s => s.2 i⟩

-- Two positive, distinct charges. One fixed observer can already identify either.
example : Recovers (read (fun a b : Bool => a != b) (fun _ : Unit => false)) id := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro x y e
  have k := congrFun e ()
  simpa [read] using k

end Access
#print axioms Access.self_cost
#print axioms Access.address_iff
#print axioms Access.repair
#print axioms Access.closed
#print axioms Access.basis_closed

namespace Access
open Obelisk
set_option autoImplicit false
variable {X I C : Type} (B : X → X → Bool) (a : I → X)
def compatible (f : X → X) :=
  (∀ g, holds B a g → ∀ x, f (g x) = g (f x)) ∧ ∀ x, B x (f x) = true

theorem stays (f : X → X) (h : compatible B a f) {x : X} (hx : fixed B a x) :
    fixed B a (f x) := by
  intro g s
  rw [← h.1 g s x,hx g s]

-- On a fixed set with only two comparison classes every positive operation
-- toggles the class, even if the operation is irreversible.
theorem toggles (b : X → Bool)
    (binary : ∀ x y, fixed B a x → fixed B a y → B x y = (b x ^^ b y))
    (f : X → X) (h : compatible B a f) {x : X} (hx : fixed B a x) :
    b (f x) = !(b x) := by
  have e := h.2 x
  rw [binary x (f x) hx (stays B a f h hx)] at e
  cases u : b x <;> cases v : b (f x) <;> simp_all

def follow (f : C → X → X) (x : X) (l : List C) :=
  l.foldl (fun y c => f c y) x

theorem no_reveal (b : X → Bool)
    (binary : ∀ x y, fixed B a x → fixed B a y → B x y = (b x ^^ b y))
    (f : C → X → X) (h : ∀ c, compatible B a (f c)) (l : List C) :
    Recovers (fun x : {x // fixed B a x} => b x.val)
      (fun x => read B a (follow f x.val l)) := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  rintro ⟨x,hx⟩ ⟨y,hy⟩ e
  change b x = b y at e
  change read B a (follow f x l) = read B a (follow f y l)
  induction l generalizing x y with
  | nil =>
    funext i
    have hi : fixed B a (a i) := fun _ s => s.2 i
    change B x (a i) = B y (a i)
    rw [binary x _ hx hi,binary y _ hy hi,e]
  | cons c l ih =>
    exact ih (f c x) (stays B a _ (h c) hx) (f c y) (stays B a _ (h c) hy)
      (by rw [toggles B a b binary _ (h c) hx,toggles B a b binary _ (h c) hy,e])
end Access
#print axioms Access.no_reveal
