/-! # What does the start fix: events, things or meanings? Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The question of CHAIN step 85, run as the algorithm. A trace is a list of acts (F20). An act (u, v) makes the item [u, v] (F13), and items are
kept (step 83). An act may be performed when u and v are present and the law allows the pair; the law reads the pair only (steps 51, 52).
The law does not say which act is next, or whether an act is done again: that is D7's A2, and nothing in the bare register supplies it. -/
namespace WhatIsCounted
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
abbrev Act := Item × Item
/-- present after the trace h, from the start S -/
def present (S : Nat → Prop) (h : List Act) : Item → Prop
  | .start i => S i
  | .made u v => (u, v) ∈ h
def ready (S : Nat → Prop) (ok : Act → Prop) (h : List Act) (p : Act) : Prop := present S h p.1 ∧ present S h p.2 ∧ ok p
/-- every act of l may be performed when its turn comes, after k -/
def Runs (S : Nat → Prop) (ok : Act → Prop) (k l : List Act) : Prop := ∀ a p b, l = a ++ p :: b → ready S ok (k ++ a) p
/-- a run the law allows, from the start -/
def Allowed (S : Nat → Prop) (ok : Act → Prop) (h : List Act) : Prop := Runs S ok [] h
/-- **What the law leaves open.** Two acts that may both be performed now can go in either order. An act already done can be done again. -/
inductive Open (S : Nat → Prop) (ok : Act → Prop) : List Act → List Act → Prop
  | order (a : List Act) (p q : Act) (t : List Act) : ready S ok a p → ready S ok a q → Open S ok (a ++ p :: q :: t) (a ++ q :: p :: t)
  | again (a : List Act) (p : Act) (t : List Act) : p ∈ a → Open S ok (a ++ t) (a ++ p :: t)
  | refl (h : List Act) : Open S ok h h
  | symm {h k : List Act} : Open S ok h k → Open S ok k h
  | trans {h k l : List Act} : Open S ok h k → Open S ok k l → Open S ok h l
variable {S : Nat → Prop} {ok : Act → Prop}

/-! ## The law's freedom changes no thing -/
theorem open_same_acts {h k : List Act} (o : Open S ok h k) : ∀ p, p ∈ h ↔ p ∈ k := by
  induction o with
  | order a p q t _ _ => intro x; simp [or_left_comm]
  | again a p t m =>
    intro x; simp only [List.mem_append, List.mem_cons]
    exact ⟨fun o => o.elim Or.inl fun u => Or.inr (Or.inr u), fun o => o.elim Or.inl fun u => u.elim (fun e => Or.inl (e ▸ m)) Or.inr⟩
  | refl h => intro x; exact Iff.rfl
  | symm _ ih => intro x; exact (ih x).symm
  | trans _ _ i j => intro x; exact (i x).trans (j x)

/-! ## And it can reach everything with the same things -/
theorem present_mono {h k : List Act} (s : ∀ p, p ∈ h → p ∈ k) (i : Item) (x : present S h i) : present S k i := by
  cases i with
  | start i => exact x
  | made u v => exact s _ x
theorem ready_mono {h k : List Act} (s : ∀ p, p ∈ h → p ∈ k) {p : Act} (r : ready S ok h p) : ready S ok k p :=
  ⟨present_mono s _ r.1, present_mono s _ r.2.1, r.2.2⟩
theorem runs_mono {k k' l : List Act} (s : ∀ p, p ∈ k → p ∈ k') (r : Runs S ok k l) : Runs S ok k' l := by
  intro a p b e
  refine ready_mono (fun x m => ?_) (r a p b e)
  rcases List.mem_append.mp m with m | m
  · exact List.mem_append.mpr (Or.inl (s x m))
  · exact List.mem_append.mpr (Or.inr m)
theorem runs_tail {k l : List Act} {p : Act} (r : Runs S ok k (p :: l)) : Runs S ok (k ++ [p]) l := by
  intro a q b e
  have h := r (p :: a) q b (by rw [e]; rfl)
  simpa using h
/-- an act that is ready now can be moved in front of a whole run -/
theorem slide (l : List Act) : ∀ (k t : List Act) (q : Act), Runs S ok k l → ready S ok k q → Open S ok (k ++ l ++ q :: t) (k ++ q :: (l ++ t)) := by
  induction l with
  | nil => intro k t q _ _; simpa using Open.refl _
  | cons p l ih =>
    intro k t q r h
    have rp : ready S ok k p := by simpa using r [] p l rfl
    have one := ih (k ++ [p]) t q (runs_tail r) (ready_mono (fun x m => List.mem_append.mpr (Or.inl m)) h)
    have two := Open.order (S := S) (ok := ok) k p q (l ++ t) rp h
    refine Open.trans ?_ two
    simpa using one
/-- two runs from the same place can be done in either order -/
theorem either_first (m : List Act) : ∀ (k l : List Act), Runs S ok k l → Runs S ok k m → Open S ok (k ++ l ++ m) (k ++ m ++ l) := by
  induction m with
  | nil => intro k l _ _; simpa using Open.refl _
  | cons q m ih =>
    intro k l rl rm
    have rq : ready S ok k q := by simpa using rm [] q m rfl
    have one := slide l k m q rl rq
    have two := ih (k ++ [q]) l (runs_mono (fun x h => List.mem_append.mpr (Or.inl h)) rl) (runs_tail rm)
    refine Open.trans one ?_
    simpa using two
/-- acts already done can be done again, all of them -/
theorem all_again (m : List Act) : ∀ h : List Act, (∀ p, p ∈ m → p ∈ h) → Open S ok h (h ++ m) := by
  induction m with
  | nil => intro h _; simpa using Open.refl _
  | cons p m ih =>
    intro h s
    have one := Open.again (S := S) (ok := ok) h p [] (s p (List.mem_cons_self _ _))
    have two := ih (h ++ [p]) (fun x mx => List.mem_append.mpr (Or.inl (s x (List.mem_cons_of_mem _ mx))))
    refine Open.trans ?_ (Open.trans one ?_)
    · simpa using Open.refl _
    · simpa using two
/-- **1. Two allowed runs with the same acts differ only by what the law leaves open:** the order, and how often. -/
theorem same_things_only_open {h k : List Act} (rh : Allowed S ok h) (rk : Allowed S ok k) (s : ∀ p, p ∈ h ↔ p ∈ k) : Open S ok h k := by
  have a := all_again (S := S) (ok := ok) k h fun p m => (s p).mpr m
  have b := either_first (S := S) (ok := ok) k [] h rh rk
  have c := all_again (S := S) (ok := ok) h k fun p m => (s p).mp m
  exact Open.trans a (Open.trans (by simpa using b) (Open.symm c))
/-- the same acts, said by what is present -/
theorem acts_iff_present (h k : List Act) : (∀ p, p ∈ h ↔ p ∈ k) ↔ ∀ i, present S h i ↔ present S k i := by
  constructor
  · intro s i; cases i with
    | start i => exact Iff.rfl
    | made u v => exact s (u, v)
  · intro s p; exact s (.made p.1 p.2)

/-! ## What is called open is really allowed -/
theorem ready_congr {h k : List Act} (s : ∀ p, p ∈ h ↔ p ∈ k) (p : Act) : ready S ok h p ↔ ready S ok k p :=
  ⟨ready_mono fun x => (s x).mp, ready_mono fun x => (s x).mpr⟩
theorem runs_congr {k k' : List Act} (s : ∀ p, p ∈ k ↔ p ∈ k') (l : List Act) : Runs S ok k l ↔ Runs S ok k' l :=
  ⟨runs_mono fun x => (s x).mp, runs_mono fun x => (s x).mpr⟩
theorem runs_cons (k l : List Act) (p : Act) : Runs S ok k (p :: l) ↔ ready S ok k p ∧ Runs S ok (k ++ [p]) l := by
  constructor
  · intro r; exact ⟨by simpa using r [] p l rfl, runs_tail r⟩
  · rintro ⟨h, r⟩ a q b e
    cases a with
    | nil => simp only [List.nil_append, List.cons.injEq] at e; rw [← e.1]; simpa using h
    | cons x a =>
      simp only [List.cons_append, List.cons.injEq] at e
      have g := r a q b e.2; rw [← e.1]; simpa using g
theorem runs_append (l : List Act) : ∀ k m : List Act, Runs S ok k (l ++ m) ↔ Runs S ok k l ∧ Runs S ok (k ++ l) m := by
  induction l with
  | nil => intro k m; simp only [List.nil_append, List.append_nil]; exact ⟨fun r => ⟨fun a p b e => by simp at e, r⟩, fun r => r.2⟩
  | cons p l ih => intro k m; rw [List.cons_append, runs_cons, runs_cons, ih]; simp [and_assoc]
/-- every move that `Open` makes turns an allowed run into an allowed run -/
theorem open_is_allowed {h k : List Act} (o : Open S ok h k) : Allowed S ok h ↔ Allowed S ok k := by
  unfold Allowed
  induction o with
  | order a p q t rp rq =>
    rw [runs_append, runs_append, runs_cons, runs_cons, runs_cons, runs_cons]
    simp only [List.nil_append]
    have g : ∀ (x : Act) {y : Act}, ready S ok a y → ready S ok (a ++ [x]) y :=
      fun x y r => ready_mono (fun z m => List.mem_append.mpr (Or.inl m)) r
    have c := runs_congr (S := S) (ok := ok) (k := a ++ [p] ++ [q]) (k' := a ++ [q] ++ [p]) (fun x => by simp [or_comm, or_left_comm]) t
    exact ⟨fun r => ⟨r.1, rq, g q rp, c.mp r.2.2.2⟩, fun r => ⟨r.1, rp, g p rq, c.mpr r.2.2.2⟩⟩
  | again a p t m =>
    rw [runs_append, runs_append, runs_cons]; simp only [List.nil_append]
    have c := runs_congr (S := S) (ok := ok) (k := a) (k' := a ++ [p]) (fun x => by simp; intro e; exact e ▸ m) t
    refine ⟨fun r => ⟨r.1, ?_, c.mp r.2⟩, fun r => ⟨r.1, c.mpr r.2.2⟩⟩
    obtain ⟨b, d, e⟩ := List.append_of_mem m
    exact ready_mono (fun x mx => by rw [e]; exact List.mem_append.mpr (Or.inl (by simpa using mx))) (r.1 b p d e)
  | refl h => exact Iff.rfl
  | symm _ ih => exact ih.symm
  | trans _ _ i j => exact i.trans j

/-! ## The answer. A record R is any function of the run. -/
/-- R reads nothing that the law leaves open -/
def ReadsNoChoice (S : Nat → Prop) (ok : Act → Prop) (R : List Act → α) : Prop := ∀ h k, Open S ok h k → R h = R k
/-- R tells apart runs that hold different constructions (F13, decision 2) -/
def KeepsThings (S : Nat → Prop) (ok : Act → Prop) (R : List Act → α) : Prop :=
  ∀ h k, Allowed S ok h → Allowed S ok k → R h = R k → ∀ i, present S h i ↔ present S k i
/-- **2. Forced.** A record that keeps every construction and reads nothing that the law leaves open says exactly which constructions are present.
No more, so not how often; and no less, so not only which meanings. -/
theorem forced (R : List Act → α) (keep : KeepsThings S ok R) (free : ReadsNoChoice S ok R) (h k : List Act)
    (rh : Allowed S ok h) (rk : Allowed S ok k) : R h = R k ↔ ∀ i, present S h i ↔ present S k i :=
  ⟨keep h k rh rk, fun s => free h k (same_things_only_open rh rk ((acts_iff_present h k).mpr s))⟩
/-- there is such a record: the list of what is present, as a yes or no for each construction -/
theorem there_is_one : KeepsThings S ok (fun h => present S h) ∧ ReadsNoChoice S ok (fun h => present S h) :=
  ⟨fun _ _ _ _ e i => by have := congrFun e i; exact Iff.of_eq this,
   fun h k o => funext fun i => propext ((acts_iff_present h k).mp (open_same_acts o) i)⟩
/-- **3. So any answer the start and the law fix is an answer about things:** it is the same on two allowed runs with the same constructions. -/
theorem fixed_is_about_things (A : List Act → α) (free : ReadsNoChoice S ok A) (h k : List Act) (rh : Allowed S ok h) (rk : Allowed S ok k)
    (s : ∀ i, present S h i ↔ present S k i) : A h = A k := free h k (same_things_only_open rh rk ((acts_iff_present h k).mpr s))
/-- **4. A count of events is not one:** once anything has happened, the law allows a run with the same things and one event more. -/
theorem events_read_a_choice (p : Act) (h : List Act) (m : p ∈ h) : Open S ok h (h ++ [p]) ∧ (h ++ [p]).length ≠ h.length := by
  refine ⟨by simpa using Open.again (S := S) (ok := ok) h p [] m, by simp⟩

/-! ## Each premise removed -/
theorem no_longer {h : List Act} : ∀ {k : List Act}, h.Nodup → (∀ p, p ∈ h → p ∈ k) → h.length ≤ k.length := by
  induction h with
  | nil => intro k _ _; exact Nat.zero_le _
  | cons p h ih =>
    intro k n s
    have pk := s p (List.mem_cons_self _ _)
    have np := List.nodup_cons.mp n
    have g := ih (k := k.erase p) np.2 fun x m => (List.mem_erase_of_ne (by intro e; subst e; exact np.1 m)).mpr (s x (List.mem_cons_of_mem _ m))
    have e := List.length_erase_of_mem pk
    have pos : 0 < k.length := List.length_pos_of_mem pk
    simp only [List.length_cons]; omega
/-- **If the law may remember and never repeats a pair, counting events is counting things.** So the answer is the same. -/
theorem if_never_again {h k : List Act} (nh : h.Nodup) (nk : k.Nodup) (s : ∀ p, p ∈ h ↔ p ∈ k) : h.length = k.length :=
  Nat.le_antisymm (no_longer nh fun p => (s p).mp) (no_longer nk fun p => (s p).mpr)
/-- **If constructions need not be kept** (F13 and decision 2 removed), a coarser record also reads no choice: which meanings are present. So the
floor comes from that premise. `mean` is any meaning of items. -/
theorem without_keeping (mean : Item → μ) : ReadsNoChoice S ok fun h => fun m => ∃ i, present S h i ∧ mean i = m := by
  intro h k o
  funext m
  have s := (acts_iff_present (S := S) h k).mp (open_same_acts o)
  exact propext ⟨fun ⟨i, a, b⟩ => ⟨i, (s i).mp a, b⟩, fun ⟨i, a, b⟩ => ⟨i, (s i).mpr a, b⟩⟩

/-! ## Again after composition: two parts joined. An event of the whole is seen by the first part, by the second, or, at a shared port, by both. -/
structure Event where
  act : Act
  first : Bool
  second : Bool
def seenBy (f : Event → Bool) (w : List Event) : List Act := (w.filter f).map (·.act)
/-- **5. Things compose:** what is present in the whole is what is present in one part or the other. -/
theorem things_compose (w : List Event) (all : ∀ e, e ∈ w → e.first = true ∨ e.second = true) (i : Item) :
    present S (w.map (·.act)) i ↔ present S (seenBy (·.first) w) i ∨ present S (seenBy (·.second) w) i := by
  cases i with
  | start i => exact ⟨Or.inl, fun o => o.elim id id⟩
  | made u v =>
    simp only [present, seenBy, List.mem_map, List.mem_filter]
    constructor
    · rintro ⟨e, m, h⟩
      rcases all e m with f | f
      · exact Or.inl ⟨e, ⟨m, f⟩, h⟩
      · exact Or.inr ⟨e, ⟨m, f⟩, h⟩
    · rintro (⟨e, ⟨m, _⟩, h⟩ | ⟨e, ⟨m, _⟩, h⟩) <;> exact ⟨e, m, h⟩
/-- **6. Events do not:** one act at the shared port, or one act in each part. Each part sees the same; the wholes have one event and two. -/
theorem events_do_not_compose (p : Act) : let one := [Event.mk p true true]; let two := [Event.mk p true false, Event.mk p false true]
    seenBy (·.first) one = seenBy (·.first) two ∧ seenBy (·.second) one = seenBy (·.second) two ∧ one.length ≠ two.length :=
  ⟨rfl, rfl, by simp⟩
end WhatIsCounted
#print axioms WhatIsCounted.open_same_acts
#print axioms WhatIsCounted.same_things_only_open
#print axioms WhatIsCounted.open_is_allowed
#print axioms WhatIsCounted.forced
#print axioms WhatIsCounted.there_is_one
#print axioms WhatIsCounted.if_never_again
#print axioms WhatIsCounted.without_keeping
#print axioms WhatIsCounted.fixed_is_about_things
#print axioms WhatIsCounted.events_read_a_choice
#print axioms WhatIsCounted.things_compose
#print axioms WhatIsCounted.events_do_not_compose
