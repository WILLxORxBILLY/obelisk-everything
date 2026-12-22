import Obelisk.Recovery
import Repair
namespace Inside
open Cross ExampleRepair

def H (x : V) := xor (da x) (db x)
def raw (x : V) : V := pick (true,true,true,true) x
def other (x : V) := (!A x,!B x,!C x,!D x)
def roles (x : V) : V := if sense x then (B x,A x,C x,D x) else x
def triangular (x : V) : V := (A x,xor (B x) (xor (A x) (D x)),C x,D x)

theorem internal : ∀ x : V, H x = xor (chosen x) (D x) ∧
    H x = xor (xor (A x) (A (raw x))) (xor (B x) (B (raw x))) ∧
    H (mirror x) = H x ∧ H (other x) = H x ∧ raw (raw x) = x := by
  simp only [Prod.forall]; decide +kernel

theorem unchanged : ∀ s x : V, H (pick s x) = H x := by
  simp only [Prod.forall]; decide +kernel

theorem conjugate : ∀ x : V, roles (roles x) = x ∧
    roles (raw x) = triangular (roles x) ∧
    H x = xor (A (roles x)) (D x) := by
  simp only [Prod.forall]; decide +kernel

theorem lanes : ∀ x : V, da x = (sense x && H x) ∧
    db x = ((!sense x) && H x) := by
  simp only [Prod.forall]; decide +kernel

variable {K Z : Type}
def complete (f : V → Z) (l r : K → Option K) (x : K → V) :=
  (mixed l r x, fun i => f (x i))

theorem enough (f : V → Z) (good : Rec f H) (l r : K → Option K) :
    Rec (complete f l r) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have outputs : mixed l r x = mixed l r y := congrArg Prod.fst e
  have a : (fun i => f (x i)) = (fun i => f (y i)) := congrArg Prod.snd e
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (smallerSide l r true)
  refine Prod.ext outputs ?_
  funext i
  have he := (Obelisk.recovery_iff_constant_on_fibres _ _).mp good _ _ (congrFun a i)
  have se : sense (x i) = sense (y i) := by
    exact (congrArg sense (congrFun outputs i) :
       sense (mixed l r x i) = sense (mixed l r y i))
  change da (x i) = da (y i)
  rw [(lanes _).1,(lanes _).1,se,he]

def symmetric (f : V → Z) := (∀ x, f (mirror x) = f x) ∧ (∀ x, f (other x) = f x)
def norm (x : V) : V :=
  let w := if sense x then mirror x else x
  if D w then other w else w

theorem normFacts : ∀ x, C (norm x) = false ∧ D (norm x) = false ∧
    A (norm x) = H x := by simp only [Prod.forall]; decide +kernel

theorem normEq {f : V → Z} (s : symmetric f) (x : V) : f (norm x) = f x := by
  have c (w : V) : f (if D w then other w else w) = f w := by
    split
    · exact s.2 _
    · rfl
  unfold norm
  dsimp only
  rw [c]
  split
  · exact s.1 _
  · rfl

def twin (a b : Bool) (k : Bool) : V :=
  if k then (b,a,true,false) else (a,b,false,false)
def sl (both : Bool) (k : Bool) : Option Bool :=
  if k then (if both then some true else none) else some true
def sr (both : Bool) (k : Bool) : Option Bool :=
  if k then some false else (if both then some false else none)

theorem meet : ∀ a b d i : Bool,
    mixed (sl (xor b d)) (sr (xor b d)) (twin a b) i =
    mixed (sl (xor b d)) (sr (xor b d)) (twin (!a) d) i := by decide +kernel

theorem separate {f : V → Z} (s : symmetric f)
    (ok : ∀ l r : Bool → Option Bool, Rec (complete f l r) id) (a b d : Bool) :
    f (a,b,false,false) ≠ f (!a,d,false,false) := by
  intro e
  have he : twin a b = twin (!a) d := by
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp
      (ok (sl (xor b d)) (sr (xor b d)))
    apply Prod.ext
    · exact funext (meet a b d)
    · funext i
      cases i
      · exact e
      · exact (s.1 (a,b,false,false)).trans (e.trans (s.1 (!a,d,false,false)).symm)
  have neq : a ≠ !a := by cases a <;> decide
  exact neq (congrArg (fun t : Bool → V => A (t false)) he)

theorem necessary {f : V → Z} (s : symmetric f)
    (ok : ∀ l r : Bool → Option Bool, Rec (complete f l r) id) : Rec f H := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have canon (w : V) : norm w = (H w,B (norm w),false,false) :=
    Prod.ext (normFacts w).2.2 (Prod.ext rfl (Prod.ext (normFacts w).1 (normFacts w).2.1))
  have t := (normEq s x).trans (e.trans (normEq s y).symm)
  rw [canon x,canon y] at t
  apply Classical.byContradiction
  intro ne
  have inv : H y = !(H x) := by
    cases i : H x <;> cases j : H y <;> simp_all
  rw [inv] at t
  exact separate s ok _ _ _ t

theorem classification {f : V → Z} (s : symmetric f) :
    (∀ l r : Bool → Option Bool, Rec (complete f l r) id) ↔ Rec f H :=
  ⟨necessary s,fun g => fun l r => enough f g l r⟩

#print axioms internal
#print axioms unchanged
#print axioms conjugate
#print axioms lanes
#print axioms enough
#print axioms separate
#print axioms classification
end Inside

namespace Inside
open Cross ExampleRepair
theorem minBit {Z : Type} {f : V → Z} (s : symmetric f)
    (ok : ∀ l r : Bool → Option Bool, Rec (complete f l r) id) :
    f (false,false,false,false) ≠ f (true,false,false,false) := by
  intro e
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
    (necessary s ok) _ _ e)

theorem canonical {K : Type} (l r : K → Option K) :
    Rec (complete H l r) id :=
  enough H ((Obelisk.recovery_iff_constant_on_fibres _ _).mpr (fun _ _ e => e)) l r

-- Composition of two actual decoders, including the production of every side input.
theorem collapse {X Y Z T : Type} {r : X → Y} {aux : X → Z} {goal : X → T}
    (make : Rec r aux) (useAux : Rec (fun x => (r x,aux x)) goal) : Rec r goal := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp useAux x y
    (Prod.ext e ((Obelisk.recovery_iff_constant_on_fibres _ _).mp make x y e))

theorem cannotPost {Z : Type} (aux : V × V → Z) (make : Rec cross aux) :
    ¬ Rec (fun w => (cross w,aux w)) id := fun r => lost (collapse make r)

-- In every subset at least one comparison would have to be computable with
-- all helpers used there produced only from outside the same subset.
theorem noBypass {I : Type} (g : Row I → Row I) (bad : ¬peel g)
    {Z : Type} (help : I → Row I → Z) :
    ¬ (∀ S : I → Prop, (∃ i, S i) →
      ∃ i, S i ∧ Rec (fun x : Row I => fun j : {j // ¬S j} => x j.val) (help i) ∧
      Rec (fun x : Row I => ((fun j : {j // ¬S j} => x j.val), help i x)) (fun x => g x i)) := by
  intro all
  apply bad
  intro S ne
  obtain ⟨i,hi,make,useAux⟩ := all S ne
  refine ⟨i,hi,?_⟩
  intro x y eq
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (collapse make useAux) x y
    (funext (fun j => eq j j.property))

-- One initial cut. Even arbitrary affine operations over XOR have constant
-- derivatives, unlike the active comparison.
theorem derivative : ∀ x : V,
    xor (H x) (H (!A x,B x,C x,D x)) = !(sense x) ∧
    xor (H x) (H (A x,!B x,C x,D x)) = sense x := by
  simp only [Prod.forall]; decide +kernel

theorem oneProduct : ∀ x : V,
    H x = xor (xor (A x) (D x)) ((xor (C x) (D x)) && xor (A x) (B x)) := by
  simp only [Prod.forall]; decide +kernel

-- The active record separates all two-copy collisions even with just the first copy.
theorem fixedUpper : Rec (fun w : V × V => (cross w,H w.1)) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have c : cross x = cross y := congrArg Prod.fst e
  have d : H x.1 = H y.1 := congrArg Prod.snd e
  have s : sense x.1 = sense y.1 :=
    (congrArg (fun t : V × V => sense t.1) c : sense (cross x).1 = sense (cross y).1)
  have j : db x.1 = db y.1 := by rw [(lanes _).2,(lanes _).2,s,d]
  have b : B x.2 = B y.2 := by
    have p : xor (B x.2) (db x.1) = xor (B y.2) (db y.1) :=
      (congrArg (fun t : V × V => B t.2) c : B (cross x).2 = B (cross y).2)
    rw [j] at p
    simpa using p
  have second : x.2 = y.2 := by
    have p : (cross x).2 = (cross y).2 := congrArg Prod.snd c
    have f1 := congrArg Prod.fst p
    have f2 := congrArg (fun t : V => t.2.2) p
    exact Prod.ext f1 (Prod.ext b f2)
  have first : (cross x).1 = (cross y).1 := congrArg Prod.fst c
  change (xor (A x.1) (da x.2),x.1.2) = (xor (A y.1) (da y.2),y.1.2) at first
  rw [second] at first
  have a : A x.1 = A y.1 := by
    have p := congrArg Prod.fst first
    simpa using p
  have f3 := congrArg Prod.snd first
  exact Prod.ext (Prod.ext a f3) second

#print axioms minBit
#print axioms canonical
#print axioms collapse
#print axioms cannotPost
#print axioms noBypass
#print axioms derivative
#print axioms oneProduct
#print axioms fixedUpper
end Inside

namespace Inside
open Cross ExampleRepair
theorem binaryUnique {f : V → Bool} (s : symmetric f)
    (ok : ∀ l r : Bool → Option Bool, Rec (complete f l r) id) :
    ∃ bit, ∀ x, f x = xor bit (H x) := by
  let u0 : V := (false,false,false,false)
  let u1 : V := (true,false,false,false)
  refine ⟨f u0,?_⟩
  intro x
  have imp := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (necessary s ok)
  have diff : f u0 ≠ f u1 := minBit s ok
  have c : H u0 = false := rfl
  have d : H u1 = true := rfl
  cases h : H x
  · have ne : f x ≠ f u1 := by
      intro e
      exact Bool.false_ne_true (h.symm.trans ((imp _ _ e).trans d))
    have lemmaB : ∀ a b v : Bool, a ≠ b → v ≠ b → v = xor a false := by decide
    exact lemmaB _ _ _ diff ne
  · have ne : f x ≠ f u0 := by
      intro e
      exact Bool.false_ne_true (c.symm.trans ((imp _ _ e.symm).trans h))
    have lemmaB : ∀ a v : Bool, v ≠ a → v = xor a true := by decide
    exact lemmaB _ _ ne

theorem onlyFixedComparison : ¬ ∃ z : Bool,
    ∀ x : V, xor (H x) (H (!A x,B x,C x,D x)) = z := by
  rintro ⟨z,r⟩
  have e : true = false := (r (false,false,false,false)).trans (r (false,false,true,false)).symm
  cases e
#print axioms binaryUnique
#print axioms onlyFixedComparison
end Inside
