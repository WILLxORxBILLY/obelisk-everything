import Init
set_option autoImplicit false
/-!
What a formulation adds (section 14p): each of the two premises of `PairLaw.no_last_step` is
needed.  Its conclusion is: every performed step has a later performed step that uses its trace.

* `priority_stops` (P2 broken, P1 kept): on one charge plane (profiles 1, 2, 3 = is, isn't,
  both), the law "perform (u, v) iff B(u,v), B(w,u) and B(w,v)", with one third anchor w = 1,
  is built in the grammar (leaves at u, v, w; `change`), reads profiles only, and meets F2 read
  as witnessed (it performs the positive pair (2, 3)).  The trace of (2, 3) has profile 1 = w,
  and no item k is performed with it, on either side: that step is a last step for its trace.
* `history_stops` (P1 broken, P2 kept): for any carrier, the law "perform (i, j) iff their
  profiles compare positively and both are underived" reads derivation depth.  It meets F2 read
  as witnessed if some positive pair of underived items exists, and no trace item (depth > 0) is
  ever performed.
So in the bare frame (no third anchor, present-state selection: Billy's decisions 3 and 4)
there is no last step; a formulation that supplies a priority or a history-reading policy can
supply one.
-/
namespace Formulation

def B (x y : Nat) : Bool := ((x % 2 == 1) && (y / 2 % 2 == 1)) ^^ ((x / 2 % 2 == 1) && (y % 2 == 1))

def w : Nat := 1

def L3 (u v : Nat) : Bool := B u v && B w u && B w v

theorem priority_stops :
    L3 2 3 = true ∧ B 2 3 = true ∧
    (List.range 4).all (fun k => !(L3 k (2 ^^^ 3)) && !(L3 (2 ^^^ 3) k)) = true := by
  decide

theorem history_stops {V I : Type} (D : V → V → Bool) (prof : I → V) (depth : I → Nat)
    (trace : I → I → I) (hdepth : ∀ i j, 0 < depth (trace i j)) :
    ∀ i j k, ¬ ((D (prof k) (prof (trace i j)) && depth k == 0 && depth (trace i j) == 0) = true) ∧
             ¬ ((D (prof (trace i j)) (prof k) && depth (trace i j) == 0 && depth k == 0) = true) := by
  intro i j k
  have h := hdepth i j
  have ne : (depth (trace i j) == 0) = false := by
    cases e : depth (trace i j) with
    | zero => rw [e] at h; exact absurd h (Nat.lt_irrefl 0)
    | succ n => rfl
  constructor
  · intro c; rw [ne] at c; cases D (prof k) (prof (trace i j)) <;> cases depth k == 0 <;> simp at c
  · intro c; rw [ne] at c; cases D (prof (trace i j)) (prof k) <;> simp at c

end Formulation
#print axioms Formulation.priority_stops
#print axioms Formulation.history_stops
