import Mathlib.Algebra.Group.Defs
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith

/-! On the live graph. A root path may include more than one trip.
   The balance and decomposition of the controller are separate steps. -/
set_option autoImplicit false
namespace ReturnGraph
variable {V E : Type} (src dst : E → V) (w : E → ℤ) (o : V)

inductive Path : V → V → ℤ → Prop
  | nil (x) : Path x x 0
  | step {x z} (e : E) : Path x (src e) z → Path x (dst e) (z+w e)

theorem append {x y z : V} {a b : ℤ}
    (p : Path src dst w x y a) (q : Path src dst w y z b) :
    Path src dst w x z (a+b) := by
  induction q with
  | nil => simpa using p
  | step e _ ih => rw [← add_assoc]; exact Path.step e ih

theorem telescope (f : V → ℤ) (law : ∀ e, w e = f (dst e) - f (src e))
    {x y : V} {a : ℤ} (p : Path src dst w x y a) : a = f y - f x := by
  induction p with
  | nil => simp
  | step e _ ih => rw [ih,law e]; omega

/-- No distribution, bound on lengths, or postulated potential. -/
theorem exact_iff
    (inward : ∀ x, ∃ b, Path src dst w x o b)
    (outward : ∀ x, ∃ a, Path src dst w o x a) :
    (∀ z, Path src dst w o o z → z = 0) ↔
    ∃ f : V → ℤ, f o = 0 ∧ ∀ e, w e = f (dst e) - f (src e) := by
  constructor
  · intro h
    choose f hf using outward
    refine ⟨f,h _ (hf o),fun e => ?_⟩
    obtain ⟨b,q⟩ := inward (dst e)
    have p := h _ (append src dst w (hf (dst e)) q)
    have r := h _ (append src dst w (Path.step e (hf (src e))) q)
    omega
  · rintro ⟨f,_,hf⟩ z p
    simpa using (telescope src dst w f hf p)

theorem bad_edge (f : V → ℤ) (pre : ∀ x, Path src dst w o x (f x))
    (e : E) (b : ℤ) (tail : Path src dst w (dst e) o b)
    (bad : w e ≠ f (dst e) - f (src e)) :
    ∃ z, (z = f (dst e)+b ∨ z = f (src e)+w e+b) ∧
      Path src dst w o o z ∧ z ≠ 0 := by
  by_cases h : f (dst e)+b = 0
  · exact ⟨_, Or.inr rfl, append src dst w (Path.step e (pre (src e))) tail, by omega⟩
  · exact ⟨_, Or.inl rfl, append src dst w (pre (dst e)) tail, h⟩

/-- Scale a positive integral flow and remove the requested path.
    A path of length at most L uses each edge at most L times. -/
theorem reserve (m n L : ℕ) (pos : 0 < m) (cap : n ≤ L) :
    0 < (L+1)*m-n ∧ n+((L+1)*m-n) = (L+1)*m := by
  have h := Nat.mul_le_mul_left (L+1) pos
  omega

/-- Two occurrences of a vertex with the same future and unequal
    prefix contrasts force a nonzero complete walk. -/
theorem repeat_vertex {x : V} {a b c : ℤ} (p : Path src dst w o x a)
    (q : Path src dst w o x b) (t : Path src dst w x o c) (diff : a ≠ b) :
    ∃ z, Path src dst w o o z ∧ z ≠ 0 := by
  by_cases h : a+c = 0
  · exact ⟨_, append src dst w q t, by omega⟩
  · exact ⟨_, append src dst w p t, h⟩

#print axioms append
#print axioms telescope
#print axioms exact_iff
#print axioms bad_edge
#print axioms reserve
#print axioms repeat_vertex
end ReturnGraph
