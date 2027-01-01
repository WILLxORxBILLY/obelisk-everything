import Std

/-!
A finite word traverses a partial labelled relation. Time-dependent tests
and cuts may be included in the vertex. A label's increment must be visible
as a function of that label. No uniqueness of a hidden control path is
needed for the Boolean language results.
-/
namespace Reuse

abbrev Bits (n : Nat) := Fin n → Bool
variable {n : Nat} {V L : Type}

def zero (n : Nat) : Bits n := fun _ => false
def add (x y : Bits n) : Bits n := fun i => x i ^^ y i

theorem zero_add (x : Bits n) : add (zero n) x = x := by
  funext i
  simp [add, zero]

theorem add_zero (x : Bits n) : add x (zero n) = x := by
  funext i
  simp [add, zero]

theorem add_self (x : Bits n) : add x x = zero n := by
  funext i
  simp [add, zero]

theorem add_comm (x y : Bits n) : add x y = add y x := by
  funext i
  exact Bool.xor_comm _ _

theorem add_assoc (x y z : Bits n) : add (add x y) z = add x (add y z) := by
  funext i
  exact Bool.xor_assoc _ _ _

theorem undo (x y : Bits n) : add (add x y) y = x := by
  rw [add_assoc, add_self, add_zero]

theorem cancel (x y z : Bits n) : add x z = add y z ↔ x = y := by
  constructor
  · intro h
    rw [← undo x z, h, undo]
  · intro h
    rw [h]

theorem remaining (s t z : Bits n) : add s z = t ↔ z = add t s := by
  constructor
  · intro h
    rw [← h, add_comm s z, undo]
  · intro h
    rw [h, add_comm s, undo]

abbrev Rel (V L : Type) := V → L → V → Prop

def run (E : Rel V L) (A : V → Prop) : V → List L → Prop
  | v, [] => A v
  | v, a::w => ∃ u, E v a u ∧ run E A u w

def delta (h : L → Bits n) : List L → Bits n
  | [] => zero n
  | a::w => add (h a) (delta h w)

theorem delta_append (h : L → Bits n) (u v : List L) :
    delta h (u ++ v) = add (delta h u) (delta h v) := by
  induction u with
  | nil => simp [delta, zero_add]
  | cons a u ih => simp only [List.cons_append, delta, ih, add_assoc]

def through (E : Rel V L) (v : V) (u : List L) (b : V) : Prop :=
  run E (fun x => x = b) v u

theorem cut (E : Rel V L) (A : V → Prop) (v : V) (u w : List L) :
    run E A v (u ++ w) ↔ ∃ b, through E v u b ∧ run E A b w := by
  induction u generalizing v with
  | nil => simp [through, run]
  | cons a u ih =>
    simp only [List.cons_append, through, run]
    constructor
    · rintro ⟨t,e,k⟩
      obtain ⟨b,mid,last⟩ := (ih t).mp k
      exact ⟨b, ⟨t,e,mid⟩, last⟩
    · rintro ⟨b,⟨t,e,mid⟩,last⟩
      exact ⟨t,e,(ih t).mpr ⟨b,mid,last⟩⟩

def same {X : Type} (a b : X → Prop) := ∀ x, a x ↔ b x
def live {X : Type} (a : X → Prop) := ∃ x, a x

section Queries
variable (E : Rel V L) (A : V → Prop) (h : L → Bits n)

def residual (v : V) (s t : Bits n) (w : List L) : Prop :=
  run E A v w ∧ add s (delta h w) = t

def possible (v : V) (r : Bits n) (w : List L) : Prop :=
  run E A v w ∧ delta h w = r

theorem residual_cut (v : V) (s t : Bits n) (u w : List L) :
    residual E A h v s t (u ++ w) ↔
    ∃ b, through E v u b ∧ residual E A h b (add s (delta h u)) t w := by
  unfold residual
  rw [cut, delta_append, ← add_assoc]
  constructor
  · rintro ⟨⟨b,mid,last⟩,ok⟩
    exact ⟨b,mid,last,ok⟩
  · rintro ⟨b,mid,last,ok⟩
    exact ⟨⟨b,mid,last⟩,ok⟩

theorem residual_step (v : V) (s t : Bits n) (a : L) (w : List L) :
    residual E A h v s t (a::w) ↔
    ∃ b, E v a b ∧ residual E A h b (add s (h a)) t w := by
  unfold residual
  rw [run, delta, ← add_assoc]
  constructor
  · rintro ⟨⟨b,e,last⟩,ok⟩
    exact ⟨b,e,last,ok⟩
  · rintro ⟨b,e,last,ok⟩
    exact ⟨⟨b,e,last⟩,ok⟩

theorem on_budget (v : V) (s t : Bits n) (w : List L) :
    residual E A h v s t w ↔ possible E A h v (add t s) w := by
  unfold residual possible
  rw [remaining]

/-- An arbitrary accepted suffix separates distinct remaining syndromes. -/
theorem common_suffix {v b : V} {s t s' t' : Bits n} {w : List L}
    (x : residual E A h v s t w) (y : residual E A h b s' t' w) :
    add t s = add t' s' := by
  exact ((on_budget E A h v s t w).mp x).2.symm.trans
    ((on_budget E A h b s' t' w).mp y).2

/-- At a fixed target, the original prefix syndromes themselves are separated. -/
theorem distinguish {v b : V} {s s' t : Bits n}
    (x : live (residual E A h v s t)) (ne : s ≠ s') :
    ∃ w, residual E A h v s t w ∧ ¬ residual E A h b s' t w := by
  obtain ⟨w,k⟩ := x
  refine ⟨w,k,fun j => ne ?_⟩
  exact (cancel s s' (delta h w)).mp (k.2.trans j.2.symm)

/-- With a fixed target, equality of control languages is needed only
on the suffixes of the remaining syndrome. -/
theorem fixed_iff {v b : V} {s t s' t' : Bits n}
    (x : live (residual E A h v s t)) :
    same (residual E A h v s t) (residual E A h b s' t') ↔
    add t s = add t' s' ∧
    (∀ w, delta h w = add t s → (run E A v w ↔ run E A b w)) := by
  constructor
  · intro eq
    obtain ⟨w,k⟩ := x
    have off := common_suffix E A h k ((eq w).mp k)
    refine ⟨off,fun z hz => ?_⟩
    have hz' := hz.trans off
    have e := eq z
    rw [on_budget, on_budget] at e
    exact ⟨fun a => (e.mp ⟨a,hz⟩).1, fun a => (e.mpr ⟨a,hz'⟩).1⟩
  · rintro ⟨off,eq⟩ w
    rw [on_budget, on_budget]
    unfold possible
    rw [← off]
    exact ⟨fun z => ⟨(eq w z.2).mp z.1,z.2⟩,fun z => ⟨(eq w z.2).mpr z.1,z.2⟩⟩

theorem dead_iff {v b : V} {s t s' t' : Bits n}
    (x : ¬ live (residual E A h v s t)) :
    same (residual E A h v s t) (residual E A h b s' t') ↔
    ¬ live (residual E A h b s' t') := by
  constructor
  · rintro eq ⟨w,k⟩
    exact x ⟨w,(eq w).mpr k⟩
  · exact fun y w => ⟨fun k => False.elim (x ⟨w,k⟩),fun k => False.elim (y ⟨w,k⟩)⟩

/-- Under all requested terminal values the unfiltered suffix language matters. -/
theorem all_targets {v b : V} {s s' : Bits n} (x : live (run E A v)) :
    (∀ t, same (residual E A h v s t) (residual E A h b s' t)) ↔
    s = s' ∧ same (run E A v) (run E A b) := by
  constructor
  · intro eq
    have sub : same (run E A v) (run E A b) := by
      intro z
      exact ⟨fun k => ((eq (add s (delta h z)) z).mp ⟨k,rfl⟩).1,
        fun k => ((eq (add s' (delta h z)) z).mpr ⟨k,rfl⟩).1⟩
    obtain ⟨w,k⟩ := x
    exact ⟨(cancel s s' (delta h w)).mp
      ((eq (add s (delta h w)) w).mp ⟨k,rfl⟩).2.symm, sub⟩
  · rintro ⟨rfl,eq⟩ t w
    unfold residual
    rw [eq w]

end Queries
end Reuse
