import PositivePlane
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact
namespace Deriv
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- Three explicit existing calls. On a positive pair the last actor is x.
def mixed (x y w : P n) := T (F y (F x y)) (Witness.two D x y w)

def Domain (x y : P n) := Active D x ∧ Active D y ∧ Active D (x +ₒ y)
variable {M : P n → P n → P n → P n}
def Admissible (M : P n → P n → P n → P n) :=
  ∀ x y, Domain D x y → Fits D x y (M x y)
-- F15 with the map's full comparison table as record, one parent bit as target.
def RecoversBit (M : P n → P n → P n → P n) :=
  ∀ x y a b, Domain D x y → Domain D a b → Same D (M x y) (M a b) → B x y = B a b

include sym diag
theorem form (x y : P n) :
    mixed D x y = if B x y then T (x +ₒ y) else Witness.two D x y := by
  funext w
  cases k : B x y with
  | false =>
    have g : B Z (Witness.two D x y w) = false := by rw [pairD_symm D sym,zero_read]
    have f : F y (F x y) = Z := by simp [produceProfile,k,zero_read]
    simp only [mixed,f,Bool.false_eq_true,↓reduceIte]
    rw [turnProfile,ite_eq_right (Bool.eq_false_iff.mp g)]
  | true =>
    have h : B y (x +ₒ y) = true := by
      rw [Routing.addR,pairD_symm D sym y x,k,pairD_self D sym diag];rfl
    have f : F y (F x y) = x := by
      simp only [produceProfile,k,h,↓reduceIte];rw [Activity.comm y,Oriented.undo]
    have j : T x y = x +ₒ y := by rw [turnProfile,ite_eq_left k,Activity.comm]
    simp only [mixed,f,↓reduceIte,Witness.two]
    have inv : T x (T x w) = w := Consequences.cancellation D sym diag x w
    rw [Oriented.cross D sym diag x y,j,inv]

theorem realized (x y : P n) : Fits D x y (mixed D x y) := by
  have support (w) : Enact.Built x y w (mixed D x y w) := by
    have l : Enact.Built x y w x := .left
    have r : Enact.Built x y w y := .right
    exact (closed_ops D (closed_ops D r (closed_ops D l r).2).2
      (closed_ops D r (closed_ops D l .input).1).1).1
  refine ⟨?_,?_,support⟩
  · rw [form D sym diag]
    split
    · exact Turns.invariant D sym diag _
    · exact Witness.keeps D sym diag _ _
  · rw [form D sym diag]
    split
    · exact single D sym diag _
    · rename_i h; exact (reads_iff D sym diag).2 (Bool.eq_false_iff.mpr h)

theorem positive_case (h : B x y = true) : Domain D x y := by
  exact ⟨⟨y,h⟩,⟨x,(pairD_symm D sym _ _).trans h⟩,
    ⟨y,by rw [Routing.add,h,pairD_self D sym diag];rfl⟩⟩

omit diag in
theorem label (r : Reads D z U) (s : Reads D a V) (g : Same D U V) : Row D z a := by
  intro i
  rw [pairD_symm D sym i z,pairD_symm D sym i a,← r,← s,g i i]

omit diag in
theorem probes (d : Domain D x y) :
    ∃ i j, B i x = true ∧ B i y = true ∧ B (x +ₒ y) j = true := by
  obtain ⟨i,h,k⟩ := Activity.common D d.1 d.2.1
  obtain ⟨j,f⟩ := d.2.2
  exact ⟨i,j,(pairD_symm D sym _ _).trans h,(pairD_symm D sym _ _).trans k,f⟩

theorem disjoint (d : Domain D x y) (s : B x y = false) (p : B a b = true)
    (g : Same D (mixed D x y) (mixed D a b)) : False := by
  have l := label D sym (realized D sym diag x y).2.1 (realized D sym diag a b).2.1 g
  obtain ⟨i,j,h,k,f⟩ := probes D sym d
  apply two_maps D sym s h k f
  rw [form D sym diag,form D sym diag,s,p] at g
  intro r
  exact (Oriented.congrTurn D sym l (x:=j) (y:=j) (fun _ => rfl) r).trans (g j r).symm

theorem unique (m : Admissible D M) :
    RecoversBit D M ↔ ∀ x y, Domain D x y → Same D (M x y) (mixed D x y) := by
  constructor
  · intro bit x y d
    have f := m x y d
    rw [form D sym diag]
    cases s : B x y with
    | true => exact positive D sym diag s f
    | false =>
      obtain ⟨i,j,h,k,g⟩ := probes D sym d
      rcases dichotomy D sym diag s f.1 f.2.2 f.2.1 h k g with e|e
      · let v := j +ₒ (x +ₒ y)
        have p : B j v = true := by
          unfold v;rw [Routing.addR,pairD_self D sym diag,pairD_symm D sym j _,g];rfl
        have a := positive_case D sym diag p
        have u := positive D sym diag p (m j v a)
        have eq : j +ₒ v = x +ₒ y := Activity.cancel _ _
        rw [eq] at u
        have t := bit x y j v d a (fun w r => (e w r).trans (u w r).symm)
        rw [s,p] at t;contradiction
      · exact e
  · intro agree x y a b d f h
    have g : Same D (mixed D x y) (mixed D a b) := fun w r =>
      (agree x y d w r).symm.trans ((h w r).trans (agree a b f w r))
    cases s : B x y <;> cases p : B a b
    · rfl
    · exact (disjoint D sym diag d s p g).elim
    · exact (disjoint D sym diag f p s (fun w r => (g w r).symm)).elim
    · rfl

end Deriv
#print axioms Deriv.form
#print axioms Deriv.realized
#print axioms Deriv.positive_case
#print axioms Deriv.label
#print axioms Deriv.probes
#print axioms Deriv.disjoint
#print axioms Deriv.unique
