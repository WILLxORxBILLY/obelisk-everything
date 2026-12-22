import Origin

/-! The Missing Direction Theorem, necessary condition.
A comparison term may use one input arbitrarily often, constants, join, and
flipAt with both slots arbitrary subterms. Distinct register values and
independent routing are not assumed. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)
inductive Expr (S : W → Prop) where
  | input
  | ref (a : W) (ha : S a)
  | plus (f g : Expr S)
  | flip (v y : Expr S)

variable {S : W → Prop}
def runTerm (x : W) : Expr S → W
  | .input => x
  | .ref a _ => a
  | .plus f g => B.join (runTerm x f) (runTerm x g)
  | .flip f g => B.flipAt (runTerm x f) (runTerm x g)

def Linked (x v a b : W) :=
  (b = a ∧ B.test a v = false) ∨
  (b = B.join a v ∧ B.test a v = B.test x v)

theorem linked_test {x v a b c e : W} (p : B.Linked x v a b)
    (q : B.Linked x v c e) : B.test b e = B.test a c := by
  rcases p with ⟨ha,h⟩|⟨ha,h⟩ <;> rcases q with ⟨hc,k⟩|⟨hc,k⟩ <;> subst b <;> subst e <;>
    simp only [B.law, B.second, B.diag v, B.sym v c, h, k] <;>
    cases B.test x v <;> cases B.test a c <;> rfl

theorem linked_join {x v a b c e : W} (p : B.Linked x v a b)
    (q : B.Linked x v c e) :
    B.Linked x v (B.join a c) (B.join b e) := by
  rcases p with ⟨ha,h⟩|⟨ha,h⟩ <;> rcases q with ⟨hc,k⟩|⟨hc,k⟩ <;> subst b <;> subst e
  · exact .inl ⟨rfl, by rw [B.law,h,k]; rfl⟩
  · right
    constructor
    · apply B.sep
      intro t
      simp only [B.law]
      cases B.test a t <;> cases B.test c t <;> cases B.test v t <;> rfl
    · simp [B.law,h,k]
  · right
    constructor
    · apply B.sep
      intro t
      simp only [B.law]
      cases B.test a t <;> cases B.test c t <;> cases B.test v t <;> rfl
    · simp [B.law,h,k]
  · left
    constructor
    · apply B.sep
      intro t
      simp only [B.law]
      cases B.test a t <;> cases B.test c t <;> cases B.test v t <;> rfl
    · simp [B.law,h,k]

theorem term_link (x v : W) (hs : ∀ a, S a → B.test a v = false)
    (f : Expr S) : B.Linked x v (B.runTerm x f) (B.runTerm (B.join x v) f) := by
  induction f with
  | input => exact .inr ⟨rfl,rfl⟩
  | ref a ha => exact .inl ⟨rfl,hs a ha⟩
  | plus f g hf hg => exact B.linked_join hf hg
  | flip f g hf hg =>
    simp only [runTerm, flipAt, B.linked_test hg hf]
    split
    · exact B.linked_join hg hf
    · exact hg

theorem missing_direction {a b v : W} (f : Expr S)
    (hs : ∀ z, S z → B.test z v = false)
    (active : ∃ t, B.test v t = true)
    (inj : Function.Injective (fun x => B.runTerm x f))
    (ab : a ≠ b) (moves : B.runTerm a f = b)
    (fixed : ∀ x, x ≠ a → x ≠ b → B.runTerm x f = x) :
    v = B.join a b := by
  have ne : B.join a v ≠ a := by
    obtain ⟨t,ht⟩ := active
    intro e
    have h := congrArg (fun x => B.test x t) e
    change B.test (B.join a v) t = B.test a t at h
    rw [B.law,ht] at h
    cases B.test a t <;> simp_all
  have g : B.join a v = b := by
    apply Classical.byContradiction
    intro ng
    have e := fixed _ ne ng
    rcases B.term_link a v hs f with ⟨he,_⟩ | ⟨he,_⟩
    · exact ne (inj he)
    · rw [moves,e] at he
      have h := congrArg (fun x => B.join x v) he
      simp only [B.cancel] at h
      exact ab h
  rw [← g]
  apply B.sep
  intro t
  simp only [B.law]
  cases B.test a t <;> cases B.test v t <;> rfl

#print axioms term_link
#print axioms missing_direction
end Response.Algebra
