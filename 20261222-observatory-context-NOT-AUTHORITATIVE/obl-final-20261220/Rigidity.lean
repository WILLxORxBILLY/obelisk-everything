import Init
set_option autoImplicit false

namespace NaturalTurn
structure Space (V : Type) where
  plus : V → V → V
  B : V → V → Bool
  symm : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  lin : ∀ x y z, B (plus x y) z = (B x z ^^ B y z)
  sep : ∀ x y, (∀ z, B x z = B y z) → x = y

variable {V : Type} (s : Space V)

def turn (a x : V) := if s.B a x then s.plus x a else x
def Preserves (F : V → V) := ∀ x y, s.B (F x) (F y) = s.B x y
def ActorOnly (a : V) (F : V → V) :=
  ∀ g : V → V, Preserves s g → (∀ v, g (g v) = v) → g a = a → ∀ v, F (g v) = g (F v)

theorem right (x y z : V) : s.B x (s.plus y z) = (s.B x y ^^ s.B x z) := by
  rw [s.symm, s.lin, s.symm y, s.symm z]

theorem kept (c : V) : Preserves s (turn s c) := by
  intro x y
  unfold turn
  cases p : s.B c x <;> cases q : s.B c y <;> simp only [Bool.false_eq_true, ↓reduceIte]
  · rw [right, s.symm x c, p]; simp
  · rw [s.lin,q]; simp
  · rw [s.lin, right, right, s.alt, s.symm x c,p,q]; simp

theorem twice (c x : V) : turn s c (turn s c x) = x := by
  unfold turn
  cases p : s.B c x <;> simp only [Bool.false_eq_true, ↓reduceIte,p]
  rw [right, s.alt,p]
  simp
  apply s.sep
  intro z
  rw [s.lin,s.lin]
  cases s.B x z <;> cases s.B c z <;> decide

theorem silent (c x : V) : turn s c x = x ↔ s.B c x = false := by
  unfold turn
  cases p : s.B c x
  · simp
  · simp only [↓reduceIte, Bool.true_eq_false, iff_false]
    intro h
    have e : s.B (s.plus x c) x = false := by rw [h,s.alt]
    rw [s.lin, s.alt,p] at e
    contradiction

theorem inject (F : V → V) (h : Preserves s F) {x y} (e : F x = F y) : x = y := by
  apply s.sep
  intro z
  rw [← h x z, ← h y z, e]

theorem unchanged (a : V) (F : V → V) (h : Preserves s F) (nat : ActorOnly s a F)
    (c x : V) (p : s.B a c = false) : s.B (F x) c = s.B x c := by
  have comm := nat (turn s c) (kept s c) (twice s c)
    ((silent s c a).mpr ((s.symm c a).trans p)) x
  have e : s.B c (F x) = false ↔ s.B c x = false := by
    rw [← silent, ← silent, ← comm]
    exact ⟨inject s F h, fun u => congrArg F u⟩
  rw [s.symm (F x),s.symm x]
  cases l : s.B c (F x) <;> cases r : s.B c x <;> simp_all

-- Local contribution is a consequence here.
theorem local_form (a z : V) (hz : s.B a z = true) (F : V → V)
    (h : Preserves s F) (nat : ActorOnly s a F) (x : V) :
    F x = if s.B (F x) z ^^ s.B x z then s.plus x a else x := by
  apply s.sep
  intro c
  have eq : s.B (F x) c =
     (s.B x c ^^ ((s.B (F x) z ^^ s.B x z) && s.B a c)) := by
    cases e : s.B a c
    · simp [unchanged s a F h nat c x e]
    · have k := unchanged s a F h nat (s.plus c z) x (by rw [right,e,hz]; rfl)
      rw [right,right] at k
      cases l : s.B (F x) c <;> cases m : s.B (F x) z <;>
        cases n : s.B x c <;> cases o : s.B x z <;> simp [l,m,n,o] at k ⊢
  rw [eq]
  cases s.B (F x) z ^^ s.B x z <;> simp [s.lin]

theorem classification (a : V) (visible : ∃ z, s.B a z = true) (F : V → V)
    (h : Preserves s F) (nat : ActorOnly s a F) :
    (∀ x, F x = x) ∨ (∀ x, F x = turn s a x) := by
  obtain ⟨z,hz⟩ := visible
  have key : ∀ x, (s.B (F x) z ^^ s.B x z) = (s.B (F z) z && s.B a x) := by
    intro x
    have k := h x z
    rw [local_form s a z hz F h nat z,s.alt] at k
    have fix := unchanged s a F h nat a x (s.alt a)
    rw [s.symm x a] at fix
    cases u : s.B (F z) z <;> simp only [u,Bool.xor_false,Bool.false_eq_true,↓reduceIte] at k
    · simp [k]
    · rw [right,fix] at k
      cases p : s.B (F x) z <;> cases q : s.B a x <;> cases r : s.B x z <;>
        simp [p,q,r] at k ⊢
  cases b : s.B (F z) z
  · exact Or.inl fun x => by rw [local_form s a z hz F h nat x,key,b]; simp
  · exact Or.inr fun x => by rw [local_form s a z hz F h nat x,key,b]; simp [turn]
end NaturalTurn
#print axioms NaturalTurn.classification

namespace NaturalTurn
variable {V : Type} (s : Space V)

theorem natural (a : V) : ActorOnly s a (turn s a) := by
  intro g p twiceG fix x
  have q := p a x
  rw [fix] at q
  unfold turn
  rw [q]
  cases s.B a x <;> simp
  apply s.sep
  intro z
  conv => lhs; rhs; rw [← twiceG z]
  conv => rhs; rhs; rw [← twiceG z]
  rw [s.lin,p,p,← fix,p,s.lin,fix]

theorem exact_rules (a : V) (v : ∃ z, s.B a z = true) (F : V → V) :
    Preserves s F ∧ ActorOnly s a F ↔ F = id ∨ F = turn s a := by
  constructor
  · intro ⟨k,l⟩
    exact (classification s a v F k l).imp (fun h => funext h) (fun h => funext h)
  · rintro (rfl | rfl)
    · exact ⟨fun _ _ => rfl,fun _ _ _ _ _ => rfl⟩
    · exact ⟨kept s a,natural s a⟩
end NaturalTurn
#print axioms NaturalTurn.exact_rules

namespace NaturalTurn
theorem invisible {V : Type} (s : Space V) (a : V) (hs : ∀ c, s.B a c = false)
    (F : V → V) (h : Preserves s F) (nat : ActorOnly s a F) : F = id := by
  apply funext
  intro x
  exact s.sep _ _ (fun c => unchanged s a F h nat c x (hs c))
end NaturalTurn
#print axioms NaturalTurn.invisible
