import New
namespace Catalog
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (I idx step)
set_option autoImplicit false
set_option maxHeartbeats 2000000
variable {X Y : Type} {f : W → X}
abbrev word := CommonOnly.rep
def level (i : I) := idx9 (word i)
def row (f : W → X) (i : I) := Future f (word i)
def RightStable (p : I → Y) :=
  ∀ i j, p i=p j → ∀ c, p (step i c)=p (step j c)
def Refines (p : I → Y) := ∀ i j, p i=p j → level i=level j
def tableRead (p : I → Y) (u : W) := p (idx u)
theorem norm (h : Doubles f) (w : W) : Future f w = row f (idx w) :=
  CommonOnly.normal h w
theorem compatible (h : Regime f) : RightStable (row f) ∧ Refines (row f) := by
  refine ⟨?_,?_⟩
  · intro i j eq c
    have e := BoundaryFoundation.right (show Future f (word i)=Future f (word j) from eq) [c]
    rw [norm h.1,norm h.1,CommonOnly.splits,CommonOnly.splits,CommonOnly.reps,CommonOnly.reps] at e
    exact e
  · have k := late h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    exact fun i j h => k (word i) (word j) h

theorem stepwise {p : I → Y} (h : RightStable p) (s : W) {i j : I} (eq : p i=p j) :
    p (CommonOnly.run i s)=p (CommonOnly.run j s) := by
  induction s generalizing i j with
  | nil => exact eq
  | cons c w ih => exact ih (h _ _ eq c)

theorem kernel {p : I → Y} (h : RightStable p) (u v : W) :
    Future (tableRead p) u=Future (tableRead p) v ↔ p (idx u)=p (idx v) := by
  refine ⟨fun e => BoundaryFoundation.now e, fun eq => ?_⟩
  funext t
  simp only [Future,tableRead,CommonOnly.splits]
  exact stepwise h t eq

theorem smaller (w : W) : idx9 w=level (idx w) := by
  have k := late (realizes exampleSeed)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
  exact k w (word (idx w)) (norm (realizes exampleSeed).1 w)

theorem allowed {p : I → Y} (h : RightStable p) (k : Refines p) : Regime (tableRead p) := by
  rw [interval]
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres,kernel h]
  refine ⟨fun _ _ eq => congrArg p eq,?_⟩
  intro u v e
  exact (smaller u).trans ((k _ _ e).trans (smaller v).symm)
end Catalog
namespace Catalog
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (I idx step)
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000
set_option synthInstance.maxSize 2000
variable {X Y : Type} {f : W → X}

-- This finite certificate is generated from the partition list.
-- The kernel checks admissibility, completeness and uniqueness.
def canon (n : Fin 28) (i : I) : I := match n.val with
  | 0 => i
  | 1 => (match i.val with | 8 => 7 | _ => i)
  | 2 => (match i.val with | 13 => 7 | _ => i)
  | 3 => (match i.val with | 13 => 8 | _ => i)
  | 4 => (match i.val with | 8 => 7 | 13 => 7 | _ => i)
  | 5 => (match i.val with | 11 => 5 | 13 => 8 | _ => i)
  | 6 => (match i.val with | 11 => 5 | 13 => 8 | 16 => 3 | _ => i)
  | 7 => (match i.val with | 8 => 7 | 11 => 5 | 13 => 7 | _ => i)
  | 8 => (match i.val with | 8 => 7 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 9 => (match i.val with | 6 => 1 | 8 => 7 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 10 => (match i.val with | 10 => 1 | 11 => 5 | 13 => 8 | 16 => 3 | _ => i)
  | 11 => (match i.val with | 8 => 7 | 10 => 1 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 12 => (match i.val with | 10 => 6 | 13 => 7 | _ => i)
  | 13 => (match i.val with | 8 => 7 | 10 => 6 | 13 => 7 | _ => i)
  | 14 => (match i.val with | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 15 => (match i.val with | 8 => 7 | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 16 => (match i.val with | 5 => 2 | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 17 => (match i.val with | 5 => 2 | 8 => 7 | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 18 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 2 | 12 => 4 | 13 => 7 | _ => i)
  | 19 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 13 => 7 | _ => i)
  | 20 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 21 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 12 => 4 | 13 => 7 | _ => i)
  | 22 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)
  | 23 => (match i.val with | 5 => 2 | 8 => 7 | 10 => 6 | 11 => 2 | 12 => 4 | 13 => 7 | _ => i)
  | 24 => (match i.val with | 5 => 2 | 8 => 7 | 10 => 6 | 11 => 2 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)
  | 25 => (match i.val with | 6 => 1 | 8 => 7 | 10 => 1 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 26 => (match i.val with | 6 => 1 | 8 => 7 | 10 => 1 | 11 => 5 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)
  | _ => (match i.val with | 5 => 2 | 6 => 1 | 8 => 7 | 10 => 1 | 11 => 2 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)

theorem projections : ∀ n : Fin 28, ∀ i : I,
    level (canon n i)=level i ∧
    ∀ a, canon n (step (canon n i) a) = canon n (step i a) := by decide +kernel
theorem legitimate (n : Fin 28) : RightStable (canon n) ∧ Refines (canon n) := by
  constructor
  · intro i j eq c
    exact ((projections n i).2 c).symm.trans
      ((congrArg (fun x => canon n (step x c)) eq).trans ((projections n j).2 c))
  · intro i j eq
    exact (projections n i).1.symm.trans ((congrArg level eq).trans (projections n j).1)

def edges : List (I × I) := [(1,6), (1,10), (6,10), (2,5), (2,11), (5,11), (3,16), (4,12), (7,8), (7,13), (8,13)]
theorem coverPairs : ∀ i j : I, i=j ∨ level i≠level j ∨ (i,j) ∈ edges ∨ (j,i) ∈ edges :=
  by decide +kernel
def bits [DecidableEq Y] (p : I → Y) := edges.map fun z => decide (p z.1 = p z.2)
theorem separate : ∀ i j : Fin 28, bits (canon i)=bits (canon j) → i=j := by decide +kernel
abbrev tests (a b c d e f g h i j k : Bool) : Prop :=
  (a=true → i=true) ∧
  (a=true → g=true) ∧
  (b=true → k=true) ∧
  (b=true → g=true) ∧
  (c=true → j=true) ∧
  (d=true → h=true) ∧
  (e=true → h=true) ∧
  (e=true → k=true) ∧
  (f=true → k=true) ∧
  (g=true → f=true) ∧
  (h=true → c=true) ∧
  (a=true → b=true → c=true) ∧
  (a=true → c=true → b=true) ∧
  (b=true → c=true → a=true) ∧
  (d=true → e=true → f=true) ∧
  (d=true → f=true → e=true) ∧
  (e=true → f=true → d=true) ∧
  (i=true → j=true → k=true) ∧
  (i=true → k=true → j=true) ∧
  (j=true → k=true → i=true)
theorem listComplete : ∀ a b c d e f g h i j k : Bool, tests a b c d e f g h i j k →
    ∃ n : Fin 28, [a,b,c,d,e,f,g,h,i,j,k]=bits (canon n) := by unfold tests; decide +kernel

theorem classified [DecidableEq Y] {p : I → Y} (h : RightStable p) :
    ∃ n : Fin 28, bits p = bits (canon n) := by
  apply listComplete (decide (p 1=p 6)) (decide (p 1=p 10)) (decide (p 6=p 10)) (decide (p 2=p 5)) (decide (p 2=p 11)) (decide (p 5=p 11)) (decide (p 3=p 16)) (decide (p 4=p 12)) (decide (p 7=p 8)) (decide (p 7=p 13)) (decide (p 8=p 13))
  simp only [tests,decide_eq_true_eq]
  exact ⟨fun eq => (h 1 6 eq false).symm,
    fun eq => h 1 6 eq true,
    fun eq => h 1 10 eq false,
    fun eq => h 1 10 eq true,
    fun eq => h 6 10 eq false,
    fun eq => h 2 5 eq false,
    fun eq => h 2 11 eq false,
    fun eq => h 2 11 eq true,
    fun eq => h 5 11 eq true,
    fun eq => h 3 16 eq false,
    fun eq => h 4 12 eq true,
    fun u v => u.symm.trans v,
    fun u v => u.trans v,
    fun u v => u.trans v.symm,
    fun u v => u.symm.trans v,
    fun u v => u.trans v,
    fun u v => u.trans v.symm,
    fun u v => u.symm.trans v,
    fun u v => u.trans v,
    fun u v => u.trans v.symm⟩

theorem sameKernel [DecidableEq Y] {p : I → Y} (k : Refines p) (n : Fin 28)
    (h : bits p=bits (canon n)) (i j : I) : p i=p j ↔ canon n i=canon n j := by
  unfold bits at h
  rw [List.map_inj_left] at h
  have t (x y : I) (m : (x,y) ∈ edges) : p x=p y ↔ canon n x=canon n y := by
    have e : decide (p x=p y)=decide (canon n x=canon n y) := h _ m
    simpa only [decide_eq_true_eq] using (show decide (p x=p y)=true ↔ decide (canon n x=canon n y)=true by rw [e])
  rcases coverPairs i j with e|e|e|e
  · rw [e]
    simp
  · exact iff_of_false (fun a => e (k _ _ a)) (fun a => e ((legitimate n).2 _ _ a))
  · exact t _ _ e
  · rw [eq_comm,eq_comm (a := canon n i)]
    exact t _ _ e

def Fits (f : W → X) (n : Fin 28) : Prop :=
  ∀ u v, Future f u=Future f v ↔ canon n (idx u)=canon n (idx v)
theorem uniquePattern {m n : Fin 28} (h : Fits f m) (k : Fits f n) : m=n := by
  apply separate m n
  apply List.map_inj_left.mpr
  rintro ⟨x,y⟩ _
  have r := (h (word x) (word y)).symm.trans (k _ _)
  simp only [word,CommonOnly.reps] at r
  change decide (canon m x=canon m y)=decide (canon n x=canon n y)
  by_cases b : canon m x=canon m y
  · simp [b,r.mp b]
  · simp [b,mt r.mpr b]

theorem twentyEight : Regime f ↔ ∃! n, Fits f n := by
  classical
  constructor
  · intro h
    have v := compatible h
    obtain ⟨n,hn⟩ := classified v.1
    have t : Fits f n := by
      intro u w
      rw [norm h.1,norm h.1]
      exact sameKernel v.2 n hn _ _
    exact ⟨n,t,fun _ b => uniquePattern b t⟩
  · rintro ⟨n,t,_⟩
    have z := allowed (legitimate n).1 (legitimate n).2
    have j : ∀ u v, Future f u=Future f v ↔
        Future (tableRead (canon n)) u=Future (tableRead (canon n)) v :=
      fun u v => (t u v).trans (kernel (legitimate n).1 u v).symm
    simp only [Regime,Doubles,Escapes,OriginInterval.Pulse,Ne,j]
    exact z
theorem attained (n : Fin 28) : Regime (tableRead (canon n)) ∧ Fits (tableRead (canon n)) n :=
  ⟨allowed (legitimate n).1 (legitimate n).2,kernel (legitimate n).1⟩
end Catalog
