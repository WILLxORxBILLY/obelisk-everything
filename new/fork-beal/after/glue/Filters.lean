import Init
namespace Glue.Filters
set_option autoImplicit false

/-- A list may repeat a word. Ignore every copy of the target. -/
def gap (w v : Nat) : Nat :=
  if w = v then 1 else w - v + (v - w)

theorem gaps_pos (w v : Nat) : 0 < gap w v := by
  unfold gap
  split <;> omega

def diffs (w : Nat) : List Nat → Nat
  | [] => 1
  | v::vs => gap w v * diffs w vs

theorem divides (w v : Nat) {vs : List Nat} (mem : v ∈ vs) :
    gap w v ∣ diffs w vs := by
  induction vs with
  | nil => simp at mem
  | cons x xs ih =>
    simp only [diffs]
    rcases List.mem_cons.mp mem with h | h
    · subst v
      exact ⟨diffs w xs, rfl⟩
    · obtain ⟨a, ha⟩ := ih h
      rw [ha]
      exact ⟨gap w x * a, Nat.mul_left_comm ..⟩

theorem divisible {w v t : Nat} (h : w % t = v % t) :
    t ∣ w - v := by
  refine ⟨w / t - v / t, ?_⟩
  rw [Nat.mul_sub]
  have hw := Nat.mod_add_div w t
  have hv := Nat.mod_add_div v t
  omega

/-- Any nondivisor of the difference product isolates the selected word. -/
theorem isolate {w v t : Nat} {vs : List Nat}
    (avoid : ¬ t ∣ diffs w vs) (mem : v ∈ vs)
    (bucket : w % t = v % t) : w = v := by
  by_cases eq : w = v
  · exact eq
  apply False.elim
  apply avoid
  apply Nat.dvd_trans _ (divides w v mem)
  simp only [gap,ite_eq_right eq]
  exact Nat.dvd_add (divisible bucket) (divisible bucket.symm)

variable {I X : Type}

/-- Only one guaranteed legal branch is needed. A single verifier is
    sound independently of the branch supplying its candidate. -/
theorem scan (ids : List I) (out : I → List X) (check : X → Bool)
    (legal : I → Prop) (good : X → Prop)
    (sound : ∀ x, check x = true → good x)
    (success : ∀ i ∈ ids, legal i → ∃ w ∈ out i, check w = true)
    (one : ∃ i ∈ ids, legal i) :
    ∃ w, (ids.flatMap out).find? check = some w ∧ good w := by
  obtain ⟨i,hi,li⟩ := one
  obtain ⟨x,xm,hx⟩ := success i hi li
  cases e : (ids.flatMap out).find? check with
  | none =>
    have h := List.find?_eq_none.mp e x (List.mem_flatMap.mpr ⟨i,hi,xm⟩)
    exact False.elim (h hx)
  | some w => exact ⟨w,rfl,sound w (List.find?_some e)⟩

/-- Seven-token table. Every projection deleting one of eight bits would
    have to contain exactly one 1 in the remaining positions. -/
def retains (x : Fin 8 → Bool) :=
  ∀ i : Fin 8, ∃ j : Fin 8, j ≠ i ∧ x j = true ∧
    ∀ k : Fin 8, k ≠ i → x k = true → k = j

theorem noneRetained (x : Fin 8 → Bool) : ¬retains x := by
  intro h
  obtain ⟨j,_,hj,_⟩ := h 0
  obtain ⟨l,lj,hl,_⟩ := h j
  have fresh : ∃ u : Fin 8, u ≠ j ∧ u ≠ l := by
    by_cases a : (0 : Fin 8) ≠ j ∧ (0 : Fin 8) ≠ l
    · exact ⟨0,a⟩
    by_cases b : (1 : Fin 8) ≠ j ∧ (1 : Fin 8) ≠ l
    · exact ⟨1,b⟩
    exact ⟨2,by omega⟩
  obtain ⟨u,uj,ul⟩ := fresh
  obtain ⟨v,_,_,only⟩ := h u
  exact lj ((only l (Ne.symm ul) hl).trans (only j (Ne.symm uj) hj).symm)

#print axioms gaps_pos
#print axioms divides
#print axioms divisible
#print axioms isolate
#print axioms scan
#print axioms noneRetained
end Glue.Filters
