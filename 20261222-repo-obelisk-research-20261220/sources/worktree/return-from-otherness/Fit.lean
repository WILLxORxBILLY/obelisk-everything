import Triangle
import Silent

/-! The reference side alone supplies the outer law. Under separate
fits to each word, binary consistency of the second changes is
necessary and sufficient for observable return. -/
namespace ChangeQuestion.Fit
open Return Triangle
set_option autoImplicit false
variable {Q S T : Type} {M : Machine Q S} {B : Machine Q T} {s : S} {c : T}

theorem read (u : List Q) (i j : Q)
    (a : Agrees M B s c (u ++ [i,j,i])) :
    last M (go M s u) i j = last B (go B c u) i j ∧
    outer M (go M s u) i j = outer B (go B c u) i j := by
  have h := (cut u [i,j,i] a).2
  have f : diff M (go M s u) i j = diff B (go B c u) i j := h [] i j [i] rfl
  have l : last M (go M s u) i j = last B (go B c u) i j := h [i] j i [] rfl
  exact ⟨l,by rw [outer,outer,f,l]⟩

theorem transfer (co : ∀ t, Binary (last B t)) (fit : ∀ w, Agrees M B s c w) :
    Coherent M s := by
  intro u
  have eq : last M (go M s u) = last B (go B c u) := by
    funext i j
    exact (read u i j (fit _)).1
  rw [eq]
  exact co _

theorem automatic (e : ∀ t r i j, outer B t i j = outer B r i j)
    (fits : ∀ w, ∃ t, Agrees M B s t w) : Stable M s := by
  intro u i j
  obtain ⟨a,h⟩ := fits (u ++ [i,j,i])
  obtain ⟨b,k⟩ := fits ([] ++ [i,j,i])
  exact (read u i j h).2.trans ((e _ _ i j).trans (read [] i j k).2.symm)

theorem criterion (pool : List T)
    (e : ∀ t r i j, outer B t i j = outer B r i j)
    (co : ∀ t, Binary (last B t))
    (closed : ∀ q t, t ∈ pool → B.step q t ∈ pool)
    (fits : ∀ w, ∃ t ∈ pool, Agrees M B s t w) :
    (Coherent M s ↔ Record.Back M s) ∧
    (Record.Back M s ↔ ∃ t ∈ pool, ∀ w, Agrees M B s t w) ∧
    (Record.Back M s ↔ ∀ w, Record.Same M (go M s (w ++ w)) s) := by
  have st : Stable M s := automatic (B := B) e fun w => by
    obtain ⟨t,_,fit⟩ := fits w
    exact ⟨t,fit⟩
  have fromBack (a : Record.Back M s) : Coherent M s := by
    obtain ⟨_,_,fit⟩ := Record.shared M B s pool a closed fits
    exact transfer co fit
  refine ⟨⟨back st,fromBack⟩,⟨fun a => Record.shared M B s pool a closed fits,?_⟩,
    ⟨fun a => replay st (fromBack a),fun h w => ⟨w,h w⟩⟩⟩
  rintro ⟨_,_,fit⟩
  exact back st (transfer co fit)

open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

/-- The list of questions may consist only of X,Z,Y. Zero need
not be among them. Names may repeat or even be absent. -/
def native (label : Q → G) : Machine Q G where
  answer q p := chiB (label q) p
  step q p := add p (label q)

theorem reference (label : Q → G) (p : G) (i j : Q) :
    outer (native label) p i j = chiB (label i) (label j) ∧
    last (native label) p i j = xor (chiB (label i) p) (chiB (label j) p) := by
  have all : ∀ x y p : G,
      outer (native id) p x y = chiB x y ∧
      last (native id) p x y = xor (chiB x p) (chiB y p) := by
    simp only [G,Prod.forall]
    decide +kernel
  exact all _ _ _

theorem exact_criterion (label : Q → G)
    (fits : ∀ w, ∃ p, Agrees M (native label) s p w) :
    (Coherent M s ↔ Record.Back M s) ∧
    (Record.Back M s ↔ ∃ p, ∀ w, Agrees M (native label) s p w) ∧
    (Record.Back M s ↔ ∀ w, Record.Same M (go M s (w ++ w)) s) := by
  have full (p : G) : p ∈ allG := by
    rcases p with ⟨x,y⟩
    cases x <;> cases y <;> decide
  have h := criterion (B := native label) (M := M) (s := s) allG
    (fun t r i j => (reference label t i j).1.trans (reference label r i j).1.symm)
    (fun p => (binary_iff _).mpr ⟨fun i => chiB (label i) p,fun i j => (reference label p i j).2⟩)
    (fun _ _ _ => full _) (fun w => by
      obtain ⟨p,h⟩ := fits w
      exact ⟨p,full p,h⟩)
  simpa only [full,true_and] using h

end ChangeQuestion.Fit
#print axioms ChangeQuestion.Fit.read
#print axioms ChangeQuestion.Fit.transfer
#print axioms ChangeQuestion.Fit.automatic
#print axioms ChangeQuestion.Fit.criterion
#print axioms ChangeQuestion.Fit.reference
#print axioms ChangeQuestion.Fit.exact_criterion
