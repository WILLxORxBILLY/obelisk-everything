import Obelisk
import Mathlib.Data.Set.Basic
namespace Identity
variable {X : Type}
-- A space contained in the union of two spaces lies in one of them.
def Space (add : X → X → X) (s : Set X) :=
  ∀ x y, x ∈ s → y ∈ s → add x y ∈ s
theorem inOne (add : X → X → X)
    (l : ∀ a b, add a (add a b) = b)
    (r : ∀ a b, add (add a b) b = a)
    {A B C : Set X} (a : Space add A) (b : Space add B) (c : Space add C)
    (h : A ⊆ B ∪ C) : A ⊆ B ∨ A ⊆ C := by
  classical
  by_cases p : A ⊆ B
  · exact .inl p
  right
  obtain ⟨y, hy, ny⟩ := Set.not_subset.mp p
  intro x hx
  rcases h hx with xb|xc
  · rcases h (a x y hx hy) with z|z
    · exact (ny (l x y ▸ b x (add x y) xb z)).elim
    · have yc := (h hy).resolve_left ny
      have t := c (add x y) y z yc
      rwa [r] at t
  · exact xc

theorem side (add : X → X → X) (r : ∀ a b, add (add a b) b = a)
    (l : ∀ a b, add a (add a b) = b)
    {A B : Set X} (a : Space add A) (b : Space add B)
    {x : X} (xa : x ∈ A) (xb : x ∉ B) :
    ∀ y ∈ A ∪ B, add x y ∈ A ∪ B ↔ y ∈ A := by
  intro y h
  constructor
  · intro e
    rcases h with ya|yb
    · exact ya
    rcases e with z|z
    · have t := a x (add x y) xa z
      rwa [l] at t
    · have t := b (add x y) y z yb
      rw [r] at t
      exact (xb t).elim
  · intro ya; exact .inl (a _ _ xa ya)

theorem noOrientation {Z : Type} (f : X × X → Z)
    (swap : ∀ a b, f (a,b) = f (b,a)) {a b : X} (h : a ≠ b) :
    ¬ ∃ d : {v // ∃ x, f x = v} → X, ∀ x, d ⟨f x,x,rfl⟩ = x.1 := by
  intro e
  exact h ((Obelisk.recovery_iff_constant_on_fibres f Prod.fst).mp e (a,b) (b,a) (swap a b))

def Split (f : X → Bool) := ∃ a b, f a ≠ f b
def Tiny (f : X → Bool) := ∃ a, ∀ x, f x = f a → x = a
def Cross (f g : X → Bool) := ∀ a b, ∃ x, f x = a ∧ g x = b
theorem recognize (f : X → Bool) (h : Split f) :
    Tiny f ↔ ∀ g, ¬ Cross f g := by
  classical
  constructor
  · rintro ⟨x,m⟩ g c
    obtain ⟨a,e,p⟩ := c (f x) true
    obtain ⟨b,d,q⟩ := c (f x) false
    rw [m a e] at p
    rw [m b d,p] at q
    contradiction
  · intro never
    by_contra n
    obtain ⟨a,b,h⟩ := h
    have more : ∀ x, ∃ y, f y = f x ∧ y ≠ x := by
      intro x
      by_contra bad
      exact n ⟨x,fun y e => by
        by_contra w
        exact bad ⟨y,e,w⟩⟩
    obtain ⟨c,e,k⟩ := more a
    obtain ⟨d,i,j⟩ := more b
    have cb : c ≠ b := fun u => h (e.symm.trans (congrArg f u))
    have da : d ≠ a := fun u => h ((congrArg f u).symm.trans i)
    apply never (fun x => decide (x = a ∨ x = b))
    intro u v
    have alt : u = f a ∨ u = f b := by
      cases ha : f a <;> cases hb : f b <;> cases u <;> simp_all
    rcases alt with z|z
    · cases v
      · exact ⟨c,e.trans z.symm,by simp [k,cb]⟩
      · exact ⟨a,z.symm,by simp⟩
    · cases v
      · exact ⟨d,i.trans z.symm,by simp [da,j]⟩
      · exact ⟨b,z.symm,by simp⟩

theorem bool_instance : Space Bool.xor Set.univ ∧
    (∀ a b, Bool.xor a (Bool.xor a b) = b) ∧
    (∀ a b, Bool.xor (Bool.xor a b) b = a) := by
  refine ⟨fun _ _ _ _ => trivial,?_,?_⟩ <;> decide
#print axioms recognize
#print axioms inOne
#print axioms side
#print axioms noOrientation
#print axioms bool_instance
end Identity
