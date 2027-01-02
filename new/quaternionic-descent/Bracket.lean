import Std

namespace Bracket
-- Finite endpoint bookkeeping. The Hilbert space decomposition is in BRACKET.md.
inductive budget (m : Nat) : List Nat → List Nat → Prop where
  | nil : budget m [] []
  | cons {x y : Nat} {xs ys : List Nat} (h : m*y ≤ x) (b : budget m xs ys) :
      budget m (x::xs) (y::ys)

theorem accumulate (m : Nat) (l p : List Nat) (h : budget m l p) :
    m*p.sum ≤ l.sum := by
  induction h with
  | nil => simp
  | cons hab _ ih => simp only [List.sum_cons,Nat.mul_add]; exact Nat.add_le_add hab ih

theorem blind (N M F p : Nat) (l a : List Nat) (h : budget M l a)
    (hl : N = F+l.sum) (hp : p = F+a.sum) :
    M*(p-F) ≤ N-F := by
  rw [hp,hl,Nat.add_sub_cancel_left,Nat.add_sub_cancel_left]
  exact accumulate M l a h

theorem nine (h : 0 < N) (f : 3*N ≤ t) (b : 495*t ≤ 1023*N) : False := by omega

theorem meanCounts : [1+1,0+2,240+240,272+240,2+0,1+1,256+288,256+256] =
    [2,2,2*240,2*256,2,2,2*272,2*256] := by decide

-- 496*17 = 527*16 = 8432
def cut (N a c y : Nat) : Prop :=
  a+c ≤ N ∧ 8432*y ≤ 8432*a + 17*c + 16*(N-a-c)

theorem complexEB (N a c y : Nat) (h : cut N a c y)
    (f : 32*a ≤ N) (b : 2*c ≤ N) : 16864*y ≤ 559*N := by
  unfold cut at h
  omega

theorem realEB (N a c y : Nat) (h : cut N a c y)
    (f : 32*a ≤ N) (b : 2*c+32*a=N) : 272*y ≤ 9*N := by
  unfold cut at h
  omega

#print axioms blind
#print axioms nine
#print axioms meanCounts
#print axioms complexEB
#print axioms realEB
end Bracket
