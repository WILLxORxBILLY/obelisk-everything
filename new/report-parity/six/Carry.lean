import Incidence
import CarryPair

/-!
Test the transport of active products in a supplied group mapping onto the
four-bit label space. No sign, kernel size or centrality is assumed.
-/
namespace Six.Transport
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 20000
local instance {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

theorem common (u v : V) (hu : u ≠ zero) (hv : v ≠ zero) :
    ∃ w, B w u = true ∧ B w v = true := by
  by_contra h
  exact (show ∀ a b, a ≠ zero → b ≠ zero → ¬ ∀ c, ¬ (B c a = true ∧ B c b = true)
    by decide) u v hu hv (fun w hw => h ⟨w,hw⟩)

theorem quiet (u : V) (hu : u ≠ zero) :
    ∃ w, w ≠ zero ∧ add u w ≠ zero ∧ B u w = false := by
  by_contra h
  exact (show ∀ a, a ≠ zero → ¬ ∀ c, ¬ (c ≠ zero ∧ add a c ≠ zero ∧ B a c = false)
    by decide) u hu (fun w hw => h ⟨w,hw⟩)

private theorem sym : ∀ u v, B u v = B v u := by decide
private theorem alt : ∀ u, B u u = false := by decide
private theorem lin : ∀ u x y, B u (add x y) = (B u x ^^ B u y) := by decide

variable {G : Type*} [Group G]
structure Labels (G : Type*) [Group G] where
  p : G → V
  onto : Function.Surjective p
  mul : ∀ x y, p (x*y) = add (p x) (p y)

variable (L : Labels G)
def rightTurn (c x : G) := if B (L.p c) (L.p x) then x*c else x
def Carries (c : G) : Prop :=
  ∀ x y, B (L.p x) (L.p y) = true →
    rightTurn L c (x*y) = rightTurn L c x * rightTurn L c y

theorem active {c y : G} (h : Carries L c) (act : B (L.p c) (L.p y) = true) :
    c*y*c = y := by
  have e := h (c*y) y (by rw [L.mul, sym,lin,alt,sym,act]; rfl)
  have a : B (L.p c) (L.p (c*y)) = true := by rw [L.mul,lin,alt,act]; rfl
  have d : B (L.p c) (L.p (c*y*y)) = false := by rw [L.mul,lin,a,act]; rfl
  simp only [rightTurn,d,a,act,Bool.false_eq_true,↓reduceIte] at e
  exact mul_left_cancel (a := c*y) (by rw [mul_assoc c y c,← mul_assoc (c*y) c,← e])

theorem silent {c y : G} (h : Carries L c) (nc : L.p c ≠ zero)
    (off : B (L.p c) (L.p y) = false) : Commute c y := by
  have aux (z : G) (nz : L.p z ≠ zero) (b : B (L.p c) (L.p z) = false) :
      c*z = z*c := by
    obtain ⟨v,hc,hz⟩ := common _ _ nc nz
    obtain ⟨x,rfl⟩ := L.onto v
    have e := h x z hz
    rw [sym] at hc
    simp only [rightTurn,L.mul,lin,hc,b,Bool.false_eq_true,↓reduceIte,Bool.xor_false] at e
    exact mul_left_cancel (a := x) (by rw [← mul_assoc,← e,mul_assoc])
  by_cases nz : L.p y = zero
  · have a : L.p (c*y) = L.p c := by
      rw [L.mul,nz]; exact (show ∀ u, add u zero = u by decide) _
    have e := aux (c*y) (a ▸ nc) (by rw [a,alt])
    exact mul_left_cancel (a := c) (by rw [e,mul_assoc])
  exact aux _ nz off

theorem test {c : G} (nc : L.p c ≠ zero) :
    Carries L c ↔ ∀ y, if B (L.p c) (L.p y) then c*y*c = y else c*y = y*c := by
  constructor
  · intro h y
    cases e : B (L.p c) (L.p y)
    · exact (silent L h nc e).eq
    · exact active L h e
  intro h x y _
  have e := h y
  unfold rightTurn
  rw [L.mul,lin]
  cases a : B (L.p c) (L.p x) <;> cases b : B (L.p c) (L.p y) <;>
    simp only [b,Bool.false_eq_true,↓reduceIte,Bool.xor_true,Bool.xor_false,Bool.not_true,Bool.not_false] at e ⊢
  · rw [mul_assoc]
  · rw [mul_assoc,mul_assoc,e]
  · rw [mul_assoc c y c] at e
    rw [mul_assoc,e]

theorem pair {x y : G} (hx : Carries L x) (hy : Carries L y)
    (a : B (L.p x) (L.p y) = true) :
    y^2 = x^2 ∧ (x*y)^2 = x^2 ∧ (x^2)^2 = 1 ∧ x*y = x^2*(y*x) := by
  have e := CarryPair.carry (active L hx a) (active L hy ((sym _ _).trans a))
  exact ⟨e.1,e.2.1,e.2.2.1,e.2.2.2.2.2⟩

def AllTurns := ∀ c, L.p c ≠ zero → Carries L c

theorem common_square (all : AllTurns L) (x y : G) (nx : L.p x ≠ zero) (ny : L.p y ≠ zero) :
    y^2 = x^2 := by
  obtain ⟨u,hx,hy⟩ := common _ _ nx ny
  obtain ⟨z,rfl⟩ := L.onto u
  have nz : L.p z ≠ zero := by
    intro e
    rw [e] at hx
    exact Bool.false_ne_true hx
  exact (pair L (all _ nz) (all _ ny) hy).1.trans (pair L (all _ nz) (all _ nx) hx).1.symm

theorem collapse (all : AllTurns L) (x : G) (nx : L.p x ≠ zero) : x^2 = 1 := by
  obtain ⟨u,nu,na,b⟩ := quiet _ nx
  obtain ⟨z,rfl⟩ := L.onto u
  exact CarryPair.commuting_collapse (silent L (all _ nx) nx b)
    (common_square L all _ _ nx nu) (common_square L all _ _ nx (by rw [L.mul]; exact na))


-- Requiring the transport test for every lift over each of the six directions.
def SixTurns := ∀ c, Q (L.p c) = true → Carries L c

theorem kernel_central (six : SixTurns L) (k : G) (hk : L.p k = zero) (x : G) :
    Commute x k := by
  have aux (c : G) (sel : Q (L.p c) = true) : c*k = k*c := by
    have nz : L.p c ≠ zero := by intro e; rw [e] at sel; contradiction
    exact (silent L (six _ sel) nz (by rw [hk]; exact (show ∀ a, B a zero = false by decide) _)).eq
  have witness : ∃ i j, edge i j = L.p x := by
    by_cases e : L.p x = zero
    · exact ⟨0,0,by rw [e]; rfl⟩
    obtain ⟨i,j,_,p⟩ := coverage _ e
    exact ⟨i,j,p⟩
  obtain ⟨i,j,ij⟩ := witness
  obtain ⟨u,hu⟩ := L.onto (pt i)
  have a := aux u ((support _).mpr ⟨i,hu⟩)
  have b := aux (u*x) ((support _).mpr ⟨j,by
    rw [L.mul,hu,← ij]
    exact (show ∀ v w, add v (add v w) = w by decide) _ _⟩)
  apply mul_left_cancel (a := u)
  rw [← mul_assoc,b,← mul_assoc,← a,mul_assoc]

theorem kernel_square (six : SixTurns L) (k : G) (hk : L.p k = zero) : k^2 = 1 := by
  obtain ⟨x,hx⟩ := L.onto (pt 0)
  obtain ⟨y,hy⟩ := L.onto (pt 1)
  have h : L.p (x*k) = pt 0 := by rw [L.mul,hx,hk]; rfl
  have t (u : G) (hu : L.p u = pt 0) : y^2 = u^2 :=
    (pair L (six u ((support _).mpr ⟨0,hu⟩)) (six y ((support _).mpr ⟨1,hy⟩))
      (by rw [hu,hy]; rfl)).1
  have e := t (x*k) h
  rw [t x hx,(kernel_central L six k hk x).mul_pow] at e
  exact mul_left_cancel (a := x^2) (e.symm.trans (mul_one _).symm)

theorem all_iff : AllTurns L ↔ ∀ x : G, x^2 = 1 := by
  constructor
  · intro all x
    by_cases nz : L.p x = zero
    · exact kernel_square L (fun c hc => all c (by intro e; rw [e] at hc; contradiction)) x nz
    exact collapse L all _ nz
  intro sq c nc
  have inv (x : G) : x⁻¹ = x := inv_eq_of_mul_eq_one_right (by rw [← pow_two,sq])
  apply (test L nc).mpr
  intro y
  have cm : c*y = y*c := by
    calc
      c*y = (c*y)⁻¹ := (inv _).symm
      _ = y*c := by rw [mul_inv_rev,inv,inv]
  split
  · rw [cm,mul_assoc,← pow_two,sq,mul_one]
  exact cm

#print axioms common
#print axioms quiet
#print axioms active
#print axioms silent
#print axioms test
#print axioms pair
#print axioms common_square
#print axioms collapse
#print axioms kernel_central
#print axioms kernel_square
#print axioms all_iff
end Six.Transport
