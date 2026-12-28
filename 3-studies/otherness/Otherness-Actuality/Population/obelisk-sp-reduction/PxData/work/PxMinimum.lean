import PxRules
set_option autoImplicit false
namespace PauliWord
open Obelisk.BinarySign Signed

def P₀ := zword ![false,false,false,false]
def P₉ := zword ![true,false,false,true]
def P₁₀ := zword ![false,true,false,true]
def P₁₁ := zword ![true,true,false,true]
def P₁₂ := zword ![false,false,true,true]
def P₁₄ := zword ![false,true,true,true]
def residual := xword ![true,true,false,false]
def Sq (x p : Word 4) := Function.Involutive (U x p)
def Cm (x y p q : Word 4) := Function.Commute (U x p) (U y q)

theorem sqPass (x p : Word 4)
    (h : data (x.mul x) = data (Iw 4) ∧ skew radical x = false ∧
      skew x p = true ∧ skew radical p = true) : Sq x p := by
  obtain ⟨a,b,c,d⟩ := h
  have r : axis radical := by unfold axis; apply dataInj; decide +kernel
  apply (squareIff x radical p (dataInj a) r b).mpr
  intro w
  simp [squareDelta,c,d]

theorem commutePass (x y p q : Word 4)
    (h : skew radical x = false ∧ skew radical y = false ∧ skew x y = false ∧
      skew y p = false ∧ skew x q = false ∧ skew radical p = skew radical q) :
    Cm x y p q := by
  obtain ⟨a,b,c,d,e,f⟩ := h
  apply (commuteIff x y radical p q a b c).mpr
  intro w
  simp [commDelta,d,e,f]

theorem deletion0 : Cm A B P₀ P₀ ∧ Cm A C P₀ P₀ ∧ Cm A D P₀ P₀ :=
  ⟨commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide),
   commutePass _ _ _ _ (by decide)⟩
theorem deletion1 : Sq A P₁₂ ∧ Cm A C P₁₂ P₉ ∧ Cm A D P₁₂ P₉ :=
  ⟨sqPass _ _ (by decide),commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide)⟩
theorem deletion2 : Sq A P₁₀ ∧ Cm A B P₁₀ P₉ ∧ Cm A D P₁₀ P₉ :=
  ⟨sqPass _ _ (by decide),commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide)⟩
theorem deletion3 : Sq A P₁₄ ∧ Cm A B P₁₄ P₉ ∧ Cm A C P₁₄ P₉ :=
  ⟨sqPass _ _ (by decide),commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide)⟩

def XXII (x y p : Word 4) := ∀ w, U x p (U y p w) =
  bump (phase (skew w residual)) (U y p (U x p w))

theorem defectTest (x y p : Word 4)
    (h : skew radical x = false ∧ skew radical y = false ∧ skew x y = false ∧
      skew y p = true ∧ skew x p = true ∧ data (y.mul x) = data residual) :
    XXII x y p ∧ ¬ Cm x y p p := by
  obtain ⟨a,b,c,d,e,f⟩ := h
  have law : XXII x y p := by
    intro w
    have k : skew w residual = (skew w y ^^ skew w x) := by
      rw [← dataInj f,skew_swap w,skew_mul,skew_swap y w,skew_swap x w]
    rw [show U x p (U y p w) = _ from commRule x y radical p p w a b c,k]
    simp [commDelta,d,e,U]
  refine ⟨law,?_⟩
  intro cm
  have t := (law Z₁).symm.trans (cm Z₁)
  exact phase_ne _ t

theorem optimalWords :
    Sq A P₁₂ ∧ Sq B P₁₂ ∧ Sq C P₁₁ ∧ Sq D P₁₁ ∧
    Cm A C P₁₂ P₁₁ ∧ Cm A D P₁₂ P₁₁ ∧ Cm B C P₁₂ P₁₁ ∧ Cm B D P₁₂ P₁₁ ∧
    (XXII A B P₁₂ ∧ ¬ Cm A B P₁₂ P₁₂) ∧ (XXII C D P₁₁ ∧ ¬ Cm C D P₁₁ P₁₁) :=
  ⟨sqPass _ _ (by decide),sqPass _ _ (by decide),sqPass _ _ (by decide),sqPass _ _ (by decide),
    commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide),
    commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide),
    defectTest _ _ _ (by decide),defectTest _ _ _ (by decide)⟩

#print axioms sqPass
#print axioms commutePass
#print axioms deletion0
#print axioms deletion1
#print axioms deletion2
#print axioms deletion3
#print axioms defectTest
#print axioms optimalWords
end PauliWord
