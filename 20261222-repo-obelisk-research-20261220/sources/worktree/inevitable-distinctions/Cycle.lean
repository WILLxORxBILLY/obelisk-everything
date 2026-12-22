import Raw

/-! The Reversible Extension Theorem. Every bounded experiment has a
completion in which every question acts as a permutation. A bounded
reverse history is enough even if the reference has infinite memory. -/
namespace ChangeQuestion.Cycle
open Return Record
set_option autoImplicit false
variable {Q S : Type} [DecidableEq Q] (M : Machine Q S) (s : S) (n : Nat)

def trim (i : Q) (p : List Q) := p.dropWhile (fun q => decide (q = i))

/-- Close each maximal i-chain into a cycle. Lists longer than the
depth limit are unreachable, and are fixed by all the permutations. -/
def machine : Machine Q (List Q) where
  answer i p := M.answer i (go M s p.reverse)
  step i p := if p.length < n+1 then i::p
    else if p.length = n+1 then trim i p else p

theorem trim_size (i : Q) (p : List Q) : (trim i p).length ≤ p.length := by
  induction p with
  | nil => exact Nat.le_refl 0
  | cons j p ih =>
    by_cases e : j=i
    · subst j
      simpa [trim] using Nat.le.step ih
    · simp [trim,e]

theorem fixed (i : Q) (p : List Q) : trim i (trim i p) = trim i p := by
  induction p with
  | nil => rfl
  | cons j p ih =>
    by_cases e : j=i
    · subst j; simpa [trim] using ih
    · simp [trim,e]

theorem parts (i : Q) (p : List Q) :
    ∃ k, p = List.replicate k i ++ trim i p := by
  induction p with
  | nil => exact ⟨0,rfl⟩
  | cons j p ih =>
    by_cases e : j=i
    · subst j
      obtain ⟨k,eq⟩ := ih
      exact ⟨k+1, by simpa [trim,List.replicate_succ] using eq⟩
    · exact ⟨0,by simp [trim,e]⟩

theorem trim_run (i : Q) (p : List Q) (k : Nat) :
    trim i (List.replicate k i ++ p) = trim i p := by
  induction k with
  | zero => rfl
  | succ k ih => rw [List.replicate_succ,List.cons_append]; unfold trim at *; rw [List.dropWhile_cons, ite_eq_left (by simp), ih]

theorem kept (i : Q) (p : List Q) (a : Raw.Allowed true M) :
    M.answer i (go M s (trim i p).reverse) = M.answer i (go M s p.reverse) := by
  induction p with
  | nil => rfl
  | cons j p ih =>
    by_cases e : j=i
    · subst j; simpa [trim,Return.append,go,a rfl] using ih
    · simp [trim,e]

theorem repeats (a : Raw.Allowed true M) : Raw.Allowed true (machine M s n) := by
  intro _ i p
  simp only [machine]
  split
  · simp [Return.append,go,a rfl]
  split
  · exact kept _ _ _ _ a
  rfl

theorem path (p u : List Q) (a : p.length + u.length ≤ n+1) :
    go (machine M s n) p u = u.reverse ++ p := by
  induction u generalizing p with
  | nil => rfl
  | cons i u ih =>
    rw [List.length_cons] at a
    have e : (machine M s n).step i p = i :: p := by
      simp [machine,show p.length < n+1 by omega]
    rw [go,e,ih _ (by simp; omega)]
    simp

theorem raw (u : List Q) (a : u.length ≤ n+1) (i : Q) :
    (machine M s n).answer i (go (machine M s n) [] u) = M.answer i (go M s u) := by
  rw [path M s n _ _ (by simpa using a)]
  simp [machine]

theorem through (w : List Q) (a : w.length ≤ n+2) : Agrees M (machine M s n) s [] w := by
  intro u i j v h
  rw [h,List.length_append,List.length_cons,List.length_cons] at a
  have t := raw M s n (u ++ [i]) (by simp; omega) j
  rw [Return.append,Return.append,go,go,go,go] at t
  rw [diff,diff,raw M s n u (by omega),t]

theorem bounded (u : List Q) : (go (machine M s n) [] u).length ≤ n+1 := by
  suffices ∀ p : List Q, p.length ≤ n+1 → (go (machine M s n) p u).length ≤ n+1 from
    this [] (Nat.zero_le _)
  induction u with
  | nil => exact fun _ h => h
  | cons i u ih =>
    intro p h
    rw [go]
    apply ih
    simp only [machine]
    split
    · simp; omega
    split
    · exact Nat.le_trans (trim_size i p) h
    exact h

def period : Nat → Nat
  | 0 => 1
  | k+1 => period k * (k+1)

theorem pos (k : Nat) : 0 < period k := by
  induction k with
  | zero => exact Nat.zero_lt_succ 0
  | succ k ih => exact Nat.mul_pos ih (Nat.zero_lt_succ _)

theorem divides (a b : Nat) (ha : 0 < a) (hb : a ≤ b) : a ∣ period b := by
  induction b with
  | zero => omega
  | succ b ih =>
    rw [period]
    by_cases h : a=b+1
    · rw [h]; exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

theorem orbit (i : Q) (r : List Q) (h : trim i r = r) (k : Nat) (e : r.length+k=n+1) :
    go (machine M s n) r (List.replicate (k+1) i) = r := by
  rw [List.replicate_succ',Return.append,path M s n r (List.replicate k i) (by simp; omega),List.reverse_replicate]
  have l : (List.replicate k i ++ r).length = n+1 := by simp; omega
  simp [go,machine,l,trim_run,h]

theorem multiple (i : Q) (r : List Q) (k : Nat)
    (h : go (machine M s n) r (List.replicate k i) = r) (c : Nat) :
    go (machine M s n) r (List.replicate (k*c) i) = r := by
  induction c with
  | zero => simp [go]
  | succ c ih =>
    rw [Nat.mul_succ,← List.replicate_append_replicate,Return.append,ih,h]

theorem identity (i : Q) (p : List Q) :
    go (machine M s n) p (List.replicate (period (n+2)) i) = p := by
  by_cases a : p.length ≤ n+1
  · let r := trim i p
    have l : r.length ≤ n+1 := Nat.le_trans (trim_size i p) a
    obtain ⟨d,b⟩ := parts i p
    have len : d+r.length = p.length := by
      simpa [r] using congrArg List.length b.symm
    let k := n+1-r.length
    have c := orbit M s n i r (fixed _ _) k (by unfold k; omega)
    have q : k+1 ≤ n+2 := by unfold k; omega
    obtain ⟨t,e⟩ := divides (k+1) (n+2) (by omega) q
    have f := multiple M s n i r (k+1) c t
    rw [← e] at f
    have pre : go (machine M s n) r (List.replicate d i) = p := by
      rw [path _ _ _ _ _ (by simp; omega),List.reverse_replicate]
      exact b.symm
    calc
      _ = go (machine M s n) (go (machine M s n) r (List.replicate d i))
          (List.replicate (period (n+2)) i) := by rw [pre]
      _ = p := by
        rw [← Return.append,List.replicate_append_replicate,Nat.add_comm,
          ← List.replicate_append_replicate,Return.append,f,pre]
  · have e : (machine M s n).step i p = p := by
      simp [machine,show ¬p.length < n+1 by omega,show p.length ≠ n+1 by omega]
    generalize period (n+2) = d
    induction d with
    | zero => rfl
    | succ d ih => rw [List.replicate_succ,go,e,ih]

theorem undo (w : List Q) :
    ∃ v, ∀ p, go (machine M s n) p (w ++ v) = p := by
  induction w with
  | nil => exact ⟨[],fun _ => rfl⟩
  | cons i w ih =>
    obtain ⟨v,e⟩ := ih
    refine ⟨v ++ List.replicate (period (n+2)-1) i,fun p => ?_⟩
    rw [List.cons_append,go,← List.append_assoc,Return.append,e]
    have d := identity M s n i p
    have f : period (n+2) = period (n+2)-1+1 := by have := pos (n+2); omega
    conv at d => lhs; arg 3; arg 1; rw [f]
    rw [List.replicate_succ,go] at d
    exact d

theorem persists (p q w : List Q) :
    Same (machine M s n) (go (machine M s n) p w) (go (machine M s n) q w) ↔
    Same (machine M s n) p q := by
  constructor
  · intro h
    obtain ⟨v,e⟩ := undo M s n w
    have f := stable _ h v
    rwa [← Return.append,← Return.append,e,e] at f
  · exact fun h => stable _ h w

end ChangeQuestion.Cycle
#print axioms ChangeQuestion.Cycle.trim_size
#print axioms ChangeQuestion.Cycle.fixed
#print axioms ChangeQuestion.Cycle.parts
#print axioms ChangeQuestion.Cycle.trim_run
#print axioms ChangeQuestion.Cycle.kept
#print axioms ChangeQuestion.Cycle.repeats
#print axioms ChangeQuestion.Cycle.path
#print axioms ChangeQuestion.Cycle.raw
#print axioms ChangeQuestion.Cycle.through
#print axioms ChangeQuestion.Cycle.bounded
#print axioms ChangeQuestion.Cycle.pos
#print axioms ChangeQuestion.Cycle.divides
#print axioms ChangeQuestion.Cycle.orbit
#print axioms ChangeQuestion.Cycle.multiple
#print axioms ChangeQuestion.Cycle.identity
#print axioms ChangeQuestion.Cycle.undo
#print axioms ChangeQuestion.Cycle.persists
