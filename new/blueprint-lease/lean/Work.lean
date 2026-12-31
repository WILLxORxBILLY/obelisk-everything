import Init
namespace Blueprint20
set_option autoImplicit false

/-- Deterministic adaptive experiments. No command information beyond one
    admitted bit varies with the bank. The output can be an arbitrary code. -/
inductive Tree (Q A : Type)
  | release : A → Tree Q A
  | probe : Q → Tree Q A → Tree Q A → Tree Q A

variable {Q A : Type}

def execute (answer : Q → Bool) : Tree Q A → Nat × A
  | .release a => (0,a)
  | .probe q l r =>
    let t := execute answer (if answer q then r else l)
    (t.1+1,t.2)
termination_by tr => sizeOf tr
decreasing_by cases h : answer q <;> simp <;> omega

def available : Tree Q A → Nat → List A
  | .release a, _ => [a]
  | .probe _ _ _, 0 => []
  | .probe _ l r, k+1 => available l k ++ available r k

theorem leaves (tr : Tree Q A) (k : Nat) : (available tr k).length ≤ 2^k := by
  induction tr generalizing k with
  | release a =>
    simp only [available,List.length_singleton]
    exact Nat.two_pow_pos _
  | probe q l r u v =>
    cases k with
    | zero => simp [available]
    | succ k =>
      rw [available,List.length_append,Nat.pow_succ,Nat.mul_two]
      exact Nat.add_le_add (u _) (v _)

theorem reaches (tr : Tree Q A) (answer : Q → Bool) (k : Nat)
    (budget : (execute answer tr).1 ≤ k) : (execute answer tr).2 ∈ available tr k := by
  induction tr generalizing k with
  | release a => simp [execute,available]
  | probe q l r u v =>
    cases k with
    | zero => simp [execute] at budget
    | succ k =>
      cases h : answer q <;> simp [execute,h,available] at budget ⊢
      · exact Or.inl (u _ budget)
      · exact Or.inr (v _ budget)

/-- The long path is required on the actual family of possible banks,
    irrespective of any longer path on an impossible bit string. -/
theorem hardPath {H : Type} (tr : Tree Q A) (worlds : List H) (b : Nat)
    (answer : H → Q → Bool) (code : H → A)
    (large : 2^b ≤ worlds.length) (inhabited : worlds ≠ [])
    (distinct : (worlds.map code).Nodup)
    (correct : ∀ h ∈ worlds, (execute (answer h) tr).2 = code h) :
    ∃ h ∈ worlds, b ≤ (execute (answer h) tr).1 := by
  cases b with
  | zero =>
    cases worlds with
    | nil => contradiction
    | cons h hs => exact ⟨h,List.mem_cons_self,Nat.zero_le _⟩
  | succ b =>
    apply Classical.byContradiction
    intro no
    have short (h) (inSet : h ∈ worlds) : (execute (answer h) tr).1 ≤ b :=
      Nat.le_of_lt_succ (Nat.lt_of_not_ge (fun u => no ⟨h,inSet,u⟩))
    have cover : worlds.map code ⊆ available tr b := by
      intro a h
      obtain ⟨w,hw,rfl⟩ := List.mem_map.mp h
      rw [← correct w hw]
      exact reaches tr _ _ (short w hw)
    have length := Nat.le_trans (distinct.length_le_of_subset cover) (leaves tr b)
    rw [List.length_map] at length
    rw [Nat.pow_succ] at large
    have p := Nat.two_pow_pos b
    omega

theorem freshTariff {H : Type} (tr : Tree Q A) (worlds : List H) (b n : Nat)
    (answer : H → Q → Bool) (code : H → A)
    (large : 2^b ≤ worlds.length) (inhabited : worlds ≠ [])
    (distinct : (worlds.map code).Nodup)
    (correct : ∀ h ∈ worlds, (execute (answer h) tr).2 = code h)
    (sites : H → Nat) (fresh : ∀ h ∈ worlds, n * (execute (answer h) tr).1 ≤ sites h) :
    ∃ h ∈ worlds, n * b ≤ sites h := by
  obtain ⟨h,inSet,w⟩ := hardPath tr worlds b answer code large inhabited distinct correct
  exact ⟨h,inSet,Nat.le_trans (Nat.mul_le_mul_left n w) (fresh h inSet)⟩

theorem boundedReuse (q n quota epochs : Nat) (positive : 0 < quota)
    (valid : q ≤ epochs * quota) :
    n * ((q + quota - 1) / quota) ≤ n * epochs := by
  apply Nat.mul_le_mul_left
  apply Nat.le_of_lt_succ
  rw [Nat.div_lt_iff_lt_mul positive,Nat.succ_mul]
  omega

/-- One cached dual per measured word, each reversed, versus re-lifting
    and reversing all three arguments once per call, for positive k. -/
theorem transportBreakEven (n q k : Nat) (active : 0 < k) :
    n * (2*k) < q * (6*k) ↔ n < q * 3 := by
  rw [show 6*k = 3*(2*k) by omega, ← Nat.mul_assoc q 3]
  exact Nat.mul_lt_mul_right (by omega : 0 < 2*k)

#print axioms leaves
#print axioms reaches
#print axioms hardPath
#print axioms freshTariff
#print axioms boundedReuse
#print axioms transportBreakEven
end Blueprint20
