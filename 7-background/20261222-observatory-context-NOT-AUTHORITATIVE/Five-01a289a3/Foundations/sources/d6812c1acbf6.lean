import Routes

/-! Contexts act on two-bit records. Adjoining an unchanged input to a
move is called whiskering. We keep its two directions independent. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Context
set_option maxHeartbeats 6000000
abbrev Rec := Bool × Bool
def plusR (v w : Rec) : Rec := (v.1 ^^ w.1, v.2 ^^ w.2)
def shear (b : Bool) (v : Rec) : Rec := (v.1, v.2 ^^ (v.1 && b))

-- An unchanged input acts reversibly, preserves an empty record and
-- preserves a pre-existing pure sign. No linear action is assumed.
structure Side where
  act : G → Rec → Rec
  inject : ∀ g u v, act g u = act g v → u = v
  fixed : ∀ g d, act g (false,d) = (false,d)
  compose : ∀ g h v, act (gmul g h) v = act g (act h v)

def code (S : Side) (g : G) := (S.act g (true,false)).2

theorem normal (S : Side) (g : G) (v : Rec) : S.act g v = shear (code S g) v := by
  have hi : ∀ d, (S.act g (true,d)).1 = true := by
    intro d
    generalize he : S.act g (true,d) = w
    obtain ⟨b,e⟩ := w
    cases b
    · have bad := S.inject g _ _ (he.trans (S.fixed g e).symm)
      simp at bad
    · rfl
  have diff : (S.act g (true,true)).2 ≠ code S g := by
    intro h
    have bad := S.inject g (true,true) (true,false)
      (Prod.ext ((hi true).trans (hi false).symm) h)
    contradiction
  rcases v with ⟨b,d⟩
  cases b
  · simp [S.fixed, shear]
  · apply Prod.ext (hi d)
    cases d
    · simp [shear,code]
    · simp [shear]; cases h : code S g <;> simp_all [code] <;> grind

theorem character (S : Side) (g h : G) :
    code S (gmul g h) = (code S g ^^ code S h) := by
  change (S.act (gmul g h) (true,false)).2 = _
  rw [S.compose, normal S h, normal S g]
  change (shear (code S g) (shear (code S h) (true,false))).2 = (code S g ^^ code S h)
  cases code S g <;> cases code S h <;> rfl

theorem commute (L R : Side) (g h : G) (w : Rec) :
    L.act g (R.act h w) = R.act h (L.act g w) := by
  simp only [normal]
  obtain ⟨x,y⟩ := w
  exact (by decide : ∀ b c x y, shear b (shear c (x,y)) = shear c (shear b (x,y))) _ _ _ _

theorem additive (S : Side) (g : G) (u v : Rec) :
    S.act g (plusR u v) = plusR (S.act g u) (S.act g v) := by
  simp only [normal]
  obtain ⟨x,y⟩ := u
  obtain ⟨p,q⟩ := v
  exact (by decide : ∀ b x y p q, shear b (plusR (x,y) (p,q)) = plusR (shear b (x,y)) (shear b (p,q))) _ _ _ _ _

def byChar (f : G → Bool) (hf : ∀ g h, f (gmul g h) = (f g ^^ f h)) : Side where
  act g := shear (f g)
  inject g := by
    rintro ⟨x,y⟩ ⟨p,q⟩
    exact (by decide : ∀ b x y p q, shear b (x,y) = shear b (p,q) → (x,y) = (p,q)) _ _ _ _ _
  fixed g d := by cases d <;> rfl
  compose g h v := by
    rw [hf]
    obtain ⟨x,y⟩ := v
    exact (by decide : ∀ b c x y, shear (b ^^ c) (x,y) = shear b (shear c (x,y))) _ _ _ _

def quiet := byChar (fun _ => false) (by intros; rfl)
def parity := byChar (fun g => aa g == 1) (by decide +kernel)

theorem sides : code quiet tt = false ∧ code parity tt = true ∧
    (∀ g, code parity g = (aa g == 1)) := by decide +kernel

-- The three coordinate generators suffice. Their bits determine the action,
-- and conversely the three prescribed bits extend to a character.
def lin (u v w : Bool) (g : G) : Bool :=
  ((u && (g.val%2 == 1)) ^^ (v && (g.val/2%2 == 1))) ^^ (w && (aa g == 1))

theorem lin_hom : ∀ u v w : Bool, ∀ g h, lin u v w (gmul g h) = (lin u v w g ^^ lin u v w h) :=
  by decide +kernel

theorem lin_complete (S : Side) (g : G) :
    code S g = lin (code S 1) (code S 2) (code S tt) g := by
  have hz : code S 0 = false := by
    have e := character S 0 0
    rw [show gmul 0 0 = 0 by decide] at e
    cases h : code S 0 <;> simp_all
  have gen : ∀ p : G, ∃ i j k l : G,
      (i = 0 ∨ i = 1) ∧ (j = 0 ∨ j = 2) ∧ (k = 0 ∨ k = 4) ∧
      (l = 0 ∨ l = tt) ∧ p = gmul (gmul i j) (gmul k l) := by decide +kernel
  obtain ⟨i,j,k,l,hi,hj,hk,hl,rfl⟩ := gen g
  have h4 : code S 4 = false := by
    rw [show (4:G) = gmul 1 1 by decide,character]; simp
  have step (p : G) (h : p = 0 ∨ p = 1 ∨ p = 2 ∨ p = 4 ∨ p = tt) :
      code S p = lin (code S 1) (code S 2) (code S tt) p := by
    have base : ∀ u v w, lin u v w 0 = false ∧ lin u v w 1 = u ∧ lin u v w 2 = v ∧
        lin u v w 4 = false ∧ lin u v w tt = w := by decide
    obtain ⟨e₀,e₁,e₂,e₃,e₄⟩ := base (code S 1) (code S 2) (code S tt)
    rcases h with rfl|rfl|rfl|rfl|rfl <;> simp only [hz,h4,e₀,e₁,e₂,e₃,e₄]
  simp only [character, lin_hom]
  rw [step i (by grind),step j (by grind),step k (by grind),step l (by grind)]

#print axioms normal
#print axioms character
#print axioms commute
#print axioms additive
#print axioms lin_complete
end TwistStudy.Context
