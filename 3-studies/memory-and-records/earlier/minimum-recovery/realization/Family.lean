import FourRules
import Admissible

/-! Static, simultaneous triples. The algebra and the support of the triples
are different objects. None of the predicates refers to time or a transition. -/
namespace Occurrence
open StaticComposition
open ObeliskV6.Cocycles.Z2xZ2

abbrev Family := Rule → Rule → Rule → Prop
def small (a b c : Rule) : Prop := a = b ∨ b = c ∨ a = c
def full : Family := fun _ _ _ => True
def covers (S : Family) := ∀ a b c, small a b c → S a b c
def neutral (S : Family) :=
  ∀ (e : Equiv.Perm Rule) a b c, S a b c → S (e a) (e b) (e c)
def third (S : Family) := ∃ a b c, S a b c ∧ ¬small a b c
def present (S : Family) (p q : G) :=
  ∃ a b c, S a b c ∧ report a b = p ∧ report b c = q
def elementary (p q : G) := p = zero ∨ q = zero ∨ p = q
variable {S : Family}

/-- All three labels distinct iff the two reports are distinct and nonzero. -/
theorem pattern (a b c : Rule) :
    small a b c ↔ elementary (report a b) (report b c) := by
  unfold small elementary
  revert a b c
  simp only [Rule,Prod.forall]
  decide +kernel

theorem small_present (p q : G) : present small p q ↔ elementary p q := by
  constructor
  · rintro ⟨a,b,c,h,rfl,rfl⟩
    exact (pattern a b c).mp h
  · intro h
    obtain ⟨a,b,c,rfl,rfl⟩ := all_inputs p q
    exact ⟨a,b,c,(pattern a b c).mpr h,rfl,rfl⟩

theorem full_present (p q : G) : present full p q := by
  obtain ⟨a,b,c,rfl,rfl⟩ := all_inputs p q
  exact ⟨a,b,c,trivial,rfl,rfl⟩

/-- With no physical occurrence premise, the algebra alone admits
any support for the input cells. This constructs logical countermodels. -/
def fromCells (F : G → G → Prop) : Family :=
  fun a b c => F (report a b) (report b c)

theorem unrestricted (F : G → G → Prop) (p q : G) :
    present (fromCells F) p q ↔ F p q := by
  constructor
  · rintro ⟨a,b,c,w,rfl,rfl⟩
    exact w
  · intro w
    obtain ⟨a,b,c,rfl,rfl⟩ := all_inputs p q
    exact ⟨a,b,c,w,rfl,rfl⟩

theorem ten_baseline (F : G → G → Prop) :
    covers (fromCells F) ↔ ∀ p q, elementary p q → F p q := by
  constructor
  · intro h p q w
    obtain ⟨a,b,c,rfl,rfl⟩ := all_inputs p q
    exact h a b c ((pattern a b c).mpr w)
  · exact fun h a b c w => h _ _ ((pattern a b c).mp w)

/-- Construct a renaming without assuming an ordering of the four labels. -/
theorem rename_three {x y z a b c : Rule} (h : ¬small x y z) (k : ¬small a b c) :
    ∃ e : Equiv.Perm Rule, e x = a ∧ e y = b ∧ e z = c := by
  have xy : x ≠ y := fun e => h (.inl e)
  have yz : y ≠ z := fun e => h (.inr (.inl e))
  have xz : x ≠ z := fun e => h (.inr (.inr e))
  have ab : a ≠ b := fun e => k (.inl e)
  have bc : b ≠ c := fun e => k (.inr (.inl e))
  have ac : a ≠ c := fun e => k (.inr (.inr e))
  let e := Equiv.swap x a
  have ex : e x = a := Equiv.swap_apply_left x a
  let f := e.trans (Equiv.swap (e y) b)
  have fx : f x = a := by
    change Equiv.swap (e y) b (e x) = a
    rw [Equiv.swap_apply_of_ne_of_ne (e.injective.ne xy) (ex ▸ ab : e x ≠ b),ex]
  have fy : f y = b := Equiv.swap_apply_left (e y) b
  refine ⟨f.trans (Equiv.swap (f z) c), ?_, ?_, Equiv.swap_apply_left (f z) c⟩
  · change Equiv.swap (f z) c (f x) = a
    rw [Equiv.swap_apply_of_ne_of_ne (f.injective.ne xz) (fx ▸ ac : f x ≠ c),fx]
  · change Equiv.swap (f z) c (f y) = b
    rw [Equiv.swap_apply_of_ne_of_ne (f.injective.ne yz) (fy ▸ bc : f y ≠ c),fy]

theorem dichotomy (h : covers S) (n : neutral S) (a b c : Rule) :
    S a b c ↔ small a b c ∨ third S := by
  constructor
  · intro w
    by_cases s : small a b c
    · exact .inl s
    · exact .inr ⟨a,b,c,w,s⟩
  · rintro (s|⟨x,y,z,w,t⟩)
    · exact h a b c s
    by_cases s : small a b c
    · exact h a b c s
    obtain ⟨e,rfl,rfl,rfl⟩ := rename_three t s
    exact n e x y z w

/-- The exact remaining bit, conditional on static coverage and renaming. -/
theorem one_bit (h : covers S) (n : neutral S) (p q : G) :
    present S p q ↔ elementary p q ∨ third S := by
  constructor
  · rintro ⟨a,b,c,w,rfl,rfl⟩
    rw [dichotomy h n,pattern] at w
    exact w
  · intro w
    obtain ⟨a,b,c,rfl,rfl⟩ := all_inputs p q
    refine ⟨a,b,c,(dichotomy h n _ _ _).mpr ?_,rfl,rfl⟩
    rw [pattern]
    exact w

/-- The tempting extra closure assumption. Its strength is exactly fullness. -/
def overlay (S : Family) :=
  ∀ a b c x y z, S a b c → S x y z → S (add a x) (add b y) (add c z)

theorem overlay_iff (h : covers S) :
    overlay S ↔ ∀ a b c, S a b c := by
  constructor
  · intro w a b c
    have t := w a b b zero zero (add b c)
      (h a b b (.inr (.inl rfl))) (h _ _ _ (.inl rfl))
    have idr (x : G) : add x zero = x := by rcases x with ⟨_|_,_|_⟩ <;> rfl
    have cancel (x y : G) : add x (add x y) = y := by
      rcases x with ⟨_|_,_|_⟩ <;> rcases y with ⟨_|_,_|_⟩ <;> rfl
    simpa only [idr,cancel] using t
  · exact fun w _ _ _ _ _ _ _ _ => w _ _ _

/-- Every binary equality pattern, hence every comparison forest on the
three slots, is supported. This is the project's actual forest predicate. -/
def slots (S : Family) (f : Fin 3 → Rule) := S (f 0) (f 1) (f 2)

theorem forests (h : covers S) : Otherness.FreeOnForests (slots S) := by
  apply Otherness.RealizesBinary.free
  intro c
  refine ⟨fun i => (c i,false),?_,?_⟩
  · apply h
    have binary (i j k : Bool) : small (i,false) (j,false) (k,false) := by
      unfold small
      cases i <;> cases j <;> cases k <;> decide
    exact binary _ _ _
  · intro x y
    simp

theorem small_neutral : neutral small := by
  intro e a b c h
  simpa only [small,e.injective.eq_iff] using h

theorem small_substitution (f : Rule → Rule) {a b c : Rule} (h : small a b c) :
    small (f a) (f b) (f c) := by
  rcases h with h|h|h
  · exact .inl (congrArg f h)
  · exact .inr (.inl (congrArg f h))
  · exact .inr (.inr (congrArg f h))

end Occurrence
#print axioms Occurrence.pattern
#print axioms Occurrence.small_present
#print axioms Occurrence.full_present
#print axioms Occurrence.unrestricted
#print axioms Occurrence.ten_baseline
#print axioms Occurrence.one_bit
#print axioms Occurrence.overlay_iff
#print axioms Occurrence.forests
#print axioms Occurrence.small_neutral
#print axioms Occurrence.small_substitution
