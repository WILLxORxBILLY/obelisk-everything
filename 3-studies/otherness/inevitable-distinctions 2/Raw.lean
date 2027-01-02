import Conflict

/-! The Single Row Theorem. For bounded observations a single instrument
can realize all individually possible raw identifications exactly when
one fixed row of answers explains everything. The result holds with
or without requiring immediate repetition everywhere. -/
namespace ChangeQuestion.Raw
open Return Conflict
set_option autoImplicit false
variable {Q S : Type}

def Allowed (strict : Bool) (M : Machine Q S) : Prop :=
  strict = true → ∀ i p, M.answer i (M.step i p) = M.answer i p

def Can (E : Data Q) (strict : Bool) (u v : List Q) : Prop :=
  ∃ (T : Type) (M : Machine Q T) (s : T), Reads E M s ∧ Allowed strict M ∧
    go M s u = go M s v

def Greatest (E : Data Q) (strict : Bool) : Prop :=
  ∃ (T : Type) (M : Machine Q T) (s : T), Reads E M s ∧ Allowed strict M ∧
    ∀ u v, go M s u = go M s v ↔ Can E strict u v

def Row (E : Data Q) : Prop :=
  ∃ c : Q → Bool, ∀ u i j b, E u i j b → xor (c i) (c j) = b

def constant (c : Q → Bool) : Machine Q Unit where
  answer i _ := c i
  step _ _ := ()

variable (E : Data Q) (strict : Bool)
theorem single (r : Row E) : Greatest E strict := by
  obtain ⟨c,h⟩ := r
  have a : Reads E (constant c) () := h
  have b : Allowed strict (constant c) := fun _ _ _ => rfl
  exact ⟨Unit,constant c,(),a,b,fun _ _ => ⟨fun e => ⟨_,_,_,a,b,e⟩,fun _ => rfl⟩⟩

/-- At most n + 1 questions on the tape, or a last question and its
answer. This gives finite reachable memory on a finite menu. -/
abbrev Tape (Q : Type) := List Q ⊕ (Q × Bool)

variable (M : Machine Q S) (s : S) (n : Nat) (target : List Q)
noncomputable section
open Classical

/-- A common late history can return to any one chosen short history.
At the boundary keep the previous bit available for immediate repeats.
The first new question can send the machine directly to the target. -/
def redirect : Machine Q (Tape Q) where
  answer i p := match p with
    | .inl w => M.answer i (go M s w)
    | .inr a => if i = a.1 then a.2 else M.answer i (go M s target)
  step i p := match p with
    | .inl w => if w.length ≤ n then .inl (w ++ [i]) else .inr (i,M.answer i (go M s w))
    | .inr a => if strict = true ∧ i = a.1 then .inr a else .inl target

theorem allowed (h : Allowed strict M) : Allowed strict (redirect strict M s n target) := by
  intro r i p
  cases p with
  | inl w =>
    by_cases a : w.length ≤ n
    · simp [redirect,a,Return.append,go,h r]
    · simp [redirect,a]
  | inr a =>
    by_cases e : i = a.1 <;> simp [redirect,r,e]

theorem path (u w : List Q) (h : u.length + w.length ≤ n + 1) :
    go (redirect strict M s n target) (.inl u) w = .inl (u ++ w) := by
  induction w generalizing u with
  | nil => simp [go]
  | cons i w ih =>
    rw [List.length_cons] at h
    have e : (redirect strict M s n target).step i (.inl u) = .inl (u ++ [i]) := by
      simp [redirect,show u.length ≤ n by omega]
    rw [go,e,ih _ (by simp; omega)]
    simp

theorem short (w : List Q) (h : w.length ≤ n + 1) :
    go (redirect strict M s n target) (.inl []) w = .inl w := by
  simpa using path strict M s n target [] w (by simpa using h)

def Within (n : Nat) : Tape Q → Prop
  | .inl u => u.length ≤ n + 1
  | .inr _ => True

theorem bounded (l : target.length ≤ n + 1) (w : List Q) :
    Within n (go (redirect strict M s n target) (.inl []) w) := by
  have aux (v : List Q) (a : Tape Q) (h : Within n a) :
      Within n (go (redirect strict M s n target) a v) := by
    induction v generalizing a with
    | nil => exact h
    | cons j v hh =>
      rw [go]
      apply hh
      cases a <;> simp only [redirect] <;> split <;> simp_all [Within]
  exact aux w (.inl []) (by simp [Within])

theorem reads (bound : ∀ u i j b, E u i j b → u.length ≤ n) (ok : Reads E M s) :
    Reads E (redirect strict M s n target) (.inl []) := by
  intro u i j b d
  have l := bound _ _ _ _ d
  rw [short _ _ _ _ _ _ (by omega)]
  simpa [diff,redirect,l,Return.append,go] using ok _ _ _ _ d

def bridge (Q : Type) (n : Nat) (i j : Q) :=
  List.replicate (n + 1) i ++ [i,j]

theorem arrive (i j : Q) (h : strict = true → i ≠ j) :
    go (redirect strict M s n target) (.inl []) (bridge Q n i j) = .inl target := by
  have e : ¬ (strict = true ∧ j = i) := fun a => h a.1 a.2.symm
  rw [bridge,Return.append,short _ _ _ _ _ _ (by simp)]
  simp [go,redirect,show ¬ n+1 ≤ n by omega,e]

theorem possible (bound : ∀ u i j b, E u i j b → u.length ≤ n)
    (ok : Reads E M s) (a : Allowed strict M) (l : target.length ≤ n + 1)
    (i j : Q) (h : strict = true → i ≠ j) : Can E strict target (bridge Q n i j) := by
  exact ⟨_,_,_,reads E strict M s n target bound ok,allowed strict M s n target a,
    (short strict M s n target target l).trans (arrive strict M s n target i j h).symm⟩
end

theorem greatest_iff {n : Nat} (bound : ∀ u i j b, E u i j b → u.length ≤ n) :
    Greatest E strict ↔ Row E := by
  refine ⟨?_,single E strict⟩
  rintro ⟨T,N,t,ok,a,all⟩
  refine ⟨fun i => N.answer i t,?_⟩
  intro u i j b d
  by_cases h : strict = true → i ≠ j
  · have at_root (w : List Q) (l : w.length ≤ n+1) : go N t w = t := by
      have p (v : List Q) (e : v.length ≤ n+1) :=
        (all v _).mpr (possible E strict N t n v bound ok a e i j h)
      exact (p w l).trans (p [] (by simp)).symm
    have l := bound _ _ _ _ d
    have first := at_root u (by omega)
    have second := at_root (u ++ [i]) (by simp; omega)
    rw [Return.append] at second
    have observed := ok _ _ _ _ d
    unfold diff at observed
    change N.step i (go N t u) = t at second
    rwa [second,first] at observed
  · have r : strict = true := Classical.byContradiction (fun e => h (fun k => (e k).elim))
    have eq : i = j := Classical.byContradiction (fun e => h (fun _ => e))
    subst j
    have observed := ok _ _ _ _ d
    simpa [diff,a r] using observed

theorem total {n : Nat} (bound : ∀ u i j b, E u i j b → u.length ≤ n)
    (g : Greatest E strict) (u v : List Q) : Can E strict u v := by
  obtain ⟨c,h⟩ := (greatest_iff E strict bound).mp g
  exact ⟨Unit,constant c,(),h,fun _ _ _ => rfl,rfl⟩

end ChangeQuestion.Raw
#print axioms ChangeQuestion.Raw.single
#print axioms ChangeQuestion.Raw.allowed
#print axioms ChangeQuestion.Raw.path
#print axioms ChangeQuestion.Raw.short
#print axioms ChangeQuestion.Raw.bounded
#print axioms ChangeQuestion.Raw.reads
#print axioms ChangeQuestion.Raw.arrive
#print axioms ChangeQuestion.Raw.possible
#print axioms ChangeQuestion.Raw.greatest_iff
#print axioms ChangeQuestion.Raw.total
