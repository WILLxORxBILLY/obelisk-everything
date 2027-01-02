/-!
One type and one binary operation. There are no imports, numbers, orders
or extra generators in the primitive law. Repetitions are allowed.
-/
namespace ObeliskChoice
variable {B : Type} (pick : B → B → B)

/-- Among any three entries, one wins against each in both input orders. -/
def Law : Prop :=
  ∀ x y z : B, ∃ w : B, (w = x ∨ w = y ∨ w = z) ∧
    ∀ t : B, (t = x ∨ t = y ∨ t = z) → pick w t = w ∧ pick t w = w

/-- The order predicate is defined by the table, not provided to it. -/
def Before (x y : B) := pick x y = x

theorem pair (law : Law pick) (x y : B) :
    (pick x y = x ∧ pick y x = x) ∨ (pick x y = y ∧ pick y x = y) := by
  obtain ⟨w, hw, wins⟩ := law x y y
  have hx := wins x (Or.inl rfl)
  have hy := wins y (Or.inr (Or.inl rfl))
  grind

theorem symm (law : Law pick) (x y : B) : pick x y = pick y x := by
  have := pair pick law x y
  grind

theorem refl (law : Law pick) (x : B) : Before pick x x := by
  have := pair pick law x x
  unfold Before
  grind

theorem total (law : Law pick) (x y : B) : Before pick x y ∨ Before pick y x := by
  have := pair pick law x y
  unfold Before
  grind

theorem antisymm (law : Law pick) {x y : B} (a : Before pick x y)
    (b : Before pick y x) : x = y := by
  exact (Eq.symm a).trans ((symm pick law x y).trans b)

theorem trans (law : Law pick) {x y z : B} (a : Before pick x y)
    (b : Before pick y z) : Before pick x z := by
  obtain ⟨w, hw, wins⟩ := law x y z
  have hx := wins x (Or.inl rfl)
  have hy := wins y (Or.inr (Or.inl rfl))
  have hz := wins z (Or.inr (Or.inr rfl))
  unfold Before at *
  grind

/-- Exact characterization of the tables. -/
theorem iff_chain : Law pick ↔
    (∀ x, Before pick x x) ∧
    (∀ x y, Before pick x y ∨ Before pick y x) ∧
    (∀ x y, Before pick x y → Before pick y x → x = y) ∧
    (∀ x y z, Before pick x y → Before pick y z → Before pick x z) ∧
    (∀ x y, pick x y = pick y x) := by
  constructor
  · intro h
    exact ⟨refl pick h, total pick h, fun _ _ => antisymm pick h,
      fun _ _ _ => trans pick h, symm pick h⟩
  · rintro ⟨r,t,_,tr,c⟩ x y z
    have best : ∃ w, (w = x ∨ w = y ∨ w = z) ∧
        Before pick w x ∧ Before pick w y ∧ Before pick w z := by
      rcases t x y with a | a
      · rcases t x z with b | b
        · exact ⟨x, .inl rfl, r x, a, b⟩
        · exact ⟨z, .inr (.inr rfl), b, tr _ _ _ b a, r z⟩
      · rcases t y z with b | b
        · exact ⟨y, .inr (.inl rfl), a, r y, b⟩
        · exact ⟨z, .inr (.inr rfl), tr _ _ _ b a, b, r z⟩
    obtain ⟨w,hw,hx,hy,hz⟩ := best
    refine ⟨w,hw,fun u hu => ?_⟩
    rw [c u w]
    unfold Before at hx hy hz
    grind

/-- Conversely, when a table chooses from an unordered pair, the sole
additional restriction is the absence of a directed triangle. -/
theorem no_cycle_iff (choose : ∀ x y,
    (pick x y = x ∧ pick y x = x) ∨ (pick x y = y ∧ pick y x = y)) :
    Law pick ↔ ¬ ∃ x y z, x ≠ y ∧ y ≠ z ∧ z ≠ x ∧
      Before pick x y ∧ Before pick y z ∧ Before pick z x := by
  constructor
  · rintro h ⟨x,y,z,_,_,n,a,b,c⟩
    exact n (antisymm pick h c (trans pick h a b))
  · intro no
    apply (iff_chain pick).mpr
    unfold Before at *
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro x
      have := choose x x
      grind
    · intro x y
      have := choose x y
      grind
    · intro x y
      have := choose x y
      grind
    · intro x y z a b
      have := choose x z
      refine Classical.byContradiction fun e => ?_
      exact no ⟨x,y,z,by grind,by grind,by grind,a,b,by grind⟩
    · intro x y
      have := choose x y
      grind

/-- A nonempty finite list has a winner and a last element. -/
theorem ends (law : Law pick) (x : B) (xs : List B) :
    ∃ a b, (a = x ∨ a ∈ xs) ∧ (b = x ∨ b ∈ xs) ∧
      ∀ t, (t = x ∨ t ∈ xs) → Before pick a t ∧ Before pick t b := by
  induction xs with
  | nil => exact ⟨x,x,.inl rfl,.inl rfl,by simp [refl pick law]⟩
  | cons y ys ih =>
    obtain ⟨a,b,ha,hb,f⟩ := ih
    have left : ∃ m, (m = a ∨ m = y) ∧ Before pick m a ∧ Before pick m y := by
      rcases total pick law a y with e | e
      · exact ⟨a,.inl rfl,refl pick law a,e⟩
      · exact ⟨y,.inr rfl,e,refl pick law y⟩
    have right : ∃ n, (n = b ∨ n = y) ∧ Before pick b n ∧ Before pick y n := by
      rcases total pick law b y with e | e
      · exact ⟨y,.inr rfl,e,refl pick law y⟩
      · exact ⟨b,.inl rfl,refl pick law b,e⟩
    obtain ⟨m,hm,hma,hmy⟩ := left
    obtain ⟨n,hn,hbn,hyn⟩ := right
    refine ⟨m,n,by simp only [List.mem_cons]; grind,by simp only [List.mem_cons]; grind,?_⟩
    intro t ht
    by_cases e : t = y
    · subst t
      exact ⟨hmy,hyn⟩
    · have u := f t (by simp only [List.mem_cons] at ht; grind)
      exact ⟨trans pick law hma u.1, trans pick law u.2 hbn⟩

end ObeliskChoice

namespace ObeliskChoice
open Classical
variable {B : Type} (pick : B → B → B)

/-- Two ordered endpoints and a marked one of those same endpoints. -/
abbrev Flag (B : Type) := B × B × B

def Valid (p : Flag B) := p.1 ≠ p.2.1 ∧ (p.2.2 = p.1 ∨ p.2.2 = p.2.1)

def X (p : Flag B) : Flag B := (p.2.1,p.1,p.2.2)
noncomputable def N (p : Flag B) : Flag B :=
  (p.1,p.2.1,if p.2.2 = p.1 then p.2.1 else p.1)
noncomputable def Z (p : Flag B) : Flag B :=
  if pick p.1 p.2.1 = p.1 then N p else p

/-- Each move stays on the four flags of the same edge. -/
theorem stays (p : Flag B) (v : Valid p) :
    Valid (X p) ∧ Valid (N p) ∧ Valid (Z pick p) := by
  simp only [Valid, X, N, Z] at *
  split <;> grind

/-- The two orders lead to different marks. No numerical sign is used. -/
theorem flag_laws (law : Law pick) (p : Flag B) (v : Valid p) :
    X (X p) = p ∧ Z pick (Z pick p) = p ∧
    X (Z pick p) = N (Z pick (X p)) ∧
    X (Z pick (X (Z pick p))) = N p ∧ N p ≠ p ∧ X (Z pick p) ≠ Z pick (X p) := by
  obtain ⟨x,y,t⟩ := p
  change x ≠ y ∧ (t = x ∨ t = y) at v
  have n := v.1
  rcases pair pick law x y with ⟨a,b⟩ | ⟨a,b⟩ <;>
    rcases v.2 with e | e <;> subst t <;> simp [X,Z,N,a,b,n,Ne.symm n]

/-- Retain the second entry and the winner. On a strict pair this remembers
a distinction for one step and forgets it on the second. -/
def step (p : B × B) := (p.2, pick p.1 p.2)

theorem histories (law : Law pick) (x y : B) (n : x ≠ y) :
    step pick (x,y) ≠ step pick (y,x) ∧
    step pick (step pick (x,y)) = step pick (step pick (y,x)) := by
  have r (z : B) : pick z z = z := refl pick law z
  rcases pair pick law x y with ⟨a,b⟩ | ⟨a,b⟩ <;> simp [step,a,b,r,Ne.symm n]

#print axioms pair
#print axioms iff_chain
#print axioms no_cycle_iff
#print axioms ends
#print axioms stays
#print axioms flag_laws
#print axioms histories
end ObeliskChoice
