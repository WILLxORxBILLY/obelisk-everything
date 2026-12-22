import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Completion
variable {X R Z : Type}

def Recovers (read : X → R) (target : X → Z) :=
  ∃ d : {v // ∃ x, read x = v} → Z, ∀ x, d ⟨read x,x,rfl⟩ = target x

-- A world here is an execution prefix. The trace can include the entire local state.
theorem delayed (read : X → R) (closed : X → Bool)
    (small : ∃ x, closed x = true)
    (late : ∀ x, closed x = true → ∃ y, read x = read y ∧ closed y = false) :
    ¬ Recovers read closed ∧
    ∀ fire : R → Prop, (∀ x, fire (read x) → closed x = true) →
      ∀ x, closed x = true → ¬ fire (read x) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    obtain ⟨x,hx⟩ := small
    obtain ⟨y,e,hy⟩ := late x hx
    have a := h x y e
    simp [hx,hy] at a
  · intro fire safe x hx f
    obtain ⟨y,e,hy⟩ := late x hx
    rw [e] at f
    have a := safe y f
    simp [hy] at a

-- false = four, true = fifth still pending. The same bit tests 2 ≤ 2 versus 3 ≤ 2.
def permitted (b : Bool) : Bool := decide ((if b then 3 else 2 : Nat) ≤ 2)
theorem fifth (trace : Bool → R) (e : trace false = trace true) (tag : Bool → Z) :
    Recovers (fun b => (trace b,tag b)) permitted ↔ tag false ≠ tag true := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have a := h false true (Prod.ext e eq)
    contradiction
  · intro h x y a
    have eq := congrArg Prod.snd a
    cases x <;> cases y
    · rfl
    · exact False.elim (h eq)
    · exact False.elim (h eq.symm)
    · rfl

theorem oneBit (trace : Bool → R) (e : trace false = trace true) :
    ¬ Recovers trace permitted ∧ Recovers (fun b => (trace b,b)) permitted := by
  refine ⟨?_,(fifth trace e id).mpr (by decide)⟩
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have a := h false true e
  contradiction

-- Named returners with idempotent receipt, using the guarded continuation theorem.
theorem named (s t : X → Prop) :
    ObeliskSearch.SameFuture (fun i p : X => i = p) s t ↔ s = t := by
  have h : ObeliskSearch.Irredundant (fun i p : X => i = p) :=
    fun _ j ne => ⟨j,rfl,ne⟩
  rw [ObeliskSearch.memory_iff h]
  simp [ObeliskSearch.Hit]
  exact ⟨fun e => funext (fun i => propext (e i)), fun e i => by rw [e]⟩

-- D is an offline bound for a finite prefix. h = D - depth.
def value : List Nat → Nat
  | [] => 0
  | h :: xs => 2^h + value xs

theorem scale (w : Nat → Nat) (base : w 0 = 1)
    (split : ∀ h, w (h+1) = w h + w h) (h : Nat) : w h = 2^h := by
  induction h with
  | zero => exact base
  | succ h ih => rw [split,ih,Nat.pow_succ,Nat.mul_two]

theorem reorder {xs ys : List Nat} (p : xs.Perm ys) : value xs = value ys := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [value,ih]
  | swap => simp only [value]; omega
  | trans _ _ ih jh => exact ih.trans jh

theorem zeroValue (xs : List Nat) (e : value xs = 0) : xs = [] := by
  cases xs with
  | nil => rfl
  | cons a xs =>
    have : 0 < 2^a := Nat.pow_pos (by decide)
    rw [value] at e
    omega

inductive Run (D : Nat) : List Nat → List Nat → Prop where
  | start : Run D [D] []
  | reorderLists {a b c d} : Run D a b → a.Perm c → b.Perm d → Run D c d
  | recruit {h a b} : Run D ((h+1)::a) b → Run D (h::h::a) b
  | settle {h a b} : Run D (h::a) b → Run D a (h::b)
  | fuse {h a b} : Run D a (h::h::b) → Run D a ((h+1)::b)

theorem conserved {D : Nat} {a b : List Nat} (r : Run D a b) :
    value a + value b = 2^D := by
  induction r with
  | start => simp [value]
  | reorderLists _ p q ih => rw [← reorder p,← reorder q,ih]
  | recruit _ ih | settle _ ih | fuse _ ih =>
    simp only [value,Nat.pow_succ] at *
    omega

theorem finality {D : Nat} {a b : List Nat} (r : Run D a b) (root : D ∈ b) :
    a = [] ∧ b = [D] := by
  obtain ⟨u,v,rfl⟩ := List.append_of_mem root
  have t := conserved r
  rw [reorder List.perm_middle,value] at t
  have z := zeroValue (u++v) (by omega)
  obtain ⟨rfl,rfl⟩ := List.append_eq_nil_iff.mp z
  exact ⟨zeroValue a (by omega),rfl⟩

theorem bound (D : Nat) (xs : List Nat) (n : xs.Nodup) (lt : ∀ h ∈ xs, h < D) :
    value xs < 2^D := by
  induction D generalizing xs with
  | zero =>
    cases xs with
    | nil => decide
    | cons h t => exact False.elim (Nat.not_lt_zero h (lt h (by simp)))
  | succ D ih =>
    rw [Nat.pow_succ]
    by_cases has : D ∈ xs
    · obtain ⟨u,v,rfl⟩ := List.append_of_mem has
      have p : (u ++ D :: v).Perm (D :: (u ++ v)) := List.perm_middle
      obtain ⟨no,nd⟩ := List.nodup_cons.mp (p.nodup_iff.mp n)
      have a := ih (u++v) nd (by
        intro h mem
        have le := lt h (p.mem_iff.mpr (List.mem_cons_of_mem _ mem))
        have ne : h ≠ D := fun e => no (e ▸ mem)
        omega)
      rw [reorder p,value]
      omega
    · have a := ih xs n (by
        intro h mem
        have le := lt h mem
        have ne : h ≠ D := fun e => has (e ▸ mem)
        omega)
      omega

theorem pair {xs : List Nat} (dup : ¬xs.Nodup) : ∃ h t, xs.Perm (h::h::t) := by
  induction xs with
  | nil => exact False.elim (dup (by simp))
  | cons a xs ih =>
    by_cases has : a ∈ xs
    · obtain ⟨u,v,rfl⟩ := List.append_of_mem has
      exact ⟨a,u++v,List.Perm.cons a List.perm_middle⟩
    · obtain ⟨h,t,p⟩ := ih (fun n => dup (List.nodup_cons.mpr ⟨has,n⟩))
      exact ⟨h,a::t,(p.cons a).trans ((List.Perm.swap _ _ _).trans
        ((List.Perm.swap _ _ _).cons h))⟩

theorem progress {D : Nat} {b : List Nat} (r : Run D [] b) :
    b = [D] ∨ ∃ h t, b.Perm (h::h::t) ∧ Run D [] ((h+1)::t) ∧
        ((h+1)::t).length + 1 = b.length := by
  by_cases has : D ∈ b
  · exact .inl (finality r has).2
  right
  have e : value b = 2^D := by simpa [value] using conserved r
  have lt : ∀ h ∈ b, h < D := by
    intro h mem
    have ne : h ≠ D := fun eq => has (eq ▸ mem)
    obtain ⟨u,v,rfl⟩ := List.append_of_mem mem
    rw [reorder List.perm_middle,value] at e
    by_cases k : D < h
    · have := Nat.pow_lt_pow_right (a:=2) (by decide) k
      omega
    · omega
  obtain ⟨h,t,p⟩ := pair (xs:=b) (fun nd => (Nat.ne_of_lt (bound D b nd lt)) e)
  exact ⟨h,t,p,.fuse (.reorderLists r (.refl _) p),p.length_eq.symm⟩

-- Common physically legal future deliveries. No query need overspend either balance.
def Same (N s t : Nat) : Prop :=
  ∀ u, s+u ≤ N → t+u ≤ N → (s+u = N ↔ t+u = N)

theorem distinguish {N s t : Nat} (a : s ≤ N) (b : t ≤ N) :
    Same N s t ↔ s = t := by
  constructor
  · intro f
    have := f (N - max s t) (by omega) (by omega)
    omega
  · intro e u _ _
    rw [e]

def future (N : Nat) (s : Fin (N+1)) (u : Nat) := s.val+u = N

theorem sharp (N : Nat) (read : Fin (N+1) → R) :
    Recovers read (future N) ↔ Function.Injective read := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    apply Fin.ext
    apply (distinguish (N:=N) (s:=s.val) (t:=t.val) (by omega) (by omega)).mp
    intro u _ _
    exact Iff.of_eq (congrFun (h s t e) u)
  · intro h s t e
    rw [h e]

theorem attain (N : Nat) : Recovers (id : Fin (N+1) → Fin (N+1)) (future N) :=
  (sharp N id).mpr (fun _ _ e => e)

-- a = open configuration. Report a z means a finite success can leave z untouched.

theorem noReplay (legal : List X → Prop) (report : List X → List X → Prop)
    (live : ∀ a, legal a → report a [])
    (safe : ∀ a z, legal a → report a z → z = [])
    (frame : ∀ a b z, b.Perm (a ++ z) → report a [] → report b z)
    {a b z} (ha : legal a) (hb : legal b) (p : b.Perm (a ++ z)) :
    z = [] := safe b z hb (frame a b z p (live a ha))

theorem lineage {D : Nat} (legal : List X → Prop) (report : List X → List X → Prop)
    (live : ∀ a, legal a → report a [])
    (safe : ∀ a z, legal a → report a z → z = [])
    (frame : ∀ a b z, b.Perm (a ++ z) → report a [] → report b z)
    (token : Fin (D+1) → X) (rest : Fin (D+1) → List X)
    (ok : ∀ i, legal (token i :: rest i))
    (spine : ∀ i j, i < j → ∃ z, z ≠ [] ∧ (rest j).Perm (rest i ++ z)) :
    Recovers token id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  have step : ∀ i j, i < j → token i ≠ token j := by
    intro i j lt e
    obtain ⟨z,n,p⟩ := spine i j lt
    apply n
    apply noReplay legal report live safe frame (ok i) (ok j)
    rw [e]
    exact p.cons _
  intro i j e
  change i = j
  have a : ¬ i < j := fun lt => step i j lt e
  have b : ¬ j < i := fun lt => step j i lt e.symm
  omega

theorem lineageCost (D : Nat) (label : Fin (D+1) → X) :
    Recovers label id ↔ Function.Injective label := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  rfl

theorem depthAttains (D : Nat) : Recovers (id : Fin (D+1) → Fin (D+1)) id :=
  (lineageCost D id).mpr (fun _ _ e => e)

-- Only the unfinished range needs disjoint tags once the instantaneous bit is supplied.
def full (N : Nat) (i : Fin (N+1)) := decide (i.val = N)

theorem residual (N : Nat) (tag : Fin (N+1) → X) :
    Recovers (fun i => (full N i,tag i)) (future N) ↔
    ∀ i j : Fin (N+1), i.val < N → j.val < N → tag i = tag j → i = j := by
  rw [sharp]
  constructor
  · intro h i j a b e
    apply h
    exact Prod.ext (by simp [full, Nat.ne_of_lt a,Nat.ne_of_lt b]) e
  · intro h i j e
    have f : full N i = full N j := congrArg Prod.fst e
    have g : tag i = tag j := congrArg Prod.snd e
    simp [full] at f
    by_cases a : i.val = N
    · exact Fin.ext (a.trans (f.mp a).symm)
    · exact h i j (by omega) (by omega) g

def spare (N : Nat) (p : 0 < N) (i : Fin (N+1)) : Fin N :=
  if h : i.val < N then ⟨i.val,h⟩ else ⟨0,p⟩

theorem residualAttains (N : Nat) (p : 0 < N) :
    Recovers (fun i => (full N i,spare N p i)) (future N) := by
  apply (residual N _).mpr
  intro i j a b e
  apply Fin.ext
  simpa [spare,a,b] using congrArg Fin.val e

-- The analysis scale can always be moved one level finer without a physical step.
theorem finer {D : Nat} {a b : List Nat} (r : Run D a b) :
    Run (D+1) (a.map Nat.succ) (b.map Nat.succ) := by
  induction r with
  | start => exact .start
  | reorderLists _ p q ih => exact .reorderLists ih (p.map _) (q.map _)
  | recruit _ ih => exact .recruit ih
  | settle _ ih => exact .settle ih
  | fuse _ ih => exact .fuse ih

theorem twoCharges (D : Nat) : Run (D+1) [D,D] [] := .recruit .start

-- A concrete sequence of further local steps, excluding new recruits.
inductive Drain : List Nat → List Nat → List Nat → Prop where
  | stop {b} : Drain [] b b
  | settle {a b h c} : Drain a (h::b) c → Drain (h::a) b c
  | fuse {b h t c} : b.Perm (h::h::t) → Drain [] ((h+1)::t) c → Drain [] b c

theorem canFinish {D : Nat} (a b : List Nat) (r : Run D a b) :
    Drain a b [D] := by
  induction a generalizing b with
  | cons h a ih => exact .settle (ih _ (.settle r))
  | nil =>
    suffices ∀ n, ∀ xs : List Nat, xs.length = n → Run D [] xs → Drain [] xs [D] from
      this b.length b rfl r
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro xs len run
      rcases progress run with e | ⟨h,t,p,next,dec⟩
      · rw [e]
        exact .stop
      · exact .fuse p (ih _ (by rw [← len,← dec]; exact Nat.lt_succ_self _) _ rfl next)

end Completion

-- Reports
#print axioms Completion.delayed
#print axioms Completion.fifth
#print axioms Completion.oneBit
#print axioms Completion.named
#print axioms Completion.scale
#print axioms Completion.reorder
#print axioms Completion.zeroValue
#print axioms Completion.conserved
#print axioms Completion.finality
#print axioms Completion.bound
#print axioms Completion.pair
#print axioms Completion.progress
#print axioms Completion.distinguish
#print axioms Completion.sharp
#print axioms Completion.attain
#print axioms Completion.noReplay
#print axioms Completion.lineage
#print axioms Completion.lineageCost
#print axioms Completion.depthAttains
#print axioms Completion.residual
#print axioms Completion.residualAttains
#print axioms Completion.finer
#print axioms Completion.twoCharges
#print axioms Completion.canFinish
