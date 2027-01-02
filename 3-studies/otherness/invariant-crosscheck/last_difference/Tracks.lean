import Rays

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P I : Type} {H : Op P} {p a b c : P}

-- Build a two-sided path from one directed edge. The orientation only indexes a proof.
def Track (B : I → I → I → Prop) (r : ℤ → I) :=
  ∀ i, B (r (i-1)) (r i) (r (i+1))

def route (f : I → I → I) (a b : I) : ℕ → I
  | 0 => a
  | 1 => b
  | n+2 => f (route f a b n) (route f a b (n+1))

theorem extend {D : I → I → Prop} {B : I → I → I → Prop}
    (flip : ∀ {x y z}, B x y z → B z y x)
    (step : ∀ x y, D x y → ∃ z, B x y z ∧ D y z)
    {x y : I} (xy : D x y) (yx : D y x) : ∃ r, Track B r ∧ r 0 = x ∧ r 1 = y := by
  classical
  have total (u v : I) : ∃ z, D u v → B u v z ∧ D v z := by
    by_cases d : D u v
    · obtain ⟨z,k⟩ := step u v d
      exact ⟨z,fun _ => k⟩
    exact ⟨u,fun t => (d t).elim⟩
  choose f good using total
  have seq (u v : I) (uv : D u v) (n : ℕ) :
      B (route f u v n) (route f u v (n+1)) (route f u v (n+2)) ∧
        D (route f u v (n+1)) (route f u v (n+2)) := by
    induction n with
    | zero => exact good _ _ uv
    | succ n ih => exact good _ _ ih.2
  let r (i : ℤ) := if 0 ≤ i then route f x y i.toNat else route f y x (1-i).toNat
  have pos (n : ℕ) : r n = route f x y n := by simp [r]
  have neg (n : ℕ) : r (1-(n : ℤ)) = route f y x n := by
    match n with
    | 0 => simp [r,route]
    | 1 => simp [r,route]
    | n+2 =>
      have h : ¬ 0 ≤ 1-((n+2 : ℕ) : ℤ) := by omega
      unfold r
      rw [ite_eq_right h,sub_sub_cancel,Int.toNat_natCast]
  refine ⟨r,?_,pos 0,pos 1⟩
  intro i
  by_cases h : 0 < i
  · let n := (i-1).toNat
    rw [show i-1=(n:ℤ) by omega,show i+1=((n+2 : ℕ):ℤ) by omega,
        show i=((n+1 : ℕ):ℤ) by omega,pos,pos,pos]
    exact (seq x y xy n).1
  · let n := (-i).toNat
    rw [show i-1=1-((n+2 : ℕ):ℤ) by omega,show i+1=1-(n:ℤ) by omega,
        show i=1-((n+1 : ℕ):ℤ) by omega,neg,neg,neg]
    exact flip (seq y x yx n).1

def reply (H : Op P) (p : P) (a b c : P) := s H a c b = p
abbrev Uniform (H : Op P) (p : P) := Track (reply H p)

theorem through (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    ∃ r, Uniform H p r ∧ r 0 = a ∧ r 1 = b := by
  apply extend (D := fun u v => p ≠ u ∧ p ≠ v ∧ u ≠ v) _ _ ⟨pa,pb,ab⟩ ⟨pb,pa,ab.symm⟩
  · intro u v w hit
    unfold reply at *
    rwa [((axiom_iff H).mp h).sym w u]
  intro u v d
  obtain ⟨pu,pv,uv⟩ := d
  obtain ⟨cp,cv,_,_,_,hit,_⟩ := h.fourth p v u pv pu uv.symm
  exact ⟨_,hit,pv,cp.symm,cv.symm⟩

-- A local property propagating both ways holds throughout an integer chain.
theorem spread (Q : ℤ → Prop) (step : ∀ i, Q i → Q (i-1) ∧ Q (i+1)) {i} (hi : Q i) :
    ∀ j, Q j := by
  have aux (n : ℕ) : Q (i-n) ∧ Q (i+n) := by
    induction n with
    | zero => simpa using And.intro hi hi
    | succ n ih =>
      rw [show i-((n+1 : ℕ):ℤ) = i-n-1 by omega,show i+((n+1 : ℕ):ℤ) = i+n+1 by omega]
      exact ⟨(step _ ih.1).1,(step _ ih.2).2⟩
  intro j
  by_cases k : i ≤ j
  · exact (show i+((j-i).toNat:ℤ) = j by omega) ▸ (aux (j-i).toNat).2
  · exact (show i-((i-j).toNat:ℤ) = j by omega) ▸ (aux (i-j).toNat).1
end
end LastDifference

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {p : P} {r : ℤ → P}

theorem away (h : Axiom H) (m : Room P) (u : Uniform H p r) {z : ℤ} (nz : p ≠ r z) :
    ∀ i, p ≠ r i :=
  spread (fun i => p ≠ r i) (fun i k => by
    obtain ⟨a,b,_⟩ := localStep h m k (u i)
    exact ⟨a,b⟩) nz

theorem along (h : Axiom H) (m : Room P) (u : Uniform H p r)
    (n : ∀ i, p ≠ r i) (i : ℤ) (k : ℕ) :
    r (i+k) = ray H p (r i) (r (i+1)) k := by
  induction k using Nat.twoStepInduction with
  | zero => simp [ray]
  | one => simp [ray]
  | more k ih hi =>
    have e := (localStep h m (n (i+↑(k+1 : ℕ))) (u _)).2.2.2.2.2
    rw [show i+↑(k+1 : ℕ)-1 = i+k by omega,show i+↑(k+1 : ℕ)+1 = i+↑(k+2 : ℕ) by omega,
      hi,ih] at e
    exact e.symm

theorem distinct (h : Axiom H) (m : Room P) (u : Uniform H p r)
    (n : ∀ i, p ≠ r i) : Function.Injective r := by
  have strict (i j : ℤ) (lt : i < j) : r i ≠ r j := by
    have ab := (localStep h m (n i) (u i)).2.2.2.1
    have g := (freeRay h (n i) (n (i+1)) ab).1
    have e := along h m u n i (j-i).toNat
    rw [show i + ((j-i).toNat : ℤ) = j by omega] at e
    rw [e]
    exact g.ne (show 0 ≠ (j-i).toNat by omega)
  intro i j e
  rcases lt_trichotomy i j with k|k|k
  · exact (strict i j k e).elim
  · exact k
  · exact (strict j i k e.symm).elim

theorem dichotomy (h : Axiom H) (m : Room P) (u : Uniform H p r) :
    (∀ i, r i = p) ∨ ((∀ i, p ≠ r i) ∧ Function.Injective r) := by
  by_cases e : ∀ i, r i = p
  · exact Or.inl e
  obtain ⟨i,k⟩ := not_forall.mp e
  have n := away h m u (Ne.symm k)
  exact .inr ⟨n,distinct h m u n⟩

#print axioms extend
#print axioms through
#print axioms spread
#print axioms away
#print axioms along
#print axioms distinct
#print axioms dichotomy
end
end LastDifference
