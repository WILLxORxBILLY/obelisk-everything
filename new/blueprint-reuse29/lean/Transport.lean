import Residual

/-!
Directed paths record edge labels and destination controls. The gauge law
therefore applies to hidden edge increments even when labels alone do not
determine them. Transport here is translation in the binary register.
-/
namespace Reuse
namespace Transport
variable {V L : Type} {n m : Nat}
abbrev Weight (V L : Type) (n : Nat) := V → L → V → Bits n
abbrev Route (V L : Type) := List (L × V)

def path (E : Rel V L) : V → Route V L → V → Prop
  | x, [], z => x = z
  | x, (a,y)::rest, z => E x a y ∧ path E y rest z

def disp (w : Weight V L n) : V → Route V L → Bits n
  | _, [] => zero n
  | x, (a,y)::rest => add (w x a y) (disp w y rest)

def carry (w : Weight V L n) : V → Bits n → Route V L → Bits n
  | _, b, [] => b
  | x, b, (a,y)::rest => carry w y (add b (w x a y)) rest

def gauge (w : Weight V L n) (f : V → Bits n) : Weight V L n :=
  fun x a y => add (add (f x) (w x a y)) (f y)

variable {x y z : V} {r s : Route V L} {E : Rel V L}

theorem join (h : path E x r y) (k : path E y s z) : path E x (r ++ s) z := by
  induction r generalizing x with
  | nil =>
    rw [path] at h
    rw [List.nil_append, h]
    exact k
  | cons e r ih =>
    rcases e with ⟨a,t⟩
    exact ⟨h.1, ih h.2⟩

theorem append_disp (w : Weight V L n) (h : path E x r y) (s : Route V L) :
    disp w x (r ++ s) = add (disp w x r) (disp w y s) := by
  induction r generalizing x with
  | nil =>
    rw [path] at h
    rw [List.nil_append, disp.eq_1, zero_add, h]
  | cons e r ih =>
    rcases e with ⟨a,t⟩
    rw [List.cons_append, disp, ih h.2, disp, add_assoc]

theorem translation (w : Weight V L n) (x : V) (b : Bits n) (r : Route V L) :
    carry w x b r = add b (disp w x r) := by
  induction r generalizing x b with
  | nil => rw [carry, disp, add_zero]
  | cons e r ih =>
    rcases e with ⟨a,t⟩
    rw [carry, ih, disp, add_assoc]

theorem same_tag (w : Weight V L n) (b : Bits n) :
    carry w x b r = carry w x b s ↔ disp w x r = disp w x s := by
  rw [translation, translation, add_comm b, add_comm b, cancel]

theorem fixed_tag (w : Weight V L n) (b : Bits n) :
    carry w x b r = b ↔ disp w x r = zero n := by
  rw [translation, remaining, add_self]

theorem twice (w : Weight V L n) (loop : path E x r x) (b : Bits n) :
    path E x (r ++ r) x ∧ carry w x b (r ++ r) = b := by
  exact ⟨join loop loop, by rw [translation, append_disp w loop, add_self, add_zero]⟩

theorem gauge_path (w : Weight V L n) (f : V → Bits n) (h : path E x r y) :
    disp (gauge w f) x r = add (add (f x) (disp w x r)) (f y) := by
  induction r generalizing x with
  | nil =>
    rw [path] at h
    rw [disp, disp, add_zero, h, add_self]
  | cons e r ih =>
    rcases e with ⟨a,t⟩
    rw [disp, ih h.2, disp, gauge]
    simp only [← add_assoc, undo]

theorem gauge_loop (w : Weight V L n) (f : V → Bits n) (h : path E x r x) :
    disp (gauge w f) x r = disp w x r := by
  rw [gauge_path w f h, add_comm (f x), undo]

theorem conjugacy (w : Weight V L n) (f : V → Bits n) (h : path E x r y) (b : Bits n) :
    carry (gauge w f) x (add b (f x)) r = add (carry w x b r) (f y) := by
  rw [translation, translation, gauge_path w f h]
  simp only [← add_assoc, undo]

def attained (E : Rel V L) (w : Weight V L n) (x : V) (b : Bits n) : Prop :=
  ∃ t, path E x t x ∧ disp w x t = b

theorem loops_zero (E : Rel V L) (w : Weight V L n) (x : V) :
    attained E w x (zero n) := ⟨[],rfl,rfl⟩

theorem loops_add (w : Weight V L n) {b c : Bits n}
    (u : attained E w x b) (v : attained E w x c) : attained E w x (add b c) := by
  obtain ⟨i,p,rfl⟩ := u
  obtain ⟨j,q,rfl⟩ := v
  exact ⟨i++j,join p q,append_disp w p j⟩

theorem faithful_iff (E : Rel V L) (w : Weight V L n) (x : V)
    (f : Bits n → Bits m) (linear : ∀ a b, f (add a b) = add (f a) (f b)) :
    (∀ a b, attained E w x a → attained E w x b → f a = f b → a = b) ↔
    (∀ a, attained E w x a → f a = zero m → a = zero n) := by
  have fz : f (zero n) = zero m := by
    have h := linear (zero n) (zero n)
    rwa [add_self, add_self] at h
  constructor
  · intro inj a ha eq
    exact inj a (zero n) ha (loops_zero E w x) (eq.trans fz.symm)
  · intro trivial a b ha hb eq
    have empty : add a b = zero n := trivial _ (loops_add w ha hb)
      (by rw [linear, eq, add_self])
    rw [← undo a b, empty, zero_add]

/-- If each vertex has both an outward and a return route to a common
    base, then zero displacement around every based loop is equivalent
    to existence of a potential cancelling every legal edge. -/
theorem trivial_iff (E : Rel V L) (w : Weight V L n) (base : V)
    (outward : ∀ i, ∃ t, path E base t i)
    (back : ∀ i, ∃ t, path E i t base) :
    (∀ t, path E base t base → disp w base t = zero n) ↔
    (∃ f, ∀ i a j, E i a j → gauge w f i a j = zero n) := by
  constructor
  · intro neutral
    let r := fun i => Classical.choose (outward i)
    have h : ∀ i, path E base (r i) i := fun i => Classical.choose_spec (outward i)
    let f := fun i => disp w base (r i)
    refine ⟨f,?_⟩
    intro i a j edge
    obtain ⟨t,rt⟩ := back j
    have eq := neutral (r j ++ t) (join (h j) rt)
    rw [append_disp w (h j), remaining, zero_add] at eq
    have next : path E i ((a,j)::t) base := ⟨edge,rt⟩
    have main := neutral _ (join (h i) next)
    rw [append_disp w (h i), disp.eq_2, eq, ← add_assoc] at main
    exact main
  · rintro ⟨f,stop⟩ t loop
    rw [← gauge_loop w f loop]
    suffices all : ∀ r z, path E z r base → disp (gauge w f) z r = zero n from
      all t base loop
    intro r z p
    induction r generalizing z with
    | nil => rfl
    | cons e r ih =>
      rcases e with ⟨a,y⟩
      rw [disp, stop z a y p.1, zero_add, ih y p.2]

end Transport
end Reuse
