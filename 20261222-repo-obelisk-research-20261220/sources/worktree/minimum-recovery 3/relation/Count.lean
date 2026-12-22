import Origin

/-! Detect an unknown entry from all of the other columns. Counts are
over a complete list of distinct profiles, including the silent profile.
There is no distribution or sampling assumption. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

def apartAt (a b t : W) : Bool := B.test a t != B.test b t
def agreeAt (a b t : W) : Bool := !(B.apartAt a b t)

private theorem shift_nodup (w : W) (l : List W) (d : l.Nodup) :
    (l.map (fun t => B.join t w)).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    obtain ⟨fresh,tail⟩ := List.nodup_cons.mp d
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih tail⟩
    intro mem
    obtain ⟨y,my,e⟩ := List.mem_map.mp mem
    have eq : y = x := by
      calc
        y = B.join (B.join y w) w := (B.cancel y w).symm
        _ = B.join (B.join x w) w := by rw [e]
        _ = x := B.cancel x w
    exact fresh (eq ▸ my)

theorem shift_perm (w : W) (l : List W) (d : l.Nodup) (all : ∀ t, t ∈ l) :
    (l.map (fun t => B.join t w)).Perm l := by
  apply (List.perm_ext_iff_of_nodup (B.shift_nodup w l d) d).mpr
  intro x
  exact ⟨fun _ => all x,fun _ => List.mem_map.mpr ⟨B.join x w,all _,B.cancel x w⟩⟩

/-- Translating a probe by any separating probe reverses agreement. -/
theorem shift_reverses {a b w : W} (h : B.test a w ≠ B.test b w) (t : W) :
    B.apartAt a b (B.join t w) = B.agreeAt a b t := by
  unfold agreeAt apartAt
  rw [B.second,B.second]
  revert h
  cases B.test a w <;> cases B.test b w <;>
    cases B.test a t <;> cases B.test b t <;> decide

private theorem count_split (a b : W) (l : List W) :
    l.countP (B.apartAt a b) + l.countP (B.agreeAt a b) = l.length := by
  induction l with
  | nil => rfl
  | cons t l ih =>
    rw [List.countP_cons,List.countP_cons,List.length_cons,agreeAt]
    cases h : B.apartAt a b t <;> simp <;> omega

theorem pair_balance {a b : W} (ne : a ≠ b) (l : List W)
    (d : l.Nodup) (all : ∀ t, t ∈ l) :
    l.countP (B.apartAt a b) = l.countP (B.agreeAt a b) ∧
    2 * l.countP (B.apartAt a b) = l.length := by
  have exists_probe : ∃ w, B.test a w ≠ B.test b w := by
    apply Classical.byContradiction
    intro none
    exact ne (B.sep a b fun t => Classical.byContradiction fun h => none ⟨t,h⟩)
  obtain ⟨w,hw⟩ := exists_probe
  have equal := (B.shift_perm w l d all).countP_eq (B.apartAt a b)
  have flip : (B.apartAt a b ∘ (fun t => B.join t w)) = B.agreeAt a b :=
    funext (B.shift_reverses hw)
  rw [List.countP_map,flip] at equal
  have split := B.count_split a b l
  exact ⟨equal.symm,by omega⟩

/-- Among all third probes the majority margin is exactly two, with
agreement winning when and only when the omitted pair is positive. -/
theorem third_margin {a b : W} (rest : List W)
    (d : (a :: b :: rest).Nodup) (all : ∀ t, t ∈ a :: b :: rest) :
    (B.test a b = true →
      rest.countP (B.agreeAt a b) = rest.countP (B.apartAt a b) + 2) ∧
    (B.test a b = false →
      rest.countP (B.apartAt a b) = rest.countP (B.agreeAt a b) + 2) := by
  have ne : a ≠ b := by
    intro e
    exact (List.nodup_cons.mp d).1 (List.mem_cons.mpr (.inl e))
  have eq := (B.pair_balance ne _ d all).1
  have atA : B.apartAt a b a = B.test a b := by
    simp [apartAt,B.diag a,B.sym b a]
  have atB : B.apartAt a b b = B.test a b := by
    simp [apartAt,B.diag b]
  have alsoA : B.agreeAt a b a = !B.test a b := by rw [agreeAt,atA]
  have alsoB : B.agreeAt a b b = !B.test a b := by rw [agreeAt,atB]
  simp only [List.countP_cons,atA,atB,alsoA,alsoB] at eq
  cases h : B.test a b <;> simp [h] at eq ⊢ <;> omega

theorem third_majority {a b : W} (rest : List W)
    (d : (a :: b :: rest).Nodup) (all : ∀ t, t ∈ a :: b :: rest) :
    B.test a b = true ↔ rest.countP (B.agreeAt a b) > rest.countP (B.apartAt a b) := by
  obtain ⟨yes,no⟩ := B.third_margin rest d all
  cases h : B.test a b
  · have e := no h
    simp only [Bool.false_eq_true, false_iff]
    omega
  · have e := yes h
    exact iff_of_true rfl (by omega)

end Response.Algebra
#print axioms Response.Algebra.shift_perm
#print axioms Response.Algebra.shift_reverses
#print axioms Response.Algebra.pair_balance
#print axioms Response.Algebra.third_margin
#print axioms Response.Algebra.third_majority
