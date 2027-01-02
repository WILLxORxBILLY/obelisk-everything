import Base
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
namespace Poly
noncomputable section
set_option maxRecDepth 32000
set_option maxHeartbeats 64000000
set_option exponentiation.threshold 1024
variable {k n : ℕ}

def ids : List ℕ := [0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,19,20,21,22,23,24,25,
  26,27,29,30,31,32,33,36,687,702,716,745,761,775,792,807,855]
def bridges := ids.map lookup
def letters (r : Row) := [r.1,r.2.1,r.2.2]
def starts := bridges.flatMap letters
def closeMask : ℕ → ℕ
  | 0 => starts.foldl mark 0
  | t+1 => seed.foldl advance (closeMask t)
theorem closed : closeMask 13 = 2^1024-2 := by decide +kernel
theorem selected (r) (h : r ∈ bridges) : r ∈ seed := by
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp h
  have bound : ids.all (fun j => decide (j < 1084)) = true := by decide +kernel
  have b : i < seed.length := seed_count.symm ▸ (of_decide_eq_true (List.all_eq_true.mp bound i hi))
  simp only [lookup,List.getElem?_eq_getElem b,Option.getD_some]
  exact List.getElem_mem _

-- Propagate any predicate closed under taking the third member of a seed triple.
theorem generate (P : Digit → Prop) (zero : P 0) (init : ∀ x ∈ starts, P x)
    (step : ∀ x y z, (x,y,z) ∈ seed →
      (P x → P y → P z) ∧ (P x → P z → P y) ∧ (P y → P z → P x)) :
    ∀ x, P x := by
  let Good (m : ℕ) := ∀ a : Digit, m.testBit a.val = true → P a
  have add (m) (a : Digit) (p : Good m) (e : P a) : Good (mark m a) := by
    intro b hb
    simp only [mark,unit,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq] at hb
    rcases hb with h|h
    · exact p b h
    · exact (Fin.ext h : a = b) ▸ e
  have go {α : Type} (f : ℕ → α → ℕ) (xs : List α) (m : ℕ) (ok : Good m)
      (walk : ∀ x ∈ xs, ∀ w, Good w → Good (f w x)) : Good (xs.foldl f m) := by
    induction xs generalizing m with
    | nil => exact ok
    | cons a l ih =>
      exact ih _ (walk a (by simp) _ ok) (fun x hx => walk x (by simp [hx]))
  have ok (t) : Good (closeMask t) := by
    induction t with
    | zero => exact go mark starts 0 (by intro x; simp) (fun x hx w p => add w x p (init x hx))
    | succ t ih =>
      apply go advance seed _ ih
      rintro ⟨x,y,z⟩ h m p
      obtain ⟨u,v,w⟩ := step x y z h
      unfold advance
      dsimp only
      split
      · next e => exact add m _ p (u (p _ (Bool.and_eq_true_iff.mp e).1) (p _ (Bool.and_eq_true_iff.mp e).2))
      split
      · next e => exact add m _ p (v (p _ (Bool.and_eq_true_iff.mp e).1) (p _ (Bool.and_eq_true_iff.mp e).2))
      split
      · next e => exact add m _ p (w (p _ (Bool.and_eq_true_iff.mp e).1) (p _ (Bool.and_eq_true_iff.mp e).2))
      exact p
  intro x
  by_cases h : x = 0
  · exact h.symm ▸ zero
  apply ok 13
  rw [closed]
  exact (Seed.directions.2 x).2 h

structure Local (a : Lab k → Op n) : Prop where
  zero : ∀ i, a (i,0) = 1
  herm : ∀ x, (a x)ᴴ = a x
  inv : ∀ x, a x * a x = 1
  rows : ∀ i x y z, (x,y,z) ∈ seed → Row3 (a (i,x)) (a (i,y)) (a (i,z))
  triples : ∀ i x y, (x,y) ∈ pairs → ∃ E, Row3 (a (i,x)) (a (i,y)) E
  squares : ∀ i x y z w, (x,y,z,w) ∈ boxes → Grid (a (i,x)) (a (i,y)) (a (i,z)) (a (i,w))

def triple (a : Lab k → Op n) (i : Fin k) (r : Row) :=
  a (i,r.1)*a (i,r.2.1)*a (i,r.2.2)

-- Within-triple commutation is already required by Local.
def Six (a : Lab k → Op n) (i j : Fin k) (r s : Row) :=
  triple a i r * triple a j s = 1 ∧
    ∀ x ∈ letters r, ∀ y ∈ letters s, a (i,x)*a (j,y) = a (j,y)*a (i,x)

def Binary (a : Lab k → Op n) :=
  Local a ∧ ∀ i j, i < j → ∀ r ∈ bridges, ∀ s ∈ bridges, Six a i j r s

variable {a : Lab k → Op n}
theorem propagate (l : Local a) (i : Fin k) (B : Op n)
    (h : ∀ x ∈ starts, a (i,x)*B = B*a (i,x)) : ∀ x, a (i,x)*B = B*a (i,x) := by
  have mul {X Y Z : Op n} (e : X*Y = Z) (u : X*B=B*X) (v : Y*B=B*Y) :
      Z*B=B*Z := by rw [← e,Matrix.mul_assoc,v,← Matrix.mul_assoc,u,Matrix.mul_assoc]
  apply generate _ (by rw [l.zero,Matrix.one_mul,Matrix.mul_one]) h
  intro x y z row
  have e : a (i,x)*a (i,y) = a (i,z) := (l.rows i x y z row).1
  have f : a (i,x)*a (i,z) = a (i,y) := by rw [← e,← Matrix.mul_assoc,l.inv,Matrix.one_mul]
  have g : a (i,y)*a (i,z) = a (i,x) := by
    have v : a (i,y)*a (i,x) = a (i,z) := (l.rows i x y z row).2
    rw [← v,← Matrix.mul_assoc,l.inv,Matrix.one_mul]
  exact ⟨mul e,mul f,mul g⟩

theorem normalize : Binary a ↔ Sol a := by
  constructor
  · rintro ⟨l,b⟩
    have cross (i j) (lt : i < j) (x y) : a (i,x)*a (j,y) = a (j,y)*a (i,x) := by
      apply propagate l i _ _ x
      intro u hu
      symm
      apply propagate l j _ _ y
      intro v hv
      obtain ⟨r,hr,ur⟩ := List.mem_flatMap.mp hu
      obtain ⟨s,hs,vs⟩ := List.mem_flatMap.mp hv
      exact ((b i j lt r hr s hs).2 u ur v vs).symm
    refine ⟨l.zero,l.herm,l.inv,l.rows,?_,l.triples,l.squares⟩
    intro i j ne x y
    rcases lt_or_gt_of_ne ne with h|h
    · exact cross i j h x y
    · exact (cross j i h y x).symm
  · intro s
    refine ⟨⟨s.zero,s.herm,s.inv,s.rows,s.triples,s.squares⟩,?_⟩
    intro i j lt r hr t ht
    have one (p : Fin k) (w : Row) (hw : w ∈ bridges) : triple a p w = 1 := by
      have e : a (p,w.1)*a (p,w.2.1) = a (p,w.2.2) := (s.rows p _ _ _ (selected w hw)).1
      rw [triple,e,s.inv]
    exact ⟨by rw [one i r hr,one j t ht,Matrix.one_mul],fun x _ y _ => s.cross i j lt.ne x y⟩

#print axioms closed
#print axioms selected
#print axioms generate
#print axioms propagate
#print axioms normalize
end
end Poly
