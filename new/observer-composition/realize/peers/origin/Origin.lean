import Std
/- F8 row identities and the alternative supplied by finite duality.
   No probability, finiteness of the index set, independence, or scheduling. -/
namespace Origin

structure Rows (V : Type) where
  B : V → V → Bool
  add : V → V → V
  z : V
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  lin : ∀ x y w, B (add x y) w = (B x w ^^ B y w)
  sep : ∀ x y, (∀ w, B x w = B y w) → x = y
  empty : ∀ w, B z w = false

variable {V I : Type} (M : Rows V) (A : V → Prop) (E : I → I → Prop)
def Quiet (u : V) := ∀ a, A a → M.B u a = false
def Same (x y : V) := ∀ a, A a → M.B x a = M.B y a
def Meets (x : V) := ∃ r, A r ∧ Quiet M A r ∧ M.B x r = true
def Fits (x y : I → V) := (∀ i, Same M A (y i) (x i)) ∧
  ∀ i j, E i j → M.B (y i) (y j) = M.B (x i) (x j)
def Full (x : I → V) (i : I) := ∀ v, Same M A v (x i) →
  ∃ y, Fits M A E x y ∧ y i = v
def Fixed (x : I → V) (i : I) := ∀ y w, Fits M A E x y → Fits M A E x w →
  (∀ j, j ≠ i → y j = w j) → y i = w i
def Test (x : I → V) (i : I) := ∀ y, Fits M A E x y → ∀ u,
  Quiet M A u → (∀ j, E i j → M.B u (y j) = false) → u = M.z

theorem right (a b c : V) : M.B a (M.add b c) = (M.B a b ^^ M.B a c) := by
  rw [M.sym, M.lin, M.sym b, M.sym c]

def turn (u v : V) := if M.B v u then M.add v u else v
theorem preserves (u v w : V) : M.B (turn M u v) (turn M u w) = M.B v w := by
  unfold turn
  cases h : M.B v u <;> cases g : M.B w u <;>
    simp [M.lin, right, M.alt, h, M.sym u w, g]
theorem shift (x : I → V) (i : I) (u : V) (hu : Quiet M A u)
    (hx : M.B (x i) u = true) :
    ∃ y, Fits M A E x y ∧ y i = M.add (x i) u := by
  refine ⟨fun j => turn M u (x j), ⟨?_, fun j l _ => preserves M u (x j) (x l)⟩, ?_⟩
  · intro j a ha
    dsimp [turn]
    split <;> simp [M.lin, hu a ha]
  · simp [turn, hx]

theorem open_of_meets (x : I → V) (i : I) (h : Meets M A (x i)) : Full M A E x i := by
  obtain ⟨r, hr, hq, ht⟩ := h
  intro v hv
  have move (y : I → V) (hy : Fits M A E x y) (hit : M.B (y i) v = true) :
      ∃ z, Fits M A E x z ∧ z i = v := by
    have hq' : Quiet M A (M.add (y i) v) := by
      intro a ha
      simp [M.lin, hv a ha, hy.1 i a ha]
    obtain ⟨z, hz, hi⟩ := shift M A E y i _ hq' (by simp [right, M.alt, hit])
    refine ⟨z, ⟨fun j a ha => (hz.1 j a ha).trans (hy.1 j a ha),
      fun j l e => (hz.2 j l e).trans (hy.2 j l e)⟩, ?_⟩
    rw [hi]
    apply M.sep
    intro a
    simp [M.lin]
  cases g : M.B (x i) v with
  | true => exact move x ⟨fun _ _ _ => rfl, fun _ _ _ => rfl⟩ g
  | false =>
    obtain ⟨y, hy, hi⟩ := shift M A E x i r hq ht
    exact move y hy (by simp [hi, M.lin, g, M.sym r v, hv r hr, ht])

variable (x : I → V) (i : I)
theorem unique_iff (symm : ∀ j l, E j l → E l j) (loop : ¬ E i i) :
    Fixed M A E x i ↔ Test M A E x i := by
  constructor
  · intro h y hy u hq hn
    classical
    let w : I → V := fun j => if j = i then M.add (y i) u else y j
    have hi : w i = M.add (y i) u := by simp [w]
    have rest : ∀ j, j ≠ i → w j = y j := fun j hj => by simp [w, hj]
    have edge (j : I) (e : E i j) : M.B (w i) (w j) = M.B (y i) (y j) := by
      have ne : j ≠ i := fun t => loop (t ▸ e)
      simp [hi, rest j ne, M.lin, hn j e]
    have hw : Fits M A E x w := by
      constructor
      · intro j a ha
        by_cases g : j = i
        · subst j
          simp [hi, M.lin, hq a ha, hy.1 i a ha]
        · rw [rest j g, hy.1 j a ha]
      · intro j l e
        rw [← hy.2 j l e]
        by_cases g : j = i
        · subst j
          exact edge l e
        by_cases f : l = i
        · subst l
          rw [M.sym, edge j (symm j i e), M.sym]
        rw [rest j g, rest l f]
    have eq := h w y hw hy rest
    rw [hi] at eq
    apply M.sep
    intro a
    have b := congrArg (fun z => M.B z a) eq
    simp only [M.lin] at b
    rw [M.empty]
    revert b
    cases M.B (y i) a <;> cases M.B u a <;> decide
  · intro h y w hy hw same
    have hz : M.add (y i) (w i) = M.z := by
      apply h y hy
      · intro a ha
        simp [M.lin, hy.1 i a ha, hw.1 i a ha]
      · intro j e
        have ne : j ≠ i := fun t => loop (t ▸ e)
        rw [M.lin, hy.2 i j e, same j ne, hw.2 i j e]
        simp
    apply M.sep
    intro a
    have g := M.lin (y i) (w i) a
    rw [hz, M.empty] at g
    revert g
    cases M.B (y i) a <;> cases M.B (w i) a <;> decide

theorem sharp (symm : ∀ j l, E j l → E l j) (loop : ¬ E i i)
    (gap : ∃ u, Quiet M A u ∧ u ≠ M.z)
    (duality : Meets M A (x i) ∨ ∃ v, A v ∧ Same M A v (x i)) :
    Full M A E x i ∧ Fixed M A E x i ↔ Meets M A (x i) ∧ Test M A E x i := by
  rw [unique_iff M A E x i symm loop]
  refine ⟨fun ⟨hf, ht⟩ => ⟨?_, ht⟩, fun ⟨hm, ht⟩ => ⟨open_of_meets M A E x i hm, ht⟩⟩
  rcases duality with h | ⟨v, hv, hs⟩
  · exact h
  obtain ⟨u, hu, hne⟩ := gap
  obtain ⟨y, hy, yi⟩ := hf v hs
  obtain ⟨w, hw, wi⟩ := hf (M.add v u) (by
    intro a ha
    simp [M.lin, hs a ha, hu a ha])
  apply False.elim
  apply hne
  apply ht w hw u hu
  intro j e
  have g := (hw.2 i j e).trans (hy.2 i j e).symm
  rw [wi, yi, M.lin, M.sym v (w j), M.sym v (y j), hw.1 j v hv, hy.1 j v hv] at g
  revert g
  cases M.B (x j) v <;> cases M.B u (w j) <;> decide

#print axioms sharp
#print axioms unique_iff
#print axioms open_of_meets
end Origin
