import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem retainedFuture {I : Type} (s t : I → Prop) :
    SameFuture (fun i x : I => x = i) s t ↔ ∀ i, s i ↔ t i := by
  have h : Irredundant (fun i x : I => x = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h s t

-- A record-dependent experiment is permitted to choose a single read per record.
theorem routedRead {X R Q V Y : Type} (old : X → R) (read : Q → X → V)
    (choose : R → Q) (target : X → Y) :
    (∃ d : {w // ∃ x, (old x,read (choose (old x)) x) = w} → Y,
      ∀ x, d ⟨(old x,read (choose (old x)) x),x,rfl⟩ = target x) ↔
    ∀ x y, old x = old y → target x ≠ target y →
      read (choose (old x)) x ≠ read (choose (old x)) y := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (old x,read (choose (old x)) x)) target]
  constructor
  · intro h x y e ne k
    apply ne
    apply h
    apply Prod.ext e
    change read (choose (old x)) x = read (choose (old y)) y
    rw [← e]
    exact k
  · intro h x y e
    have a : old x = old y := congrArg Prod.fst e
    have b : read (choose (old x)) x = read (choose (old y)) y := congrArg Prod.snd e
    rw [← a] at b
    apply Classical.byContradiction
    intro ne
    exact h x y a ne b

#print axioms retainedFuture
#print axioms routedRead

-- Targets may have ties. Good x y says that plan y attains the full-information
-- optimum on source x. The first choice may use only the bounded record.
theorem oneReadIff {X S Q V Y : Type} (state : X → S) (query : Q → X → V)
    (good : X → Y → Prop) :
    (∃ (ask : S → Q) (decode : S → V → Y), ∀ x,
       good x (decode (state x) (query (ask (state x)) x))) ↔
    ∀ s, ∃ q, ∀ v, ∃ y, ∀ x, state x = s → query q x = v → good x y := by
  constructor
  · rintro ⟨ask,decode,ok⟩ s
    refine ⟨ask s, fun v => ⟨decode s v, ?_⟩⟩
    intro x a b
    have h := ok x
    rw [a,b] at h
    exact h
  · intro h
    let ask := fun s => Classical.choose (h s)
    have k : ∀ s v, ∃ y, ∀ x, state x = s → query (ask s) x = v → good x y :=
      fun s => Classical.choose_spec (h s)
    exact ⟨ask,fun s v => Classical.choose (k s v),fun x =>
     Classical.choose_spec (k (state x) (query (ask (state x)) x)) x rfl rfl⟩

theorem fixedFails {X S Q V Y : Type} (state : X → S) (query : Q → X → V)
    (good : X → Y → Prop)
    (obstruction : ∀ q, ∃ s v, ∀ y, ∃ x, state x = s ∧ query q x = v ∧ ¬good x y) :
    ¬ ∃ (q : Q) (decode : S → V → Y), ∀ x,
      good x (decode (state x) (query q x)) := by
  rintro ⟨q,decode,ok⟩
  obtain ⟨s,v,h⟩ := obstruction q
  obtain ⟨x,e,f,bad⟩ := h (decode s v)
  have p := ok x
  rw [e,f] at p
  exact bad p

#print axioms oneReadIff
#print axioms fixedFails

namespace Gate
abbrev OptionCost := Nat × Nat -- loss, physical mask index in increasing order

def best (a : OptionCost) : List OptionCost → OptionCost
  | [] => a
  | b :: xs =>
    let tail := best b xs
    if a.1 ≤ tail.1 then a else tail

-- A minimizer is genuinely on the menu and does no worse than any rival.
theorem sound (a : OptionCost) (xs : List OptionCost) :
    best a xs ∈ a :: xs ∧ ∀ c ∈ a :: xs, (best a xs).1 ≤ c.1 := by
  induction xs generalizing a with
  | nil => simp [best]
  | cons b ys ih =>
    obtain ⟨mem, low⟩ := ih b
    rw [best]
    split
    · rename_i le
      refine ⟨List.mem_cons_self, ?_⟩
      intro c hc
      rcases List.mem_cons.mp hc with h | h
      · exact h ▸ Nat.le_refl _
      · exact Nat.le_trans le (low c h)
    · rename_i lt
      refine ⟨List.mem_cons_of_mem a mem, ?_⟩
      intro c hc
      rcases List.mem_cons.mp hc with h | h
      · subst c
        exact Nat.le_of_lt (Nat.lt_of_not_le lt)
      · exact low c h

def alone (a : OptionCost) (xs : List OptionCost) : Bool :=
  (a :: xs).all fun z => decide (z.2 = (best a xs).2 ∨ (best a xs).1 < z.1)

theorem forced (a : OptionCost) (xs : List OptionCost) (h : alone a xs = true)
    (z : OptionCost) (hz : z ∈ a :: xs) (ok : ∀ y ∈ a :: xs, z.1 ≤ y.1) :
    z.2 = (best a xs).2 := by
  have t := List.all_eq_true.mp h z hz
  have u : z.2 = (best a xs).2 ∨ (best a xs).1 < z.1 := of_decide_eq_true t
  exact u.resolve_right (Nat.not_lt.mpr (ok _ (sound a xs).1))

-- An increasing sequence of costs on each occupied reply group gives a
-- global collision lower bound. Equality requires the two nearest occupancies.
def twicePairs (x : Nat) := x * x - x
theorem supportLine (x m : Nat) :
    2*m*x ≤ twicePairs x + m*(m+1) := by
  have sq : x ≤ x*x := by
    cases x with
    | zero => exact Nat.le_refl 0
    | succ x => exact Nat.le_mul_of_pos_right _ (Nat.succ_pos x)
  unfold twicePairs
  by_cases h : x ≤ m
  · have t := Nat.mul_le_mul_right x h
    have u := Nat.mul_le_mul_right m h
    have gap := Nat.mul_le_mul_left (m-x) h
    rw [Nat.sub_mul, Nat.sub_mul] at gap
    rw [Nat.mul_comm x m] at gap u
    rw [Nat.mul_assoc, Nat.mul_add, Nat.mul_one]
    omega
  · have k := Nat.lt_of_not_ge h
    have gap := Nat.mul_le_mul_left (x-m) (show m+1 ≤ x from k)
    rw [Nat.sub_mul, Nat.sub_mul, Nat.mul_add, Nat.mul_one, Nat.mul_add, Nat.mul_one] at gap
    rw [Nat.mul_comm x m] at gap
    have t := Nat.mul_le_mul_left m (show m ≤ x from Nat.le_of_lt k)
    have u := Nat.mul_le_mul_right x (show m ≤ x from Nat.le_of_lt k)
    rw [Nat.mul_assoc, Nat.mul_add, Nat.mul_one]
    omega

theorem transcriptFloor (xs : List Nat) (m : Nat) :
    2*m*xs.sum ≤ (xs.map twicePairs).sum + xs.length * (m*(m+1)) := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    rw [List.sum_cons, List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add, Nat.add_mul, Nat.one_mul]
    have h := supportLine a m
    omega

#print axioms transcriptFloor
#print axioms sound
#print axioms forced
#print axioms supportLine
end Gate

theorem priority (a b i j : Nat) (hi : i < 1024) (hj : j < 1024) :
    1024*a+i ≤ 1024*b+j ↔ a < b ∨ (a=b ∧ i ≤ j) := by omega
#print axioms priority

-- The sensor q precedes t. The chosen answer policy may depend on t.
theorem afterExit {X S Q V T Y : Type} (s : X → S) (r : Q → X → V)
    (good : T → X → Y → Prop) :
    (∃ (ask : S → Q) (decode : S → V → T → Y),
       ∀ x t, good t x (decode (s x) (r (ask (s x)) x) t)) ↔
    ∀ k, ∃ q, ∀ v t, ∃ y, ∀ x, s x = k → r q x = v → good t x y := by
  rw [oneReadIff s r (fun x (p : T → Y) => ∀ t, good t x (p t))]
  constructor
  · intro h k
    obtain ⟨q,a⟩ := h k
    refine ⟨q, fun v t => ?_⟩
    obtain ⟨p,b⟩ := a v
    exact ⟨p t, fun x e f => b x e f t⟩
  · intro h k
    obtain ⟨q,a⟩ := h k
    exact ⟨q, fun v => ⟨fun t => Classical.choose (a v t),
      fun x e f t => Classical.choose_spec (a v t) x e f⟩⟩

-- One binary test suffices for either coordinate after announcement.
-- Neither test, fixed before announcement, suffices for both.
def readBit (q : Bool) (x : Bool × Bool) := if q then x.1 else x.2
theorem strictTiming :
    (∀ t : Bool, ∃ q, ∀ x, readBit q x = readBit t x) ∧
    ¬ (∃ (q : Bool) (d : Bool → Bool → Bool), ∀ x t,
       d (readBit q x) t = readBit t x) := by
  refine ⟨fun t => ⟨t,fun _ => rfl⟩, ?_⟩
  rintro ⟨q,d,h⟩
  cases q
  · have a : d false true = false := h (false,false) true
    have b : d false true = true := h (true,false) true
    exact Bool.false_ne_true (a.symm.trans b)
  · have a : d false false = false := h (false,false) false
    have b : d false false = true := h (false,true) false
    exact Bool.false_ne_true (a.symm.trans b)

#print axioms afterExit
#print axioms strictTiming

def main (args : List String) : IO Unit := do
  for s in args do
    let file ← IO.FS.Handle.mk (s ++ ".allowed") .write
    let rows ← IO.FS.lines (s ++ ".costs")
    let mut strict := 0
    let mut forcedReads := 0
    for line in rows do
      let parts := (line.splitOn " ").map String.toNat!
      match parts with
      | h :: j :: k :: proposed :: x :: xs =>
        let opts := xs.zipIdx 1
        let a := (x,0)
        let selected := Gate.best a opts
        if selected.2 != proposed then throw (IO.userError "non-optimal native selection or inconsistent tie break")
        let unique := Gate.alone a opts
        if unique then strict := strict + 1
        if unique && !xs.isEmpty then forcedReads := forcedReads + 1
        file.putStrLn s!"{h} {j} {k} {selected.2} {selected.1} {if unique then 1 else 0}"
      | _ => throw (IO.userError "bad row")
    file.flush
    IO.println s!"{s}: {rows.size} choices, {strict} single minima including singletons, {forcedReads} forced among competing cuts"
