import Neutral
namespace GravityFusion
noncomputable section

/-- B is the vacuum, L and R are surviving marginal preparations, J is
the joint preparation. Independence of velocity lines removes every
connected contribution when all four edges admit the indicated walls. -/
theorem splitResponse {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    (B L R J : M) (l : walls p (L-B)) (r : walls q (R-B))
    (dr : walls p (J-R)) (dl : walls q (J-L)) :
    J = L + R - B := by
  have diff (p : V) (X Y : M) (x : walls p X) (y : walls p Y) : walls p (X-Y) := by
    constructor
    · intro i j
      simp only [Pi.sub_apply,x.1 i j,y.1 i j]
    · intro i j
      simp only [Pi.sub_apply,mul_sub,x.2 i j,y.2 i j]
  let D := J - R - (L - B)
  have a : walls p D := diff p _ _ dr l
  have b : walls q D := by
    have e : D = J - L - (R - B) := by unfold D; abel
    rw [e]
    exact diff q _ _ dl r
  have z := separate hp hq (a := gain p D) (b := -(gain q D)) (c := 0) ne (by
    intro i
    have f : D 0 i = gain p D * p i := by
      simpa [flux, Fin.sum_univ_succ] using
        carried hp a (n := ![1,0,0,0]) (by simp [through,Fin.sum_univ_succ]) i
    have g : D 0 i = gain q D * q i := by
      simpa [flux, Fin.sum_univ_succ] using
        carried hq b (n := ![1,0,0,0]) (by simp [through,Fin.sum_univ_succ]) i
    rw [neg_mul,← f,← g,zero_mul,add_neg_cancel])
  have e := wallShape hp a
  rw [z.1,zero_smul] at e
  unfold D at e
  rw [sub_eq_iff_eq_add.mp (sub_eq_zero.mp e)]
  abel

/-- No coherent or correlated difference can affect J once both
surviving preparations agree and both removals can be performed. -/
theorem equalMarginals {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    (B L R J K : M) (l : walls p (L-B)) (r : walls q (R-B))
    (dr : walls p (J-R)) (dl : walls q (J-L))
    (er : walls p (K-R)) (el : walls q (K-L)) :
    J = K := (splitResponse hp hq ne B L R J l r dr dl).trans
      (splitResponse hp hq ne B L R K l r er el).symm

#print axioms splitResponse
#print axioms equalMarginals
end
end GravityFusion

namespace GravityFusion
noncomputable section

/-- An arbitrary finite chain of removals on one velocity line. -/
inductive Chain (p : V) : M → M → Prop
| nil (A : M) : Chain p A A
| next {A B C : M} : walls p (A-B) → Chain p B C → Chain p A C

theorem chainWalls {p : V} {A B : M} (h : Chain p A B) : walls p (A-B) := by
  induction h with
  | nil => simp [walls,symmetric]
  | @next A B C f _ ih =>
    rw [show A-C = (A-B)+(B-C) by abel]
    constructor
    · intro i j
      simp only [Pi.add_apply,f.1 i j,ih.1 i j]
    · intro i j
      simp only [Pi.add_apply,mul_add,f.2 i j,ih.2 i j]

theorem twoBanks {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    (B L R J : M) (l : Chain p L B) (r : Chain q R B)
    (dr : Chain p J R) (dl : Chain q J L) :
    J = L + R - B :=
  splitResponse hp hq ne B L R J (chainWalls l) (chainWalls r)
    (chainWalls dr) (chainWalls dl)

#print axioms twoBanks
end
end GravityFusion
