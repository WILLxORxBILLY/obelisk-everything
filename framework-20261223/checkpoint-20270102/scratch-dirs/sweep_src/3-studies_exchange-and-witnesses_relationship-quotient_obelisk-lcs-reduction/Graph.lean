import ObeliskV6.Analysis.Games.DetectorTransfer
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
namespace Reduction
set_option maxHeartbeats 1200000
set_option maxRecDepth 12000
abbrev Node := Fin 13
def edges : List (Node × Node) :=
 [(0,2),(0,8),(8,2),(0,5),(11,0),(3,1),(1,8),(3,8),(1,4),(1,12),(7,2),(2,9),
  (7,9),(6,3),(3,10),(10,9),(12,7),(11,6),(4,11),(9,4),(12,5),(5,10),(6,7)]

theorem obstruct (f : Node → Fin 3) (h : ∀ x y, (x,y) ∈ edges → f x ≠ f y) : False := by
  have d0 := h 0 2 (by decide +kernel)
  have d1 := h 0 8 (by decide +kernel)
  have d2 := h 8 2 (by decide +kernel)
  have d3 := h 0 5 (by decide +kernel)
  have d4 := h 11 0 (by decide +kernel)
  have d5 := h 3 1 (by decide +kernel)
  have d6 := h 1 8 (by decide +kernel)
  have d7 := h 3 8 (by decide +kernel)
  have d8 := h 1 4 (by decide +kernel)
  have d9 := h 1 12 (by decide +kernel)
  have d10 := h 7 2 (by decide +kernel)
  have d11 := h 2 9 (by decide +kernel)
  have d12 := h 7 9 (by decide +kernel)
  have d13 := h 6 3 (by decide +kernel)
  have d14 := h 3 10 (by decide +kernel)
  have d15 := h 10 9 (by decide +kernel)
  have d16 := h 12 7 (by decide +kernel)
  have d17 := h 11 6 (by decide +kernel)
  have d18 := h 4 11 (by decide +kernel)
  have d19 := h 9 4 (by decide +kernel)
  have d20 := h 12 5 (by decide +kernel)
  have d21 := h 5 10 (by decide +kernel)
  have d22 := h 6 7 (by decide +kernel)
  have all (i : Node) : f i = f 0 ∨ f i = f 2 ∨ f i = f 8 := (by decide +kernel : ∀ u v w t : Fin 3, u ≠ v → u ≠ w → w ≠ v → t = u ∨ t = v ∨ t = w) _ _ _ _ d0 d1 d2
  rcases all 1 with z1|z1|z1
  · rcases all 3 with z3|z3|z3
    · exact d5 (Eq.trans z3 (Eq.symm z1))
    · rcases all 4 with z4|z4|z4
      · exact d8 (Eq.trans z1 (Eq.symm z4))
      · rcases all 11 with z11|z11|z11
        · exact d4 (Eq.trans z11 (Eq.symm rfl))
        · exact d18 (Eq.trans z4 (Eq.symm z11))
        · rcases all 6 with z6|z6|z6
          · rcases all 7 with z7|z7|z7
            · exact d22 (Eq.trans z6 (Eq.symm z7))
            · exact d10 (Eq.trans z7 (Eq.symm rfl))
            · rcases all 9 with z9|z9|z9
              · rcases all 10 with z10|z10|z10
                · exact d15 (Eq.trans z10 (Eq.symm z9))
                · exact d14 (Eq.trans z3 (Eq.symm z10))
                · rcases all 12 with z12|z12|z12
                  · exact d9 (Eq.trans z1 (Eq.symm z12))
                  · rcases all 5 with z5|z5|z5
                    · exact d3 (Eq.trans rfl (Eq.symm z5))
                    · exact d20 (Eq.trans z12 (Eq.symm z5))
                    · exact d21 (Eq.trans z5 (Eq.symm z10))
                  · exact d16 (Eq.trans z12 (Eq.symm z7))
              · exact d11 (Eq.trans rfl (Eq.symm z9))
              · exact d12 (Eq.trans z7 (Eq.symm z9))
          · exact d13 (Eq.trans z6 (Eq.symm z3))
          · exact d17 (Eq.trans z11 (Eq.symm z6))
      · rcases all 9 with z9|z9|z9
        · rcases all 7 with z7|z7|z7
          · exact d12 (Eq.trans z7 (Eq.symm z9))
          · exact d10 (Eq.trans z7 (Eq.symm rfl))
          · rcases all 6 with z6|z6|z6
            · rcases all 10 with z10|z10|z10
              · exact d15 (Eq.trans z10 (Eq.symm z9))
              · exact d14 (Eq.trans z3 (Eq.symm z10))
              · rcases all 11 with z11|z11|z11
                · exact d4 (Eq.trans z11 (Eq.symm rfl))
                · rcases all 12 with z12|z12|z12
                  · exact d9 (Eq.trans z1 (Eq.symm z12))
                  · rcases all 5 with z5|z5|z5
                    · exact d3 (Eq.trans rfl (Eq.symm z5))
                    · exact d20 (Eq.trans z12 (Eq.symm z5))
                    · exact d21 (Eq.trans z5 (Eq.symm z10))
                  · exact d16 (Eq.trans z12 (Eq.symm z7))
                · exact d18 (Eq.trans z4 (Eq.symm z11))
            · exact d13 (Eq.trans z6 (Eq.symm z3))
            · exact d22 (Eq.trans z6 (Eq.symm z7))
        · exact d11 (Eq.trans rfl (Eq.symm z9))
        · exact d19 (Eq.trans z9 (Eq.symm z4))
    · exact d7 (Eq.trans z3 (Eq.symm rfl))
  · rcases all 3 with z3|z3|z3
    · rcases all 4 with z4|z4|z4
      · rcases all 9 with z9|z9|z9
        · exact d19 (Eq.trans z9 (Eq.symm z4))
        · exact d11 (Eq.trans rfl (Eq.symm z9))
        · rcases all 7 with z7|z7|z7
          · rcases all 10 with z10|z10|z10
            · exact d14 (Eq.trans z3 (Eq.symm z10))
            · rcases all 12 with z12|z12|z12
              · exact d16 (Eq.trans z12 (Eq.symm z7))
              · exact d9 (Eq.trans z1 (Eq.symm z12))
              · rcases all 5 with z5|z5|z5
                · exact d3 (Eq.trans rfl (Eq.symm z5))
                · exact d21 (Eq.trans z5 (Eq.symm z10))
                · exact d20 (Eq.trans z12 (Eq.symm z5))
            · exact d15 (Eq.trans z10 (Eq.symm z9))
          · exact d10 (Eq.trans z7 (Eq.symm rfl))
          · exact d12 (Eq.trans z7 (Eq.symm z9))
      · exact d8 (Eq.trans z1 (Eq.symm z4))
      · rcases all 9 with z9|z9|z9
        · rcases all 7 with z7|z7|z7
          · exact d12 (Eq.trans z7 (Eq.symm z9))
          · exact d10 (Eq.trans z7 (Eq.symm rfl))
          · rcases all 6 with z6|z6|z6
            · exact d13 (Eq.trans z6 (Eq.symm z3))
            · rcases all 11 with z11|z11|z11
              · exact d4 (Eq.trans z11 (Eq.symm rfl))
              · exact d17 (Eq.trans z11 (Eq.symm z6))
              · exact d18 (Eq.trans z4 (Eq.symm z11))
            · exact d22 (Eq.trans z6 (Eq.symm z7))
        · exact d11 (Eq.trans rfl (Eq.symm z9))
        · exact d19 (Eq.trans z9 (Eq.symm z4))
    · exact d5 (Eq.trans z3 (Eq.symm z1))
    · exact d7 (Eq.trans z3 (Eq.symm rfl))
  · exact d6 (Eq.trans z1 (Eq.symm rfl))

def det (x y : Bool × Bool) := (x.1 && y.2) ^^ (x.2 && y.1)
def color (x : Bool × Bool) : Fin 3 :=
  if x.1 then (if x.2 then 2 else 1) else 0
theorem different : ∀ x y, det x y = true → color x ≠ color y := by decide +kernel

theorem cost {V : Type} {n : ℕ} (b : V → V → Bool) (plus : V → V → V)
    (sym : ∀ x y, b x y = b y x) (alt : ∀ x, b x x = false)
    (add : ∀ x y z, b (plus x y) z = (b x z ^^ b y z))
    (sp : Spectrum b n) (A B : V) (S : Node → V) (ab : b A B = true)
    (a : ∀ i, b (S i) A = false) (c : ∀ i, b (S i) B = false)
    (edge : ∀ x y, (x,y) ∈ edges → b (S x) (S y) = true) : 8 ≤ n := by
  let p := S 0
  let q := S 2
  have pq : b p q = true := edge 0 2 (by decide +kernel)
  let f (i) := (b (S i) p,b (S i) q)
  have bad : ∃ i j, (i,j) ∈ edges ∧ det (f i) (f j) = false := by
    by_contra! h
    exact obstruct (fun i => color (f i)) (fun i j e => different _ _ (by simpa using h i j e))
  obtain ⟨i,j,e,fail⟩ := bad
  let plusIf (x y : V) (t : Bool) := if t then plus x y else x
  have law (x y z : V) (t : Bool) : b (plusIf x y t) z = (b x z ^^ (t && b y z)) := by
    cases t <;> simp [plusIf,add]
  let res (x : V) := plusIf (plusIf x p (b x q)) q (b x p)
  have ra (u) : b (res (S u)) A = false := by simp [res,law,p,q,a]
  have rb (u) : b (res (S u)) B = false := by simp [res,law,p,q,c]
  have rp (x) : b (res x) p = false := by simp [res,law,alt,sym q p,pq]
  have rq (x) : b (res x) q = false := by simp [res,law,alt,pq]
  have pair : b (res (S i)) (res (S j)) = true := by
    rw [sym]
    change b (plusIf _ _ _) _ = _
    rw [law,law,sym q,sym p,rq,rp,sym (S j)]
    simp only [res,law,edge i j e,sym p (S j),sym q (S j)]
    simp only [det,f] at fail
    revert fail
    cases b (S i) p <;> cases b (S i) q <;> cases b (S j) p <;> cases b (S j) q <;> decide
  let L : Fin 3 → V := ![A,p,res (S i)]
  let R : Fin 3 → V := ![B,q,res (S j)]
  have ap : b p A = false := a 0
  have aq : b q A = false := a 2
  have bp : b p B = false := c 0
  have ll (u v : Fin 3) : b (L u) (L v) = false := by
    fin_cases u <;> fin_cases v <;>
      simp [L,alt,ap,ra,rp,sym A p,sym A (res (S i)),sym p (res (S i))]
  have lr (u v : Fin 3) : b (L u) (R v) = (u == v) := by
    fin_cases u <;> fin_cases v <;>
      simp [L,R,ab,pq,pair,aq,bp,ra,rb,rp,rq,sym A q,sym A (res (S j)),sym p (res (S j))]
  obtain ⟨signs,action⟩ := sp.2 3 L ll
  apply flip_cost (n := 3)
  refine ⟨signs,⟨⟨0,sp.1⟩,trivial⟩,fun x u => ?_⟩
  obtain ⟨y,hy⟩ := action x (R u)
  refine ⟨y,fun v => ?_⟩
  rw [hy,lr]
  by_cases t : v = u
  · simp [t]
  · rw [beq_eq_false_iff_ne.mpr t,ite_eq_right t,Bool.xor_false]

#print axioms obstruct
#print axioms different
#print axioms cost
end Reduction
