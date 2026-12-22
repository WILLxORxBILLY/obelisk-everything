import Origin

/-! The complete comparison structure is fixed. We vary which actual
elements count as the originally supplied answers. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W A : Type} (B : Algebra W) {i : A → W}

def Contains (i : A → W) (w : W) := ∃ a, i a = w

theorem map_value {f : W → W} (hf : B.IsAuto f) (t : Recursive.Term A) :
    B.value (fun a => f (i a)) t = f (B.value i t) := by
  induction t with
  | atom a => rfl
  | diff x y hx hy =>
    rw [value,value,hx,hy,B.respects hf]

/-- Index set, every indexed comparison and generation survive transport. -/
theorem transport {f : W → W} (hf : B.IsAuto f) (hi : B.Generates i) :
    B.Generates (fun a => f (i a)) ∧ B.pull (fun a => f (i a)) = B.pull i := by
  constructor
  · intro w
    obtain ⟨v,rfl⟩ := hf.1 w
    obtain ⟨s,rfl⟩ := hi v
    exact ⟨s,B.map_value hf s⟩
  · funext x y
    exact hf.2 _ _

theorem hits_active (hi : B.Generates i) {x : W} (hx : B.Active x) :
    ∃ a, B.Active (i a) := by
  obtain ⟨u,e⟩ := hx
  obtain ⟨s,rfl⟩ := hi x
  apply Classical.byContradiction
  intro no
  have off (t : Recursive.Term A) : B.test (B.value i t) u = false := by
    induction t with
    | atom a => exact Bool.eq_false_iff.mpr (fun h => no ⟨a,u,h⟩)
    | diff p q hp hq => rw [value,B.law,hp,hq]; rfl
  rw [off] at e
  contradiction

/-- Making source membership an intrinsic unary property is exactly
as strong as including every active profile, with zero optional. -/
theorem marked_iff (hi : B.Generates i) :
    B.Intrinsic (Contains i) ↔ ∀ x, B.Active x → Contains i x := by
  rw [B.intrinsic_iff]
  constructor
  · intro h x hx
    obtain ⟨a,ha⟩ := B.hits_active hi hx
    exact (h _ x ha hx).mp ⟨a,rfl⟩
  · intro h x y hx hy
    exact iff_of_true (h x hx) (h y hy)

/-- Every active target can be in or out even with the same labelled
source comparison table. The embedding of the source into W is forgotten. -/
theorem ambiguous (hi : B.Generates i) {v : W} (hv : B.Active v)
    (miss : ¬ Contains i v) (target : W) (ht : B.Active target) :
    ∃ j k : A → W, B.Generates j ∧ B.Generates k ∧
      B.pull j = B.pull i ∧ B.pull k = B.pull i ∧
      Contains j target ∧ ¬ Contains k target := by
  obtain ⟨a,ha⟩ := B.hits_active hi ht
  obtain ⟨f,hf,ea⟩ := B.move ha ht
  obtain ⟨g,hg,ev⟩ := B.move hv ht
  obtain ⟨jf,pf⟩ := B.transport hf hi
  obtain ⟨kg,pg⟩ := B.transport hg hi
  refine ⟨_,_,jf,kg,pf,pg,⟨a,ea⟩,?_⟩
  rintro ⟨b,e⟩
  exact miss ⟨b,B.faithful hg (e.trans ev.symm)⟩

/-- Requiring only flips centered at existing members to preserve positive
membership is exactly closure under joins of positively paired members. -/
theorem local_iff (p : W → Prop) :
    (∀ x y, p x → p y → p (B.flipAt x y)) ↔
    (∀ x y, p x → p y → B.test x y = true → p (B.join x y)) := by
  constructor
  · intro h x y hx hy e
    have k := h y x hy hx
    simpa [flipAt,e] using k
  · intro h x y hx hy
    cases e : B.test y x with
    | false => simpa [flipAt,e] using hy
    | true => simpa [flipAt,e] using h y x hy hx e
end Response.Algebra
#print axioms Response.Algebra.transport
#print axioms Response.Algebra.marked_iff
#print axioms Response.Algebra.ambiguous
#print axioms Response.Algebra.local_iff
