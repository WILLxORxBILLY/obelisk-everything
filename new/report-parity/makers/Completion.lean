import Triad

/-!
Complete each active table in the specified class of signed XOR products.
The two extra states are the central signs. Only active products are
embedded. The silent action in Triad is not identified with group multiplication.
-/
namespace Triad.Completion
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
open M

local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

abbrev W := Bool × Bool
abbrev E := Bool × W
abbrev Offset := W → W → Bool
def O : W := (false,false)
def encode : M → W
  | X => (true,false)
  | Y => (false,true)
  | Z => (true,true)
def label : W → M
  | (true,false) => X
  | (false,true) => Y
  | (true,true) => Z
  | (false,false) => X
def add (u v : W) : W := (u.1 ^^ v.1,u.2 ^^ v.2)
def B (u v : W) := (u.1 && v.2) ^^ (u.2 && v.1)
def embed (x : V) : E := (x.1,encode x.2)
def central (s : Bool) : E := (s,O)
def one := central false
def minus := central true

def offset (t : Table) (u v : W) : Bool :=
  if u = O ∨ v = O then false
  else if u = v then axisBit t (label u)
  else bit t (label u) (label v)

def product (b : Offset) (x y : E) : E :=
  (x.1 ^^ y.1 ^^ b x.2 y.2,add x.2 y.2)
def prod (t : Table) := product (offset t)
def inv (t : Table) (x : E) : E := (x.1 ^^ offset t x.2 x.2,x.2)
def squareBit (t : Table) (u : W) : Bool := offset t u u
def Cocycle (b : Offset) : Prop :=
  ∀ u v w, (b u v ^^ b (add u v) w) = (b v w ^^ b u (add v w))

theorem labels : (∀ m, label (encode m) = m ∧ encode m ≠ O) ∧
    (∀ u : W, u ≠ O → encode (label u) = u) ∧
    (∀ i j, i ≠ j → add (encode i) (encode j) = encode (third i j)) := by decide +kernel

theorem injective : Function.Injective embed := by unfold Function.Injective; decide +kernel

theorem image (x : E) : (∃ u : V, embed u = x) ↔ x.2 ≠ O := by
  constructor
  · rintro ⟨u,rfl⟩
    exact (labels.1 u.2).2
  · intro h
    exact ⟨(x.1,label x.2),Prod.ext rfl (labels.2.1 x.2 h)⟩

theorem active_embed : ∀ t x y, Active x y →
    prod t (embed x) (embed y) = embed (mul t x y) := by decide +kernel

theorem silent_outside : ∀ t x y, ¬ Active x y →
    (prod t (embed x) (embed y)).2 = O ∧ prod t (embed x) (embed y) ≠ embed (mul t x y) :=
  by decide +kernel

theorem normalized : ∀ t u, offset t O u = false ∧ offset t u O = false := by decide +kernel
theorem bilinear : ∀ t u v w,
    offset t (add u v) w = (offset t u w ^^ offset t v w) ∧
    offset t u (add v w) = (offset t u v ^^ offset t u w) := by decide +kernel

theorem cocycle : ∀ t, Cocycle (offset t) := by unfold Cocycle; decide +kernel
theorem identity : ∀ t x, prod t one x = x ∧ prod t x one = x := by decide +kernel
theorem inverse : ∀ t x, prod t (inv t x) x = one ∧ prod t x (inv t x) = one := by decide +kernel
theorem square : ∀ t x, prod t x x = central (squareBit t x.2) := by decide +kernel
theorem lift_square : ∀ t x,
    prod t (embed x) (embed x) = central (axisBit t x.2) := by decide +kernel
theorem polar : ∀ t u v, squareBit t (add u v) =
    (squareBit t u ^^ squareBit t v ^^ B u v) := by decide +kernel

theorem exchange : ∀ t x y, prod t x y = prod t (central (B x.2 y.2)) (prod t y x) :=
  by decide +kernel
theorem commutator : ∀ t x y,
    prod t (prod t (prod t x y) (inv t x)) (inv t y) = central (B x.2 y.2) := by decide +kernel
theorem center_exact : ∀ t x, (∀ y, prod t x y = prod t y x) ↔ x = one ∨ x = minus :=
  by decide +kernel
theorem distinct : one ≠ minus := by decide

theorem square_table : ∀ t, (∀ i, squareBit t (encode i) = true) ↔ Uniform t := by decide +kernel

theorem square_as_turn : ∀ t c x, Active x c →
    prod t (embed x) (prod t (embed c) (embed c)) = embed (R t c (R t c x)) :=
  by decide +kernel

-- Equivalence is stated for an arbitrary offset b, without assuming bilinearity.
def Assoc (b : Offset) : Prop :=
  ∀ x y z, product b (product b x y) z = product b x (product b y z)
def Unit (b : Offset) : Prop :=
  ∀ x, product b one x = x ∧ product b x one = x
def Agrees (t : Table) (b : Offset) : Prop :=
  ∀ x y, Active x y → product b (embed x) (embed y) = embed (mul t x y)

theorem assoc_iff (b : Offset) : Assoc b ↔ Cocycle b := by
  constructor
  · intro h u v w
    have e := congrArg Prod.fst (h (false,u) (false,v) (false,w))
    simpa only [product,Bool.false_xor,Bool.xor_false] using e
  · intro h x y z
    have e : ∀ a b c d e f g : Bool, (d ^^ e) = (f ^^ g) →
        (a ^^ b ^^ d ^^ c ^^ e) = (a ^^ (b ^^ c ^^ f) ^^ g) := by decide
    exact Prod.ext (e _ _ _ _ _ _ _ (h x.2 y.2 z.2))
      ((show ∀ u v w, add (add u v) w = add u (add v w) by decide) x.2 y.2 z.2)

theorem associative (t : Table) (x y z : E) :
    prod t (prod t x y) z = prod t x (prod t y z) :=
  (assoc_iff _).mpr (cocycle t) x y z

theorem unit_normalized {b : Offset} (h : Unit b) (u : W) :
    b O u = false ∧ b u O = false := by
  obtain ⟨l,r⟩ := h (false,u)
  exact ⟨by simpa [product,one,central] using congrArg Prod.fst l,
         by simpa [product,one,central] using congrArg Prod.fst r⟩

theorem active_forced {t : Table} {b : Offset} (h : Agrees t b) (i j : M) (ne : i ≠ j) :
    b (encode i) (encode j) = bit t i j := by
  have e := congrArg Prod.fst (h (false,i) (false,j) ne)
  simpa [product,embed,mul,Active,ne] using e

-- The cocycle on (j,i,i) forces the missing square from any other j.
theorem diagonal_forced {t : Table} {b : Offset} (a : Assoc b) (u : Unit b) (h : Agrees t b)
    (i j : M) (ne : j ≠ i) :
    b (encode i) (encode i) = (bit t j i ^^ bit t (third j i) i) := by
  have e := (assoc_iff b).mp a (encode j) (encode i) (encode i)
  have q : third j i ≠ i := (show ∀ m n, m ≠ n → third m n ≠ n by decide) j i ne
  rw [labels.2.2 j i ne,show add (encode i) (encode i) = O from
      (show ∀ v, add v v = O by decide) _,(unit_normalized u _).2,Bool.xor_false,
      active_forced h j i ne,active_forced h _ _ q] at e
  exact e.symm

theorem unique {t : Table} {b : Offset} (a : Assoc b) (u : Unit b) (h : Agrees t b) :
    b = offset t := by
  funext x y
  by_cases hx : x = O
  · subst x
    exact (unit_normalized u y).1.trans (normalized t y).1.symm
  by_cases hy : y = O
  · subst y
    exact (unit_normalized u x).2.trans (normalized t x).2.symm
  have a' : Assoc (offset t) := (assoc_iff _).mpr (cocycle t)
  have u' : Unit (offset t) := identity t
  have h' : Agrees t (offset t) := active_embed t
  rw [← labels.2.1 x hx,← labels.2.1 y hy]
  by_cases eq : label x = label y
  · rw [eq]
    have ne : cycle (label y) ≠ label y := (show ∀ i, cycle i ≠ i by decide) _
    exact (diagonal_forced a u h _ _ ne).trans (diagonal_forced a' u' h' _ _ ne).symm
  · exact (active_forced h _ _ eq).trans (active_forced h' _ _ eq).symm

theorem completion_iff (t : Table) (b : Offset) :
    (Assoc b ∧ Unit b ∧ Agrees t b) ↔ b = offset t := by
  constructor
  · rintro ⟨a,u,h⟩
    exact unique a u h
  · rintro rfl
    exact ⟨(assoc_iff _).mpr (cocycle t),identity t,active_embed t⟩

-- Explicit group presentations, independent of the sign chosen for each generator.
def rep (m : M) := embed (false,m)
def neg (x : E) : E := (!x.1,x.2)
def eight (t : Table) (a b : E) : List E :=
  [one,minus,a,neg a,b,neg b,prod t a b,neg (prod t a b)]

theorem normal_forms : ∀ t i j, i ≠ j →
    (eight t (rep i) (rep j)).Nodup ∧ ∀ g, g ∈ eight t (rep i) (rep j) := by decide +kernel

theorem sign_action : ∀ t x, prod t minus x = neg x ∧ prod t x minus = neg x := by decide +kernel

theorem quaternion : ∀ t, Uniform t →
    let i := rep X
    let j := rep Y
    let k := prod t i j
    prod t i i = minus ∧ prod t j j = minus ∧ prod t k k = minus ∧
    prod t j i = neg k ∧ prod t j k = i ∧ prod t k i = j ∧
    prod t k j = neg i ∧ prod t i k = neg j := by decide +kernel

theorem dihedral : ∀ t, ¬ Uniform t →
    let r := rep (exceptional t)
    let f := rep (cycle (exceptional t))
    prod t r r = minus ∧ prod t minus minus = one ∧ prod t f f = one ∧
    prod t (prod t f r) f = inv t r ∧
    (eight t r f).Nodup ∧ ∀ g, g ∈ eight t r f := by decide +kernel

end Triad.Completion
#print axioms Triad.Completion.labels
#print axioms Triad.Completion.injective
#print axioms Triad.Completion.image
#print axioms Triad.Completion.active_embed
#print axioms Triad.Completion.silent_outside
#print axioms Triad.Completion.normalized
#print axioms Triad.Completion.bilinear
#print axioms Triad.Completion.cocycle
#print axioms Triad.Completion.identity
#print axioms Triad.Completion.inverse
#print axioms Triad.Completion.square
#print axioms Triad.Completion.lift_square
#print axioms Triad.Completion.polar
#print axioms Triad.Completion.exchange
#print axioms Triad.Completion.commutator
#print axioms Triad.Completion.center_exact
#print axioms Triad.Completion.distinct
#print axioms Triad.Completion.square_table
#print axioms Triad.Completion.square_as_turn
#print axioms Triad.Completion.assoc_iff
#print axioms Triad.Completion.associative
#print axioms Triad.Completion.unit_normalized
#print axioms Triad.Completion.active_forced
#print axioms Triad.Completion.diagonal_forced
#print axioms Triad.Completion.unique
#print axioms Triad.Completion.completion_iff
#print axioms Triad.Completion.normal_forms
#print axioms Triad.Completion.sign_action
#print axioms Triad.Completion.quaternion
#print axioms Triad.Completion.dihedral
