import Obelisk
open ObeliskV6.Bridges
open Obelisk.Readings.ClosureMemory
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Bridges.CosetTransport.end_iff
def DualCount (f : E → E → E) :=
  ((List.finRange 8).filter (fun a => f a a == 0)).length

open ObeliskSearch
open CosetTransport
def edge (_ : Unit) (link : Bool) :=
  (if link then DualCount D else 8) ≠ (if link then DualCount H else 8)
theorem future_links (s t : Bool → Prop) :
    SameFuture edge s t ↔ (s true ↔ t true) := by
  have a : Irredundant edge := fun i j h => False.elim (h (Subsingleton.elim i j))
  have b : ∀ p, edge () p ↔ p = true := by unfold edge; decide +kernel
  rw [memory_iff a]
  simp [Hit,b]
#print axioms future_links

open QuaternionFourClass (tt univ)
open GluingRecovery (Matches)
theorem all_tables (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A) ∧
    ∀ A, Decorates (bulk t) tt i l A → Table A (prod t) ∧
    DualCount (prod t) = (if t then 2 else 6) := by
  refine ⟨⟨model t l,base t tt QuaternionDomainWall.tt_central rfl i l⟩,?_⟩
  intro A h
  have same : Matches (bulk t) (bulk t) := by
    have e : (fun a b c d => bulk t a b c d - bulk t a b c d) = GluingRecovery.zero := by
      funext a b c d
      simp [GluingRecovery.zero]
    unfold Matches
    rw [e]; exact GluingRecovery.flat univ
  obtain ⟨v,r⟩ := reduce_all same tt QuaternionDomainWall.tt_central rfl i l A h
  exact ⟨table_of v r, (by decide +kernel : ∀ b, DualCount (prod b) =
    (if b then 2 else 6)) t⟩
#print axioms all_tables

-- Returning through a dual really uses an inverse in the guarded product.
-- Removing the matching constraint still leaves eight ways to close, even
-- though requiring the two lines to be identical changes the answer.
def inverse (t : Bool) (a : E) := prod t a (prod t a a)
def pairedCount (t : Bool) :=
  ((List.finRange 8).filter (fun a => prod t a (inverse t a) == 0)).length
theorem dual_line : ∀ t a, prod t a (inverse t a) = 0 ∧
    prod t (inverse t a) a = 0 ∧ ∀ b, prod t a b = 0 ↔ inverse t a = b := by
  decide +kernel
theorem guarded_dual (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A) ∧
    ∀ A, Decorates (bulk t) tt i l A →
      Table A (prod t) ∧ pairedCount t = 8 ∧ DualCount (prod t) = (if t then 2 else 6) := by
  obtain ⟨h,r⟩ := all_tables t i l
  exact ⟨h,fun A ha => ⟨(r A ha).1,(by decide +kernel : ∀ b, pairedCount b = 8) t,(r A ha).2⟩⟩
#print axioms dual_line
#print axioms guarded_dual

-- The identity summand is always present. All four return arrows
-- are needed to specify the unweighted stabilizer average in this chart.
open QuaternionClass (Q mul)
theorem stabilizer : (∀ g, site false g = false ↔ ∃ n, g = powI n) ∧
    (∀ p g, site p g = p ↔ site false g = false) ∧
    (∀ a b, powI a = powI b → a = b) ∧
    (∀ t e a, factor t e 0 a = 0 ∧ factor t e a 0 = 0) :=
  ⟨cosets.2.2,by decide +kernel,by decide +kernel,by decide +kernel⟩
#print axioms stabilizer

-- Check the complete set of power indices which the unit-object helper
-- can pass on a same-source block. No preferred generator in the gate.
def countReturns (p : Bool) :=
  ((List.finRange 8).filter fun g => site p g == p).length
theorem paired_reference :
    (∀ p, countReturns p = 4) ∧
    (∀ t g a, factor t false g a = 0) ∧
    (∀ i l, (∃ A, Decorates (bulk true) tt i l A) ∧
      ∀ A, Decorates (bulk true) tt i l A → Table A (prod true) ∧
        DualCount (prod true) = 2) :=
  ⟨by decide +kernel,by decide +kernel,fun i l => all_tables true i l⟩
#print axioms paired_reference

-- Guarded multiplier of an induced composite is the product of the
-- component multipliers (additive exponents modulo four).
theorem tensor_multiplier :
    (∀ t e f a b, factor t (e ^^ f) a b % 4 =
        (factor t e a b + factor t f a b) % 4) ∧
    (∀ g h a : Q, mul g a = mul h a ↔ g = h) ∧
    (∀ t l p e g a, B t l (p ^^ e) g a % 4 =
        (B t l p g a + factor t e g a) % 4) :=
  ⟨by decide +kernel,by decide +kernel,multiplier⟩
#print axioms tensor_multiplier

-- The diagonal action is honest in both charts. Both odd powers
-- stabilize both sites and are exchanged by quaternion conjugation.
def fourth (q : Q) := mul (mul q q) q
theorem axis_guard :
    (∀ t g h, factor t false g h = 0) ∧
    (∀ n p, site p (powI n) = p) ∧
    (∀ g n, mul (mul g (powI n)) (fourth g) =
      if site false g then fourth (powI n) else powI n) ∧
    (∀ n m, mul (powI n) (powI m) = powI (n+m)) :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel⟩
#print axioms axis_guard

-- The central element is squared rotation. Its action reads the parity
-- of the rotation coordinate, even on exchange simples.
def rotParity (a : E) := a.val % 2
theorem grades :
    (∀ t a s, phase t a s 4 % 4 = 2 * rotParity a) ∧
    (∀ t a b, rotParity (prod t a b) = (rotParity a + rotParity b) % 2 ∧
      shift (prod t a b) = (shift a ^^ shift b)) ∧
    (∀ t g e, factor t e g 4 = 0 ∧ factor t e 4 g = 0) ∧
    (∀ g, mul 4 g = mul g 4 ∧ site false 4 = false) :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel⟩
#print axioms grades

theorem guarded (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk false) tt i l A ∧ Table A D ∧ DualCount D = 6) ∧
    (∃ A, Decorates (bulk true) tt i l A ∧ Table A H ∧ DualCount H = 2) := by
  obtain ⟨⟨A,a⟩,f⟩ := all_tables false i l
  obtain ⟨⟨B,b⟩,g⟩ := all_tables true i l
  exact ⟨⟨A,a,f A a⟩,⟨B,b,g B b⟩⟩
#print axioms guarded

-- M ↦ r M fixes the rotation subgroup. This is an actual permutation
-- preserving the entire product, in both of the guarded tables.
def relab (a : E) : E :=
  ⟨((a.val + a.val / 4) % 4 + 4 * (a.val / 4)) % 8,Nat.mod_lt _ (by decide)⟩
theorem relabelling :
    (∀ t a b, relab (prod t a b) = prod t (relab a) (relab b)) ∧
    (∀ a, shift (relab a) = shift a ∧
       rotParity (relab a) = (rotParity a + (shift a).toNat) % 2 ∧
       relab (relab (relab (relab a))) = a) :=
  ⟨by decide +kernel,by decide +kernel⟩
theorem guarded_relabelling (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A) ∧
    ∀ A, Decorates (bulk t) tt i l A → Table A (prod t) ∧
      ∀ a b, relab (prod t a b) = prod t (relab a) (relab b) :=
  ⟨(all_tables t i l).1, fun A h => ⟨((all_tables t i l).2 A h).1,relabelling.1 t⟩⟩
#print axioms relabelling
#print axioms guarded_relabelling

-- The crossing grade is a two-point shear orbit even with the
-- full label moved by an order-four symmetry.
theorem exchange_orbit (a : E) (ha : shift a = true) :
    rotParity (relab a) ≠ rotParity a ∧
    rotParity (relab (relab a)) = rotParity a := by
  exact (by decide +kernel : ∀ b : E, shift b = true →
    rotParity (relab b) ≠ rotParity b ∧
    rotParity (relab (relab b)) = rotParity b) a ha
#print axioms exchange_orbit
theorem guarded_orbit (t : Bool) (i : Fin 4) (l : Fin 3) :
    ∃ A, Decorates (bulk t) tt i l A ∧ Table A (prod t) ∧
    ∀ a : E, shift a = true → rotParity (relab a) ≠ rotParity a := by
  obtain ⟨⟨A,h⟩,p⟩ := guarded_relabelling t i l
  exact ⟨A,h,(p A h).1,fun a ha => (exchange_orbit a ha).1⟩
#print axioms guarded_orbit

-- Both signs from the guarded product grade: parity times exchange,
-- and exchange times exchange. The latter is relabelling fixed.
def marked (a b : E) := (rotParity a == 1) && shift b
def off (a b : E) := shift a && shift b
theorem pair_choices : ∀ a b,
    off (relab a) (relab b) = off a b ∧
    marked (relab a) (relab b) = (marked a b ^^ off a b) := by decide +kernel
theorem on_product : ∀ t a b c,
    off (prod t a b) c = (off a c ^^ off b c) ∧
    off c (prod t a b) = (off c a ^^ off c b) ∧
    marked (prod t a b) c = (marked a c ^^ marked b c) ∧
    marked c (prod t a b) = (marked c a ^^ marked c b) := by decide +kernel
#print axioms pair_choices
#print axioms on_product

-- Simultaneous change of exchange generator flips both odd grades.
-- Their difference survives and is exactly invariant.
def relativeGrade (a b : E) := decide (rotParity a ≠ rotParity b)
theorem neutral_pair : ∀ a b, shift a = true → shift b = true →
    relativeGrade (relab a) (relab b) = relativeGrade a b := by decide +kernel
theorem guarded_pair (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A ∧ Table A (prod t)) ∧
    (∀ a b, shift a = true → shift b = true →
    relativeGrade (relab a) (relab b) = relativeGrade a b) := by
  obtain ⟨A,h,g,_⟩ := guarded_orbit t i l
  exact ⟨⟨A,h,g⟩,neutral_pair⟩
#print axioms neutral_pair
#print axioms guarded_pair

-- Across two uses a common change of generator cancels on the relative
-- grade. An independent shift on just one exchange input reverses it.
theorem local_change : ∀ a b, shift a = true → shift b = true →
    relativeGrade (relab a) b = !relativeGrade a b := by decide +kernel
theorem differential (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A ∧ Table A (prod t)) ∧
    ∀ a b, shift a = true → shift b = true →
    relativeGrade (relab a) (relab b) ≠ relativeGrade (relab a) b := by
  obtain ⟨p,g⟩ := guarded_pair t i l
  refine ⟨p,?_⟩
  intro a b x y
  rw [g a b x y,local_change a b x y]
  cases relativeGrade a b <;> decide +kernel
#print axioms local_change
#print axioms differential

-- The squared return is quadratic in the guarded count at each lift.
def cupWeight (t : Bool) (l : Bool) : Int :=
  let m : Int := DualCount (prod t)
  if l then 4-m else m

def clickWeight (t : Bool) :=
  (cupWeight t false ^ 2 + cupWeight t true ^ 2) / 2

theorem guarded_click (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A) ∧
    (∀ A, Decorates (bulk t) tt i l A → Table A (prod t) ∧
      clickWeight t = if t then 4 else 20) := by
  obtain ⟨p,q⟩ := all_tables t i l
  refine ⟨p,fun A h => ⟨(q A h).1,?_⟩⟩
  unfold clickWeight cupWeight
  rw [(q A h).2]
  cases t <;> decide +kernel
#print axioms guarded_click

-- Even a common, fixed, known transport record is allowed to be read.
-- Verify the involution grade and the order-four changes which fix the
-- sampled torsor while multiplying both exchange parities by the same bit.
theorem guarded_classical (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A ∧ Table A (prod t)) ∧
    (∀ a b, shift a = true → shift b = true →
       relativeGrade (relab a) (relab b) = relativeGrade a b) ∧
    (∀ a b, shift (prod t a b) = (shift a ^^ shift b)) := by
  exact ⟨(guarded_pair t i l).1,neutral_pair,
    (by decide +kernel : ∀ u a b, shift (prod u a b) = (shift a ^^ shift b)) t⟩
#print axioms guarded_classical
