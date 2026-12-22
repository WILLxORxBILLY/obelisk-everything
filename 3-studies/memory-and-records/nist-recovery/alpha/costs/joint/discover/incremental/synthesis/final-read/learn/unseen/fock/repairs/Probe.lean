import Obelisk
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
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

namespace SparseFock
-- Relative occupancies belong to this three-point set in a single transfer.
def trit (u : Int) : Prop := u = -1 ∨ u = 0 ∨ u = 1

theorem directed (x y : Int) (hx : trit x) (hy : trit y) (single : ¬ (x = -1 ∧ y = -1)) :
    x*x*y - x*y = (if x = -1 ∧ y = 1 then 2 else 0) := by
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> first | decide | exact False.elim (single ⟨rfl,rfl⟩)

theorem cubicRecovery (xs : List (Int × Int))
    (h : ∀ p ∈ xs, trit p.1 ∧ trit p.2 ∧ ¬ (p.1 = -1 ∧ p.2 = -1)) :
    (xs.map (fun p => p.1*p.1*p.2 - p.1*p.2)).sum =
      2 * (xs.map (fun p => if p.1 = -1 ∧ p.2 = 1 then (1:Int) else 0)).sum := by
  induction xs with
  | nil => simp
  | cons p tail ih =>
    have hp := h p (List.mem_cons_self)
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem p hq))
    simp only [List.map_cons,List.sum_cons,ht,directed p.1 p.2 hp.1 hp.2.1 hp.2.2]
    split <;> omega

-- Projection onto a count outcome gives the same decoder criterion for any
-- later task. A task can ask for an entire vector of future values.
theorem transferRead {W S T Y : Type} (code : W → S)
    (count : S → W → Int) (target : W → T → Y) :
    (∃ d : {r // ∃ w, (code w,count (code w) w) = r} → (T → Y),
      ∀ w, d ⟨(code w,count (code w) w),w,rfl⟩ = target w) ↔
    ∀ x y, code x = code y → target x ≠ target y →
      count (code x) x ≠ count (code x) y := by
  exact routedRead code count id target

abbrev Frac := Nat × Nat
def unpack : List Nat → List Frac
  | a :: b :: xs => (a,b) :: unpack xs
  | _ => []
def ranked (a : Frac) (xs : List Frac) : Bool :=
  xs.all fun b => decide (0 < b.2 ∧ a.1*b.2 ≤ b.1*a.2)
theorem rawMinimum (a : Frac) (xs : List Frac) (h : ranked a xs = true)
    (b : Frac) (hb : b ∈ xs) : 0 < b.2 ∧ a.1*b.2 ≤ b.1*a.2 :=
  of_decide_eq_true (List.all_eq_true.mp h b hb)
def strictAt (a : Frac) (i : Nat) (xs : List Frac) : Bool :=
  xs.zipIdx.all fun z => decide (z.2 = i ∨ a.1*z.1.2 < z.1.1*a.2)
theorem rawForced (a : Frac) (i : Nat) (xs : List Frac) (h : strictAt a i xs = true)
    (z : Frac × Nat) (hz : z ∈ xs.zipIdx) (ok : z.1.1*a.2 ≤ a.1*z.1.2) : z.2 = i := by
  have t : z.2 = i ∨ a.1*z.1.2 < z.1.1*a.2 := of_decide_eq_true (List.all_eq_true.mp h z hz)
  exact t.resolve_right (Nat.not_lt.mpr ok)
#print axioms directed
#print axioms cubicRecovery
#print axioms transferRead
#print axioms rawMinimum
#print axioms rawForced
end SparseFock

namespace PolynomialRepair
open Module
-- Rational masses. A row is a linear statistic of the masses, even if the
-- observable assigned to an individual history is a nonlinear polynomial.
variable {V B : Type} [AddCommGroup V] [Module ℚ V]
    [AddCommGroup B] [Module ℚ B]

def Adequate {k : Nat} (A : V →ₗ[ℚ] B) (R : V →ₗ[ℚ] (Fin k → ℚ)) : Prop :=
  Function.Injective (A.prod R)

theorem minimum {k : Nat} (A : V →ₗ[ℚ] B) (R : V →ₗ[ℚ] (Fin k → ℚ))
    (ok : Adequate A R) : finrank ℚ (LinearMap.ker A) ≤ k := by
  have h : Function.Injective (R.domRestrict (LinearMap.ker A)) := by
    intro x y same
    apply Subtype.ext
    apply ok
    exact Prod.ext ((LinearMap.mem_ker.mp x.property).trans
      (LinearMap.mem_ker.mp y.property).symm) same
  simpa only [finrank_pi,Fintype.card_fin] using LinearMap.finrank_le_finrank_of_injective h

theorem exactMinimum {k : Nat} (A : V →ₗ[ℚ] B) (R : V →ₗ[ℚ] (Fin k → ℚ))
    (ok : Adequate A R) (cost : k = finrank ℚ (LinearMap.ker A))
    {m : Nat} (U : V →ₗ[ℚ] (Fin m → ℚ)) (rival : Adequate A U) :
    k ≤ m ∧ ∀ target : V → ℚ, ∃ d : {r // ∃ x, (A.prod R) x = r} → ℚ,
      ∀ x, d ⟨(A.prod R) x,x,rfl⟩ = target x := by
  refine ⟨cost.le.trans (minimum A U rival),fun target => ?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact congrArg target (ok e)

theorem onBranch {U : Type} [AddCommGroup U] [Module ℚ U] {k : Nat}
    (A : V →ₗ[ℚ] B) (R : V →ₗ[ℚ] (Fin k → ℚ)) (ok : Adequate A R)
    (inc : U →ₗ[ℚ] V) (inj : Function.Injective inc) :
    Adequate (A.comp inc) (R.comp inc) := by
  intro x y eq
  exact inj (ok eq)

-- A dependent row is dispensable whenever all residual directions in
-- the current kernel are killed by that row.
theorem prune {U W : Type} [AddCommGroup U] [Module ℚ U]
    [AddCommGroup W] [Module ℚ W] (A : U →ₗ[ℚ] W) (p : U →ₗ[ℚ] ℚ)
    (h : ∀ z, A z = 0 → p z = 0) (x y : U) (eq : A x = A y) : p x = p y := by
  have e := h (x - y) (by rw [map_sub,eq,sub_self])
  exact sub_eq_zero.mp ((map_sub p x y).symm.trans e)

-- Each finite collision of two probability mixtures forces a difference
-- under any adequate refinement.
theorem forced {X Y T Z : Type} (base : X → Y) (extra : X → Z) (t : X → T)
    (ok : ∃ d : {p // ∃ x, (base x, extra x) = p} → T,
      ∀ x, d ⟨(base x,extra x),x,rfl⟩ = t x)
    (x y : X) (same : base x = base y) (diff : t x ≠ t y) : extra x ≠ extra y := by
  intro eq
  exact diff ((Obelisk.recovery_iff_constant_on_fibres (fun x => (base x,extra x)) t).mp ok x y (Prod.ext same eq))

theorem concrete : Adequate (LinearMap.id : ℚ →ₗ[ℚ] ℚ)
    (0 : ℚ →ₗ[ℚ] (Fin 0 → ℚ)) := by
  intro x y h
  exact congrArg Prod.fst h
#print axioms minimum
#print axioms exactMinimum
#print axioms onBranch
#print axioms prune
#print axioms forced
#print axioms concrete
end PolynomialRepair

namespace ExactCheck
abbrev Row := Array Int

def insertRow (pivots : Array Row) (input : Row) : Array Row := Id.run do
  let mut v := input
  for i in [:v.size] do
    let a := v[i]!
    if a != 0 then
      let w := pivots[i]!
      if w.isEmpty then return pivots.set! i v
      let b := w[i]!
      for j in [i:v.size] do
        v := v.set! j (b * v[j]! - a * w[j]!)
  return pivots

def check (g codes : Array Nat) : Bool := Id.run do
  let n := g.size
  let mut b : Array Row := Array.replicate n #[]
  b := insertRow b (Array.replicate n 1)
  let d := g.foldl (fun k x => max k (max (x / 32) (x % 32))) 0
  for i in [:d+1] do
    let v : Row := g.map fun x =>
      (if x % 32 == i then (1:Int) else 0) - (if x / 32 == i then (1:Int) else 0)
    b := insertRow b v
  if (b.filter (fun w => w.isEmpty)).size != codes.size then return false
  for e in codes do
    if e / 32 >= e % 32 then return false
    let v : Row := g.map fun x =>
      if x == e || x == 32*(e%32)+e/32 then 1 else 0
    b := insertRow b v
  return b.all (fun w => !w.isEmpty)
end ExactCheck

def verifyRanks : IO Unit := do
  let rows ← IO.FS.lines "rank.txt"
  if rows.isEmpty then throw (IO.userError "missing rank records")
  for line in rows do
    let items := (line.splitOn " ").map String.toNat!
    match items with
    | n :: xs =>
      if n == 0 || n > xs.length || !(ExactCheck.check (xs.take n).toArray (xs.drop n).toArray) then
        throw (IO.userError ("rank or repair failed " ++ line))
    | _ => throw (IO.userError "empty rank data")
  IO.println s!"PASS {rows.size} exact initial and augmented ranks"

open SparseFock
def main (args : List String) : IO Unit := do
  verifyRanks
  for s in args do
    let file ← IO.FS.Handle.mk (s ++ ".allowed") .write
    let rows ← IO.FS.lines (s ++ ".costs")
    let rats ← IO.FS.lines (s ++ ".frac")
    if rows.size != rats.size then throw (IO.userError "row count mismatch")
    let mut row := 0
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
        let raw := (rats[row]!.trimAscii.toString.splitOn " ").map String.toNat!
        row := row + 1
        let qs := unpack raw
        if raw.length != 2 * (x :: xs).length then throw (IO.userError "bad lengths")
        if qs.map (fun z => z.1 * 4194304 / z.2) != (x :: xs) then
          throw (IO.userError "incorrect integer keys")
        let v := qs[selected.2]!
        if !(ranked v qs) || unique != strictAt v selected.2 qs then
          throw (IO.userError "rational score disagreement")
        for b in qs.take selected.2 do
          if b.1*v.2 ≤ v.1*b.2 then throw (IO.userError "earlier minimum")
        if unique then strict := strict + 1
        if unique && !xs.isEmpty then forcedReads := forcedReads + 1
        file.putStrLn s!"{h} {j} {k} {selected.2} {selected.1} {if unique then 1 else 0}"
      | _ => throw (IO.userError "bad row")
    file.flush
    IO.println s!"{s}: {rows.size} choices, {strict} single minima including singletons, {forcedReads} forced among competing cuts"
