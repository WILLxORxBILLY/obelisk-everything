import Base
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
namespace Poly
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 16000
variable {k n : ℕ} {a : Lab k → Op n}

theorem diagonal {A B C D : Op n} (cc : C*C = 1) (bb : B*B = 1)
    (g : Grid A B C D) : A*D = -(D*A) := by
  obtain ⟨E,F,G,H,J,ab,cd,gh,ac,bd,ef⟩ := g
  have h : C*D*(A*B) = -(C*A*(D*B)) := by
    rw [cd.1,ab.1,ac.2,bd.2]
    exact ef.2.trans (congrArg Neg.neg gh.1.symm)
  have t := congrArg (fun X => C*X*B) h
  simp only [Matrix.mul_neg,Matrix.neg_mul,← Matrix.mul_assoc,cc,Matrix.one_mul] at t
  rw [Matrix.mul_assoc _ B B,bb,Matrix.mul_one,Matrix.mul_assoc _ B B,bb,Matrix.mul_one] at t
  exact (neg_eq_iff_eq_neg.mpr t).symm

abbrev D12 := Fin 12
def spine (x : D12) : Digit := [1,2,4,8,16,32,64,128,256,512,362,134][x.val]?.getD 0
def J (x y : D12) :=
  (([426,3721,2192,2323,1964,529,512,279,3225,3186,786,782] : List ℕ)[x.val]?.getD 0).testBit y.val
def negs := boxes.map (fun r => (r.1,r.2.2.2))
theorem wiring : ∀ x y, J x y = J y x ∧ J x x = false ∧
    (x < y → (if J x y then (spine x,spine y) ∈ negs else (spine x,spine y) ∈ pairs)) := by
  decide +kernel

theorem baseSigns (s : Sol a) (i : Fin k) (x y : D12) :
    a (i,spine x)*a (i,spine y) = signed (J x y) (a (i,spine y)*a (i,spine x)) := by
  have inc (u v : D12) (h : u<v) :
      a (i,spine u)*a (i,spine v) = signed (J u v) (a (i,spine v)*a (i,spine u)) := by
    have t := (wiring u v).2.2 h
    cases e : J u v <;> rw [e] at t
    · obtain ⟨_,p,q⟩ := s.triples i _ _ t
      exact p.trans q.symm
    · obtain ⟨⟨A,B,C,D⟩,m,f⟩ := List.mem_map.mp t
      change (A,D) = _ at f
      obtain ⟨rfl,rfl⟩ := Prod.mk.inj f
      exact diagonal (s.inv (i,C)) (s.inv (i,B)) (s.squares i _ _ _ _ m)
  rcases lt_trichotomy x y with h|rfl|h
  · exact inc x y h
  · rw [(wiring x x).2.1]; rfl
  · rw [(wiring x y).1]
    exact reverse_sign (inc y x h)

def ev (a : Lab k → Op n) (i : Fin k) : List D12 → Op n
  | [] => 1
  | x::l => twistProduct (a (i,spine x)) (ev a i l)
def dotBit (y : D12) : List D12 → Bool
  | [] => false
  | x::l => J x y ^^ dotBit y l
def form (l : List D12) : List D12 → Bool
  | [] => false
  | y::r => dotBit y l ^^ form l r

theorem oneSign (s : Sol a) (i : Fin k) (l : List D12) (y : D12) :
    ev a i l * a (i,spine y) = signed (dotBit y l) (a (i,spine y) * ev a i l) := by
  induction l with
  | nil => simp [ev,dotBit,signed]
  | cons x l ih => exact combine_sign (baseSigns s i x y) ih _

theorem evSign (s : Sol a) (i : Fin k) (l r : List D12) :
    ev a i l * ev a i r = signed (form l r) (ev a i r * ev a i l) := by
  induction r with
  | nil => simp [ev,form,signed]
  | cons y r ih => exact reverse_sign (combine_sign (reverse_sign (oneSign s i l y)) (reverse_sign ih) _)

theorem evSq (hn : 0 < n) (s : Sol a) (i : Fin k) (l : List D12) :
    ev a i l * ev a i l = 1 := by
  induction l with
  | nil => simp [ev]
  | cons x l ih =>
    have e := reverse_sign (oneSign s i l x)
    have l := bit_of_sign hn (s.inv (i,spine x)) ih e
    rw [← l] at e
    exact twist_square ⟨_,s.inv (i,spine x)⟩ ⟨_,ih⟩ e

theorem evCross (s : Sol a) (i j : Fin k) (ne : i ≠ j) (l r : List D12) :
    ev a i l * ev a j r = ev a j r * ev a i l := by
  have base (x : D12) : a (i,spine x) * ev a j r = signed false (ev a j r * a (i,spine x)) := by
    induction r with
    | nil => simp [ev,signed]
    | cons y t ih =>
      have g := s.cross i j ne (spine x) (spine y)
      exact reverse_sign (combine_sign (p := false) g.symm (reverse_sign ih) _)
  induction l with
  | nil => simp [ev]
  | cons x t ih => exact combine_sign (q := false) (base x) ih _

def leftSix (x : Fin 6) : List D12 := [[1],[2],[5],[6],[8],[3,10]][x.val]?.getD []
def rightSix (x : Fin 6) : List D12 := [[0,3,4,11],[3,7],[0,3,7,11],[4,9,11],[0,4,11],[7,11]][x.val]?.getD []
theorem six : ∀ x y, form (leftSix x) (leftSix y) = false ∧
    form (leftSix x) (rightSix y) = (x == y) := by decide +kernel

theorem exactLower (hn : 0 < n) (s : Sol a) : 64^k ≤ n := by
  rw [show 64 = 2^6 by decide,← Nat.pow_mul]
  apply flip_cost
  let V := Fin k × List D12
  let T (x : V) := ev a x.1 x.2
  let b (x y : V) := if x.1=y.1 then form x.2 y.2 else false
  have e (x y : V) : T x*T y = signed (b x y) (T y*T x) := by
    obtain ⟨i,l⟩ := x
    obtain ⟨j,r⟩ := y
    by_cases h : i=j
    · subst j
      simpa only [T,b,ite_true] using evSign s i l r
    · simpa only [T,b,ite_eq_right h,signed,Bool.false_eq_true,ite_false] using evCross s i j h l r
  have spec := (spectrum_of_matrices hn T (fun x => evSq hn s _ _) e).2
  let copy (i : Fin (6*k)) : Fin k := ⟨i.val/6,by omega⟩
  let loc (i : Fin (6*k)) : Fin 6 := ⟨i.val%6,by omega⟩
  let L (i) : V := (copy i,leftSix (loc i))
  let R (i) : V := (copy i,rightSix (loc i))
  have laws (i j) : b (L i) (L j) = false ∧ b (L i) (R j) = (i == j) := by
    have h := six (loc i) (loc j)
    by_cases eq : copy i = copy j
    · have u : (loc i == loc j) = (i == j) := by
        by_cases same : i = j
        · simp [same]
        have diff : loc i ≠ loc j := by
          intro el
          have ec : i.val / 6 = j.val / 6 := congrArg Fin.val eq
          have er : i.val % 6 = j.val % 6 := congrArg Fin.val el
          omega
        rw [beq_eq_false_iff_ne.mpr diff,beq_eq_false_iff_ne.mpr same]
      simp [b,L,R,eq,h.1,h.2,u]
    · have ne : i ≠ j := fun e => eq (congrArg copy e)
      simp [b,L,R,eq,ne]
  obtain ⟨signs,action⟩ := spec _ L (fun i j => (laws i j).1)
  refine ⟨signs,⟨⟨0,hn⟩,trivial⟩,fun x i => ?_⟩
  obtain ⟨y,hy⟩ := action x (R i)
  refine ⟨y,fun j => ?_⟩
  rw [hy,(laws j i).2]
  by_cases e : j = i
  · simp [e]
  · rw [beq_eq_false_iff_ne.mpr e,ite_eq_right e,Bool.xor_false]
#print axioms diagonal
#print axioms wiring
#print axioms baseSigns
#print axioms oneSign
#print axioms evSign
#print axioms evSq
#print axioms evCross
#print axioms six
#print axioms exactLower
end
end Poly
