-- Cost of storing a deterministic Boolean supplement before learning the surviving parity.
namespace Cut
def Adequate (f : Bool → Bool → Bool) :=
 (∀ a, f a false ≠ f a true) ∧ (∀ b, f false b ≠ f true b)

theorem xorOnly (f : Bool → Bool → Bool) (h : Adequate f) (a b : Bool) :
    f a b = ((a ^^ b) ^^ f false false) := by
  obtain ⟨g,k⟩ := h
  have := g false
  have := g true
  have := k false
  have := k true
  have neg : ∀ x y : Bool, x ≠ y → y = !x := by decide
  have r := neg _ _ (g false)
  have s := neg _ _ (k false)
  have t := neg _ _ (k true)
  cases a <;> cases b <;> simp [r,s,t]

theorem readout (a b : Bool) :
    ((a ^^ b) ^^ a) = b ∧ ((a ^^ b) ^^ b) = a := by
  cases a <;> cases b <;> decide

-- One cell of the sharp independent mass charge, with arbitrary overlap.
theorem mass (base x y : Int)
    (p : 0 ≤ base) (q : 0 ≤ base+x) (r : 0 ≤ base+y) (s : 0 ≤ base+x+y) :
    max 0 (-x) + max 0 (-y) ≤ base := by omega

-- Diagonal echo in binary arithmetic, with a = hit(v,x), b = hit(v,y),
-- c = hit(x,y). Initial v coefficient b, return coefficient b XOR a*(c XOR ab).
theorem echo (a b c : Bool) :
  (b ^^ (b ^^ (a && (c ^^ (a && b))))) = ((a && c) ^^ (a && b)) := by
  cases a <;> cases b <;> cases c <;> decide
#print axioms xorOnly
#print axioms readout
#print axioms mass
#print axioms echo
end Cut

namespace Route
-- Source hits a,b and destination hits p,q. Edge g is the physical pairing.
def raw (a b p q c g : Bool) :=
 q ^^ (b && g) ^^ (p && (c ^^ (a && b)))
theorem balance (a b p q c g : Bool) :
 raw a b p q c g ^^ raw false b false q false g =
 ((p && c) ^^ (p && (a && b))) := by decide +revert

abbrev pass (a p g : Bool) := ((a && (g ^^ p)) = p)
theorem miss (a p g : Bool) (h : pass a p g) : p = true → a = true := by
  revert h; decide +revert
theorem localSound (a b p q c g : Bool) (hb : pass b q g)
    (ha : pass a p g) (balanceA : a = p) (balanceB : b = q) :
    raw a b p q c g = raw p q p q c false := by
  revert hb ha balanceA balanceB; decide +revert
#print axioms balance
#print axioms miss
#print axioms localSound
end Route

namespace Walls
-- Three marginal inequalities and the two bounds in C.
theorem repair (s u v l r x Q : Nat) (a : s ≤ u) (b : u ≤ v)
 (c : u ≤ l) (d : v ≤ r) (e : v ≤ x) (f : l+r+x ≤ Q) :
 s ≤ Q/3 ∧ l+r+x+u ≤ 4*Q/3 := by omega
#print axioms repair
end Walls

namespace Route
variable {ι : Type} (xs : List ι) (f : ι → ι)
def weight (x : ι → Bool) (l : List ι) := (l.map (fun i => (x i).toNat)).sum
theorem mono (x y : ι → Bool) (h : ∀ i ∈ xs, y i = true → x i = true) :
 weight y xs ≤ weight x xs := by
 induction xs with
 | nil => exact Nat.le_refl _
 | cons a l ih =>
   have h₀ := h a (by simp)
   have h₁ := ih (fun i hi => h i (by simp [hi]))
   have h₂ : (y a).toNat ≤ (x a).toNat := by
     cases hy : y a
     · exact Nat.zero_le _
     · rw [h₀ hy]
       exact Nat.le_refl _
   simpa [weight] using Nat.add_le_add h₂ h₁

theorem tight (x y : ι → Bool) (h : ∀ i ∈ xs, y i = true → x i = true)
 (e : weight x xs = weight y xs) : ∀ i ∈ xs, x i = y i := by
 induction xs with
 | nil => simp
 | cons a l ih =>
   have h₀ := h a (by simp)
   have hl : ∀ i ∈ l, y i = true → x i = true := fun i hi => h i (by simp [hi])
   have h₁ := mono l x y hl
   have eq : (x a).toNat + weight x l = (y a).toNat + weight y l := by
     simpa [weight] using e
   have ha : x a = y a := by
     cases hx : x a <;> cases hy : y a <;> simp_all [Bool.toNat] <;> omega
   rw [ha] at eq
   have r := ih hl (Nat.add_left_cancel eq)
   intro i hi
   rcases List.mem_cons.mp hi with h'|h'
   · exact h' ▸ ha
   · exact r i h'

theorem totalPerm {l r : List Nat} (h : l.Perm r) : l.sum = r.sum := by
 induction h with
 | nil => rfl
 | cons a _ ih => simp [ih]
 | swap a b t => simp [Nat.add_left_comm]
 | trans _ _ h₁ h₂ => exact h₁.trans h₂

theorem matched (perm : (xs.map f).Perm xs) (g x : ι → Bool)
 (h : ∀ i ∈ xs, pass (x i) (x (f i)) (g i)) :
 ∀ i ∈ xs, x i = x (f i) := by
 apply tight xs x (fun i => x (f i)) (fun i hi => miss _ _ _ (h i hi))
 have e := totalPerm (perm.map (fun i => (x i).toNat))
 simpa [weight, Function.comp_def] using e.symm

-- Independence of the delivered residents converts the two vector equalities
-- into the coordinate hypotheses ha and hb. No order of xs is assumed.
theorem bank (perm : (xs.map f).Perm xs) (g x y : ι → Bool) (c : Bool)
 (ha : ∀ i ∈ xs, pass (x i) (x (f i)) (g i))
 (hb : ∀ i ∈ xs, pass (y i) (y (f i)) (g i)) :
 ∀ i ∈ xs, raw (x i) (y i) (x (f i)) (y (f i)) c (g i) =
            raw (x (f i)) (y (f i)) (x (f i)) (y (f i)) c false :=
 fun i hi => localSound _ _ _ _ _ _ (hb i hi) (ha i hi)
   (matched xs f perm g x ha i hi) (matched xs f perm g y hb i hi)
#print axioms bank
end Route
