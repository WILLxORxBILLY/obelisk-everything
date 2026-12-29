import Std

/- On words alone, one nonzero displacement value is exactly a multiplicative
   difference of answers. No cardinality, XOR realizability or time axiom. -/
namespace Half
set_option autoImplicit false
variable {A : Type} {v : List A → Bool} {s : List A}
def Reciprocal (v : List A → Bool) := ∀ x y, v (x ++ y) = v (y ++ x)
def Silent (v : List A → Bool) := ∀ x, v (x ++ x) = false
def bit (v : List A → Bool) (s x : List A) := v (x ++ s) ^^ v x

def Thin (v : List A → Bool) (s : List A) :=
  (∃ x, bit v s x = true) ∧
  ∀ x, ∃ b : Bool, ∀ t, (v (x ++ s ++ t) ^^ v (x ++ t)) = (b && bit v s t)

def Character (v : List A → Bool) (s : List A) :=
  bit v s [] = true ∧ ∀ x t, bit v s (x ++ t) = (bit v s x && bit v s t)

theorem rotate (r : Reciprocal v) (x t : List A) :
    (v (x ++ s ++ t) ^^ v (x ++ t)) = bit v s (t ++ x) := by
  unfold bit
  rw [r (x ++ s) t,r x t,List.append_assoc]

theorem equivalence (r : Reciprocal v) : Thin v s ↔ Character v s := by
  constructor
  · rintro ⟨⟨a,ha⟩,h⟩
    have e : bit v s [] = true := by
      obtain ⟨b,hb⟩ := h a
      have k := hb []
      rw [rotate r, List.nil_append, ha] at k
      exact (Bool.and_eq_true _ _ |>.mp k.symm).2
    refine ⟨e,?_⟩
    intro x t
    obtain ⟨b,hb⟩ := h t
    have k := hb []
    rw [rotate r,List.nil_append,e,Bool.and_true] at k
    rw [← rotate r, hb x, k, Bool.and_comm]
  · rintro ⟨e,h⟩
    exact ⟨⟨[],e⟩,fun x => ⟨bit v s x,fun t => by rw [rotate r,h,Bool.and_comm]⟩⟩

theorem central (r : Reciprocal v) (h : Thin v s) (x t : List A) :
    v (x ++ s ++ t) = v (s ++ x ++ t) := by
  have f := ((equivalence r).mp h).2
  have k := rotate (s:=s) r x t
  rw [f, Bool.and_comm, ← f] at k
  unfold bit at k
  rw [List.append_assoc s, r s]
  exact Bool.xor_left_inj.mp k

theorem undo (r : Reciprocal v) (q : Silent v) (h : Thin v s) (x t : List A) :
    v (x ++ s ++ s ++ t) = v (x ++ t) := by
  obtain ⟨e,f⟩ := (equivalence r).mp h
  have b : bit v s s = true := by
    have z : v [] = false := q []
    simpa [bit,z,q s] using e
  have k := f (t ++ x) s
  rw [b,Bool.and_true] at k
  unfold bit at k
  have d : v (t ++ x ++ s ++ s) = v (t ++ x) := by
    rw [Bool.xor_comm (v (t ++ x ++ s))] at k
    exact Bool.xor_left_inj.mp k
  rw [r _ t, r x t]
  simpa only [List.append_assoc] using d

theorem disappears (r : Reciprocal v) (h : Thin v s) (x : List A)
    (hx : bit v s x = false) (u t : List A) :
    v (x ++ u ++ s ++ t) = v (x ++ u ++ t) := by
  have f := ((equivalence r).mp h).2
  have k := rotate (s:=s) r (x ++ u) t
  rw [f,f,hx,Bool.false_and,Bool.and_false] at k
  exact Bool.xor_left_inj.mp (k.trans (Bool.xor_self _).symm)

#print axioms equivalence
#print axioms central
#print axioms undo
#print axioms disappears
end Half
