import Together
namespace Exposure
open OnlyThoseTwo
set_option autoImplicit false

section Outside
variable {V : Type} (F : Frame V) (a s : V)

def hits (l : List V) := (l.filter fun b => F.B a b).length

theorem count_perm {l k : List V} (p : l.Perm k) : hits F a l = hits F a k :=
  (p.filter (fun b => F.B a b)).length_eq

theorem paired (pos : F.B a s = true) (l : List V) :
    hits F a l + hits F a (l.map (fun b => F.add b s)) = l.length := by
  induction l with
  | nil => rfl
  | cons b l ih =>
    unfold hits at *
    cases h : F.B a b <;> simp [F.B_add,h,pos] <;> omega

/-- The neighbours in the limiting component contribute half, and
the chosen point itself contributes one more. -/
theorem excess (pos : F.B a s = true) (l : List V)
    (closed : (l.map (fun b => F.add b s)).Perm l) :
    2 * hits F a (s :: l) = l.length + 2 := by
  have p := paired F a s pos l
  rw [count_perm F a closed] at p
  unfold hits at *
  simp [pos];omega

theorem outside (S : V → Prop)
    (closed : ∀ x y, S x → S y → F.B x y = true → S (F.add x y))
    (out : ¬ S a) (inside : S s) (pos : F.B a s = true) :
    ¬ S (F.add a s) ∧ F.B (F.add a s) s = true := by
  have again : F.B (F.add a s) s = true := by rw [B_add',F.self,pos];rfl
  refine ⟨fun h => out ?_,again⟩
  have u := closed _ _ h inside again
  rwa [F.back] at u
end Outside

/-- A product must have been made by two neighbours of its output colour.
For a most frequent colour with m initial trees in total and K colours,
the number of gross positive acts obeys this squared bound. -/
theorem gross {m K n N D A : Nat}
    (most : n ≤ K*N) (parents : N ≤ D*D + m) (menu : N*D ≤ A) :
    n*n*(n-K*m) ≤ K*K*K*(A*A) := by
  have d : n-K*m ≤ K*(D*D) := by
    have h := Nat.mul_le_mul_left K parents
    rw [Nat.mul_add] at h
    omega
  calc
    _ ≤ (K*N)*(K*N)*(K*(D*D)) := Nat.mul_le_mul (Nat.mul_self_le_mul_self most) d
    _ = K*K*K*(N*D*(N*D)) := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_self_le_mul_self menu)

/-- A finite arithmetic step. If each actor has b decisive partners
and at most n−1 partners, the failure probability is at most
(n−1−b)/(n−1). The operands for an ordered act are distinct. -/
theorem hazard {n b total bad : Nat}
    (decisive : b*n ≤ bad) (menu : total ≤ (n-1)*n) :
    (total-bad)*(n-1) ≤ total*(n-1-b) := by
  have h : total*b ≤ bad*(n-1) := by
    calc
      _ ≤ (n-1)*n*b := Nat.mul_le_mul_right _ menu
      _ = b*n*(n-1) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_right _ decisive
  rw [Nat.sub_mul,Nat.mul_sub total (n-1) b]
  omega

/-- Cleared denominators for one step of the expected waiting bound.
At stage n use potential (n−2)/(b−1) until disclosure. -/
theorem step {n b total shared : Nat} (two : 2 ≤ b) (size : b ≤ n-1)
    (h : shared*(n-1) ≤ total*(n-1-b)) :
    total*(b-1)+shared*(n-1) ≤ total*(n-2) := by
  have w : b-1 + (n-1-b) = n-2 := by omega
  calc
    _ ≤ total*(b-1)+total*(n-1-b) := Nat.add_le_add_left h _
    _ = _ := by rw [← Nat.mul_add,w]

#print axioms count_perm
#print axioms paired
#print axioms excess
#print axioms outside
#print axioms gross
#print axioms hazard
#print axioms step
end Exposure
