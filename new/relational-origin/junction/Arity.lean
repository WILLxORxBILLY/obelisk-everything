import Std
namespace Arity
variable {S : Type} {R : Nat → S} {m n d k q : Nat}

def Step (R : Nat → S) := ∀ i j, R i = R j → R (i+1) = R (j+1)
def Reads (R : Nat → S) (q : Nat) := ∀ i d, 0 < d → R i = R (i+d) → q ∣ d
def Child (R : Nat → S) (k : Nat) :=
  ∀ i j, 0 < i → 0 < j → R (k*i) = R (k*j) → R i = R j
def Terminal (R : Nat → S) (k q : Nat) :=
  ∀ i d, 0 < i → 0 < d → R (k*i) = R (k*(i+d)) → q ∣ d

theorem advance (s : Step R) (a : R m = R (m+d)) (le : m ≤ n) :
    R n = R (n+d) := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le le
  clear le
  induction u with
  | zero => simpa using a
  | succ u ih =>
    rw [show m+u.succ=m+u+1 by omega,show m+u+1+d=m+u+d+1 by omega]
    exact s _ _ ih

theorem repeatGap (s : Step R) (e : R m = R (m+d)) (le : m ≤ n) (r : Nat) :
    R n = R (n+r*d) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have h := advance s e (show m ≤ n+r*d by omega)
    rw [Nat.succ_mul,← Nat.add_assoc]
    exact ih.trans h

theorem align (s : Step R) (hk : 0 < k) (e : R m = R (m+d)) :
    R (k*(m+1)) = R (k*(m+1+d/d.gcd k)) := by
  have h := repeatGap s e (Nat.le_trans (Nat.le_succ m) (Nat.le_mul_of_pos_left _ hk))
    (k/d.gcd k)
  have a : k/d.gcd k*d = k*(d/d.gcd k) := by
    calc
      _ = k/d.gcd k*(d.gcd k*(d/d.gcd k)) := by rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left d k)]
      _ = _ := by rw [← Nat.mul_assoc,Nat.div_mul_cancel (Nat.gcd_dvd_right d k)]
  rw [a,← Nat.mul_add] at h
  exact h

theorem terminalIff (s : Step R) (hk : 0 < k) :
    Terminal R k q ↔ ∀ i d, 0 < d → R i = R (i+d) → q ∣ d/d.gcd k := by
  constructor
  · intro t i d hd e
    have hp := Nat.gcd_pos_of_pos_left k hd
    exact t (i+1) _ (by omega) (Nat.div_pos (Nat.le_of_dvd hd (Nat.gcd_dvd_left d k)) hp)
      (align s hk e)
  · intro h i d _ hd e
    rw [Nat.mul_add] at e
    have f := h _ _ (Nat.mul_pos hk hd) e
    simpa [Nat.gcd_mul_right_left, Nat.mul_div_cancel_left _ hk] using f

theorem descent (s : Step R) (hk : 0 < k) (r : Reads R q) (child : Child R k)
    (g : 1 < q.gcd k) :
    ∀ d m, 0 < d → R m = R (m+d) → False := by
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    intro i hd e
    have a := r i d hd e
    have b := Nat.dvd_gcd (Nat.dvd_trans (Nat.gcd_dvd_left q k) a) (Nat.gcd_dvd_right q k)
    have p := Nat.gcd_pos_of_pos_left k hd
    have l := Nat.div_lt_self hd (Nat.lt_of_lt_of_le g (Nat.le_of_dvd p b))
    exact ih _ l (i+1) (Nat.div_pos (Nat.le_of_dvd hd (Nat.gcd_dvd_left d k)) p)
      (child _ _ (Nat.succ_pos i) (Nat.add_pos_left (Nat.succ_pos i) _) (align s hk e))

theorem distinct (s : Step R) (hk : 0 < k) (r : Reads R q) (child : Child R k)
    (g : 1 < q.gcd k) (e : R m = R n) : m = n := by
  rcases Nat.lt_trichotomy m n with a|a|a
  · exact False.elim (descent s hk r child g (n-m) m (by omega) (by rwa [show m+(n-m)=n by omega]))
  · exact a
  · exact False.elim (descent s hk r child g (m-n) n (by omega)
      (by rw [show n+(m-n)=m by omega]; exact e.symm))

theorem residueGap : m%q = (m+d)%q ↔ q ∣ d := by
  constructor
  · intro h
    have a := Nat.mod_add_div m q
    have b := Nat.mod_add_div (m+d) q
    rw [← h] at b
    have c : d = q*((m+d)/q)-q*(m/q) := by omega
    rw [c]
    exact Nat.dvd_sub (Nat.dvd_mul_right _ _) (Nat.dvd_mul_right _ _)
  · intro h
    rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd h,Nat.add_zero,Nat.mod_mod]

theorem coprime (g : q.Coprime k) : Child (fun i => i%q) k := by
  have aux : ∀ i j, i ≤ j → (k*i)%q = (k*j)%q → i%q = j%q := by
    intro i j le h
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le le
    rw [Nat.mul_add] at h
    exact residueGap.mpr (g.dvd_of_dvd_mul_left (residueGap.mp h))
  intro i j _ _ e
  exact (Nat.le_total i j).elim (fun l => aux i j l e) (fun l => (aux j i l e.symm).symm)

example : Child (fun i => i%2) 3 := coprime (by decide)
example (s : Step R) (r : Reads R 2) (c : Child R 6) (e : R m = R n) : m=n :=
  distinct s (by decide) r c (by decide) e

#print axioms terminalIff
#print axioms distinct
#print axioms residueGap
#print axioms coprime
end Arity
