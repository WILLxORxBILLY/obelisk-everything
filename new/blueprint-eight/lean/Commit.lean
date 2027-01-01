import Signs
namespace Eight

inductive Event | realE | skip | cloneE | staleE | otherMiss
  deriving DecidableEq

-- The unchanged grade and right-word transition with a silent comparison.
def attempt (x a : W) : W := if B x.1 a.1 then mul x a else x

-- E96 and U96 both give this fourth-hit recipient. The second declining
-- actor is 36. Clone and stale labels intentionally have no value effect.
def body (s t : Bool) (e : Event) : W :=
  match e with
  | .skip => (228,s)
  | .otherMiss => attempt (228,s) (36,t)
  | _ => attempt (228,s) (100,t)

theorem unchanged (s t : Bool) (e : Event) : body s t e = (228,s) := by
  cases e <;> cases s <;> cases t <;> decide

theorem noContinuation {Y : Type} (later : W → Y) (s t : Bool) :
    ¬ ∃ read : Y → Bool, ∀ e, read (later (body s t e)) = (e == .realE) := by
  rintro ⟨read,h⟩
  have a := h .realE
  have b := h .skip
  rw [unchanged] at a b
  have impossible : true = false := a.symm.trans b
  contradiction

-- This observation theorem covers arbitrary later deterministic processing.
-- Neither names nor clocks are supplied by postprocessing the same value.
theorem noRead {A O : Type} (obs : A → O) (p : A → Bool)
    (x y : A) (same : obs x = obs y) (diff : p x ≠ p y) :
    ¬ ∃ d : O → Bool, ∀ a, d (obs a) = p a := by
  rintro ⟨d,h⟩
  exact diff ((h x).symm.trans ((congrArg d same).trans (h y)))

theorem exactCriterion {A O : Type} (obs : A → O) (p : A → Bool) :
    (∃ d : O → Bool, ∀ a, d (obs a) = p a) ↔
    (∀ a b, obs a = obs b → p a = p b) := by
  constructor
  · rintro ⟨d,h⟩ a b eq
    exact (h a).symm.trans ((congrArg d eq).trans (h b))
  · classical
    intro h
    refine ⟨fun o => decide (∃ a, obs a = o ∧ p a = true), ?_⟩
    intro a
    rw [Bool.eq_iff_iff, decide_eq_true_iff]
    constructor
    · rintro ⟨b,eq,yes⟩
      exact (h b a eq).symm.trans yes
    · intro yes
      exact ⟨a,rfl,yes⟩

theorem exactPrice {R : Type} (s t : Bool) (stamp : Event → R) :
    (∃ read : W × R → Bool, ∀ e, read (body s t e,stamp e) = (e == .realE)) ↔
    ∀ e, stamp e = stamp .realE → e = .realE := by
  constructor
  · rintro ⟨d,h⟩ e a
    have eq := h e
    rw [a,unchanged,← unchanged s t .realE,h] at eq
    exact beq_iff_eq.mp eq.symm
  · intro necessary
    apply (exactCriterion (fun e => (body s t e,stamp e)) (fun e => e == .realE)).2
    intro a b eq
    have h := congrArg Prod.snd eq
    change stamp a = stamp b at h
    by_cases ha : a = .realE
    · rw [ha,necessary b (h.symm.trans (congrArg stamp ha))]
    · have hb : b ≠ .realE := fun e => ha (necessary a (h.trans (congrArg stamp e)))
      exact (beq_eq_false_iff_ne.mpr ha).trans (beq_eq_false_iff_ne.mpr hb).symm

-- Properly supplied, atomically coupled evidence. This equation is *not*
-- an implementation of the source attachment by the value-only language.
def coupled (r : Bool) (e : Event) := r ^^ (e == .realE)

theorem singleBit (r : Bool) (e : Event) :
    (r ^^ coupled r e) = (e == .realE) ∧ coupled (coupled r e) e = r := by
  cases e <;> cases r <;> decide

theorem duplicate (r : Bool) :
    coupled (coupled r .realE) .realE = coupled r .skip := by
  cases r <;> decide

-- With the possibility of repeated matching callbacks, a resettable
-- deterministic recognizer for exactly one already needs three states.
def orbit {S : Type} (step : S → S) (start : S) : Nat → S
  | 0 => start
  | n+1 => step (orbit step start n)

theorem three {S : Type} (step : S → S) (s : S) (read : S → Bool)
    (ok : ∀ n, read (orbit step s n) = (n == 1)) :
    s ≠ step s ∧ step s ≠ step (step s) ∧ s ≠ step (step s) := by
  have a : read s = false := ok 0
  have b : read (step s) = true := ok 1
  have c : read (step (step s)) = false := ok 2
  have d : read (step (step (step s))) = false := ok 3
  constructor
  · intro h
    rw [h,b] at a
    contradiction
  constructor
  · intro h
    rw [h,c] at b
    contradiction
  · intro h
    rw [h,d] at b
    contradiction

inductive Count | zero | once | many deriving DecidableEq
def count : Count → Count | .zero => .once | _ => .many

theorem threeSuffice (n : Nat) : (orbit count .zero n == .once) = (n == 1) := by
  have stuck (k : Nat) : orbit count .zero (k+2) = .many := by
    induction k with
    | zero => rfl
    | succ k ih => rw [Nat.add_assoc, Nat.add_comm 1 2, ← Nat.add_assoc, orbit, ih]; rfl
  match n with
  | 0 | 1 => rfl
  | k+2 => rw [stuck]; simp

-- Any exact reversible recognizer must separate the first N prefixes when
-- correct through N callbacks. No finite permutation works for all lengths.
theorem separated {S : Type} (step : S → S) (s : S) (read : S → Bool)
    (back : ∀ a b, step a = step b → a = b)
    (N : Nat) (ok : ∀ n, n ≤ N → read (orbit step s n) = (n == 1))
    (i j : Nat) (lt : i < j) (hj : j < N) :
    orbit step s i ≠ orbit step s j := by
  induction i generalizing j with
  | zero =>
    intro h
    have a := ok 1 (by omega)
    have b := ok (j+1) (by omega)
    have hh : orbit step s 1 = orbit step s (j+1) := congrArg step h
    rw [hh,b] at a
    simp at a
    omega
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      intro h
      rw [orbit,orbit] at h
      exact ih j (by omega) (by omega) (back _ _ h)
end Eight

#print axioms Eight.unchanged
#print axioms Eight.noContinuation
#print axioms Eight.noRead
#print axioms Eight.exactCriterion
#print axioms Eight.exactPrice
#print axioms Eight.singleBit
#print axioms Eight.duplicate
#print axioms Eight.three
#print axioms Eight.threeSuffice
#print axioms Eight.separated

namespace Eight
def rot {N : Nat} (pos : 2 ≤ N) (x : Fin N) : Fin N :=
  if p : x.val+1 < N then ⟨x.val+1,p⟩ else ⟨0,by omega⟩

theorem rotReversible {N : Nat} (pos : 2 ≤ N) (x y : Fin N)
    (h : rot pos x = rot pos y) : x = y := by
  have e := congrArg Fin.val h
  unfold rot at e
  split at e <;> split at e <;> simp only at e <;> omega

theorem firstN {N : Nat} (pos : 2 ≤ N) (i : Nat) (hi : i < N) :
    (orbit (rot pos) ⟨0,by omega⟩ i).val = i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [orbit]
    unfold rot
    split
    · exact congrArg Nat.succ (ih (by omega))
    · have eq := ih (by omega)
      unfold rot at eq
      omega

theorem finiteSuffices {N : Nat} (pos : 2 ≤ N) (i : Nat) (hi : i ≤ N) :
    ((orbit (rot pos) ⟨0,by omega⟩ i).val == 1) = (i == 1) := by
  by_cases h : i < N
  · rw [firstN pos i h]
  obtain ⟨j,rfl⟩ : ∃ j, i = j+1 := ⟨i-1, by omega⟩
  rw [orbit]
  simp [rot, firstN pos j (by omega), h]
  omega

end Eight
#print axioms Eight.rotReversible
#print axioms Eight.finiteSuffices

namespace Eight
-- Cancel an unknown initial target bit by the same bit on the first used factor.
theorem cancel (x g : W) (s : Bool) : mul (twist x s) (twist g s) = mul x g := by
  simp only [mul,twist]
  rw [shuffle x.2 s g.2 s,Bool.xor_self,Bool.xor_false]

abbrev Bits := Bool × Bool
def demand (p : Bool) (z : Bits) : Bits := (z.1,p ^^ z.2)
def cut {C : Type} (x g : W) (suffix : W → C) (z : Bits) :=
  suffix (mul (twist x z.2) (twist g z.2))

theorem twoRequired {C R : Type} (x g : W) (suffix : W → C) (p : Bool)
    (stamp : Bits → R) (read : C × R → Bits)
    (ok : ∀ z, read (cut x g suffix z,stamp z) = demand p z)
    (a b : Bits) (h : stamp a = stamp b) : a = b := by
  have q := ok a
  have r := ok b
  simp only [cut,cancel,h] at q r
  have eq := q.symm.trans r
  have invol (z : Bits) : demand p (demand p z) = z := by simp [demand]
  simpa only [invol] using congrArg (demand p) eq

theorem impossibleBit (stamp : Bits → Bool)
    (inj : ∀ a b, stamp a = stamp b → a = b) : False := by
  have a : stamp (false,false) ≠ stamp (false,true) := fun h => by
    have v := inj _ _ h
    simp at v
  have b : stamp (false,false) ≠ stamp (true,false) := fun h => by
    have v := inj _ _ h
    simp at v
  have c : stamp (false,true) ≠ stamp (true,false) := fun h => by
    have v := inj _ _ h
    simp at v
  revert a b c
  generalize stamp (false,false) = r
  generalize stamp (false,true) = s
  generalize stamp (true,false) = t
  cases r <;> cases s <;> cases t <;> decide

theorem twoSuffice {C : Type} (x g : W) (suffix : W → C) (p : Bool) :
    ∃ read : C × Bits → Bits, ∀ z, read (cut x g suffix z,z) = demand p z :=
  ⟨fun q => demand p q.2, fun _ => rfl⟩
end Eight
#print axioms Eight.cancel
#print axioms Eight.twoRequired
#print axioms Eight.impossibleBit
#print axioms Eight.twoSuffice
