import IrreducibleOrbit
import CyclicPrimitive

/-! Comparing two outputs needs no prior alignment of their phases.
Only their orbit action is fixed. Convert the comparison to a single
transport on the orbit, including its stabilizer. -/
namespace Resolve
open Junction Cross Med
set_option maxHeartbeats 1600000
variable {X : Type} (T : X → X) (x : X) {t : Fin 2} (B : Box t) (s : Bool)

def OnOrbit (F : X → Obj) := ∀ i, valid B s (F (act T x i)) ∧
  F (act T x (turn i)) = rotF (F (act T x i))

theorem restrict (a : Fourth T) {F : X → Obj} (h : Realized B s T F) :
    OnOrbit T x B s F := by
  intro i
  rw [next T a]
  exact ⟨h.1 _,h.2 _⟩

def EqOn (F H : X → Obj) :=
  ∃ p : K4 → Arrow, (∀ i, Law32 (F (act T x i)) (H (act T x i)) (p i)) ∧
    (∀ i, p (turn i) = rotL (p i)) ∧
    ∀ i j, act T x i = act T x j → p i = p j

def doubled (v : Arrow) : Arrow := fun i j => (2*v i j)%32

theorem twiceLaw {F H : Obj} {v : Arrow} (a : ArrowLaw F H v) :
    Law32 F H (doubled v) := by
  intro i j k
  have q := a i j k
  unfold doubled
  omega

theorem iso {F H : X → Obj} (f : OnOrbit T x B s F) (h : OnOrbit T x B s H)
    {q : Arrow} (e : Law32 (F x) (H x) q)
    (d : ∀ i j, act T x i = act T x j → relabel q i = relabel q j) :
    EqOn T x F H := by
  refine ⟨relabel q,?_,rotateLine q,d⟩
  let P := fun i => Law32 (F (act T x i)) (H (act T x i)) (relabel q i)
  have step (i) (a : P i) : P (turn i) := by
    unfold P
    rw [(f i).2,(h i).2,rotateLine]
    exact fun a₁ b c => a (turn a₁) (turn b) (turn c)
  have z : P 0 := by
    have w : relabel q 0 = q := by
      funext i j
      have r : ∀ i : K4, i+0=i := by decide
      simp only [relabel,r]
    unfold P
    rw [w]
    exact e
  intro i
  rcases cycleCases 0 i with u|u|u|u <;> subst i
  · exact z
  · exact step _ z
  · exact step _ (step _ z)
  · exact step _ (step _ (step _ z))

theorem equalOrHalf (a : Fourth T) {i j : K4} (eq : act T x i = act T x j)
    (n : T x ≠ x) : i = j ∨ (T (T x) = x ∧ j = halfTurn i) := by
  have k := orbitBit T x a n eq
  have v := (by decide : ∀ p q : K4, bit p = bit q → p = q ∨ q = halfTurn p) i j k
  rcases v with e|e
  · exact Or.inl e
  subst j
  right
  refine ⟨?_,rfl⟩
  have w := addAct T a x i (0-i)
  have l := addAct T a x (halfTurn i) (0-i)
  rw [eq] at w
  have r := l.trans w.symm
  have o : ∀ u : K4, u+(0-u) = 0 ∧ halfTurn u + (0-u) = 2 := by decide
  rw [(o i).1,(o i).2] at r
  exact r

theorem fixedHalfAt {F : X → Obj} (f : OnOrbit T x B s F) (m : T (T x) = x) :
    invariant (F x) halfTurn := by
  have w : F (T x) = rotF (F x) := (f 0).2
  have u : F (T (T x)) = rotF (F (T x)) := (f 1).2
  rw [m,w] at u
  intro i j k
  have g : ∀ a, turn (turn a) = halfTurn a := by decide
  have q := congrFun (congrFun (congrFun u.symm i) j) k
  simpa only [rotF,pull,g] using q

theorem compareOutputs (a : Fourth T) {F H : X → Obj}
    (f : OnOrbit T x B s F) (h : OnOrbit T x B s H) : EqOn T x F H := by
  have v : valid B s (F x) := (f 0).1
  have w : valid B s (H x) := (h 0).1
  by_cases k : T x = x
  · have l : F (T x) = rotF (F x) := (f 0).2
    have m : H (T x) = rotF (H x) := (h 0).2
    rw [k] at l m
    obtain ⟨q,b,c⟩ := oneCompare B s v w l.symm m.symm
    apply iso T x B s f h b
    have z (i : K4) : relabel q i = q := by
      have e : rotL q = q := by funext j u; exact c j u
      have g : relabel q 0 = q := by
        funext j u
        have r : ∀ j : K4, j+0=j := by decide
        simp only [relabel,r]
      have step (j) (r : relabel q j = q) : relabel q (turn j) = q := by
        rw [rotateLine,r,e]
      rcases cycleCases 0 i with u|u|u|u <;> subst i
      · exact g
      · exact step _ g
      · exact step _ (step _ g)
      · exact step _ (step _ (step _ g))
    exact fun i j _ => (z i).trans (z j).symm
  by_cases m : T (T x) = x
  · have z (i j l u) : (df (H x) i j l u - df (F x) i j l u)%8 = 0 := by
      have v' := v i j l u
      have w' := w i j l u
      unfold df
      omega
    obtain ⟨p,b⟩ := Cross.compare z (fixedHalfAt T x B s f m) (fixedHalfAt T x B s h m)
    apply iso T x B s f h (twiceLaw b.1)
    intro i j d
    rcases equalOrHalf T x a d k with u|⟨_,u⟩
    · rw [u]
    subst j
    funext y z
    have shift : ∀ c u, c + halfTurn u = halfTurn (c+u) := by decide
    simp only [relabel,doubled,shift]
    have q := b.2 (y+i) (z+i)
    omega
  · apply iso T x B s f h (twiceLaw (contract B s v w))
    intro i j d
    rcases equalOrHalf T x a d k with u|⟨u,_⟩
    · rw [u]
    · exact (m u).elim
end Resolve
#print axioms Resolve.restrict
#print axioms Resolve.twiceLaw
#print axioms Resolve.iso
#print axioms Resolve.equalOrHalf
#print axioms Resolve.fixedHalfAt
#print axioms Resolve.compareOutputs
