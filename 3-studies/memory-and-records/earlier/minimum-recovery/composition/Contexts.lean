import FourRules

/-! A context here is a function on rules. The question is whether its
effect on every pair is calculable from just the retained report. -/
namespace StaticComposition
open ObeliskV6.Cocycles.Z2xZ2

def Descends (f : Rule → Rule) : Prop :=
  ∃ g : G → G, ∀ x y, report (f x) (f y) = g (report x y)

def centered (f : Rule → Rule) (x : Rule) : G := report (f zero) (f x)

theorem origin (x : Rule) : report zero x = x := by
  rcases x with ⟨_|_,_|_⟩ <;> rfl

theorem erase_common (t x y : Rule) :
    report (report t x) (report t y) = report x y := by
  rcases t with ⟨_|_,_|_⟩ <;> rcases x with ⟨_|_,_|_⟩ <;> rcases y with ⟨_|_,_|_⟩ <;> rfl

theorem forced_context {f : Rule → Rule} {g : G → G}
    (h : ∀ x y, report (f x) (f y) = g (report x y)) : g = centered f := by
  funext x
  exact (congrArg g (origin x).symm).trans (h zero x).symm

theorem affine_iff (f : Rule → Rule) :
    Descends f ↔ ∀ x y, centered f (add x y) = add (centered f x) (centered f y) := by
  have e (x y : Rule) : add (centered f x) (centered f y) = report (f x) (f y) :=
    erase_common (f zero) (f x) (f y)
  constructor
  · rintro ⟨g,hg⟩
    rw [forced_context hg] at hg
    intro x y
    rw [e]
    exact (hg x y).symm
  · intro h
    refine ⟨centered f, fun x y => ?_⟩
    exact (e x y).symm.trans (h x y).symm

theorem all_renamings (p : Equiv.Perm Rule) : Descends p := by
  refine ⟨centered p, fun x y => ?_⟩
  exact anonymous p x y zero (report x y) (origin _).symm

/-- No claim that an eligible function occurs. Both the minimal family
and the strictly larger family are closed under substitution. -/
theorem closed {f g : Rule → Rule} (hf : Descends f) (hg : Descends g) :
    Descends (f ∘ g) := by
  obtain ⟨u,hu⟩ := hf
  obtain ⟨v,hv⟩ := hg
  refine ⟨u ∘ v, fun x y => ?_⟩
  simp only [Function.comp_apply,hu,hv]

theorem point_only (f : Rule → Rule) (h : ∀ p : Equiv.Perm Rule, ∀ x, f (p x) = p (f x))
    (x : Rule) : f x = x := by
  by_contra ne
  have third (a b : Rule) : ∃ z : Rule, z ≠ a ∧ z ≠ b := by
    revert a b
    simp only [Rule, Prod.forall, Prod.exists]
    decide +kernel
  obtain ⟨z,zx,zf⟩ := third x (f x)
  have e := h (Equiv.swap (f x) z) x
  rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ne) zx.symm, Equiv.swap_apply_left] at e
  exact zf e.symm

end StaticComposition
#print axioms StaticComposition.forced_context
#print axioms StaticComposition.affine_iff
#print axioms StaticComposition.all_renamings
#print axioms StaticComposition.closed
#print axioms StaticComposition.point_only
