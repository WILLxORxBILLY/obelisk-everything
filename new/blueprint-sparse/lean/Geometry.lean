import Init
namespace Sparse
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
/- Low nibble x and high nibble y. Every pattern, including the zero
   difference, has a unique representative. -/
abbrev V := Fin 256
def add (u v : V) : V :=
  ⟨u.val ^^^ v.val, Nat.xor_lt_two_pow (n:=8) u.isLt v.isLt⟩
def bit (u : V) (k : Nat) := u.val.testBit k
def dot (u v : V) :=
  (bit u 0 && bit v 4) ^^ (bit u 1 && bit v 5) ^^
  (bit u 2 && bit v 6) ^^ (bit u 3 && bit v 7)
def q (u : V) := dot u u
def B (u v : V) := dot u v ^^ dot v u
def turn (a z : V) : V := if B a z then add a z else z
theorem bit_add (u v : V) (k : Nat) :
    bit (add u v) k = (bit u k ^^ bit v k) := Nat.testBit_xor _ _ _
theorem add_comm (u v : V) : add u v = add v u :=
  Fin.ext (Nat.xor_comm _ _)
theorem cancel (u v : V) : add u (add u v) = v := by
  apply Fin.ext
  simp only [add,← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
theorem cancel' (u v : V) : add (add u v) v = u := by
  rw [add_comm,add_comm u v,cancel]
theorem add_self (u : V) : add u u = 0 := Fin.ext (Nat.xor_self _)
theorem injective (a : V) {b c : V} (e : add a b = add a c) : b=c := by
  simpa only [cancel] using congrArg (add a) e
theorem regroup (a b c d : Bool) :
    (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) :=
  (by decide : ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d))) a b c d
theorem reorder (a b c d e f g h : Bool) :
    (a ^^ b ^^ (c ^^ d) ^^ (e ^^ f) ^^ (g ^^ h)) =
    (a ^^ c ^^ e ^^ g ^^ (b ^^ d ^^ f ^^ h)) := by
  rw [regroup a b,regroup (a ^^ c),regroup (a ^^ c ^^ e)]
theorem dot_left (u v w : V) : dot (add u v) w = (dot u w ^^ dot v w) := by
  have d : ∀ a b c : Bool, ((a ^^ b) && c) = ((a && c) ^^ (b && c)) := by decide
  simp only [dot,bit_add,d,reorder]
theorem dot_right (u v w : V) : dot u (add v w) = (dot u v ^^ dot u w) := by
  have d : ∀ a b c : Bool, (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by decide
  simp only [dot,bit_add,d,reorder]
theorem sym (u v : V) : B u v = B v u := Bool.xor_comm _ _
theorem alt (u : V) : B u u = false := by simp [B]
theorem linear (u v w : V) : B (add u v) w = (B u w ^^ B v w) := by
  simp only [B,dot_left,dot_right]
  exact regroup _ _ _ _
theorem linear' (u v w : V) : B u (add v w) = (B u v ^^ B u w) := by
  rw [sym,linear,sym v u,sym w u]
theorem polar (u v : V) : q (add u v) = (q u ^^ q v ^^ B u v) := by
  simp only [q,dot_left,dot_right,B]
  have h : ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ d ^^ (c ^^ b)) := by decide
  exact h _ _ _ _
theorem test (u : V) (k : Fin 8) :
    ∃ w, B u w = bit u k.val := by
  have h : k.val=0 ∨ k.val=1 ∨ k.val=2 ∨ k.val=3 ∨
           k.val=4 ∨ k.val=5 ∨ k.val=6 ∨ k.val=7 := by omega
  rcases h with h|h|h|h|h|h|h|h
  · exact ⟨⟨2^4,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^5,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^6,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^7,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^0,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^1,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^2,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
  · exact ⟨⟨2^3,by decide⟩,by rw [h]; simp only [B,dot,bit,Nat.testBit_two_pow]; simp⟩
theorem distinct {u v : V} (ne : u ≠ v) : ∃ w, B u w ≠ B v w := by
  by_cases h : ∃ w, B u w ≠ B v w
  · exact h
  exfalso
  apply ne
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro k
  by_cases hk : k<8
  · obtain ⟨w,hw⟩ := test (add u v) ⟨k,hk⟩
    have e : B u w = B v w := by apply Decidable.byContradiction; exact fun p => h ⟨w,p⟩
    rw [linear,bit_add,e] at hw
    change bit u k = bit v k
    have h' : (bit u k ^^ bit v k) = false := by simpa using hw.symm
    cases a : bit u k <;> cases b : bit v k <;> simp_all
  · have h' := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (show 8 ≤ k by omega)
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le u.isLt h'),
        Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le v.isLt h')]
theorem undo (a z : V) : turn a (turn a z) = z := by
  cases h : B a z <;> simp [turn,h,linear',alt,cancel]
theorem delta (a z : V) :
    add (turn a z) z = if B a z then a else 0 := by
  cases h : B a z <;> simp [turn,h,cancel',add_self]
theorem preserve {a : V} (ha : q a = true) (z : V) :
    q (turn a z) = q z := by
  cases h : B a z <;> simp [turn,h,polar,ha]
theorem hit_exists {a : V} (ha : q a = true) : ∃ w, B a w = true := by
  have ne : a ≠ 0 := by intro e; rw [e] at ha; contradiction
  obtain ⟨w,h⟩ := distinct ne
  have z : B 0 w = false := by simp [B,dot,bit]
  exact ⟨w,by cases e : B a w <;> simp_all⟩

#print axioms polar
#print axioms test
#print axioms distinct
#print axioms undo
#print axioms delta
#print axioms preserve
#print axioms hit_exists
end Sparse
