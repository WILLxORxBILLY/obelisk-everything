import Triangle
open Other
namespace Direct
open Classical
variable {I Y : Type} (B : I → I → Bool)

def respects (f : I → Y) := ∀ x y, B x y = true → f x ≠ f y
def faithful (B : I → I → Bool) := ∀ x y, apart B x y → B x y = true

theorem logical (x y : I) (d : apart B x y) : x ≠ y := by
  obtain ⟨_,n⟩ := d
  rintro rfl
  exact n rfl

theorem fixed_iff (diag : ∀ x, B x x = false) :
    distinguish B = B ↔ faithful B := by
  constructor
  · intro g x y d
    rw [← g]
    exact decide_eq_true d
  · intro h
    funext x y
    cases e : B x y
    · exact decide_eq_false (fun n => Bool.false_ne_true (e.symm.trans (h x y n)))
    · exact decide_eq_true (native B diag x y e x).1

-- A witness to nonnecessity. Only the external code identifies the two inputs.
noncomputable def pool (x y z : I) := if z = x then y else z

theorem pooled (sym : ∀ a b, B a b = B b a) (diag : ∀ a, B a a = false)
    (x y : I) (e : B x y = false) : respects B (pool x y) := by
  intro a b k h
  by_cases u : a = x <;> by_cases v : b = x <;> simp [pool,u,v] at h <;>
    grind

theorem encode_iff (sym : ∀ a b, B a b = B b a) (diag : ∀ a, B a a = false) :
    distinguish B = B ↔ ∀ f : I → I, respects B f → Rec f B := by
  rw [fixed_iff B diag]
  constructor
  · intro h f a
    rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
    intro x y same
    funext t
    by_contra n
    exact a x y (h x y ⟨t,n⟩) same
  · intro k x y d
    cases e : B x y
    · have g := (Obelisk.recovery_iff_constant_on_fibres _ _).mp
        (k _ (pooled B sym diag x y e)) x y (by simp [pool,Ne.symm (logical B x y d)])
      obtain ⟨t,n⟩ := d
      exact False.elim (n (congrFun g t))
    · rfl

def extendsTo (C : I → I → Bool) :=
  distinguish C = C ∧ ∀ x y, B x y = true → C x y = true

noncomputable def codeTable (f : I → Y) (x y : I) := decide (f x ≠ f y)

theorem code_fixed (f : I → Y) : distinguish (codeTable f) = codeTable f := by
  rw [fixed_iff _ (by simp [codeTable])]
  rintro a b ⟨t,k⟩
  apply decide_eq_true
  intro e
  exact k (by simp [codeTable,e])

theorem intersection (sym : ∀ a b, B a b = B b a) (diag : ∀ a, B a a = false)
    (x y : I) :
    B x y = true ↔ ∀ C, extendsTo B C → C x y = true := by
  constructor
  · exact fun e _ h => h.2 x y e
  intro all
  cases e : B x y
  · let f := pool x y
    have h : extendsTo B (codeTable f) :=
      ⟨code_fixed f,fun a b k => decide_eq_true (pooled B sym diag x y e a b k)⟩
    have bad := all _ h
    by_cases g : y = x <;> simp [codeTable,f,pool,g] at bad
  · rfl

theorem least_iff (sym : ∀ a b, B a b = B b a) (diag : ∀ a, B a a = false) :
    (∃ L, extendsTo B L ∧ ∀ C, extendsTo B C → ∀ x y, L x y = true → C x y = true) ↔
    distinguish B = B := by
  constructor
  · rintro ⟨L,h,m⟩
    have k : L = B := by
      funext x y
      have a := h.2 x y
      have b := fun e => (intersection B sym diag x y).mpr (fun C g => m C g x y e)
      cases u : L x y <;> cases v : B x y <;> simp [u,v] at a b ⊢
    exact k ▸ h.1
  · intro h
    exact ⟨B,⟨h,fun _ _ e => e⟩,fun _ g => g.2⟩

-- One table with only a--b positive. c has a different row from a.
open Other.Site
theorem counter :
    let R := raw true false false
    R a b = true ∧ R a c = false ∧ apart R a c ∧ distinguish R ≠ R := by
  intro R
  have g : apart R a c := ⟨b,by decide⟩
  refine ⟨rfl,rfl,g,?_⟩
  intro e
  have u : distinguish R a c = true := decide_eq_true g
  rw [e] at u
  contradiction
end Direct
#print axioms Direct.logical
#print axioms Direct.counter
#print axioms Direct.encode_iff
#print axioms Direct.intersection
#print axioms Direct.least_iff
