import Std
namespace Cut
def Floor (w : List Int) (a : Int) := ∀ p s, w = p ++ s → a ≤ p.sum

theorem join {u v : List Int} {a b z : Int} (h : Floor u a) (g : Floor v b)
    (e : z ≤ a) (f : z ≤ u.sum + b) : Floor (u ++ v) z := by
  intro p s eq
  rcases List.append_eq_append_iff.mp eq with ⟨m, ep, _⟩ | ⟨m, eu, _⟩
  · subst p
    rw [List.sum_append]
    have hm := g m s (List.append_cancel_left (by simpa using eq : u ++ v = u ++ (m ++ s)))
    omega
  · exact Int.le_trans e (h _ _ eu)

theorem split (w : List Int) :
    ∃ u v, w = u ++ v ∧ Floor u u.sum ∧ Floor v 0 := by
  have empty : Floor [] 0 := by
    intro p s he
    cases p <;> simp_all
  induction w with
  | nil => exact ⟨[],[],rfl,empty,empty⟩
  | cons x w ih =>
    obtain ⟨u,v,rfl,h,g⟩ := ih
    by_cases e : x + u.sum ≤ 0
    · refine ⟨x::u,v,rfl,?_,g⟩
      rintro (_|⟨y,p⟩) s eq
      · simpa using e
      · simp only [List.cons_append,List.cons.injEq] at eq
        obtain ⟨rfl,eq⟩ := eq
        have := h p s eq
        simp only [List.sum_cons]
        omega
    · refine ⟨[],x::(u++v),rfl,empty,?_⟩
      have b := join h g (Int.le_refl _) (by omega)
      rintro (_|⟨y,p⟩) s eq
      · simp
      · simp only [List.cons_append,List.cons.injEq] at eq
        obtain ⟨rfl,eq⟩ := eq
        have := b p s eq
        simp only [List.sum_cons]
        omega

theorem rotate (w : List Int) (h : w.sum ≤ 0) :
    ∃ u v, w = u ++ v ∧ ∀ p s, v ++ u = p ++ s → s.sum ≤ 0 := by
  obtain ⟨u,v,rfl,a,b⟩ := split w
  rw [List.sum_append] at h
  refine ⟨u,v,rfl,?_⟩
  intro p s eq
  have lo := join b a h (by omega) p s eq
  have z := congrArg List.sum eq
  simp only [List.sum_append] at z
  omega
#print axioms rotate
end Cut
