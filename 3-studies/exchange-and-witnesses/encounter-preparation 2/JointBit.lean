import Shear
open Physical Physical.Twist ChangeQuestion Return
namespace Joint
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 3000000
abbrev legal (s : T) := B X s.1 = true ∧ B X s.2 = false
def read (s : T) := xor (B Z s.1) (B X s.2)

theorem split : ∀ s, legal s → read (f s) = false ∧ read (g s) = true := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem transfer : ∀ s : T, B X (machine.step 1 s).2 = read s := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem hidden : ∀ s : T, legal s → B (f s).1 (f s).2 = B Z (f s).1 ∧
    B (g s).1 (g s).2 = false := by
  simp only [Prod.forall,Option.forall]; decide +kernel

/-- Weights of the independent input lists before the histories are applied. -/
def pop (a b c d : Nat) := independent
    (fun p => if p = Z then a else if p = Y then b else 0)
    (fun p => if p = none then c else if p = X then d else 0)

theorem tables (a b c d : Nat) :
    let l := marginal (left (pop a b c d))
    let r := marginal (right (pop a b c d))
    (l none,l X,l Z,l Y) = (b*d,b*c,a*d,a*c) ∧
    (r none,r X,r Z,r Y) = (a*d,a*c,b*c,b*d) := by
  simp [marginal,left,right,pop,independent,backF,g,go,machine,N,
    Sharp.native,Sharp.read,Sharp.third,X,Z,Y]

theorem fair (a b c d : Nat) (ha : 0 < a) (hd : 0 < d) :
    marginal (left (pop a b c d)) = marginal (right (pop a b c d)) ↔ a = b ∧ c = d := by
  obtain ⟨l,r⟩ := tables a b c d
  simp only [Prod.mk.injEq] at l r
  constructor
  · intro h
    rw [h] at l
    have ab : a = b := Nat.eq_of_mul_eq_mul_right hd (r.1.symm.trans l.1)
    subst b
    exact ⟨rfl,Nat.eq_of_mul_eq_mul_left ha (r.2.2.1.symm.trans l.2.2.1)⟩
  · rintro ⟨rfl,rfl⟩
    funext q
    have cases4 : ∀ p : P, p = none ∨ p = X ∨ p = Z ∨ p = Y := by
      simp only [Option.forall]; decide +kernel
    rcases cases4 q with rfl|rfl|rfl|rfl
    · exact l.1.trans r.1.symm
    · exact l.2.1.trans r.2.1.symm
    · exact l.2.2.1.trans r.2.2.1.symm
    · exact l.2.2.2.trans r.2.2.2.symm

theorem no_common (a b c d : Nat) (m : T) :
    left (pop a b c d) m = 0 ∨ right (pop a b c d) m = 0 := by
  have support (s : T) (e : pop a b c d s ≠ 0) : legal s := by
    have yes : ∀ t : T, (t.1 = Z ∨ t.1 = Y) → (t.2 = none ∨ t.2 = X) → legal t := by
      simp only [Prod.forall,Option.forall]; decide +kernel
    apply yes
    · by_cases h : s.1 = Z
      · exact .inl h
      by_cases k : s.1 = Y
      · exact .inr k
      exact (e (by simp [pop,independent,h,k])).elim
    · by_cases h : s.2 = none
      · exact .inl h
      by_cases k : s.2 = X
      · exact .inr k
      exact (e (by simp [pop,independent,h,k])).elim
  by_cases h : left (pop a b c d) m = 0
  · exact .inl h
  right
  apply Classical.byContradiction
  intro k
  have u := (split _ (support (backF m) h)).1
  have v := (split _ (support (g m) k)).2
  rw [(perm m).2.1] at u
  rw [(perm m).2.2.1] at v
  exact Bool.noConfusion (u.symm.trans v)
end Joint
#print axioms Joint.split
#print axioms Joint.transfer
#print axioms Joint.hidden
#print axioms Joint.tables
#print axioms Joint.fair
#print axioms Joint.no_common
