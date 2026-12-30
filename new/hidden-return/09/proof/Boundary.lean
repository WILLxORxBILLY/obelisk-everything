import OneWait
namespace Boundary
open OneWait

-- Globally sign-symmetric triples. Fix C positive and pair with complements.
def mass (p q r s : Rat) (a b : Bool) : Rat :=
  if a then (if b then p else q) else (if b then r else s)

theorem swap (p q r s : Rat)
    (eq : p+q-r-s = p-q+r-s) (a b : Bool) :
    mass p q r s a b = mass p q r s b a := by
  have h : q=r := by grind
  cases a <;> cases b <;> simp [mass,h]

-- At a cut i after the source, splice into column j+1.
theorem splice {S T : Type} (a : Nat → S) (b : Nat → T) (ok : S → T → Prop)
    (step : ∀ t, ok (a t) (b (t+1))) (i j : Nat)
    (hit : a i = a j ∨ b (i+1) = b (j+1)) : ok (a j) (b (i+1)) := by
  rcases hit with e|e
  · rw [← e];exact step i
  · rw [e];exact step j

-- Reversal of a whole edge alternates the two consecutive columns.
theorem alternate {S : Type} (a b : S) (ok : S → S → Prop)
    (edge : ok a b) (sym : ∀ u v, ok u v → ok v u) (i : Nat) :
    ok (if i%2=0 then a else b) (if (i+1)%2=0 then a else b) := by
  split <;> split <;> first | omega | exact edge | exact sym a b edge

-- Row incidence. Upward excess is the only possible slack.
theorem slack (l r h b s : Rat) (pin : h=b) (row : h-b=l+s-r)
    (pos : 0 ≤ s) : l ≤ r ∧ (s=0 → l=r) := by grind

theorem forceDown (u v l r s : Rat) (diff : u+v=l+r+s)
    (net : u-v=l+s-r) : v=r ∧ u=l+s := by grind

-- x reads membership in a class; h reads membership in a union.
theorem route {A : Type} (tag : A → Nat) (w : A → A) (h g : A → Prop)
    (frozen : ∀ x, tag (w x)=tag x)
    (next : ∀ x, h x ↔ g (w x)) (x : A) (k : Nat) :
    h x ∧ tag x=k ↔ g (w x) ∧ tag (w x)=k := by rw [frozen,← next]

-- Each pair of permutations returns its particular initial point.
def it {S : Type} (a : S → S) (x : S) : Nat → S
| 0 => x
| n+1 => a (it a x n)

theorem repeatAt {S : Type} (a : S → S) (x : S) (p : Nat)
    (ret : it a x p=x) (k : Nat) : it a x (k*p)=x := by
  have ap : ∀ i j, it a x (i+j)=it a (it a x i) j := by
    intro i j
    induction j with
    | zero => rfl
    | succ j ih => rw [Nat.add_succ,it,ih,it]
  induction k with
  | zero => simp [it]
  | succ k ih => rw [Nat.succ_mul,ap,ih,ret]

theorem collision {S : Type} (a b : S → S) (x : S) (p q : Nat)
    (rx : it a x p=x) (ry : it a (b x) q=b x) :
    b (it a x (Nat.lcm p q)) = it a (b x) (Nat.lcm p q) := by
  have u : it a x (Nat.lcm p q)=x := by
    obtain ⟨k,e⟩ := Nat.dvd_lcm_left p q
    rw [e,Nat.mul_comm,repeatAt a x p rx]
  have v : it a (b x) (Nat.lcm p q)=b x := by
    obtain ⟨k,e⟩ := Nat.dvd_lcm_right p q
    rw [e,Nat.mul_comm,repeatAt a (b x) q ry]
  rw [u,v]

-- If the first informative coefficient has one integer root,
-- a stronger modulus confines any possible collision to its residue.
theorem liftCongruence (a b k root e : Int) (nz : a ≠ 0)
    (zero : b+a*root=0) (hit : a*e ∣ b+a*k) : e ∣ k-root := by
  obtain ⟨j,h⟩ := hit
  exact ⟨j, Int.eq_of_mul_eq_mul_left nz (by grind)⟩

#print axioms swap
#print axioms splice
#print axioms alternate
#print axioms slack
#print axioms forceDown
#print axioms route
#print axioms repeatAt
#print axioms collision
#print axioms liftCongruence
end Boundary
