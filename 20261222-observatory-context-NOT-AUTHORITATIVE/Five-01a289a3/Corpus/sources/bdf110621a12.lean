import NoRepair

/-! Unoriented comparison. A bond is a relation. We glue by existentially
identifying a shared port. No evaluation order is part of the definition. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Bond
open Context Circuit Circuit.Routes
set_option maxHeartbeats 6000000

abbrev Rel := Rec → Rec → Prop
def rev (P : Rel) : Rel := fun u v => P v u
def join (P Q : Rel) : Rel := fun u w => ∃ v, P u v ∧ Q v w
def compatible (P Q : Rel) : Prop := ∃ u v, P u v ∧ Q u v
def symmetric (P : Rel) := rev P = P

theorem join_assoc (P Q S : Rel) : join (join P Q) S = join P (join Q S) := by
  funext u w; apply propext
  constructor
  · rintro ⟨v,⟨x,h,k⟩,l⟩
    exact ⟨x,h,v,k,l⟩
  · rintro ⟨x,h,v,k,l⟩
    exact ⟨v,⟨x,h,k⟩,l⟩

theorem reflect (P Q : Rel) : rev (join P Q) = join (rev Q) (rev P) := by
  funext u w; apply propext
  constructor <;> rintro ⟨v,h,k⟩ <;> exact ⟨v,k,h⟩

theorem no_end (P Q : Rel) : compatible (rev P) (rev Q) ↔ compatible P Q := by
  constructor <;> rintro ⟨v,w,h,k⟩ <;> exact ⟨w,v,h,k⟩

theorem no_order (P Q : Rel) : compatible P Q ↔ compatible Q P := by
  constructor <;> rintro ⟨v,w,h,k⟩ <;> exact ⟨v,w,k,h⟩

-- Each equation relates differences on two sides of a square. x and y
-- are unobserved. All four wire values are solved for simultaneously.
def square (charge : V) (u v : Rec) : Prop :=
  u.1 = v.1 ∧ ∃ x y : V,
    xor x y = F (wireOf u.1) charge ∧
    xor (wireOf u.2) (wireOf v.2) = xor (F x charge) (F y charge)

theorem square_law (charge : V) (u v : Rec) :
    square charge u v ↔ v = shear (charge != 0) u := by
  obtain ⟨p,q⟩ := u
  obtain ⟨r,s⟩ := v
  exact (by decide +kernel : ∀ a : V, ∀ p q r s : Bool,
    (p = r ∧ ∃ x y : V, xor x y = F (wireOf p) a ∧
      xor (wireOf q) (wireOf s) = xor (F x a) (F y a)) ↔
    (r,s) = shear (a != 0) (p,q)) _ _ _ _ _

theorem invol (b : Bool) (u : Rec) : shear b (shear b u) = u := by
  obtain ⟨x,y⟩ := u
  exact (by decide : ∀ b p q, shear b (shear b (p,q)) = (p,q)) _ _ _

theorem shear_comp (b c : Bool) (u : Rec) : shear b (shear c u) = shear (b ^^ c) u := by
  obtain ⟨x,y⟩ := u
  exact (by decide : ∀ b c p q, shear b (shear c (p,q)) = shear (b ^^ c) (p,q)) _ _ _ _

theorem shear_zero (u : Rec) : shear false u = u := by cases u; simp [shear]
theorem shear_add (b : Bool) (u v : Rec) :
    shear b (plusR u v) = plusR (shear b u) (shear b v) := by
  obtain ⟨x,y⟩ := u
  obtain ⟨p,q⟩ := v
  exact (by decide : ∀ b x y p q, shear b (plusR (x,y) (p,q)) =
    plusR (shear b (x,y)) (shear b (p,q))) _ _ _ _ _

theorem reversible (charge : V) : symmetric (square charge) := by
  funext u v; apply propext
  change square charge v u ↔ square charge u v
  rw [square_law,square_law]
  constructor <;> intro h <;> rw [h,invol]

-- A change across a seam is specified by a difference, with no source end.
def slip (r : Rec) : Rel := fun u v => plusR u v = r

theorem slip_law (r u v : Rec) : slip r u v ↔ v = plusR u r := by
  obtain ⟨a,b⟩ := r
  obtain ⟨c,d⟩ := u
  obtain ⟨e,f⟩ := v
  exact (by decide : ∀ a b c d e f : Bool,
    plusR (c,d) (e,f) = (a,b) ↔ (e,f) = plusR (c,d) (a,b)) _ _ _ _ _ _

theorem slip_sym (r : Rec) : symmetric (slip r) := by
  funext u v; apply propext
  change plusR v u = r ↔ plusR u v = r
  simp only [plusR,Bool.xor_comm]

-- Products name paths from a chosen end. The underlying constraint is
-- independent of which end is used to list the letters.
def chain : List I → Rel
  | [] => fun u v => v = u
  | i::is => join (square (label i)) (chain is)

theorem chain_law (xs : List I) (u v : Rec) :
    chain xs u v ↔ v = parity.act (history xs) u := by
  induction xs generalizing u with
  | nil => rw [history, normal, sides.2.2,show (aa 0 == 1) = false by decide,shear_zero]; rfl
  | cons i is ih =>
    have h : ∀ j, (label j != 0) = code parity (against j) := by decide
    simp only [chain,join,ih,square_law,history,parity.compose,h]
    rw [commute parity parity (against i),← normal]
    simp

theorem flip_chain (xs : List I) : symmetric (chain xs) := by
  funext u v; apply propext
  change chain xs v u ↔ chain xs u v
  rw [chain_law,chain_law,normal,normal]
  constructor <;> intro h <;> rw [h,invol]

theorem append (xs ys : List I) : chain (xs ++ ys) = join (chain xs) (chain ys) := by
  induction xs with
  | nil => funext u v; simp [chain,join]
  | cons i is ih => simp only [List.cons_append,chain,ih,join_assoc]

theorem unoriented (xs : List I) : chain xs.reverse = chain xs := by
  induction xs with
  | nil => rfl
  | cons i is ih =>
    rw [List.reverse_cons,append,ih]
    have e : chain [i] = square (label i) := by funext u v; simp [chain,join]
    have hf : rev (chain (i::is)) = chain (i::is) := flip_chain _
    rw [chain,reflect,show rev (chain is) = _ from flip_chain is,
      show rev (square (label i)) = _ from reversible _] at hf
    rw [e]; exact hf

#print axioms reversible
#print axioms chain_law
#print axioms unoriented
end TwistStudy.Bond
