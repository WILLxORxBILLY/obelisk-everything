import Incidence

/-!
One realization of the 15 unsigned nonzero gaps. The two orientations
of an edge are the two states over its gap. All 30 oriented edges are
present. Genuine excludes loops, which are bookkeeping pairs only.
-/
namespace Oriented
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

abbrev Site := Fin 6
abbrev Edge := Site × Site
abbrev Genuine (x : Edge) := x.1 ≠ x.2
def rev (x : Edge) : Edge := (x.2,x.1)
def gap (x : Edge) := Six.edge x.1 x.2
abbrev Active (x y : Edge) := Six.incidence x.1 x.2 y.1 y.2 = true
def orient (s : Bool) (x : Edge) := if s then rev x else x

def directed : List Edge := (List.finRange 6).flatMap fun i =>
  ((List.finRange 6).filter fun j => i != j).map fun j => (i,j)

theorem edges : directed.length = 30 ∧ directed.Nodup ∧
    ∀ x : Edge, x ∈ directed ↔ Genuine x := by decide +kernel

theorem reverse_gap : ∀ x, gap (rev x) = gap x := by decide +kernel
theorem nonzero : ∀ x, gap x ≠ Six.zero ↔ Genuine x := by decide +kernel
theorem sign : ∀ x, rev (rev x) = x ∧ (rev x ≠ x ↔ Genuine x) := by decide +kernel

theorem two_orientations (g : Six.V) (h : g ≠ Six.zero) :
    ∃ x, Genuine x ∧ rev x ≠ x ∧ ∀ y, gap y = g ↔ y = x ∨ y = rev x := by
  obtain ⟨i,j,ne,rfl⟩ := Six.coverage g h
  refine ⟨(i,j),ne,(sign _).2.mpr ne,?_⟩
  rintro ⟨k,l⟩
  constructor
  · intro e
    rcases Six.same_edge i j k l ne e.symm with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact Or.inl rfl
    · exact Or.inr rfl
  · rintro (e|e)
    · rw [e]; rfl
    · rw [e,reverse_gap]; rfl

theorem activity (x y : Edge) : Active x y ↔ Six.B (gap x) (gap y) = true := by
  unfold gap
  rw [Six.shared]

theorem active_genuine : ∀ x y, Active x y → Genuine x ∧ Genuine y := by decide +kernel
theorem active_sym : ∀ x y, Active x y ↔ Active y x := by decide +kernel

-- A signed vertex relabelling reverses precisely the edges whose endpoint
-- signs differ. Right multiplication by (i,j) swaps those vertices and
-- places a minus at the input vertex j.
def act (σ : Site → Site) (p : Site → Bool) (x : Edge) :=
  orient (p x.1 ^^ p x.2) (σ x.1,σ x.2)
def negAt (c : Edge) (i : Site) : Bool := (c.1 != c.2) && (i == c.2)
def mul (x c : Edge) := act (Six.swap c.1 c.2) (negAt c) x
def R (c x : Edge) := mul x c

theorem silent : ∀ x y, Genuine x → ¬ Active x y → mul x y = x := by decide +kernel
theorem genuine_product : ∀ x y, Genuine (mul x y) ↔ Genuine x := by decide +kernel

theorem projected (c x : Edge) : gap (R c x) = Six.turn (gap c) (gap x) := by
  have forget : ∀ s y, gap (orient s y) = gap y := by decide
  unfold R mul act
  rw [forget]
  exact (Six.transposition _ _ _ _).symm

theorem active_sum (x y : Edge) (h : Active x y) : gap (mul x y) = Six.add (gap x) (gap y) := by
  have a := (activity y x).mp ((active_sym x y).mp h)
  have comm : ∀ u v, Six.add u v = Six.add v u := by decide
  change gap (R y x) = _
  rw [projected,Six.turn,a,comm]
  rfl

theorem concatenate : ∀ i j k : Site, i ≠ j → j ≠ k → i ≠ k →
    mul (i,j) (j,k) = (i,k) ∧ mul (i,j) (i,k) = (k,j) := by decide +kernel

theorem signed_concat : ∀ i j k : Site, i ≠ j → j ≠ k → i ≠ k → ∀ s t,
    mul (orient s (i,j)) (orient t (j,k)) = orient (s ^^ t) (i,k) := by decide +kernel

theorem reverse_inputs : ∀ x y, Active x y →
    mul (rev x) y = rev (mul x y) ∧ mul x (rev y) = rev (mul x y) ∧
    mul (rev x) (rev y) = mul x y := by decide +kernel

theorem reverse_order : ∀ x y, Active x y →
    mul y x = rev (mul x y) ∧ mul y x ≠ mul x y := by decide +kernel

theorem cyclic : ∀ x y, Active x y →
    Active y (mul x y) ∧ Active (mul x y) x ∧ mul y (mul x y) = x ∧ mul (mul x y) x = y :=
  by decide +kernel

theorem recover_left (x x' y : Edge) (a : Active x y) (b : Active x' y)
    (h : mul x y = mul x' y) : x = x' := by
  rw [← (cyclic _ _ a).2.2.1,h,(cyclic _ _ b).2.2.1]
theorem recover_right (x y y' : Edge) (a : Active x y) (b : Active x y')
    (h : mul x y = mul x y') : y = y' := by
  rw [← (cyclic _ _ a).2.2.2,h,(cyclic _ _ b).2.2.2]

theorem turn_inverse : ∀ c x, R (rev c) (R c x) = x ∧ R c (R (rev c) x) = x := by decide +kernel

theorem twice : ∀ c x, Active x c → R c (R c x) = rev x := by decide +kernel
theorem four : ∀ c x, R c (R c (R c (R c x))) = x := by decide +kernel

-- Reduce an arbitrary active pair to one triangle and two sign bits.
theorem triangle (x y : Edge) (h : Active x y) :
    ∃ i j k : Site, ∃ s t : Bool, i ≠ j ∧ j ≠ k ∧ i ≠ k ∧
       x = orient s (i,j) ∧ y = orient t (j,k) := by
  obtain ⟨a,b⟩ := x
  obtain ⟨c,d⟩ := y
  have pos : ∀ a b c d, Active (a,b) (c,d) → a ≠ b ∧ c ≠ d ∧
      ((b = c ∧ a ≠ d) ∨ (b = d ∧ a ≠ c) ∨ (a = c ∧ b ≠ d) ∨ (a = d ∧ b ≠ c)) :=
    by decide +kernel
  obtain ⟨ab,cd,k⟩ := pos a b c d h
  rcases k with ⟨rfl,n⟩|⟨rfl,n⟩|⟨rfl,n⟩|⟨rfl,n⟩
  · exact ⟨a,b,d,false,false,ab,cd,n,rfl,rfl⟩
  · exact ⟨a,b,c,false,true,ab,cd.symm,n,rfl,rfl⟩
  · exact ⟨b,a,d,true,false,ab.symm,cd,n,rfl,rfl⟩
  · exact ⟨b,a,c,true,true,ab.symm,cd.symm,n,rfl,rfl⟩

theorem act_orient (σ : Site → Site) (p : Site → Bool) (s : Bool) (i j : Site) :
    act σ p (orient s (i,j)) = orient (s ^^ p i ^^ p j) (σ i,σ j) := by
  cases s <;> cases hi : p i <;> cases hj : p j <;> simp [act,orient,rev,hi,hj]

theorem signed_relabel {σ : Site → Site} (inj : Function.Injective σ)
    (p : Site → Bool) (x y : Edge) (h : Active x y) :
    Active (act σ p x) (act σ p y) ∧
    act σ p (mul x y) = mul (act σ p x) (act σ p y) := by
  obtain ⟨i,j,k,s,t,ij,jk,ik,rfl,rfl⟩ := triangle x y h
  have a : σ i ≠ σ j := fun e => ij (inj e)
  have b : σ j ≠ σ k := fun e => jk (inj e)
  have c : σ i ≠ σ k := fun e => ik (inj e)
  have tri : ∀ i j k : Site, i ≠ j → j ≠ k → i ≠ k → ∀ s t,
      Active (orient s (i,j)) (orient t (j,k)) := by decide +kernel
  rw [signed_concat _ _ _ ij jk ik,act_orient,act_orient,act_orient,
    signed_concat _ _ _ a b c]
  refine ⟨tri _ _ _ a b c _ _,?_⟩
  have parity : ∀ s t a b c : Bool,
      (s ^^ t ^^ a ^^ c) = ((s ^^ a ^^ b) ^^ (t ^^ b ^^ c)) := by decide
  rw [parity s t (p i) (p j) (p k)]

theorem right_transport (c x y : Edge) (h : Active x y) :
    Active (R c x) (R c y) ∧ R c (mul x y) = mul (R c x) (R c y) := by
  have inj : ∀ i j, Function.Injective (Six.swap i j) := by
    unfold Function.Injective
    decide +kernel
  exact signed_relabel (inj c.1 c.2) (negAt c) x y h

theorem activity_preserved (c x y : Edge) : Active (R c x) (R c y) ↔ Active x y := by
  refine ⟨fun a => ?_,fun a => (right_transport c x y a).1⟩
  have e := (right_transport (rev c) _ _ a).1
  rwa [(turn_inverse c x).1,(turn_inverse c y).1] at e

theorem right_transport_total (c x y : Edge) (hx : Genuine x) :
    R c (mul x y) = mul (R c x) (R c y) := by
  by_cases h : Active x y
  · exact (right_transport c x y h).2
  · rw [silent _ _ hx h, silent (R c x) (R c y) ((genuine_product x c).mpr hx)
      (fun a => h ((activity_preserved c x y).mp a))]

end Oriented
#print axioms Oriented.edges
#print axioms Oriented.reverse_gap
#print axioms Oriented.nonzero
#print axioms Oriented.sign
#print axioms Oriented.two_orientations
#print axioms Oriented.activity
#print axioms Oriented.active_genuine
#print axioms Oriented.active_sym
#print axioms Oriented.silent
#print axioms Oriented.genuine_product
#print axioms Oriented.projected
#print axioms Oriented.active_sum
#print axioms Oriented.concatenate
#print axioms Oriented.signed_concat
#print axioms Oriented.reverse_inputs
#print axioms Oriented.reverse_order
#print axioms Oriented.cyclic
#print axioms Oriented.recover_left
#print axioms Oriented.recover_right
#print axioms Oriented.turn_inverse
#print axioms Oriented.twice
#print axioms Oriented.four
#print axioms Oriented.triangle
#print axioms Oriented.act_orient
#print axioms Oriented.signed_relabel
#print axioms Oriented.right_transport
#print axioms Oriented.activity_preserved
#print axioms Oriented.right_transport_total
