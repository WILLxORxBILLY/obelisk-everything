import Std
set_option autoImplicit false
namespace Offers18

def offset (n : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => offset n j + n j

theorem mono (n : Nat → Nat) (i j : Nat) (h : i ≤ j) : offset n i ≤ offset n j := by
  induction j with
  | zero => have : i = 0 := by omega
            exact this ▸ Nat.le_refl _
  | succ j ih =>
    by_cases w : i ≤ j
    · exact Nat.le_trans (ih w) (Nat.le_add_right _ (n j))
    · have e : i = j+1 := by omega
      rw [e]
      exact Nat.le_refl _

theorem lt (n : Nat → Nat) {i j x : Nat} (h : i < j) (v : x < n i) :
    offset n i + x < offset n j :=
  Nat.lt_of_lt_of_le (Nat.add_lt_add_left v _) (mono n (i+1) j h)

theorem unique (n : Nat → Nat) {i j x y : Nat}
    (u : x < n i) (v : y < n j) (eq : offset n i + x = offset n j + y) :
    i = j ∧ x = y := by
  have e : i = j := by
    by_cases a : i < j
    · have := lt n a u
      omega
    by_cases b : j < i
    · have := lt n b v
      omega
    omega
  subst j
  exact ⟨rfl, Nat.add_left_cancel eq⟩

theorem decode (n : Nat → Nat) (r code : Nat) (h : code < offset n r) :
    ∃ j x, j < r ∧ x < n j ∧ offset n j + x = code := by
  induction r with
  | zero => simp [offset] at h
  | succ r ih =>
    by_cases l : code < offset n r
    · obtain ⟨j,x,hj,hx,w⟩ := ih l
      exact ⟨j,x,by omega,hx,w⟩
    · rw [offset] at h
      exact ⟨r,code - offset n r,by omega,by omega,by omega⟩

-- A fixed successor and a recovered letter determine the actual predecessor.
theorem invert {X : Type} (f : Nat → X → X) (h : ∀ a x, f a (f a x) = x)
    (n : Nat → Nat) (a b i j : Nat) (x y : X)
    (u : i < n a) (v : j < n b)
    (he : offset n a + i = offset n b + j) (hs : f a x = f b y) :
    a = b ∧ x = y ∧ i = j := by
  obtain ⟨rfl,rfl⟩ := unique n u v he
  have e := congrArg (f a) hs
  rw [h,h] at e
  exact ⟨rfl,e,rfl⟩

theorem bits : 5*8*9*9*3*4*4*7 = 1088640 ∧ 2^20 < 1088640 ∧ 1088640 ≤ 2^21 := by decide
#print axioms mono
#print axioms lt
#print axioms unique
#print axioms decode
#print axioms invert
#print axioms bits
end Offers18
