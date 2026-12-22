import FiveEditBoundary
open Finset
namespace QB.Space
open scoped Classical

/-- At j edits left, use a quadratic reserve. The fixed radius r is odd. -/
def reserve (r j : ℕ) (N D : ℤ) :=
  4*D ≤ ((j:ℤ)+1)*N - 4*(j:ℤ)^2 - 4*(r:ℤ) - 2

theorem descent (r j : ℕ) (jr : j+1 ≤ r) (N D d : ℤ)
    (sz : 12*(r:ℤ)+4 ≤ N) (even : ∃ w : ℤ, N = 2*w)
    (cost : reserve r (j+1) N D) (high : N+8 ≤ 6*d)
    (cut : d*(N+4-2*d) ≤ 8*D)
    (E : ℤ) (flip : 4*E = 4*D+N-4*d) : reserve r j N E := by
  unfold reserve at *
  push_cast at *
  have t : (j:ℤ)+1 ≤ r := by omega
  have l : 2*d > N-4*((j:ℤ)+1) := by
    by_contra! h
    have a : 0 ≤ d - 2 - 2*((j:ℤ)+1) := by omega
    have b : 0 ≤ N-4*((j:ℤ)+1)-2*d := by omega
    nlinarith only [t,cost,cut,mul_nonneg a b]
  obtain ⟨w,e⟩ := even
  have k : N-4*((j:ℤ)+1)+2 ≤ 2*d := by omega
  nlinarith only [cost,k,flip]

variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)
theorem decodeRadius (r n : ℕ) (small : n ≤ r)
    (sz : 12*(r:ℤ)+4 ≤ (Fintype.card V : ℤ))
    (even : ∃ w : ℤ, (Fintype.card V : ℤ) = 2*w)
    (zero : h A.z = 1) (hu : ∀ x, h x = 1 ∨ h x = -1)
    (cost : reserve r n (Fintype.card V) (triples (A.Bad h))) :
    ∃ g, g A.z = 1 ∧ (∀ x, g x = 1 ∨ g x = -1) ∧ A.Clean g ∧ dist h g ≤ n := by
  induction n generalizing h with
  | zero =>
    refine ⟨h,zero,hu,?_,by simp [dist]⟩
    intro x y
    rcases (A.reg h).1.2.2 x y with t|⟨t,_⟩
    · exact t
    have l := A.sparsity h hu x y t
    rw [A.six _ (A.reg h).1] at l
    unfold reserve at cost; simp at cost; omega
  | succ n ih =>
    by_cases cl : A.Clean h
    · exact ⟨h,zero,hu,cl,by simp [dist]; omega⟩
    obtain ⟨p,np,u⟩ := A.high h hu cl
    have v := descent r n small _ _ _ sz even cost u (A.cut h hu p np) _
      (A.turnCost h hu p np)
    have units (x : V) : turn h p x = 1 ∨ turn h p x = -1 := by
      have := hu x; unfold turn; split <;> omega
    obtain ⟨g,z,w,c,d⟩ := ih _ (by omega) (by simp [turn,np,zero]) units v
    refine ⟨g,z,w,c,?_⟩
    have k (x : V) : (if h x = g x then (0:ℤ) else 1) ≤
        (if turn h p x = g x then 0 else 1) + (if p = x then 1 else 0) := by
      unfold turn; split_ifs <;> grind
    have l := sum_le_sum (s := univ) (fun x _ => k x)
    simp only [sum_add_distrib,sum_ite_eq,mem_univ,ite_true] at l
    unfold dist at *
    push_cast
    omega

def threshold (q : ℤ) (k : ℕ) : ℤ := k*(q^2+2*q-8*((k:ℤ)-1))
def radius (k : ℕ) := 2*k-1
def Beyond (q : ℤ) (k : ℕ) := ∀ g, A.Base g q → 2*(k:ℤ)-3 < dist h g
def Optimal (q : ℤ) (k : ℕ) := ∃ g, A.Base g q ∧ dist h g = 2*(k:ℤ)-1 ∧ A.ExactEdits h g

theorem radiusSize (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q) :
    12*(radius k:ℤ)+4 ≤ q^2 ∧ 2*(radius k:ℤ)*q + 4*(radius k:ℤ)+4 ≤ q^2 := by
  have e : (radius k:ℤ) = 2*(k:ℤ)-1 := by unfold radius; omega
  rw [e]
  constructor
  · nlinarith [show (1:ℤ) ≤ k by omega]
  nlinarith only [mul_nonneg (show 0 ≤ q-4*(k:ℤ) by omega) (show 0 ≤ q+2 by omega)]

theorem radiusClose (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (zero : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 8*triples (A.Full h) ≤ threshold q k) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  have u := A.upper h hu zero q (by omega) size mass
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  obtain ⟨sz,sl⟩ := radiusSize q k pos big
  have e : (radius k:ℤ) = 2*(k:ℤ)-1 := by unfold radius; omega
  have cost : reserve (radius k) (radius k) (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size,e]
    rw [e] at sl
    unfold threshold at few
    nlinarith only [u,few,sl]
  rw [← size] at sz even
  obtain ⟨g,z,w,c,d⟩ := A.decodeRadius h (radius k) (radius k) le_rfl sz even zero hu cost
  rw [e] at d
  have a (x : V) : h x ≤ g x + 2*(if h x = g x then (0:ℤ) else 1) := by
    have := hu x; have := w x; split <;> omega
  have l := sum_le_sum (s := univ) (fun x _ => a x)
  rw [sum_add_distrib,←mul_sum,mass] at l
  unfold dist at d
  obtain ⟨p,m⟩ := A.cleanMass g z w c (by omega) q (by omega) size
  exact ⟨g,⟨z,w,p,m⟩,d⟩
end QB.Space
