import Example
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
variable {I : Type} [DecidableEq I] {k : Law} {side : I → Bool}
variable {s t : Board I} {i j : I}

-- Even a later visible return of one generating pair suffices.
def PairReturn (k : Law) (side : I → Bool) (s t : Board I) (i j : I) :=
  ∃ u, Walk k side t u ∧ (u i).1 = (s i).1 ∧ (u j).1 = (s j).1

theorem pairNecessary (p : Pair side (Allowed s) s i j)
    (h : PairReturn k side s t i j) : Same side s t := by
  obtain ⟨u,w,x,y⟩ := h
  have l : Live side u := ⟨i,j,p.1,x ▸ p.2.1,y ▸ p.2.2.1⟩
  refine ⟨(serialFacts w).1 l,?_⟩
  intro a mono d
  have m := (serialFacts w).2 _ mono
  have hi : (s i).1 = a := ((x.symm.trans ((m i).resolve_left (by rw [x];exact p.2.1))))
  have hj : (s j).1 = a := ((y.symm.trans ((m j).resolve_left (by rw [y];exact p.2.2.1))))
  rcases inside s d with e|e
  · exact .inl e
  · right
    rcases p.2.2.2 _ e with e|e|e
    · exact e.trans hi
    · exact e.trans hj
    · rw [e,cmd,hi,hj]
      exact (by decide : ∀ v : V, F v v = v) a

theorem loan (small : Small I) (room : Room side)
    (p : Pair side (Allowed s) s i j) (h : History k side s t) :
    (PairReturn k side s t i j ↔ Same side s t) ∧
    (PairReturn k side s t i j ↔ Walk k side t s) := by
  have l : Live side s := ⟨i,j,p.1,p.2.1,p.2.2.1⟩
  have e := exactReturn small room l h
  have b : PairReturn k side s t i j ↔ Walk k side t s :=
    ⟨fun r => e.mpr (pairNecessary p r),fun w => ⟨s,w,rfl,rfl⟩⟩
  exact ⟨b.trans e,b⟩

theorem distinctLoan (small : Small I) (room : Room side)
    (opp : Opp side i j) (a : (s i).1 ≠ 0) (b : (s j).1 ≠ 0) (ne : (s i).1 ≠ (s j).1)
    (h : History k side s t) :
    PairReturn k side s t i j ↔ Walk k side t s := by
  have p : Pair side (Allowed s) s i j := by
    refine ⟨opp,a,b,?_⟩
    intro v hv
    exact (by decide : ∀ x y z : V, x ≠ 0 → y ≠ 0 → x ≠ y → z ≠ 0 →
      z = x ∨ z = y ∨ z = F x y) _ _ _ a b ne hv.1
  exact (loan small room p h).2
