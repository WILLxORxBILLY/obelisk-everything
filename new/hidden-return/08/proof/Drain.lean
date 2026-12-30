import Flow
namespace Drain
open Cutoff OneWait

-- Twice the tangent score plus the outside mass at scale p.
def credit (a : Triple) (p : Rat) := 2 * score a p + (1-a.t)*p*p

structure Law (a b : Triple) (z j u v : Rat) : Prop where
  exit : 0 ≤ z
  enter : 0 ≤ j
  cap : j ≤ 1-a.t
  first : 0 ≤ u
  second : v ≤ j
  mass : b.t = a.t-z+j
  x : b.x = 2*(a.x-z)+u
  y : b.y = 4*(a.y-z)+v

theorem identity {a b z j u v} (h : Law a b z j u v) (p : Rat) :
    credit a (2*p) - credit b p - z*p*p =
    2*z*(p-1)*(3*p-1) + 3*p*p*(1-a.t-j) + 2*p*p*(j-v) +
    2*(p-1)*(p+1)*j + 4*p*u := by
  unfold credit score
  rw [h.mass,h.x,h.y]
  grind

theorem charge {a b z j u v} (h : Law a b z j u v)
    (p : Rat) (hp : 1 ≤ p) : credit b p + z*p*p ≤ credit a (2*p) := by
  have h0 : 0 ≤ p := by grind
  have h1 : 0 ≤ p-1 := by grind
  have h2 := Rat.mul_nonneg h0 h0
  have e := Rat.mul_nonneg (Rat.mul_nonneg h.exit h1) (show 0 ≤ 3*p-1 by grind)
  have f := Rat.mul_nonneg h2 (show 0 ≤ 1-a.t-j by have := h.cap; grind)
  have g := Rat.mul_nonneg h2 (show 0 ≤ j-v by have := h.second; grind)
  have i := Rat.mul_nonneg (Rat.mul_nonneg h1 (show 0 ≤ p+1 by grind)) h.enter
  have l := Rat.mul_nonneg h0 h.first
  have := identity h p
  grind

structure Track where
  a : Nat → Triple
  z : Nat → Rat
  j : Nat → Rat
  u : Nat → Rat
  v : Nat → Rat
  law : ∀ i, Law (a i) (a (i+1)) (z i) (j i) (u i) (v i)
  endTest : ∀ i, 0 ≤ score (a i) 1
  guard : ∀ i, 2*(a i).x+(a i).t-z i ≤ 2*(a i).t

theorem future (d : Track) (i n : Nat) : 0 ≤ credit (d.a i) (scale n) := by
  induction n generalizing i with
  | zero =>
    have a := d.endTest i
    have b := (d.law i).cap
    have c := (d.law i).enter
    rw [scale]; unfold credit; grind
  | succ n ih =>
    rw [scale]
    have a := charge (d.law i) (scale n) (scale_ge n)
    have b := ih (i+1)
    have r : 0 ≤ scale n := by have := scale_ge n; grind
    have := Rat.mul_nonneg (Rat.mul_nonneg (d.law i).exit r) r
    grind

theorem early (d : Track) (i n : Nat) (init : d.a i = code (n+1)) : d.z i = 0 := by
  have a := charge (d.law i) (scale n) (scale_ge n)
  have b := future d (i+1) n
  have e : credit (d.a i) (2*scale n) = 0 := by
    rw [init,← scale]; unfold credit; rw [exact_score,code_t]; grind
  rw [e] at a
  have c := (d.law i).exit
  by_cases x : d.z i = 0
  · exact x
  · have pos : 0 < scale n := by have := scale_ge n; grind
    have := Rat.mul_pos (Rat.mul_pos (show 0 < d.z i by grind) pos) pos
    grind

theorem empty (d : Track) (i : Nat) (init : d.a i = code 0)
    (cap : d.z i ≤ 1) : d.z i = 1 := by
  have h := d.guard i
  rw [init,code] at h
  simp only at h
  grind

theorem descend (d : Track) (i n : Nat) (init : d.a i = code (n+1))
    (hx : d.u i ≤ d.j i) (hy : 0 ≤ d.v i) : d.a (i+1) = code n := by
  have z := early d i n init
  obtain ⟨_,j,c,x,y,m,s,t⟩ := d.law i
  rw [init,code_t] at c
  rw [init,code_t] at m
  rw [init,code] at s t
  simp only at s t
  have aux : ∀ a b : Triple, a.t=b.t → a.x=b.x → a.y=b.y → a=b := by
    intro a b; cases a; cases b; simp; grind
  apply aux
  · rw [code_t]; grind
  · grind
  · grind

#print axioms identity
#print axioms charge
#print axioms future
#print axioms early
#print axioms empty
#print axioms descend
end Drain
