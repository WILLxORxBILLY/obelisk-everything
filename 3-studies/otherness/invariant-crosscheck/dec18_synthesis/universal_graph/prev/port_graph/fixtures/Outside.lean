import Recovery
namespace Outside
open Classical
variable {I : Type} (B : I → I → Bool)

noncomputable def K (x y : I) : Bool :=
  if B x = B y then false else !(B x y)

def Third := ∀ x y, B x y = true →
  ∃ t, B t ≠ B x ∧ B t ≠ B y ∧ B x t ≠ B y t

def Reflects := ∀ x y, K B x = K B y → B x = B y

theorem third_iff (sym : ∀ x y, B x y = B y x) (diag : ∀ x, B x x = false) :
    Third B ↔ Reflects B := by
  constructor
  · intro h x y e
    apply Classical.byContradiction
    intro n
    have p : B x y = true := by
      have g := congrFun e y
      simp [K,n] at g
      exact g
    obtain ⟨t,a,b,c⟩ := h x y p
    have g := congrFun e t
    simp [K,Ne.symm a,Ne.symm b,c] at g
  · intro h x y p
    apply Classical.byContradiction
    intro bad
    have e : K B x = K B y := by
      funext t
      have a : B t = B x → B x t = false ∧ B y t = true := by
        intro u
        rw [sym x t, sym y t, u, diag,p]
        exact ⟨rfl,rfl⟩
      have b : B t = B y → B x t = true ∧ B y t = false := by
        intro u
        rw [sym x t, sym y t, u, diag,sym y x,p]
        exact ⟨rfl,rfl⟩
      have c : B t ≠ B x → B t ≠ B y → B x t = B y t :=
        fun m n => byContradiction fun d => bad ⟨t,m,n,d⟩
      unfold K
      grind
    have g := congrFun (h x y e) y
    rw [diag,p] at g
    contradiction

theorem recovery (sym : ∀ x y, B x y = B y x) (diag : ∀ x, B x x = false) :
    (∃ f : {r // ∃ x, K B x = r} → (I → Bool),
      ∀ x, f ⟨K B x,x,rfl⟩ = B x) ↔ Third B := by
  rw [Obelisk.recovery_iff_constant_on_fibres,third_iff B sym diag]
  rfl

theorem roundtrip (sym : ∀ x y, B x y = B y x) (diag : ∀ x, B x x = false) :
    K (K B) = B ↔ Third B := by
  rw [third_iff B sym diag]
  have keep : ∀ x y, B x = B y → K B x = K B y := by
    intro x y h
    funext t
    simp only [K,h]
  constructor
  · intro e x y h
    rw [← e]
    funext t
    change (if K B x = K B t then false else !(K B x t)) = (if K B y = K B t then false else !(K B y t))
    rw [h]
  · intro h
    funext x y
    by_cases a : B x = B y
    · rw [K, ite_eq_left (keep x y a), a, diag]
    · have n : K B x ≠ K B y := fun e => a (h x y e)
      rw [K, ite_eq_right n, K, ite_eq_right a, Bool.not_not]
end Outside
#print axioms Outside.recovery
#print axioms Outside.roundtrip

namespace Outside
variable {I : Type} (B : I → I → Bool)

def Closed := ∀ x y, B x y = true → ∃ z, ∀ t, B z t = (B x t ^^ B y t)

def Island := ∃ x y z, B x y = true ∧ (∀ t, B z t = (B x t ^^ B y t)) ∧
  ∀ t, B t ≠ B x → B t ≠ B y → B t ≠ B z → B x t = false ∧ B y t = false

theorem islands (sym : ∀ x y, B x y = B y x) (diag : ∀ x, B x x = false)
    (cl : Closed B) : Third B ↔ ¬ Island B := by
  constructor
  · rintro h ⟨x,y,z,p,g,k⟩
    obtain ⟨t,a,b,c⟩ := h x y p
    have n : B t ≠ B z := by
      intro e
      have r := diag t
      rw [e,g] at r
      revert r c
      cases B x t <;> cases B y t <;> decide
    obtain ⟨u,v⟩ := k t a b n
    exact c (u.trans v.symm)
  · intro h x y p
    obtain ⟨z,g⟩ := cl x y p
    apply Classical.byContradiction
    intro bad
    apply h
    refine ⟨x,y,z,p,g,?_⟩
    intro t a b c
    have e : B x t = B y t := Classical.byContradiction fun n => bad ⟨t,a,b,n⟩
    cases f : B x t with
    | false => exact ⟨rfl,e.symm.trans f⟩
    | true =>
      obtain ⟨w,u⟩ := cl x t f
      have r : B x w = true := by rw [sym,u,diag,sym t x,f]; rfl
      have s : B y w = false := by rw [sym,u,p,sym t y,← e,f]; rfl
      have m : B w ≠ B x := by
        intro l
        rw [sym x w,l,diag] at r
        contradiction
      have n : B w ≠ B y := by
        intro l
        apply c
        funext i
        have v := u i
        rw [l] at v
        rw [g, v]
        cases B x i <;> cases B t i <;> rfl
      exact False.elim (bad ⟨w,m,n,by rw [r,s]; decide⟩)
end Outside
#print axioms Outside.islands
