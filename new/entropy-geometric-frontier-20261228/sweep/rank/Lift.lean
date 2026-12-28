import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Group.Basic

/-! A connected transposition menu induced by individual F18 actors.
    Idle fibres need not be presumed pointwise fixed. -/
set_option autoImplicit false

namespace PacketLift

variable {I A V : Type} [AddCommGroup V]

structure Menu (I A V : Type) [AddCommGroup V] where
  B : V → V → Bool
  symm : ∀ v w, B v w = B w v
  alt : ∀ v, B v v = false
  sum : ∀ v w t, B (v+w) t = (B v t ^^ B w t)
  twice : ∀ v : V, v+v=0
  over : I → V → Prop
  visible : ∀ {i j x}, over i x → over j x → i = j
  act : A → V
  perm : A → I → I
  mobile : ∀ a, ∃ i, perm a i ≠ i
  swap : ∀ a i k, perm a i ≠ i → (perm a k ≠ k ↔ k=i ∨ k=perm a i)
  inv : ∀ a i, perm a (perm a i) = i
  ontoItems : ∀ i, ∃ x, over i x
  legal : ∀ {i x}, over i x → ∀ a, over (perm a i) (if B (act a) x then x+act a else x)

namespace Menu
variable (M : Menu I A V)

def T (a : A) (x : V) := if M.B (M.act a) x then x+M.act a else x

theorem addR (z x y : V) : M.B z (x+y) = (M.B z x ^^ M.B z y) := by
  rw [M.symm, M.sum, M.symm x z, M.symm y z]

theorem B_T (a b : A) (x : V) : M.B (M.act a) (M.T b x) =
    (M.B (M.act a) x ^^ (M.B (M.act b) x && M.B (M.act a) (M.act b))) := by
  unfold T
  split <;> simp_all [M.addR]

theorem commutes {a b : A} (h : M.B (M.act a) (M.act b) = false) (x : V) :
    M.T a (M.T b x) = M.T b (M.T a x) := by
  rw [T, T.eq_def M b (M.T a x), M.B_T, M.B_T, M.symm (M.act b) (M.act a), h]
  cases hx : M.B (M.act a) x <;> cases hy : M.B (M.act b) x <;>
    simp [T,hx,hy,add_right_comm x (M.act a) (M.act b)]

theorem braids {a b : A} (h : M.B (M.act a) (M.act b) = true) (x : V) :
    M.T a (M.T b (M.T a x)) = M.T b (M.T a (M.T b x)) := by
  rw [T, T.eq_def M b (M.T a (M.T b x))]
  simp only [M.B_T,M.symm (M.act b) (M.act a),M.alt,h]
  rw [T.eq_def M b (M.T a x), T.eq_def M a (M.T b x)]
  simp only [M.B_T,M.symm (M.act b) (M.act a),h]
  cases hx : M.B (M.act a) x <;> cases hy : M.B (M.act b) x <;>
    simp [T,hx,hy,add_assoc,add_comm (M.act b) (M.act a),M.twice]

theorem active {i : I} {x : V} (p : M.over i x) {a : A} (ne : M.perm a i ≠ i) :
    M.B (M.act a) x = true := by
  have u := M.legal p a
  cases e : M.B (M.act a) x with
  | true => rfl
  | false =>
    simp [e] at u
    exact False.elim (ne (M.visible u p))

/-- The change in the a-endpoint indicator along any b-edge leaving an a-idle
    vertex is precisely the pairing of the two actors. -/
theorem at_idle {a b : A} {i : I} (idle : M.perm a i = i) (move : M.perm b i ≠ i) :
    M.B (M.act a) (M.act b) = true ↔ M.perm a (M.perm b i) ≠ M.perm b i := by
  obtain ⟨x,p⟩ := M.ontoItems i
  constructor
  · intro h eq
    have left : M.over (M.perm a (M.perm b (M.perm a i))) (M.T a (M.T b (M.T a x))) :=
      M.legal (M.legal (M.legal p a) b) a
    have right := M.legal (M.legal (M.legal p b) a) b
    rw [M.braids h] at left
    have bad := M.visible left right
    rw [idle,eq,M.inv] at bad
    exact move bad
  · intro ne
    cases h : M.B (M.act a) (M.act b) with
    | true => rfl
    | false =>
      have left : M.over (M.perm a (M.perm b i)) (M.T a (M.T b x)) := M.legal (M.legal p b) a
      rw [M.commutes h] at left
      have bad := M.visible left (M.legal (M.legal p a) b)
      rw [idle] at bad
      exact False.elim (ne bad)

inductive Path (i : I) : I → Prop
  | start : Path i i
  | next {j : I} : Path i j → (a : A) → Path i (M.perm a j)

def Connected : Prop := ∀ i j, M.Path i j

theorem signal (conn : M.Connected) (a : A) (i : I) :
    ∀ x, M.over i x → (M.B (M.act a) x = true ↔ M.perm a i ≠ i) := by
  obtain ⟨s,hm⟩ := M.mobile a
  induction conn s i with
  | start => exact fun _ p => ⟨fun _ => hm, fun _ => M.active p hm⟩
  | @next j _ b ih =>
    by_cases e : M.perm b j = j
    · rwa [e]
    intro x p
    refine ⟨fun h bad => ?_, fun ne => M.active p ne⟩
    have p' : M.over (M.perm b (M.perm b j)) (M.T b x) := M.legal p b
    have k := M.at_idle (b:=b) bad (by rw [M.inv]; exact Ne.symm e)
    rw [M.inv] at p' k
    have test := ih _ p'
    rw [M.B_T, h, M.active p (a:=b) (by rw [M.inv]; exact Ne.symm e)] at test
    cases val : M.B (M.act a) (M.act b) <;> simp [val] at k test <;> contradiction


theorem idle_fixed (conn : M.Connected) {i : I} {x : V} (p : M.over i x) {a : A}
    (silent : M.perm a i = i) : M.T a x = x := by
  have h : M.B (M.act a) x ≠ true := fun e => (M.signal conn a i x p).mp e silent
  simp [T,h]

inductive Walk (i : I) (x : V) : I → V → Prop
  | start (p : M.over i x) : Walk i x i x
  | next {j : I} {y : V} : Walk i x j y → (a : A) → Walk i x (M.perm a j) (M.T a y)

theorem over_end {i j : I} {x y : V} (w : M.Walk i x j y) : M.over j y := by
  induction w with
  | start p => exact p
  | next _ a ih => exact M.legal ih a

/-- The profile of x against any legal z, toggled by coincidence of the
    two visible labels, is invariant under arbitrary words of actors. -/
theorem preserve [DecidableEq I] (conn : M.Connected)
    {i j k : I} {x y z : V} (w : M.Walk i x j y) (p : M.over k z) :
    (M.B y z ^^ decide (k=j)) = (M.B x z ^^ decide (k=i)) := by
  induction w with
  | start => rfl
  | @next l u w a ih =>
    have pu := M.over_end w
    by_cases moved : M.perm a l = l
    · rw [M.idle_fixed conn pu moved, moved, ih]
    rw [T, M.active pu moved, ite_eq_left rfl, M.sum]
    have pair := (M.signal conn a k z p).trans (M.swap a l k moved)
    by_cases e : k=l
    · subst k
      have b := pair.mpr (.inl rfl)
      simp [b,Ne.symm moved] at ih ⊢
      exact ih
    by_cases f : k = M.perm a l
    · have b := pair.mpr (.inr f)
      rw [b]
      simp [e] at ih
      simp only [decide_eq_true f,Bool.xor_true,Bool.not_not]
      exact ih
    have b : M.B (M.act a) z ≠ true := fun h => (pair.mp h).elim e f
    simp [b,e,f] at ih ⊢
    exact ih

theorem closed (conn : M.Connected) {i : I} {x y : V} (w : M.Walk i x i y)
    (k : I) (z : V) (p : M.over k z) : M.B y z = M.B x z := by
  classical
  have e := M.preserve conn w p
  cases h : decide (k=i) <;> simpa [h] using e

/-- Endpoints of any raw walk compare positively exactly when they
    have different visible records. In a connected lift this determines
    the entire legal pairing matrix. -/
theorem endpoints (conn : M.Connected) {i j : I} {x y : V} (px : M.over i x)
    (w : M.Walk i x j y) : M.B x y = true ↔ i ≠ j := by
  classical
  have e := M.preserve conn w px
  rw [M.symm y x,M.alt] at e
  by_cases ne : i = j
  · subst j
    simp at e
    simp [e]
  · simp [ne] at e
    simp [e,ne]

theorem radical (conn : M.Connected) {i : I} {x y : V} (w : M.Walk i x i y)
    (k : I) (z : V) (p : M.over k z) : M.B (x+y) z = false := by
  rw [M.sum,M.closed conn w k z p,Bool.xor_self]

theorem rigid (conn : M.Connected)
    (sep : ∀ i x y, M.over i x → M.over i y →
      (∀ k z, M.over k z → M.B y z = M.B x z) → y = x)
    {i : I} {x y : V} (px : M.over i x) (w : M.Walk i x i y) : y = x :=
  sep i x y px (M.over_end w) (M.closed conn w)

theorem outside {R D : Type} [Fintype R] [Fintype D] (conn : M.Connected)
    (i : I) (x : V) (r : R → V) (probe : D → V)
    (all : ∀ s, M.Walk i x i (r s))
    (sep : ∀ s t, (∀ k z, M.over k z → M.B (r s) z = M.B (r t) z) →
      (∀ d, M.B (r s) (probe d) = M.B (r t) (probe d)) → s = t) :
    Fintype.card R ≤ 2^Fintype.card D := by
  classical
  let obs (s : R) (d : D) := M.B (r s) (probe d)
  have inj : Function.Injective obs := by
    intro s t e
    apply sep s t _ (congrFun e)
    intro k z p
    rw [M.closed conn (all s) k z p, M.closed conn (all t) k z p]
  simpa [Fintype.card_fun] using Fintype.card_le_of_injective obs inj

#print axioms commutes
#print axioms braids
#print axioms active
#print axioms at_idle
#print axioms signal
#print axioms idle_fixed
#print axioms over_end
#print axioms preserve
#print axioms closed
#print axioms endpoints
#print axioms radical
#print axioms rigid
#print axioms outside
end Menu
end PacketLift
