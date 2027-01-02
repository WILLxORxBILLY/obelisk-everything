import Rec
namespace RecCost
variable {X : Type} [Fintype X] {V : Bank X} {t : Bit X}
def signI (b : Bool) : ℤ := if b then -1 else 1
def mass (f : Bit X) := ∑ x, signI (f x)
theorem expandI (a b f : Bit X) :
    2 * mass (add f (cross a b)) =
    mass f + mass (add f a) + mass (add f b) - mass (add (add f a) b) := by
  simp only [mass,Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [add,cross_eq]
  cases f i <;> cases a i <;> cases b i <;> decide

theorem parts {a b u : Bit X} (h : Free (insert (cross a b) V) u) :
    Free V u ∨ ∃ f, Free V f ∧ u = add f (cross a b) := by
  induction h with
  | raw e =>
    rcases Set.mem_insert_iff.mp e with rfl|p
    · right; exact ⟨_,.const false, by funext x; simp [add]⟩
    · exact .inl (.raw p)
  | const b => exact .inl (.const b)
  | plus _ _ i j =>
    rcases i with i|⟨f,hf,rfl⟩ <;> rcases j with j|⟨g,hg,rfl⟩
    · exact .inl (.plus i j)
    · exact .inr ⟨_,.plus i hg,by funext x; simp [add,Bool.xor_assoc]⟩
    · exact .inr ⟨_,.plus hf j,by funext x; simp [add,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]⟩
    · left
      convert Free.plus hf hg using 1
      funext x
      simp [add,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]

theorem price {k : Nat} (n c : ℤ) (base : ∀ f, Free V f → n ∣ c * mass f)
    (h : Build k V {t}) : n ∣ c * 2^k * mass t := by
  induction k generalizing V c with
  | zero => simpa using base t (h t rfl)
  | succ k ih =>
    obtain ⟨a,b,ha,hb,r⟩ := h
    rw [pow_succ', ← mul_assoc]
    apply ih _ _ r
    intro u hu
    rcases parts hu with p|⟨f,hf,rfl⟩
    · rw [mul_right_comm]; exact dvd_mul_of_dvd_left (base u p) _
    · rw [mul_assoc,expandI,mul_sub,mul_add,mul_add]
      exact dvd_sub (dvd_add (dvd_add (base _ hf) (base _ (.plus hf ha)))
        (base _ (.plus hf hb))) (base _ (.plus (.plus hf ha) hb))
#print axioms price
end RecCost
