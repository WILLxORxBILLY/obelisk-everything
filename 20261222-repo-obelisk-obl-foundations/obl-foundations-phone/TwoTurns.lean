import Init
set_option autoImplicit false

namespace TwoTurns
-- Equivalent carrier hypotheses to the actor-only classification in Rigidity.lean.
structure Space (V : Type) where
  plus : V → V → V
  B : V → V → Bool
  symm : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  lin : ∀ x y z, B (plus x y) z = (B x z ^^ B y z)
  sep : ∀ x y, (∀ z, B x z = B y z) → x = y

variable {V Y Z : Type} (s : Space V)
def turn (a x : V) := if s.B a x then s.plus x a else x
def Active (w : V) := ∃ z, s.B z w = true

theorem transfer (v w : V) (h : s.B v w = true) :
    turn s (s.plus v w) v = w := by
  have hit : s.B (s.plus v w) v = true := by
    rw [s.lin,s.alt,s.symm w v,h]; rfl
  simp only [turn, hit, ↓reduceIte]
  apply s.sep
  intro z
  rw [s.lin, s.lin]
  cases s.B v z <;> cases s.B w z <;> rfl

-- A question which both separates x,y and sees w.
theorem probe {x y w : V} (hne : x ≠ y) (hw : Active s w) :
    ∃ a, s.B a x ≠ s.B a y ∧ s.B a w = true := by
  have diff : ∃ d, s.B d x ≠ s.B d y := by
    apply Classical.byContradiction
    intro none
    apply hne
    apply s.sep
    intro z
    rw [s.symm x z,s.symm y z]
    exact Classical.byContradiction (fun bad => none ⟨z,bad⟩)
  obtain ⟨d,hd⟩ := diff
  obtain ⟨z,hz⟩ := hw
  by_cases dz : s.B z x = s.B z y
  · cases e : s.B d w with
    | true => exact ⟨d,hd,e⟩
    | false =>
      refine ⟨s.plus d z, ?_, by rw [s.lin,e,hz]; rfl⟩
      rw [s.lin,s.lin,dz]
      cases s.B z y <;> simp [hd]
  · exact ⟨z,dz,hz⟩

variable (q : V → Y)
def Agree (x y : V) := ∀ a b, q (turn s b (turn s a x)) = q (turn s b (turn s a y))
def H (x v : V) := ∀ b, q (turn s b v) = q (turn s b x)
theorem idle (x z : V) : turn s (s.plus z z) x = x := by
  unfold turn
  rw [s.lin]
  simp

theorem same {x y : V} (h : Agree s q x y) : H s q x y := by
  intro b
  simpa only [idle] using (h (s.plus x x) b).symm

-- An actor separating the pair moves one member inside its one-step class.
theorem shift {x y a w : V} (h : Agree s q x y)
    (hd : s.B a x ≠ s.B a y) (ha : s.B a w = true) (e : s.B x w = s.B y w) :
    ∃ v, H s q x v ∧ s.B v w = !(s.B x w) := by
  have hy := same s q h
  cases ex : s.B a x <;> cases ey : s.B a y
  · exact False.elim (hd (ex.trans ey.symm))
  · refine ⟨s.plus y a, ?_, ?_⟩
    · intro b
      simpa [turn,ex,ey] using (h a b).symm
    · rw [s.lin,ha,e]; simp
  · refine ⟨s.plus x a, ?_, ?_⟩
    · intro b
      have r := h a b
      have z : q (turn s b (s.plus x a)) = q (turn s b y) := by
        simpa [turn,ex,ey] using r
      exact z.trans (hy b)
    · rw [s.lin,ha]; simp
  · exact False.elim (hd (ex.trans ey.symm))

theorem constant_active {x y : V} (hne : x ≠ y) (h : Agree s q x y)
    (w : V) (hw : Active s w) : q w = q x := by
  have hy := same s q h
  have hx : H s q x x := fun _ => rfl
  have fixed : ∀ b, ∃ v, H s q x v ∧ s.B v b = false := by
    intro b
    cases e : s.B x b with
    | false => exact ⟨x,hx,e⟩
    | true =>
      cases f : s.B y b with
      | false => exact ⟨y,hy,f⟩
      | true =>
        obtain ⟨a,hd,ha⟩ := probe s hne (show Active s b from ⟨x,e⟩)
        obtain ⟨v,hv,g⟩ := shift s q h hd ha (e.trans f.symm)
        exact ⟨v,hv,by rw [g,e]; rfl⟩
  have stable : ∀ b, q (turn s b x) = q x := by
    intro b
    obtain ⟨v,hv,hb⟩ := fixed b
    have fix : turn s b v = v := by simp [turn,s.symm b v,hb]
    have ev := hv (s.plus x x)
    rw [idle,idle] at ev
    rw [← hv b,fix,ev]
  have hit : ∃ v, H s q x v ∧ s.B v w = true := by
    cases e : s.B x w with
    | true => exact ⟨x,hx,e⟩
    | false =>
      cases f : s.B y w with
      | true => exact ⟨y,hy,f⟩
      | false =>
        obtain ⟨a,hd,ha⟩ := probe s hne hw
        obtain ⟨v,hv,g⟩ := shift s q h hd ha (e.trans f.symm)
        exact ⟨v,hv,by rw [g,e]; rfl⟩
  obtain ⟨v,hv,g⟩ := hit
  exact (congrArg q (transfer s v w g)).symm.trans ((hv _).trans (stable _))

theorem full_record (R : V → Z)
    (keeps : ∀ x y, R x = R y → Agree s q x y)
    (u v : V) (hu : Active s u) (hv : Active s v) (diff : q u ≠ q v) :
    ∀ x y, R x = R y → x = y := by
  intro x y h
  apply Classical.byContradiction
  intro ne
  have c := constant_active s q ne (keeps x y h)
  exact diff ((c u hu).trans (c v hv).symm)

#print axioms full_record
end TwoTurns
