import Normalize

namespace Receipt
set_option autoImplicit false
def delta (a b c d : Bool) := (a && d) ^^ (b && c)
def tweak {S : Space} (B : Pairing S) (x y u v : S.V) : Bool :=
  B u v ^^ delta (B x u) (B y u) (B x v) (B y v)
theorem dlin (a b c d r s : Bool) :
    delta (a ^^ b) (c ^^ d) r s = (delta a c r s ^^ delta b d r s) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases r <;> cases s <;> decide
theorem dsym (a b c d : Bool) : delta a b c d = delta c d a b := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem tweakAlt {S : Space} {B : Pairing S} (h : Alt S B)
    (x y : S.V) : Alt S (tweak (S:=S) B x y) := by
  constructor
  · intro a b c
    simp only [tweak,h.lin,h.right,dlin]
    exact symX ..
  · intro a b
    simp only [tweak]
    rw [h.symm a b,dsym]
  · intro a
    simp [tweak,h.diag,delta,Bool.and_comm]

theorem tweakNdeg {S : Space} {B : Pairing S} (h : Alt S B) (n : Ndeg S B)
    (x y : S.V) (perp : B x y = false) : Ndeg S (tweak (S:=S) B x y) := by
  intro u e
  have ex := e x
  have ey := e y
  simp [tweak,h.diag,delta,h.symm y x,perp] at ex ey
  apply n
  intro v
  simpa [tweak,delta,h.symm x u,h.symm y u,ex,ey] using e v

theorem collisionTweak {S : Space} {B : Pairing S} (h : Alt S B) (n : Ndeg S B)
    (r : Bits S) (x y : S.V) (nz : x ≠ S.z) (nz' : y ≠ S.z) (sep : x ≠ y) :
    tweak (S:=S) B x y ≠ B := by
  intro eq
  have silent : ∀ a b, delta (B x a) (B y a) (B x b) (B y b) = false := by
    intro a b
    have k := congrFun (congrFun eq a) b
    unfold tweak at k
    cases p : B a b <;> simp [p] at k <;> exact k
  have existsRow : ∃ a, B x a = true := by
    apply Classical.byContradiction
    intro c
    exact nz (n x (fun a => by cases e : B x a; rfl; exact False.elim (c ⟨a,e⟩)))
  obtain ⟨a,e⟩ := existsRow
  cases q : B y a with
  | false =>
    apply nz'
    apply n
    intro b
    simpa [e,q,delta] using silent a b
  | true =>
    have z : S.plus x y = S.z := by
      apply n
      intro b
      rw [h.lin,Bool.xor_comm]
      simpa [e,q,delta] using silent a b
    exact sep (by rw [← r.twice x y,z,S.lz])

theorem obstruction {S : Space} {B : Pairing S} (h : Alt S B) (n : Ndeg S B)
    (r : Bits S) (x y : S.V) (nz : x ≠ S.z) (nz' : y ≠ S.z)
    (sep : x ≠ y) (perp : B x y = false) (q : Tests S)
    (hidden : ∀ p ∈ q, delta (B x p.1) (B y p.1) (B x p.2) (B y p.2) = false) :
    ∃ F, Alt S F ∧ Ndeg S F ∧ F ≠ B ∧ ∀ p ∈ q, F p.1 p.2 = B p.1 p.2 := by
  refine ⟨tweak (S:=S) B x y,tweakAlt h x y,tweakNdeg h n x y perp,
      collisionTweak h n r x y nz nz' sep,?_⟩
  intro p k
  simp [tweak,hidden p k]

#print axioms obstruction
end Receipt
