import OneWait
namespace Frequency
open OneWait

def bit (a b : Nat) : Int := if b ≤ a then 1 else 0

theorem carry (a b c d : Nat) (ha : a < d) (hb : b < d) (_hc : c ≤ d) :
    let x := if a+c < d then a+c else a+c-d
    let y := if b+c < d then b+c else b+c-d
    bit x y - bit a b = bit (b+c) d - bit (a+c) d := by
  simp only [bit]; grind

theorem variance (w r : Nat → Rat) (q : Rat) (n : Nat) :
    total w (fun i => (r i-q)*(r i-q)) n =
    total w (fun i => r i*r i) n - 2*q*total w r n + q*q*total w (fun _ => 1) n := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih => simp only [total]; grind

theorem rigidity (w r : Nat → Rat) (q : Rat) (n : Nat)
    (pos : ∀ i, i<n → 0 < w i)
    (zero : total w (fun i => (r i-q)*(r i-q)) n ≤ 0) :
    ∀ i, i<n → r i=q := by
  induction n with
  | zero => intro i _; omega
  | succ n ih =>
    rw [total] at zero
    have hn := pos n (by omega)
    have sq : 0 ≤ (r n-q)*(r n-q) := by
      by_cases h : 0 ≤ r n-q
      · exact Rat.mul_nonneg h h
      · have := Rat.mul_nonneg (show 0 ≤ q-r n by grind) (show 0 ≤ q-r n by grind)
        grind
    have g := Rat.mul_nonneg (show 0 ≤ w n by grind) sq
    have prior := ih (fun i h => pos i (by omega)) (by grind)
    have all : ∀ k, k≤n → total w (fun i => (r i-q)*(r i-q)) k = 0 := by
      intro k; induction k with
      | zero => intro; rfl
      | succ k hk =>
        intro hi
        rw [total,prior k (by omega),hk (by omega)]
        grind
    have := all n (by omega)
    intro i hi
    by_cases less : i<n
    · exact prior i less
    have eq : i=n := by omega
    subst i
    by_cases a : r n=q
    · exact a
    · have b := Rat.mul_pos hn (show 0 < (r n-q)*(r n-q) by
        by_cases h : r n<q
        · have e : 0 < q-r n := by grind
          have := Rat.mul_pos e e
          grind
        · have e : 0 < r n-q := by grind
          exact Rat.mul_pos e e)
      grind

theorem synchronized (w r : Nat → Rat) (q : Rat) (n : Nat)
    (pos : ∀ i, i<n → 0 < w i) (mass : total w (fun _ => 1) n = 1)
    (first : total w r n = q) (second : total w (fun i => r i*r i) n = q*q) :
    ∀ i, i<n → r i=q := by
  apply rigidity w r q n pos
  rw [variance,first,second,mass]
  grind

#print axioms carry
#print axioms variance
#print axioms rigidity
#print axioms synchronized
end Frequency
