import Observer

/-! Any bounded set of trials admits extensions with arbitrarily many
distinguishable reachable futures. Only one available question is needed. -/
namespace ChangeQuestion.Horizon
open Return Record Observer
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S) (s : S) (k : Nat)

/-- The first n answers follow M. After that, a single 1 separates
each remaining delay from the permanently quiet state. -/
def extend : Machine Q (Nat × S) where
  answer i p := if k < p.1 then M.answer i p.2 else decide (p.1 = 1)
  step i p := (p.1 - 1, if k < p.1 - 1 then M.step i p.2 else s)

theorem clock (p : Nat × S) (w : List Q) :
    (go (extend M s k) p w).1 = p.1 - w.length := by
  induction w generalizing p with
  | nil => simp [go]
  | cons i w ih => rw [go,ih]; simp [extend]; omega

theorem agrees (p : Nat × S) (w : List Q) (i : Q) (h : k + w.length < p.1) :
    (extend M s k).answer i (go (extend M s k) p w) = M.answer i (go M p.2 w) := by
  induction w generalizing p with
  | nil => simp [go,extend,show k < p.1 by simpa using h]
  | cons q w ih =>
    rw [List.length_cons] at h
    rw [go,go,ih _ (by simp [extend]; omega)]
    simp [extend,show k < p.1-1 by omega]

theorem through (n : Nat) (w : List Q) (e : w.length ≤ n) :
    Agrees M (extend M s k) s (k+n,s) w := by
  intro u i j v a
  rw [a,List.length_append,List.length_cons,List.length_cons] at e
  have first := agrees M s k (k+n,s) u i (by dsimp; omega)
  have second := agrees M s k (k+n,s) (u ++ [i]) j (by simp; omega)
  rw [Return.append,Return.append _ (k+n,s).2,go,go,go,go] at second
  rw [diff,diff,first,second]

theorem separates (p t : Nat × S) (a : p.1 < t.1) (b : t.1 ≤ k) (i : Q) :
    ¬ Same (extend M s k) p t := by
  let u := List.replicate (t.1-1) i
  have l : (go (extend M s k) p u).1 = 0 := by rw [clock]; simp [u]; omega
  have r : (go (extend M s k) t u).1 = 1 := by rw [clock]; simp [u]; omega
  intro h
  have test := h (u ++ [i,i]) u i i [] rfl
  have pos : 1 ≤ k := by omega
  simp only [diff,extend] at l r test
  simp [l,r,show ¬ k < 1 by omega] at test

/-- Construct an injection using only histories of the same question i. -/
theorem unbounded (i : Q) (n : Nat) :
    ∃ f : Fin (k+1) → Future (extend M s k) (k+n,s), Function.Injective f := by
  let w := fun a : Fin (k+1) => List.replicate (k+n-a.val) i
  let g := fun a => go (extend M s k) (k+n,s) (w a)
  have h (a) : (g a).1 = a.val := by
    unfold g
    rw [clock]
    simp [w]; omega
  refine ⟨fun a => observed _ _ (w a),fun a b e => ?_⟩
  have t : Same (extend M s k) (g a) (g b) := (observed_iff _ _ _ _).mp e
  rcases Nat.lt_trichotomy a.val b.val with lt|eq|lt
  · exact (separates M s k (g a) (g b) (by rw [h,h]; exact lt) (by rw [h]; omega) i t).elim
  · exact Fin.ext eq
  · exact (separates M s k (g b) (g a) (by rw [h,h]; exact lt) (by rw [h]; omega) i
      (same_symm _ t)).elim

theorem extension (i : Q) (n : Nat) :
    ∃ (N : Machine Q (Nat × S)) (r : Nat × S),
      (∀ w, w.length ≤ n → Agrees M N s r w) ∧
      ∃ f : Fin (k+1) → Future N r, Function.Injective f :=
  ⟨_,_,through M s k n,unbounded M s k i n⟩

end ChangeQuestion.Horizon
#print axioms ChangeQuestion.Horizon.clock
#print axioms ChangeQuestion.Horizon.agrees
#print axioms ChangeQuestion.Horizon.through
#print axioms ChangeQuestion.Horizon.separates
#print axioms ChangeQuestion.Horizon.unbounded
#print axioms ChangeQuestion.Horizon.extension
