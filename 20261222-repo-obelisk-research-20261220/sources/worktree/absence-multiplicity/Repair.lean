import Pattern
open Pattern Absence
namespace Repair
-- One erased entry. The old survivors are anonymous, as is the target.
abbrev Input (n : Nat) := {z : Bool × List Bool // z.2.length + 1 = n}
def full {n : Nat} (x : Input n) := x.val.1 :: x.val.2
def old {n : Nat} (x : Input n) := size x.val.2
def target {n : Nat} (x : Input n) := size (full x)
def record {Y : Type} {n : Nat} (f : Nat → Y) (x : Input n) := (old x, f (target x))
def proper {Y : Type} (n : Nat) (f : Nat → Y) :=
  ∀ k, k < n/2 → f k ≠ f (k+1)

theorem bounds {n : Nat} (x : Input n) :
    target x ≤ n/2 ∧ old x ≤ target x ∧ target x ≤ old x + 1 := by
  obtain ⟨⟨b,l⟩,e⟩ := x
  change l.length + 1 = n at e
  have z := complement l
  change size (b::l) ≤ n/2 ∧ size l ≤ size (b::l) ∧ size (b::l) ≤ size l + 1
  unfold size small ones at *
  cases b <;> simp <;> omega

theorem adjacent (n k : Nat) (h : k < n/2) :
    ∃ x y : Input n, old x = old y ∧ target x = k ∧ target y = k+1 := by
  let v := List.replicate k true ++ List.replicate (n-k-1) false
  have len : v.length + 1 = n := by simp [v]; omega
  refine ⟨⟨(false,v),len⟩,⟨(true,v),len⟩,rfl,?_⟩
  change size (false::v) = k ∧ size (true::v) = k+1
  have cnt : v.count true = k := by simp [v,List.count_replicate]
  simp [size,small,ones,cnt]
  omega

theorem exact {Y : Type} (n : Nat) (f : Nat → Y) :
    Rec (record f) (@target n) ↔ proper n f := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro good k hk clash
    obtain ⟨x,y,a,b,c⟩ := adjacent n k hk
    have eq := good x y (by simp [record,a,b,c,clash])
    omega
  · intro good x y eq
    have hx := bounds x
    have hy := bounds y
    simp only [record,Prod.mk.injEq] at eq
    by_cases e : target x = target y
    · exact e
    rcases (show target x + 1 = target y ∨ target y + 1 = target x by omega) with h|h
    · exact False.elim (good (target x) (by omega) (h.symm ▸ eq.2))
    · exact False.elim (good (target y) (by omega) (h.symm ▸ eq.2.symm))

def alternating (k : Nat) : Bool := decide (k % 2 = 1)
theorem works (n : Nat) : Rec (record alternating) (@target n) := by
  rw [exact]
  intro k _
  unfold alternating
  by_cases a : k%2 = 1
  · have b : (k+1)%2 ≠ 1 := by omega
    simp [a,b]
  · have b : (k+1)%2 = 1 := by omega
    simp [a,b]

theorem unique (n : Nat) (f : Nat → Bool) (good : Rec (record f) (@target n)) :
    ∀ k, k ≤ n/2 → f k = xor (f 0) (alternating k) := by
  have h := (exact n f).mp good
  have g := (exact n alternating).mp (works n)
  intro k
  induction k with
  | zero => simp [alternating]
  | succ k ih =>
    intro l
    have a := h k l
    have b := g k l
    have e := ih (by omega)
    revert e a b
    cases f 0 <;> cases f k <;> cases f (k+1) <;> cases alternating k <;>
      cases alternating (k+1) <;> decide

theorem no_bit (n : Nat) (h : 2 ≤ n) : ¬ Rec old (@target n) := by
  intro r
  obtain ⟨x,y,a,b,c⟩ := adjacent n 0 (by omega)
  have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp r x y a
  omega
end Repair
#print axioms Repair.exact
#print axioms Repair.works
#print axioms Repair.unique
#print axioms Repair.no_bit

namespace Repair
-- Keep the individual survivor slots, forgetting the answer labels.
-- A list and its simultaneous complement have exactly the same comparisons.
def aligned (v : List Bool) (w : List Bool) := v = w ∨ v = Pattern.flip w
def indexedOld {n : Nat} (x : Input n) := aligned x.val.2
def indexedTarget {n : Nat} (x : Input n) := aligned (full x)
def indexedRead {n : Nat} (f : Nat → Bool) (x : Input n) :=
  (indexedOld x,f (target x))
theorem aligned_eq (v w : List Bool) : aligned v = aligned w ↔ aligned v w := by
  constructor
  · intro h
    rw [h]
    exact Or.inl rfl
  · rintro (rfl|rfl)
    · rfl
    funext u
    apply propext
    have rev (x : List Bool) : Pattern.flip (Pattern.flip x) = x := by simp [Pattern.flip,List.map_map,Function.comp_def]
    have k : Pattern.flip w = u ↔ w = Pattern.flip u := by
      constructor
      · intro e; rw [← e,rev]
      · intro e; rw [e,rev]
    unfold aligned
    have j : Pattern.flip w = Pattern.flip u ↔ w = u := by
      constructor
      · intro e
        simpa only [rev] using congrArg Pattern.flip e
      · intro e; rw [e]
    rw [k,j,or_comm]

theorem indexed_odd (r : Nat) (pos : 0 < r) (f : Nat → Bool) :
    ¬ Rec (indexedRead f) (@indexedTarget (2*r+1)) := by
  let v := List.replicate r true ++ List.replicate r false
  have len : v.length = 2*r := by simp [v]; omega
  have cnt : v.count true = r := by simp [v,List.count_replicate]
  let a : Input (2*r+1) := ⟨(false,v),by change v.length + 1 = _; omega⟩
  let b : Input (2*r+1) := ⟨(true,v),by change v.length + 1 = _; omega⟩
  intro g
  have k : target a = target b := by
    change size (false::v) = size (true::v)
    simp [size,small,ones,len,cnt]; omega
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp g a b
    (by simp only [indexedRead,k];rfl)
  change aligned (false::v) = aligned (true::v) at e
  rw [aligned_eq] at e
  rcases e with bad|z
  · simp at bad
  have same : v = Pattern.flip v := (List.cons.inj z).2
  cases eq : v with
  | nil => rw [eq] at len; simp at len; omega
  | cons q l => rw [eq] at same; cases q <;> simp [Pattern.flip] at same
end Repair
namespace Repair
theorem even_size (l : List Bool) (r : Nat) (h : l.length = 2*r) :
    alternating (size l) = alternating (ones l) := by
  have a := complement l
  have b : size l % 2 = ones l % 2 := by unfold size small; omega
  simp only [alternating,b]

theorem indexed_even (r : Nat) :
    Rec (indexedRead alternating) (@indexedTarget (2*r)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨⟨a,v⟩,l⟩ ⟨⟨b,w⟩,m⟩ eq
  change v.length + 1 = 2*r at l
  change w.length + 1 = 2*r at m
  change (aligned v,alternating (size (a::v))) = (aligned w,alternating (size (b::w))) at eq
  change aligned (a::v) = aligned (b::w)
  rw [Prod.mk.injEq,aligned_eq,even_size (a::v) r l,even_size (b::w) r m] at eq
  rw [aligned_eq]
  obtain ⟨k,z⟩ := eq
  rcases k with rfl|e
  · left
    cases a <;> cases b <;> simp [alternating,ones] at z ⊢ <;> omega
  · right
    have count : ones v + ones w = w.length := by rw [e,complement]
    unfold ones at count
    cases a <;> cases b <;> simp [alternating,ones] at z <;> first | omega | simp [Pattern.flip,e]

end Repair
#print axioms Repair.indexed_even
#print axioms Repair.indexed_odd
namespace Repair
-- Recovering the entire indexed arrangement also recovers its anonymous size.
theorem forget (n : Nat) (f : Nat → Bool)
    (good : Rec (indexedRead f) (@indexedTarget n)) :
    Rec (record f) (@target n) := by
  rw [exact]
  intro k h clash
  let v := List.replicate k true ++ List.replicate (n-k-1) false
  have len : v.length + 1 = n := by simp [v]; omega
  let a : Input n := ⟨(false,v),len⟩
  let b : Input n := ⟨(true,v),len⟩
  have cnt : v.count true = k := by simp [v,List.count_replicate]
  have ta : target a = k := by
    change size (false::v) = k
    simp [size,small,ones,cnt]; omega
  have tb : target b = k+1 := by
    change size (true::v) = k+1
    simp [size,small,ones,cnt]; omega
  have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp good a b
    (by simp only [indexedRead,ta,tb,clash];rfl)
  have e := (aligned_eq (full a) (full b)).mp eq
  have perm : equivalent (full a) (full b) := by
    rcases e with i|i
    · exact Or.inl (by rw [i])
    · exact Or.inr (by rw [i])
  have z : target a = target b := congrArg Prod.snd ((orbit _ _).mp perm)
  omega
end Repair
#print axioms Repair.forget
