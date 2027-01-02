import ObeliskV6.Analysis.Complexity.HC4Nine

open SinkTwo Nine Nine.Target

namespace HC4Fourteen

theorem tri4 (a b c x y z : K) :
    let g0 := (c + x + z) * (a + x + z)
    let g1 := (a + b + c + x + y) * (a + x + y)
    let g2 := (a + b) * (c + x + g0 + g1)
    let g3 := (b + g2) * (b + x + g0 + g1)
    b + g2 + g3 = a * b * x + b * c * y + c * a * z := by
  rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;>
    rcases bit c with rfl|rfl <;> rcases bit x with rfl|rfl <;>
    rcases bit y with rfl|rfl <;> rcases bit z with rfl|rfl <;> decide +kernel

private def mkHom (f : V 12 14 → Pair)
    (h0 : f 0 = 0)
    (ha : ∀ u v, f (u + v) = f u + f v) : V 12 14 →+ Pair where
  toFun := f
  map_zero' := h0
  map_add' := ha

private def rowFun (i : Fin 14) (w : V 12 14) : Pair :=
  let x := w.1
  let y := w.2
  match i with
  | ⟨0, _⟩  => (x 0, x 9)
  | ⟨1, _⟩  => (x 1, x 3)
  | ⟨2, _⟩  => (x 2, x 6)
  | ⟨3, _⟩  => (x 0, x 6)
  | ⟨4, _⟩  => (x 1, x 9)
  | ⟨5, _⟩  => (x 2, x 3)
  | ⟨6, _⟩  => (x 10 + y 0 + y 2, x 4 + y 0 + y 2)
  | ⟨7, _⟩  => (x 4 + x 8 + x 10 + y 0 + y 1, x 4 + y 0 + y 1)
  | ⟨8, _⟩  => (x 4 + x 8, x 10 + y 0 + y 6 + y 7)
  | ⟨9, _⟩  => (x 8 + y 8, x 8 + y 0 + y 6 + y 7)
  | ⟨10, _⟩ => (x 7 + y 3 + y 4, x 5 + y 3 + y 4)
  | ⟨11, _⟩ => (x 5 + x 11 + x 7 + y 3 + y 5, x 5 + y 3 + y 5)
  | ⟨12, _⟩ => (x 5 + x 11, x 7 + y 3 + y 10 + y 11)
  | ⟨13, _⟩ => (x 11 + y 12, x 11 + y 3 + y 10 + y 11)

private theorem rowFun_zero (i : Fin 14) : rowFun i 0 = 0 := by
  fin_cases i <;> simp [rowFun]

private theorem rowFun_add (i : Fin 14) (u v : V 12 14) :
    rowFun i (u + v) = rowFun i u + rowFun i v := by
  fin_cases i <;> refine Prod.ext ?_ ?_ <;> simp [rowFun] <;> ring

private def runFun (x : X 12) : X 14 :=
  let g0 := x 0 * x 9
  let g1 := x 1 * x 3
  let g2 := x 2 * x 6
  let g3 := x 0 * x 6
  let g4 := x 1 * x 9
  let g5 := x 2 * x 3
  let g6 := (x 10 + g0 + g2) * (x 4 + g0 + g2)
  let g7 := (x 4 + x 8 + x 10 + g0 + g1) * (x 4 + g0 + g1)
  let g8 := (x 4 + x 8) * (x 10 + g0 + g6 + g7)
  let g9 := (x 8 + g8) * (x 8 + g0 + g6 + g7)
  let g10 := (x 7 + g3 + g4) * (x 5 + g3 + g4)
  let g11 := (x 5 + x 11 + x 7 + g3 + g5) * (x 5 + g3 + g5)
  let g12 := (x 5 + x 11) * (x 7 + g3 + g10 + g11)
  let g13 := (x 11 + g12) * (x 11 + g3 + g10 + g11)
  ![g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13]

private def pVec : X 12 := ![0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1]
private def bVec : X 14 := ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1]

def hc4Dag14 : Dag 12 14 where
  row i := mkHom (rowFun i) (rowFun_zero i) (rowFun_add i)
  d := 0
  p := pVec
  b := bVec
  e := 0
  tri i x y z h := by
    fin_cases i
    · rfl
    · rfl
    · rfl
    · rfl
    · rfl
    · rfl
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 0 (by decide), h 2 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 0 (by decide), h 1 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 0 (by decide), h 6 (by decide), h 7 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 0 (by decide), h 6 (by decide), h 7 (by decide), h 8 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 3 (by decide), h 4 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 3 (by decide), h 5 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 3 (by decide), h 10 (by decide), h 11 (by decide)]
    · simp only [mkHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, rowFun]
      rw [h 3 (by decide), h 10 (by decide), h 11 (by decide), h 12 (by decide)]
  run := runFun
  ok x i := by
    fin_cases i <;>
      simp [mkHom, rowFun, runFun, Matrix.cons_val_zero, Matrix.cons_val_one]

private theorem hc4_expand (x : X 12) :
    hc4 x = x 0 * x 4 * x 8 * x 9 + x 0 * x 5 * x 11 * x 6 +
            x 1 * x 7 * x 5 * x 9 + x 1 * x 8 * x 10 * x 3 +
            x 2 * x 10 * x 4 * x 6 + x 2 * x 11 * x 7 * x 3 := by
  simp only [hc4, poly, cycles, List.map, List.sum_cons, List.sum_nil, add_zero, lit]
  simp only [Fin.prod_univ_succ, Fin.prod_univ_zero, mul_one]
  norm_num [Nat.testBit]
  ring

theorem hc4_in_14_ands :
    ∃ D : Dag 12 14, ∀ x : X 12, D.e + D.base 0 (x, D.run x) = hc4 x := by
  refine ⟨hc4Dag14, fun x => ?_⟩
  rw [hc4_expand]
  simp only [hc4Dag14, Dag.base, zero_add, dot, pVec, bVec, runFun]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero]
  norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]
  have h1 := tri4 (x 4) (x 8) (x 10) (x 0 * x 9) (x 1 * x 3) (x 2 * x 6)
  have h2 := tri4 (x 5) (x 11) (x 7) (x 0 * x 6) (x 2 * x 3) (x 1 * x 9)
  dsimp only at h1 h2
  trans (x 4 * x 8 * (x 0 * x 9) + x 8 * x 10 * (x 1 * x 3) + x 10 * x 4 * (x 2 * x 6)) +
        (x 5 * x 11 * (x 0 * x 6) + x 11 * x 7 * (x 2 * x 3) + x 7 * x 5 * (x 1 * x 9))
  · rw [← h1, ← h2]; ring
  · ring

#print axioms hc4_in_14_ands
end HC4Fourteen
