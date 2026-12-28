import Mathlib

/-!
Five generators, each squaring to the same nontrivial involution, with
each pair commuting up to that involution. Centrality on these generators
follows from the square equations. The ambient group is unrestricted.
-/
set_option autoImplicit false
namespace Volume

abbrev I := Fin 5
abbrev Bits := I → Bool
def indices : List I := [0,1,2,3,4]
def full : Bits := fun _ => true

variable {G : Type*} [Group G] {g : I → G} {t : G}

structure Star (g : I → G) (t : G) : Prop where
  nt : t ≠ 1
  order : t^2 = 1
  sq : ∀ i, g i ^ 2 = t
  swap : ∀ i j, i ≠ j → g i * g j = t * (g j * g i)

def tag (t : G) (s : Bool) := if s then t else 1

/-- Ordered product on selected indices. -/
def word (g : I → G) (v : Bits) : List I → G
  | [] => 1
  | i :: l => if v i then g i * word g v l else word g v l

/-- Sign of moving generator k past this word. -/
def cross (k : I) (v : Bits) : List I → Bool
  | [] => false
  | i :: l => if v i then decide (k ≠ i) ^^ cross k v l else cross k v l

/-- Sign of the square, counting both crossings and individual squares. -/
def quad (v : Bits) : List I → Bool
  | [] => false
  | i :: l => if v i then cross i v l ^^ (true ^^ quad v l) else quad v l

def volume (g : I → G) := g 0 * g 1 * g 2 * g 3 * g 4

variable (h : Star g t)
include h

theorem central (i : I) : Commute t (g i) := by
  rw [← h.sq i]
  exact (Commute.refl _).pow_left 2

theorem tag_xor (a b : Bool) : tag t (a ^^ b) = tag t a * tag t b := by
  cases a <;> cases b <;> simp [tag,← pow_two,h.order]

theorem tag_commutes (a : Bool) (i : I) : Commute (g i) (tag t a) := by
  cases a
  · exact Commute.one_right _
  · exact (central h i).symm

theorem word_commutes (v : Bits) (l : List I) : Commute t (word g v l) := by
  induction l with
  | nil => exact Commute.one_right _
  | cons i l ih =>
    rw [word]
    split
    · exact (central h i).mul_right ih
    · exact ih

theorem crossing (k : I) (v : Bits) (l : List I) :
    g k * word g v l = tag t (cross k v l) * (word g v l * g k) := by
  induction l with
  | nil => simp [word,cross,tag]
  | cons i l ih =>
    have step : g k * g i = tag t (decide (k ≠ i)) * (g i * g k) := by
      by_cases e : k = i
      · simp [e,tag]
      · simpa [tag,e] using h.swap k i e
    rw [word,cross]
    split
    · rw [tag_xor h,← mul_assoc,step]
      simp only [mul_assoc]
      rw [ih,← mul_assoc (g i), (tag_commutes h _ i).eq,mul_assoc]
    · exact ih

theorem word_square (v : Bits) (l : List I) : word g v l ^ 2 = tag t (quad v l) := by
  induction l with
  | nil => simp [word,quad,tag]
  | cons i l ih =>
    rw [word,quad]
    split
    · let w := word g v l
      let r := tag t (cross i v l)
      calc
        (g i * w)^2 = (r * (w * g i)) * (g i * w) := by
          rw [pow_two]
          exact congrArg (· * (g i * w)) (crossing h i v l)
        _ = r * ((w * t) * w) := by
          rw [← h.sq i]
          simp only [pow_two,mul_assoc]
        _ = r * (t * w^2) := by
          rw [(word_commutes h v l).symm.eq,pow_two,mul_assoc t]
        _ = _ := by
          rw [tag_xor h,tag_xor h,← ih]
          rfl
    · exact ih

omit h in
theorem volume_word : volume g = word g full indices := by
  simp [volume,word,full,indices,mul_assoc]

theorem volume_square : volume g ^ 2 = t := by
  rw [volume_word,word_square h]
  rfl

theorem volume_central (k : I) : Commute (volume g) (g k) := by
  have vanishes : ∀ i : I, cross i full indices = false := by decide +kernel
  have eq := crossing h k full indices
  rw [vanishes,show tag t false = 1 from rfl,one_mul] at eq
  rw [volume_word]
  exact eq.symm

theorem volume_order : orderOf (volume g) = 4 := by
  apply orderOf_eq_prime_pow (p := 2) (n := 1)
  · change volume g ^ 2 ≠ 1
    rw [volume_square h]
    exact h.nt
  · change volume g ^ (2*2:ℕ) = 1
    rw [pow_mul,volume_square h,h.order]

theorem outside_signs : volume g ≠ 1 ∧ volume g ≠ t := by
  have sq := volume_square h
  constructor
  · intro e
    rw [e,one_pow] at sq
    exact h.nt sq.symm
  · intro e
    rw [e,h.order] at sq
    exact h.nt sq.symm

#print axioms crossing
#print axioms word_square
#print axioms volume_square
#print axioms volume_central
#print axioms volume_order
#print axioms outside_signs
end Volume
