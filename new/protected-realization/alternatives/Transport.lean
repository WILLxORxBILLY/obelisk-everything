import Std
namespace Transport
theorem aggregate (z x r : Nat) (hz : z ≤ 4*50) (hx : x ≤ 4*50)
    (hr : r ≤ 4*1) : z+x ≤ 400 ∧ r+x ≤ 204 := by omega
theorem extremum :
    51+3*50+4*50=401 ∧ 4*50=200 ∧
    2*(103+25)=256 ∧ 205+51=256 ∧ 206+50=256 := by decide
theorem support (r : Nat) (h : 256*9951 ≤ 10000*(256-r)) : r ≤ 1 := by omega
theorem pigeonhole (a b c d e f g h : Nat)
    (fails : 401 ≤ a+b+c+d+e+f+g+h) :
    51 ≤ a ∨ 51 ≤ b ∨ 51 ≤ c ∨ 51 ≤ d ∨ 51 ≤ e ∨ 51 ≤ f ∨ 51 ≤ g ∨ 51 ≤ h := by omega
end Transport
#print axioms Transport.aggregate
#print axioms Transport.extremum
#print axioms Transport.support
#print axioms Transport.pigeonhole

namespace Transport
-- The two histograms are ordered 0000, 0001, 0010, 0011.
structure ZBlock where
  zz : Nat
  zo : Nat
  oz : Nat
  oo : Nat
def ZBlock.size (b : ZBlock) := b.zz + b.zo + b.oz + b.oo
def ZBlock.f (b : ZBlock) := 350 + b.zo + b.oo
def ZBlock.g (b : ZBlock) := 200 + b.zo + b.oz
def ZBlock.score {α : Type} (b : ZBlock) (s : Nat → Nat → α) := s b.zz b.oo
theorem sameSummary {α : Type} (s : Nat → Nat → α) :
    let a : ZBlock := ⟨205, 0, 1, 50⟩
    let b : ZBlock := ⟨205, 1, 0, 50⟩
    a.size = 256 ∧ b.size = 256 ∧ a.score s = b.score s ∧
    a.f ≤ 400 ∧ ¬ b.f ≤ 400 ∧ a.g = b.g ∧ b.g ≤ 391 := by
  simp [ZBlock.size, ZBlock.score, ZBlock.f, ZBlock.g]
end Transport
#print axioms Transport.sameSummary
