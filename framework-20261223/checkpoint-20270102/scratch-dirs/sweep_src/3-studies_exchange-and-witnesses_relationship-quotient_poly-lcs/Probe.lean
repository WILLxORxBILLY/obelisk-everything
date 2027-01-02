import Obelisk
import Exact
import Obelisk.Readings.BinarySign
import Lower
import Upper
import Bridge
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
open ObeliskV6.Analysis.DetectorTransfer.Devices
namespace Poly
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000
variable {k n : ℕ}

def Ref (A : Op n) := Aᴴ = A ∧ A*A = 1
def Ordinary (A B C : Op n) (p : Bool := false) :=
  Ref A ∧ Ref B ∧ Ref C ∧ A*B=B*A ∧ A*C=C*A ∧ B*C=C*B ∧ A*B*C=signed p 1

theorem toOrd {A B C : Op n} {p : Bool} (a : Ref A) (b : Ref B)
    (r : Row3 A B C p) : Ordinary A B C p := by
  have e : A*B=B*A := r.1.trans r.2.symm
  have u : A*(A*B)=A*B*A := by rw [Matrix.mul_assoc A B,← e]
  have v : B*(A*B)=A*B*B := by rw [← Matrix.mul_assoc,← e]
  have t : A*B*(A*B)=1 := by
    rw [← Matrix.mul_assoc,u.symm,← Matrix.mul_assoc,a.2,Matrix.one_mul,b.2]
  have f : (A*B)ᴴ = A*B := by rw [conjTranspose_mul,a.1,b.1,e]
  have g : C = signed p (A*B) := by rw [r.1]; cases p <;> simp [signed]
  rw [g]
  refine ⟨a,b,⟨?_,?_⟩,e,?_,?_,?_⟩ <;> cases p <;> simp [signed,f,t,u,v]

theorem fromOrd {A B C : Op n} {p : Bool} (o : Ordinary A B C p) : Row3 A B C p := by
  obtain ⟨_,_,c,e,_,_,h⟩ := o
  have u := congrArg (fun X => X*C) h
  have t : A*B = signed p C := by
    cases p <;> simpa [signed,Matrix.mul_assoc,c.2] using u
  exact ⟨t,e.symm.trans t⟩

def SquareRows (A B C D : Op n) :=
  ∃ E F G H J : Op n, Ordinary A B E ∧ Ordinary C D F ∧ Ordinary G H J ∧
    Ordinary A C G ∧ Ordinary B D H ∧ Ordinary E F J true

theorem square_iff {A B C D : Op n} (a : Ref A) (b : Ref B) (c : Ref C) (d : Ref D) :
    SquareRows A B C D ↔ Grid A B C D := by
  constructor
  · rintro ⟨E,F,G,H,J,r,s,t,u,v,w⟩
    exact ⟨E,F,G,H,J,fromOrd r,fromOrd s,fromOrd t,fromOrd u,fromOrd v,fromOrd w⟩
  · rintro ⟨E,F,G,H,J,r,s,t,u,v,w⟩
    have ab := toOrd a b r
    have cd := toOrd c d s
    have ac := toOrd a c u
    have bd := toOrd b d v
    exact ⟨E,F,G,H,J,ab,cd,toOrd ac.2.2.1 bd.2.2.1 t,ac,bd,toOrd ab.2.2.1 cd.2.2.1 w⟩

-- Digit 0 denotes a fixed constant. Each existential binder is local to its
-- occurrence. Six supplies the cross pairs and product of two positive rows.
structure LCS (a : Lab k → Op n) : Prop where
  zero : ∀ i, a (i,0) = 1
  refs : ∀ x, Ref (a x)
  rows : ∀ i x y z, (x,y,z) ∈ seed → Ordinary (a (i,x)) (a (i,y)) (a (i,z))
  triples : ∀ i x y, (x,y) ∈ pairs → ∃ E, Ordinary (a (i,x)) (a (i,y)) E
  squares : ∀ i x y z w, (x,y,z,w) ∈ boxes → SquareRows (a (i,x)) (a (i,y)) (a (i,z)) (a (i,w))
  joined : ∀ i j, i < j → ∀ r ∈ bridges, ∀ s ∈ bridges, Six a i j r s

theorem lcs_iff {a : Lab k → Op n} : LCS a ↔ Sol a := by
  rw [← normalize]
  constructor
  · intro h
    refine ⟨⟨h.zero,fun x => (h.refs x).1,fun x => (h.refs x).2,
      fun i x y z r => fromOrd (h.rows i x y z r),?_,?_⟩,h.joined⟩
    · intro i x y r
      obtain ⟨E,e⟩ := h.triples i x y r
      exact ⟨E,fromOrd e⟩
    · intro i x y z w r
      exact (square_iff (h.refs _) (h.refs _) (h.refs _) (h.refs _)).mp (h.squares i x y z w r)
  · rintro ⟨l,j⟩
    have f (x) : Ref (a x) := ⟨l.herm x,l.inv x⟩
    refine ⟨l.zero,f,fun i x y z r => toOrd (f _) (f _) (l.rows i x y z r),?_,?_,j⟩
    · intro i x y r
      obtain ⟨E,e⟩ := l.triples i x y r
      exact ⟨E,toOrd (f _) (f _) e⟩
    · intro i x y z w r
      exact (square_iff (f _) (f _) (f _) (f _)).mpr (l.squares i x y z w r)

abbrev Variables (k : ℕ) := Fin k × (Fin 1023 ⊕ Fin pairs.length ⊕ Fin boxes.length × Fin 5)
abbrev Equations (k : ℕ) :=
  (Fin k × (Fin seed.length ⊕ Fin pairs.length ⊕ Fin boxes.length × Fin 6)) ⊕
  ((Σ j : Fin k, Fin j.val) × Fin bridges.length × Fin bridges.length)

theorem size (k : ℕ) : Fintype.card (Variables k) = 1201*k ∧
    Fintype.card (Equations k) = 1290*k + 1764*(k*(k-1)/2) := by
  have p : pairs.length = 38 := by decide +kernel
  have b : boxes.length = 28 := by decide +kernel
  have e : bridges.length = 42 := by decide +kernel
  have j : (∑ i : Fin k, i.val) = k*(k-1)/2 := by
    rw [Fin.sum_univ_eq_sum_range (fun i => i),Finset.sum_range_id]
  simp only [Variables,Equations,Fintype.card_prod,Fintype.card_sum,Fintype.card_sigma,
    Fintype.card_fin,seed_count,p,b,e,j]
  constructor <;> ring

-- Cells includes all five witnesses, even when distinct labels have equal values.
def Cells (A B C D E F G H J : Op n) :=
  Ordinary A B E ∧ Ordinary C D F ∧ Ordinary G H J ∧
    Ordinary A C G ∧ Ordinary B D H ∧ Ordinary E F J true

inductive Listed (a : Lab k → Op n) : Op n → Prop
  | original (x : Lab k) : Listed a (a x)
  | fresh (i : Fin k) (x y : Digit) (h : (x,y) ∈ pairs) (E : Op n)
      (t : Ordinary (a (i,x)) (a (i,y)) E) : Listed a E
  | square (i : Fin k) (x y z w : Digit) (h : (x,y,z,w) ∈ boxes) (E F G H J X : Op n)
      (t : Cells (a (i,x)) (a (i,y)) (a (i,z)) (a (i,w)) E F G H J)
      (m : X ∈ [E,F,G,H,J]) : Listed a X

-- Multiplicative Pauli group in a common tensor layout. LCS requires
-- self-adjointness separately, excluding imaginary phases on observables.
inductive PW (s : Shape n) : Op n → Prop
  | atom {X} : Has s X → PW s X
  | mul {X Y} : PW s X → PW s Y → PW s (X*Y)

theorem listed_closure {a : Lab k → Op n} (l : LCS a) {P : Op n → Prop}
    (orig : ∀ x, P (a x)) (mul : ∀ X Y, P X → P Y → P (X*Y))
    {X} (h : Listed a X) : Ref X ∧ P X := by
  have row {A B C : Op n} (r : Ordinary A B C) (u : P A) (v : P B) : Ref C ∧ P C := by
    have e : A*B=C := (fromOrd r).1
    exact ⟨r.2.2.1,e ▸ mul A B u v⟩
  cases h with
  | original x => exact ⟨l.refs x,orig x⟩
  | fresh _ _ _ _ _ t => exact row t (orig _) (orig _)
  | square i x y z w _ E F G H J X t m =>
    obtain ⟨ab,cd,gh,ac,bd,_⟩ := t
    have g := row ac (orig _) (orig _)
    have b := row bd (orig _) (orig _)
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl
    · exact row ab (orig _) (orig _)
    · exact row cd (orig _) (orig _)
    · exact g
    · exact b
    · exact row gh g.2 b.2

theorem pw_sign {s : Shape n} {X Y} (x : PW s X) (y : PW s Y) :
    ∃ e, X*Y = signed e (Y*X) := by
  have prod {A B C : Op n} {p q : Bool}
      (h : A*C = signed p (C*A)) (g : B*C = signed q (C*B)) :
      (A*B)*C = signed (p ^^ q) (C*(A*B)) := by
    simpa only [one_smul] using combine_sign h g 1
  induction x with
  | atom x =>
    induction y with
    | atom y => exact sign_of_has x y
    | mul _ _ u v =>
      obtain ⟨_,h⟩ := u
      obtain ⟨_,g⟩ := v
      exact ⟨_,reverse_sign (prod (reverse_sign h) (reverse_sign g))⟩
  | mul _ _ u v =>
    obtain ⟨_,h⟩ := u
    obtain ⟨_,g⟩ := v
    exact ⟨_,prod h g⟩

def AllCentral (a : Lab k → Op n) :=
  ∀ X Y Z, Listed a X → Listed a Y → Listed a Z →
    Z * commutator X Y = commutator X Y * Z
def AllPauli (a : Lab k → Op n) :=
  ∃ s : Shape n, ∀ X, Listed a X → Ref X ∧ PW s X

theorem extendPauli {a : Lab k → Op n} (l : LCS a) (p : Pauli a) : AllPauli a := by
  obtain ⟨s,h⟩ := p
  exact ⟨s,fun _ x => listed_closure l (P := PW s) (fun i => .atom (h i))
    (fun _ _ u v => .mul u v) x⟩

theorem extendCentral {a : Lab k → Op n} (p : AllPauli a) : AllCentral a := by
  obtain ⟨s,h⟩ := p
  intro X Y Z x y _
  obtain ⟨xx,u⟩ := h X x
  obtain ⟨yy,v⟩ := h Y y
  obtain ⟨e,t⟩ := pw_sign u v
  rw [scalar_comm xx.2 yy.2 (i := e) t]
  cases e <;> simp [signed]

def Feasible (k d : ℕ) := 0 < d ∧ ∃ a : Lab k → Op d, LCS a
def CentralDim (k d : ℕ) := 0 < d ∧ ∃ a : Lab k → Op d, LCS a ∧ AllCentral a
def PauliDim (k d : ℕ) := 0 < d ∧ ∃ a : Lab k → Op d, LCS a ∧ AllPauli a

theorem unitaryCost {d : ℕ} (h : Feasible k d) : 64^k ≤ d := by
  obtain ⟨pos,_,l⟩ := h
  exact exactLower pos (lcs_iff.mp l)

theorem centralCost {d : ℕ} (h : CentralDim k d) : 128^k ≤ d := by
  obtain ⟨pos,_,l,c⟩ := h
  apply lower pos (lcs_iff.mp l).core
  exact fun x y z => c _ _ _ (.original x) (.original y) (.original z)

theorem included {d : ℕ} (h : PauliDim k d) : CentralDim k d := by
  obtain ⟨pos,a,l,p⟩ := h
  exact ⟨pos,a,l,extendCentral p⟩

theorem signed_lcs_dimension_gap (k : ℕ) :
    Fintype.card (Variables k) = 1201*k ∧
    Fintype.card (Equations k) = 1290*k + 1764*(k*(k-1)/2) ∧
    IsLeast {d | Feasible k d} (64^k) ∧ IsLeast {d | CentralDim k d} (128^k) ∧
    IsLeast {d | PauliDim k d} (128^k) ∧
    2^k * 64^k = (128:ℕ)^k := by
  have top : PauliDim k (128^k) :=
    ⟨by positivity,_,lcs_iff.mpr (largeSol k),extendPauli (lcs_iff.mpr (largeSol k)) (upper k)⟩
  exact ⟨(size k).1,(size k).2,⟨⟨by positivity,_,lcs_iff.mpr (unitary k)⟩,fun _ h => unitaryCost h⟩,
    ⟨included top,fun _ h => centralCost h⟩,⟨top,fun _ h => centralCost (included h)⟩,
    by rw [← Nat.mul_pow]⟩

-- Losing the copy-joining flag erases a dimension distinction.
def cost (join : Bool) : ℕ := if join then 128^2 else 128
theorem repair :
    (¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → ℕ, ∀ b : Bool, f ⟨(),b,rfl⟩ = cost b) ∧
    (∃ f : Bool → ℕ, ∀ b, f b = cost b) := by
  refine ⟨fun h => ?_,cost,fun _ => rfl⟩
  have t := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) cost).mp h false true rfl
  exact (by decide : cost false ≠ cost true) t

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms toOrd
#print axioms fromOrd
#print axioms square_iff
#print axioms lcs_iff
#print axioms size
#print axioms listed_closure
#print axioms pw_sign
#print axioms extendPauli
#print axioms extendCentral
#print axioms unitaryCost
#print axioms centralCost
#print axioms included
#print axioms signed_lcs_dimension_gap
#print axioms repair
end
end Poly
