import Std
set_option maxSynthPendingDepth 10
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
set_option autoImplicit false
namespace Occurrence
-- A tiny static model and two expansions. Incidence has no event identifiers.
abbrev V := Bool × Bool
def B (u v : V) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def a : V := (true,false)
def b : V := (false,true)
def turn (u v : V) : V :=
  if B u v then (u.1 ^^ v.1, u.2 ^^ v.2) else v
def E (flag : Bool) (x y : V) := flag = true ∧ B x y = true

theorem staticPlane : B a b = true ∧ turn a b ≠ b ∧
    (∀ u : V, B u u = false) ∧ (∀ u v : V, B u v = B v u) ∧
    (∀ u v : V, turn u (turn u v) = v) ∧
    (∀ h u v : V, B (turn h u) (turn h v) = B u v) := by
  simp only [V, Prod.forall, Bool.forall_bool]
  repeat' first | apply And.intro | decide +kernel

theorem invariant (f : Bool) (u v h : V) : E f (turn h u) (turn h v) ↔ E f u v := by
  unfold E
  rw [staticPlane.2.2.2.2.2 h u v]

theorem frozen : ¬ ∃ u v, E false u v := by
  rintro ⟨_,_,h,_⟩
  contradiction

theorem issued : ∃ u v, E true u v := ⟨a,b,rfl,rfl⟩

theorem separation {R : Type} (obs : Bool → R) (same : obs false = obs true) :
    ¬ ∃ answer : R → Prop, ∀ f, answer (obs f) ↔ ∃ u v, E f u v := by
  rintro ⟨answer,h⟩
  have t := (h true).mpr issued
  rw [← same] at t
  exact frozen ((h false).mp t)

-- Finite Boolean partitions can be tracked by the parity of their positive cells.
def tau (n : Nat) (v : V) : V := if n % 2 = 0 then v else turn a v
theorem ternary (n : Nat) (v : V) : tau (3*n) v = tau n v := by
  unfold tau
  have h : (3*n)%2 = n%2 := by omega
  rw [h]

theorem arbitrarilyDeep (n : Nat) : tau (3^n) b = turn a b := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.pow_succ, Nat.mul_comm, ternary, ih]

-- A cylinder can always be distinguished from a strict subcylinder by a further positive cell.
abbrev Cell := List (Fin 3)
def child (c : Cell) (i : Fin 3) := c ++ [i]
theorem split (c : Cell) :
    (child c 0).length > c.length ∧ child c 0 ≠ child c 1 ∧
    child c 1 ≠ child c 2 ∧ child c 0 ≠ child c 2 ∧
    (∀ v, turn a (turn a (turn a v)) = turn a v) := by
  simp [child, staticPlane.2.2.2.2.1]

-- Same single-generator literal product, expressed by its integer numerator.
def rotor : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let p := rotor n; (p.1-p.2,p.1+p.2)
theorem phase : rotor 3 = (-2,2) ∧ rotor 8 = (16,0) ∧ rotor 9 = (16,16) := by decide

-- Abstract local capacity. The relation 'below' and compatibility 'apart'
-- are supplied by the region algebra. A positive family consists of
-- mutually disjoint subregions with nonzero measured group value.
variable {D : Type} (below apart : D → D → Prop) (pos : D → Prop)
def Fits (x : D) (l : List D) : Prop :=
   (∀ v ∈ l, below v x ∧ pos v) ∧ l.Pairwise apart
def Bound (x : D) (n : Nat) := ∀ l, Fits below apart pos x l → l.length ≤ n
def Localized (x : D) := pos x ∧ Bound below apart pos x 1

theorem extract
    (trans : ∀ {x y z}, below x y → below y z → below x z)
    (down : ∀ {u v w}, below v u → apart u w → apart w v)
    (self : ∀ x, below x x)
    (n : Nat) (x : D) (hx : pos x) (cap : Bound below apart pos x n) :
    ∃ y, below y x ∧ Localized below apart pos y := by
  induction n generalizing x with
  | zero =>
    have h := cap [x] (by simp [Fits, self, hx])
    simp at h
  | succ n ih =>
    classical
    by_cases h : Bound below apart pos x 1
    · exact ⟨x, self x, hx, h⟩
    unfold Bound at h
    obtain ⟨l,hn⟩ := Classical.not_forall.mp h
    have fit : Fits below apart pos x l := Classical.byContradiction fun hf => hn (fun f => (hf f).elim)
    cases l with
    | nil => exact False.elim (hn (by simp))
    | cons u l =>
      cases l with
      | nil => exact False.elim (hn (by simp))
      | cons w l =>
        have hu := fit.1 u (by simp)
        have hw := fit.1 w (by simp)
        have sep : apart u w := (List.pairwise_cons.mp fit.2).1 w (by simp)
        have small : Bound below apart pos u n := by
          intro t ht
          have f : Fits below apart pos x (w::t) := by
            constructor
            · intro v hv
              rcases List.mem_cons.mp hv with rfl|hv
              · exact hw
              exact ⟨trans (ht.1 v hv).1 hu.1, (ht.1 v hv).2⟩
            · exact List.pairwise_cons.mpr ⟨fun v hv => down (ht.1 v hv).1 sep, ht.2⟩
          exact Nat.le_of_succ_le_succ (cap (w::t) f)
        obtain ⟨y,hy,loc⟩ := ih u hu.2 small
        exact ⟨y,trans hy hu.1,loc⟩

theorem localCriterion
    (trans : ∀ {x y z}, below x y → below y z → below x z)
    (down : ∀ {u v w}, below v u → apart u w → apart w v)
    (self : ∀ x, below x x) :
    (∃ y, Localized below apart pos y) ↔ (∃ x n, pos x ∧ Bound below apart pos x n) := by
  constructor
  · rintro ⟨x,h,hb⟩
    exact ⟨x,1,h,hb⟩
  · rintro ⟨x,n,h,hb⟩
    obtain ⟨y,_,hy⟩ := extract below apart pos trans down self n x h hb
    exact ⟨y,hy⟩
#print axioms staticPlane
#print axioms invariant
#print axioms frozen
#print axioms issued
#print axioms separation
#print axioms ternary
#print axioms arbitrarilyDeep
#print axioms split
#print axioms phase
#print axioms extract
#print axioms localCriterion
-- For an arbitrary set of inspected prefix maps there need be no least positive cut.
-- Concatenation includes the first endpoint. The second record tests the transported input.
def Still {V : Type} (P : (V → V) → Prop) (v : V) := ∀ f, P f → f v = v
def Join {V : Type} (P Q : (V → V) → Prop) (g f : V → V) :=
  P f ∨ ∃ h, Q h ∧ f = h ∘ g

theorem intersection {S : Type} {P Q : (S → S) → Prop} {g : S → S} (last : P g) (x : S) :
    Still (Join P Q g) x ↔ Still P x ∧ Still Q x := by
  constructor
  · intro h
    have a0 : Still P x := fun f hf => h _ (Or.inl hf)
    refine ⟨a0, fun j hj => ?_⟩
    have b0 := h (j ∘ g) (Or.inr ⟨j,hj,rfl⟩)
    simpa [Function.comp_apply, a0 g last] using b0
  · rintro ⟨u,v⟩ f (p|⟨h,q,rfl⟩)
    · exact u f p
    · simp [Function.comp_apply, u g last, v h q]

theorem noOrOnGroup {G : Type} (e : G) (mul : G → G → G)
    (inverse : ∀ x, ∃ y, mul x y = e)
    (seen : G → Bool) (idle : seen e = false)
    (law : ∀ x y, seen (mul x y) = (seen x || seen y)) (x : G) : seen x = false := by
  obtain ⟨y,hy⟩ := inverse x
  have h := law x y
  rw [hy, idle] at h
  cases hx : seen x
  · rfl
  · simp [hx] at h

#print axioms intersection
#print axioms noOrOnGroup
end Occurrence
