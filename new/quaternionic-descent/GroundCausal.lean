import Std

namespace GroundCausal

/- Two colors occur at every observed world up to depth n.
   This needs only equality of support, no measure on the worlds. -/
variable {X Y : Type}

def sameSupport (f : Y → X → Bool) (n : Nat) (xs ys : List X) : Prop :=
  ∀ tests : List Y, tests.length ≤ n →
    ((∃ x ∈ xs, ∀ t ∈ tests, f t x = true) ↔ (∃ y ∈ ys, ∀ t ∈ tests, f t y = true))

theorem restrict (f : Y → X → Bool) (t : Y) (n : Nat) (xs ys : List X)
    (h : sameSupport f (n+1) xs ys) :
    sameSupport f n (xs.filter (f t)) (ys.filter (f t)) := by
  intro tests small
  have e := h (t::tests) (by simp; omega)
  simp only [List.mem_filter]
  constructor
  · rintro ⟨x,⟨hx,ht⟩,htests⟩
    obtain ⟨y,hy,hs⟩ := e.mp ⟨x,hx,by simp [ht]; exact htests⟩
    exact ⟨y,⟨hy,hs t (by simp)⟩,fun i hi => hs i (by simp [hi])⟩
  · rintro ⟨x,⟨hx,ht⟩,htests⟩
    obtain ⟨y,hy,hs⟩ := e.mpr ⟨x,hx,by simp [ht]; exact htests⟩
    exact ⟨y,⟨hy,hs t (by simp)⟩,fun i hi => hs i (by simp [hi])⟩

theorem lengthSplit (p q : X → Bool) (neg : ∀ x, q x = !(p x))
    (xs : List X) : (xs.filter p).length + (xs.filter q).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases e : p x <;> simp [neg x,e] <;> omega

theorem trade (f : Y → X → Bool) (separates : ∀ x y, x ≠ y → ∃ p, f p x = true ∧ f p y = false)
    (flip : ∀ p, ∃ q, ∀ x, f q x = !(f p x))
    (n : Nat) (xs ys : List X) (occupied : ∃ x, x ∈ xs)
    (disjoint : ∀ x ∈ xs, x ∉ ys) (h : sameSupport f n xs ys) :
    2^n ≤ xs.length ∧ 2^n ≤ ys.length := by
  obtain ⟨x,hx⟩ := occupied
  obtain ⟨y,hy,_⟩ := (h [] (by simp)).mp ⟨x,hx,by simp⟩
  induction n generalizing xs ys x y with
  | zero =>
    have left := List.length_pos_of_mem hx
    have right := List.length_pos_of_mem hy
    simp only [Nat.pow_zero]
    omega
  | succ n ih =>
    have pair : x ≠ y := fun eq => disjoint x hx (eq.symm ▸ hy)
    obtain ⟨p,px,py⟩ := separates x y pair
    obtain ⟨q,neg⟩ := flip p
    have step (t : Y) (occ : ∃ z, z ∈ xs.filter (f t)) :
        2^n ≤ (xs.filter (f t)).length ∧ 2^n ≤ (ys.filter (f t)).length := by
      obtain ⟨z,hz⟩ := occ
      have r := restrict f t n xs ys h
      obtain ⟨w,hw,_⟩ := (r [] (by simp)).mp ⟨z,hz,by simp⟩
      have sep : ∀ u ∈ xs.filter (f t), u ∉ ys.filter (f t) := by
        intro u hu hv
        exact disjoint u (List.mem_filter.mp hu).1 (List.mem_filter.mp hv).1
      exact ih _ _ sep r z hz w hw (by simp)
    have l := step p ⟨x,List.mem_filter.mpr ⟨hx,px⟩⟩
    have qy : y ∈ ys.filter (f q) := List.mem_filter.mpr ⟨hy,by simp [neg,py]⟩
    obtain ⟨u,hu,_⟩ := ((restrict f q n xs ys h) [] (by simp)).mpr ⟨y,qy,by simp⟩
    have r := step q ⟨u,hu⟩
    have a := lengthSplit _ _ neg xs
    have b := lengthSplit _ _ neg ys
    rw [Nat.pow_succ]
    omega

-- Swapping the first cross-component block flips the correct answer,
-- leaving every terminal function of local records unchanged.
theorem paired (read : X → Bool) (label : X → Bool) (x y : X)
    (same : read x = read y) (opp : label x = !(label y)) :
    (if read x = label x then 1 else 0) + (if read y = label y then 1 else 0) = 1 := by
  rw [same,opp]
  cases read y <;> cases label y <;> decide

-- The shuffle cancellation uses the first letter of a word.
theorem firstLetter (a : X) (l r : List X) :
    (a :: l).reverse ++ r = l.reverse ++ (a :: r) := by simp

-- Counting only nonempty changes in a right-action orbit.
theorem common (state : X → Y → Bool) (ctl : Type) (atSite : ctl → Y → Prop)
    (before after : X) (changed : ∃ i, state before i ≠ state after i)
    (locality : ∀ a i, ¬atSite a i → state before i = state after i) :
    ∃ i, ∀ a, atSite a i := by
  obtain ⟨i,diff⟩ := changed
  exact ⟨i,fun a => Classical.byContradiction (fun h => diff (locality a i h))⟩

#print axioms trade
#print axioms paired
#print axioms firstLetter
#print axioms common
end GroundCausal
