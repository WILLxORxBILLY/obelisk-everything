import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Erasure
variable {V X Y A M : Type}
def Recovers (r : X → Y) (q : X → A) :=
  ∃ d : {v // ∃ x, r x = v} → A, ∀ x, d ⟨r x,x,rfl⟩ = q x

abbrev Rel (V : Type) := V → V → Prop
def Graph (D : Rel V) := (∀ i, ¬D i i) ∧ (∀ i j, D i j → D j i)
def Miss (D : Rel V) (i : V) := ∃ j, i ≠ j ∧ ¬D i j
def fire (D : Rel V) (i j : V) := D i j ∧ Miss D i ∧ Miss D j
def nextG (D : Rel V) (i j : V) := D i j ∧ ¬(Miss D i ∧ Miss D j)

theorem legal (D : Rel V) (g : Graph D) : Graph (nextG D) := by
  refine ⟨fun i e => g.1 i e.1,?_⟩
  exact fun i j e => ⟨g.2 i j e.1,fun h => e.2 ⟨h.2,h.1⟩⟩

theorem spends (D : Rel V) (i j : V) :
    (nextG D i j → D i j) ∧ (fire D i j ↔ D i j ∧ ¬nextG D i j) := by
  refine ⟨fun e => e.1,fun e => ⟨e.1,fun n => n.2 e.2⟩,?_⟩
  exact fun e => ⟨e.1, Classical.byContradiction (fun n => e.2 ⟨e.1,n⟩)⟩

theorem support (D : Rel V) (i : V) : Miss (nextG D) i ↔ Miss D i := by
  constructor
  · rintro ⟨j,ne,h⟩
    exact Classical.byContradiction fun n => h ⟨Classical.byContradiction
      (fun a => n ⟨j,ne,a⟩),fun m => n m.1⟩
  · rintro ⟨j,ne,h⟩
    exact ⟨j,ne,fun p => h p.1⟩

theorem settled (D : Rel V) : nextG (nextG D) = nextG D := by
  funext i j
  apply propext
  exact ⟨fun e => e.1,fun e => ⟨e,fun h => e.2
    ⟨(support D i).mp h.1,(support D j).mp h.2⟩⟩⟩

theorem normal (D : Rel V) (g : Graph D) (i j : V) :
    nextG D i j ↔ i ≠ j ∧ ¬(Miss D i ∧ Miss D j) := by
  constructor
  · exact fun e => ⟨fun eq => g.1 j (eq ▸ e.1),e.2⟩
  · rintro ⟨ne,no⟩
    exact ⟨Classical.byContradiction (fun h => no
      ⟨⟨j,ne,h⟩,⟨i,ne.symm,fun e => h (g.2 _ _ e)⟩⟩),no⟩

theorem sameOutput (D E : Rel V) (g : Graph D) (h : Graph E) :
    nextG D = nextG E ↔ Miss D = Miss E := by
  constructor
  · intro e
    funext i
    exact propext (((support D i).symm.trans (by rw [e])).trans (support E i))
  · intro e
    funext i j
    apply propext
    rw [normal D g,normal E h,e]

theorem anonymous (D : Rel V) (p : V → V) (inj : Function.Injective p)
    (onto : Function.Surjective p) (i j : V) :
    nextG (fun a b => D (p a) (p b)) i j ↔ nextG D (p i) (p j) := by
  have eq : ∀ a, Miss (fun c d => D (p c) (p d)) a ↔ Miss D (p a) := by
    intro a
    constructor
    · rintro ⟨b,ne,h⟩
      exact ⟨p b,fun e => ne (inj e),h⟩
    · rintro ⟨b,ne,h⟩
      obtain ⟨z,rfl⟩ := onto b
      exact ⟨z,fun e => ne (congrArg p e),h⟩
  simp only [nextG,eq]

-- Five positions. 0 is a universal neighbour in the chosen inputs.
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 800000
abbrev Site := Fin 5
def edge (i j a b : Site) := (i = a ∧ j = b) ∨ (i = b ∧ j = a)
def star (i j : Site) := i ≠ j ∧ (i = 0 ∨ j = 0)
def start (b : Bool) (i j : Site) :=
  star i j ∨ edge i j 1 2 ∨ (b = true ∧ edge i j 1 3) ∨ (b = false ∧ edge i j 3 4)
def leaf (D : Rel Site) := ∃ i, ∀ j, D i j → ¬ Miss D j

theorem examples (b : Bool) : Graph (start b) ∧ nextG (start b) = star ∧
    fire (start b) 1 2 ∧ (leaf (start b) ↔ b = true) := by
  have g : ∀ z, Graph (start z) := by unfold Graph start star edge; decide
  have n : ∀ z i j, nextG (start z) i j ↔ star i j := by
    unfold nextG Miss start star edge
    decide
  refine ⟨g b,funext (fun i => funext (fun j => propext (n b i j))),?_⟩
  cases b <;> unfold fire leaf Miss start star edge <;> decide

theorem liveResult : Graph star ∧ (∀ j, j ≠ 0 → star j 0) ∧ nextG star = star := by
  refine ⟨?_,fun _ h => ⟨h,.inr rfl⟩,?_⟩
  · exact (examples false).2.1 ▸ legal _ (examples false).1
  · have h := settled (start false)
    rw [(examples false).2.1] at h
    exact h

theorem contrast : fire (start false) 3 4 ∧ ¬ start true 3 4 ∧
    fire (start true) 1 3 ∧ ¬ start false 1 3 := by
  unfold fire Miss start star edge
  decide

theorem noFuture (test : Rel Site → X) :
    test (nextG (start false)) = test (nextG (start true)) := by
  rw [(examples false).2.1,(examples true).2.1]

theorem lost (test : Rel Site → X) :
    ¬ Recovers (fun b => test (nextG (start b))) (fun b => leaf (start b)) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have a := h false true (noFuture test)
  have e := (examples true).2.2.2.mpr rfl
  exact Bool.false_ne_true ((examples false).2.2.2.mp (a.symm ▸ e))

theorem repair (tag : Bool → M) :
    Recovers (fun b => (nextG (start b),tag b)) (fun b => leaf (start b)) ↔
    tag false ≠ tag true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have a := h false true (Prod.ext (noFuture id) eq)
    have e := (examples true).2.2.2.mpr rfl
    exact Bool.false_ne_true ((examples false).2.2.2.mp (a.symm ▸ e))
  · intro h b c e
    have a : tag b = tag c := congrArg Prod.snd e
    cases b <;> cases c
    · rfl
    · exact False.elim (h a)
    · exact False.elim (h a.symm)
    · rfl

theorem oneBit : Recovers (fun b => (nextG (start b),b)) (fun b => leaf (start b)) :=
  (repair id).mpr (by decide)

-- Target-specific retention, including the case of a hidden physical register.
theorem traceIff (f : X → Y) (mem : X → M) (q : X → A) :
    Recovers (fun x => (f x,mem x)) q ↔
    ∀ x y, f x = f y → q x ≠ q y → mem x ≠ mem y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y e d t => d (h x y (Prod.ext e t))
  · intro h x y e
    exact Classical.byContradiction fun n => h x y (congrArg Prod.fst e) n (congrArg Prod.snd e)

theorem allHistory (f : X → Y) (mem : X → M) :
    Recovers (fun x => (f x,mem x)) id ↔ Function.Injective (fun x => (f x,mem x)) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  rfl

-- Missing pairs as probes. Any further set of absent pairs may be supplied.
open ObeliskSearch
theorem futureMinimum {P I : Type} {E : I → P → Prop} (irr : Irredundant E)
    (r : (P → Prop) → M) :
    Recovers r (fun s u => Success E (Join s u)) ↔
      ∀ s t, r s = r t → ∀ i, Hit (E i) s ↔ Hit (E i) t := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    exact (memory_iff irr s t).mp (fun u => Iff.of_eq (congrFun (h s t e) u))
  · intro h s t e
    exact funext fun u => propext ((memory_iff irr s t).mpr (h s t e) u)

def touches (i : Site) (p : Site × Site) :=
  p.1 ≠ p.2 ∧ (i = p.1 ∨ i = p.2)
theorem incidence : Irredundant touches := by
  have h : ∀ i j : Site, i ≠ j → ∃ k : Site, j ≠ k ∧ i ≠ k := by decide
  intro i j ne
  obtain ⟨k,a,b⟩ := h i j ne
  exact ⟨(j,k),⟨a,.inl rfl⟩,fun m => m.2.elim ne b⟩

theorem futureAttains :
    Recovers (fun s i => Hit (touches i) s) (fun s u => Success touches (Join s u)) := by
  apply (futureMinimum incidence _).mpr
  exact fun _ _ e i => Iff.of_eq (congrFun e i)

-- Reversible simulation of a collapsed fibre. The label none is the fixed result.
def ticks (u : X → X) (x : X) : Nat → X
  | 0 => x
  | n+1 => u (ticks u x n)

theorem compose (u : X → X) (x : X) (n k : Nat) :
    ticks u x (n+k) = ticks u (ticks u x n) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.add_succ,ticks,ih,ticks]

theorem cancelTime {u : X → X} (inj : Function.Injective u)
    (n : Nat) : Function.Injective (fun x => ticks u x n) := by
  induction n with
  | zero => exact fun _ _ h => h
  | succ n ih => exact fun x y e => ih (inj e)

def origin (p : Option (A × Fin T)) : Option A := p.map Prod.fst
def age {T : Nat} (p : Option (A × Fin T)) : Nat :=
  match p with
  | none => T
  | some (_,k) => k.val+1

theorem ageBound {T : Nat} (p : Option (A × Fin T)) : age p ≤ T := by
  cases p with
  | none => exact Nat.le_refl _
  | some pair => exact pair.2.isLt

theorem ageCode {T : Nat} {p q : Option (A × Fin T)}
    (a : age p = age q) (b : origin p = origin q) : p = q := by
  cases p with
  | none => cases q <;> first | rfl | contradiction
  | some p =>
    cases q with
    | none => contradiction
    | some q =>
      have f : p.1 = q.1 := Option.some.inj b
      have s : p.2 = q.2 := Fin.ext (Nat.succ.inj a)
      exact congrArg some (Prod.ext f s)

def address (u : X → X) (clean : Option A → X) {T : Nat}
    (p : Option (A × Fin T)) := ticks u (clean (origin p)) (age p)

theorem timeOrder (u : X → X) (inj : Function.Injective u)
    (vis : X → Option A) (clean : Option A → X) (startOK : ∀ a, vis (clean a) = a)
    (T : Nat) (hold : ∀ a t, 0 < t → t ≤ T → vis (ticks u (clean a) t) = none)
    (p q : Option (A × Fin T)) (e : address u clean p = address u clean q) :
    age q ≤ age p := by
  apply Classical.byContradiction
  intro no
  have hi := ageBound q
  have less : age p < age q := by omega
  let d := age q - age p
  have add : age q = d + age p := by unfold d; omega
  unfold address at e
  rw [add,compose] at e
  have k : clean (origin p) = ticks u (clean (origin q)) d :=
    cancelTime inj (age p) e
  have z : origin p = none := (startOK _).symm.trans
    ((congrArg vis k).trans (hold _ d (by unfold d; omega) (by unfold d; omega)))
  cases p with
  | none => change T < age q at less; omega
  | some _ => contradiction

theorem timePrice (u : X → X) (inj : Function.Injective u)
    (vis : X → Option A) (mem : X → M)
    (whole : Function.Injective (fun x => (vis x,mem x)))
    (clean : Option A → X) (startOK : ∀ a, vis (clean a) = a)
    (T : Nat) (hold : ∀ a t, 0 < t → t ≤ T → vis (ticks u (clean a) t) = none) :
    Function.Injective (fun p : Option (A × Fin T) => mem (address u clean p)) := by
  have zero : ∀ p : Option (A × Fin T), vis (address u clean p) = none := by
    intro p
    cases p with
    | none =>
      cases T with
      | zero => exact startOK none
      | succ n => exact hold none (n+1) (by omega) (by omega)
    | some v => exact hold (some v.1) (v.2.val+1) (by omega) v.2.isLt
  intro p q equal
  have e : address u clean p = address u clean q :=
    whole (Prod.ext ((zero p).trans (zero q).symm) equal)
  have t := Nat.le_antisymm (timeOrder u inj vis clean startOK T hold q p e.symm)
    (timeOrder u inj vis clean startOK T hold p q e)
  apply ageCode t
  unfold address at e
  rw [t] at e
  exact (startOK _).symm.trans ((congrArg vis (cancelTime inj (age q) e)).trans (startOK _))

theorem timeRecovery (u : X → X) (inj : Function.Injective u)
    (vis : X → Option A) (mem : X → M)
    (whole : Function.Injective (fun x => (vis x,mem x)))
    (clean : Option A → X) (startOK : ∀ a, vis (clean a) = a)
    (T : Nat) (hold : ∀ a t, 0 < t → t ≤ T → vis (ticks u (clean a) t) = none) :
    Recovers (fun p : Option (A × Fin T) => mem (address u clean p)) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact timePrice u inj vis mem whole clean startOK T hold

-- One cycle per changing input. The constant output has its own fixed point.
abbrev Lane (A : Type) (T : Nat) := Option (A × Fin (T+1))
def forward {T : Nat} (i : Fin (T+1)) : Fin (T+1) :=
  if h : i.val < T then ⟨i.val+1,by omega⟩ else ⟨0,by omega⟩
def spin {T : Nat} (x : Lane A T) : Lane A T :=
  x.map (fun p => (p.1,forward p.2))
def prep (T : Nat) (a : Option A) : Lane A T := a.map (fun b => (b,⟨0,by omega⟩))
def screen {T : Nat} (x : Lane A T) : Option A :=
  match x with
  | none => none
  | some (a,k) => if k.val = 0 then some a else none
def stash {T : Nat} (x : Lane A T) : Option (A × Fin T) :=
  match x with
  | none => none
  | some (a,k) => if h : k.val = 0 then none else some (a,⟨k.val-1,by omega⟩)

theorem spinInjective (T : Nat) : Function.Injective (spin (A:=A) (T:=T)) := by
  intro x y h
  cases x with
  | none => cases y <;> first | rfl | contradiction
  | some x =>
    cases y with
    | none => contradiction
    | some y =>
      have p : (x.1,forward x.2) = (y.1,forward y.2) := Option.some.inj h
      have e : forward x.2 = forward y.2 := congrArg Prod.snd p
      have f := congrArg Prod.fst p
      refine congrArg some (Prod.ext f (Fin.ext ?_))
      have k := congrArg Fin.val e
      unfold forward at k
      split at k <;> split at k <;> simp only at k <;> omega

theorem spinOnto (T : Nat) : Function.Surjective (spin (A:=A) (T:=T)) := by
  rintro (_|⟨a,k⟩)
  · exact ⟨none,rfl⟩
  by_cases e : k.val = 0
  · refine ⟨some (a,⟨T,by omega⟩),?_⟩
    have p : forward (T:=T) ⟨T,by omega⟩ = k := by
      apply Fin.ext
      simp [forward,e]
    simp [spin,p]
  · let j : Fin (T+1) := ⟨k.val-1,by omega⟩
    refine ⟨some (a,j),?_⟩
    have p : forward j = k := by
      apply Fin.ext
      have t : j.val < T := by unfold j; simp only; omega
      simp only [forward,dite_eq_left t]
      unfold j
      simp only
      omega
    simp [spin,p]

theorem spinState (T : Nat) : Function.Injective (fun x : Lane A T => (screen x,stash x)) := by
  let decode : Option A × Option (A × Fin T) → Lane A T := fun p =>
    match p.2 with
    | none => prep T p.1
    | some (a,k) => some (a,⟨k.val+1,by omega⟩)
  have inverse : ∀ x, decode (screen x,stash x) = x := by
    rintro (_|⟨a,k⟩)
    · rfl
    by_cases h : k.val = 0
    · have p : k = ⟨0,by omega⟩ := Fin.ext h
      rw [p]
      rfl
    · simp [decode,screen,stash,h]
      apply Fin.ext
      simp only
      omega
  intro x y e
  exact (inverse x).symm.trans ((congrArg decode e).trans (inverse y))

theorem spinClean (T : Nat) (a : Option A) :
    screen (prep T a) = a ∧ stash (prep T a) = none := by
  cases a <;> exact ⟨rfl,rfl⟩

theorem spinHold (T : Nat) (a : Option A) (t : Nat) (p : 0 < t) (h : t ≤ T) :
    screen (ticks spin (prep T a) t) = none := by
  cases a with
  | none =>
    have e : ∀ n, ticks spin (prep T (none : Option A)) n = none := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih => rw [ticks,ih];rfl
    rw [e]; rfl
  | some a =>
    have e : ∀ n, ∀ h : n ≤ T, ticks spin (prep T (some a)) n =
        some (a,⟨n,by omega⟩) := by
      intro n
      induction n with
      | zero => intro; rfl
      | succ n ih =>
        intro b
        rw [ticks,ih (by omega)]
        simp [spin,forward,show n < T by omega]
    rw [e t h]
    simp [screen, Nat.ne_of_gt p]

-- In a charge-value model, equal peers cannot be separated by an anonymous deterministic rule.
def swapAt [DecidableEq V] (i j v : V) := if v = i then j else if v = j then i else v

theorem peers [DecidableEq V] (F : (V → X) → (V → X))
    (anon : ∀ x i j, F (x ∘ swapAt i j) = (F x) ∘ swapAt i j)
    (x : V → X) (i j : V) (e : x i = x j) : F x i = F x j := by
  have same : x ∘ swapAt i j = x := by
    funext v
    by_cases h : v = i
    · subst v; simp [swapAt,e]
    · by_cases k : v = j
      · subst v; simp [swapAt,h,e]
      · simp [swapAt,h,k]
  have r := anon x i j
  rw [same] at r
  simpa [swapAt] using congrFun r i

theorem twoValues [DecidableEq V] (F : (V → Bool) → (V → Bool))
    (anon : ∀ x i j, F (x ∘ swapAt i j) = (F x) ∘ swapAt i j)
    (x : V → Bool) (live : ∃ i j, F x i ≠ F x j) :
    ∀ u v, F x u = F x v ↔ x u = x v := by
  have h := peers F anon x
  intro u v
  refine ⟨?_,h u v⟩
  intro e
  apply Classical.byContradiction
  intro ne
  have cover : ∀ k, F x k = F x v := by
    intro k
    have casesB : x k = x u ∨ x k = x v := by
      exact (show ∀ a b c : Bool, a ≠ b → c = a ∨ c = b by decide) _ _ _ ne
    exact casesB.elim (fun k' => (h _ _ k').trans e) (h _ _)
  obtain ⟨i,j,d⟩ := live
  exact d ((cover i).trans (cover j).symm)

-- An explicit population with genuine value inequality. Classes are tested by equality alone.
abbrev Seven := Fin 7
abbrev Colour := Fin 4
def pop (x : Seven → Colour) (i : Seven) :=
  ((List.finRange 7).filter (fun k => x k == x i)).length
def gather (x : Seven → Colour) (i : Seven) : Colour :=
  if pop x i = 1 then
    let donors := (List.finRange 7).filter fun j =>
      (List.finRange 7).all fun k => (x k == x j) || decide (pop x k < pop x j)
    match donors with
    | j::_ => x j
    | [] => x i
  else x i

def sevenStart (b : Bool) (i : Seven) : Colour :=
  if i.val < 3 then 0 else if i.val = 3 then (if b then 3 else 0) else
  if i.val < 6 then 1 else 2
def sevenEnd (i : Seven) : Colour := if i.val = 4 ∨ i.val = 5 then 1 else 0

theorem sevenMerge (b : Bool) : gather (sevenStart b) = sevenEnd := by
  funext i
  exact (show ∀ z j, gather (sevenStart z) j = sevenEnd j by decide) b i

theorem sevenLive : gather sevenEnd = sevenEnd ∧ sevenEnd 0 ≠ sevenEnd 4 ∧
    (∀ b, sevenStart b 6 ≠ sevenStart b 0) ∧
    (sevenStart false 3 = sevenStart false 0) ∧
    (sevenStart true 3 ≠ sevenStart true 0) := by
  refine ⟨funext ?_,by decide⟩
  decide

theorem sevenRepair (tag : Bool → M) :
    Recovers (fun b => (gather (sevenStart b),tag b))
      (fun b => sevenStart b 3 = sevenStart b 0) ↔ tag false ≠ tag true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have k := h false true (Prod.ext ((sevenMerge false).trans (sevenMerge true).symm) e)
    exact sevenLive.2.2.2.2 (k ▸ sevenLive.2.2.2.1)
  · intro h x y e
    have p : tag x = tag y := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact False.elim (h p)
    · exact False.elim (h p.symm)
    · rfl

-- Orthogonality version. Only perfect distinction and forward preservation are needed.
theorem carry (u : X → X) (apart : X → X → Prop)
    (keep : ∀ x y, apart x y → apart (u x) (u y))
    (x y : X) (h : apart x y) (n : Nat) : apart (ticks u x n) (ticks u y n) := by
  induction n with
  | zero => exact h
  | succ _ ih => exact keep _ _ ih

theorem orderedSeparation (u : X → X) (vis : X → Option A)
    (clean : Option A → X) (startOK : ∀ a, vis (clean a) = a)
    (apart : X → X → Prop) (sees : ∀ x y, vis x ≠ vis y → apart x y)
    (keep : ∀ x y, apart x y → apart (u x) (u y))
    (T : Nat) (hold : ∀ a t, 0 < t → t ≤ T → vis (ticks u (clean a) t) = none)
    (p q : Option (A × Fin T)) (ne : p ≠ q) (le : age p ≤ age q) :
    apart (address u clean p) (address u clean q) := by
  unfold address
  by_cases eq : age p = age q
  · rw [eq]
    apply carry u apart keep
    apply sees
    rw [startOK,startOK]
    exact fun e => ne (ageCode eq e)
  · let d := age q - age p
    have add : age q = d + age p := by unfold d; omega
    rw [add,compose]
    apply carry u apart keep
    apply sees
    have h := ageBound q
    rw [startOK,hold _ d (by unfold d; omega) (by unfold d; omega)]
    cases p with
    | none => change T ≤ age q at le; change T ≠ age q at eq; omega
    | some _ => intro k; contradiction

theorem orthogonalRecord (u : X → X) (vis : X → Option A)
    (clean : Option A → X) (startOK : ∀ a, vis (clean a) = a)
    (apart : X → X → Prop) (sym : ∀ x y, apart x y → apart y x)
    (sees : ∀ x y, vis x ≠ vis y → apart x y)
    (keep : ∀ x y, apart x y → apart (u x) (u y))
    (T : Nat) (hold : ∀ a t, 0 < t → t ≤ T → vis (ticks u (clean a) t) = none)
    (p q : Option (A × Fin T)) (ne : p ≠ q) :
    apart (address u clean p) (address u clean q) := by
  have k := orderedSeparation u vis clean startOK apart sees keep T hold
  rcases Nat.le_total (age p) (age q) with h|h
  · exact k p q ne h
  · exact sym _ _ (k q p ne.symm h)

theorem realized (T : Nat) (p q : Option (A × Fin T)) (ne : p ≠ q) :
    address spin (prep T) p ≠ address spin (prep T) q :=
  orthogonalRecord spin screen (prep T) (fun a => (spinClean T a).1)
    (fun x y => x ≠ y) (fun _ _ e => e.symm)
    (fun _ _ e f => e (congrArg screen f))
    (fun _ _ e f => e (spinInjective T f)) T (spinHold T) p q ne

-- Global reversibility is stronger than needed. It suffices to preserve
-- the distinction between one active state and its own immediate successor.
theorem activeForever (u : X → X)
    (separate : ∀ x, x ≠ u x → u x ≠ u (u x)) (x : X) (active : x ≠ u x) (n : Nat) :
    ticks u x n ≠ ticks u x (n+1) := by
  induction n with
  | zero => exact active
  | succ n ih => exact separate _ ih

theorem noRest (u : X → X) (inj : Function.Injective u)
    (vis : X → Y) (mem : X → M) (whole : Function.Injective (fun x => (vis x,mem x)))
    (x : X) (active : vis x ≠ vis (u x)) (n : Nat)
    (fixed : vis (ticks u x n) = vis (ticks u x (n+1))) :
    mem (ticks u x n) ≠ mem (ticks u x (n+1)) := by
  apply (traceIff vis mem id).mp ((allHistory vis mem).mpr whole) _ _ fixed
  exact activeForever u (fun _ a e => a (inj e)) x
    (fun e => active (congrArg vis e)) n

theorem noRepeat (u : X → X) (inj : Function.Injective u)
    (vis : X → Y) (mem : X → M) (whole : Function.Injective (fun x => (vis x,mem x)))
    (x : X) (y : Y) (active : vis x ≠ y) (held : ∀ n, 0 < n → vis (ticks u x n) = y)
    (s t : Nat) (pos : 0 < s) (lt : s < t) :
    mem (ticks u x s) ≠ mem (ticks u x t) := by
  intro h
  have eq : ticks u x s = ticks u x t :=
    whole (Prod.ext ((held s pos).trans (held t (by omega)).symm) h)
  have e : ticks u x t = ticks u (ticks u x (t-s)) s := by
    rw [← compose, Nat.sub_add_cancel (by omega : s ≤ t)]
  have r : x = ticks u x (t-s) := cancelTime inj s (eq.trans e)
  exact active ((congrArg vis r).trans (held _ (by omega)))

end Erasure

-- Reports
#print axioms Erasure.legal
#print axioms Erasure.spends
#print axioms Erasure.support
#print axioms Erasure.settled
#print axioms Erasure.normal
#print axioms Erasure.sameOutput
#print axioms Erasure.anonymous
#print axioms Erasure.examples
#print axioms Erasure.liveResult
#print axioms Erasure.contrast
#print axioms Erasure.noFuture
#print axioms Erasure.lost
#print axioms Erasure.repair
#print axioms Erasure.oneBit
#print axioms Erasure.traceIff
#print axioms Erasure.allHistory
#print axioms Erasure.futureMinimum
#print axioms Erasure.incidence
#print axioms Erasure.futureAttains
#print axioms Erasure.compose
#print axioms Erasure.cancelTime
#print axioms Erasure.ageBound
#print axioms Erasure.ageCode
#print axioms Erasure.timeOrder
#print axioms Erasure.timePrice
#print axioms Erasure.timeRecovery
#print axioms Erasure.spinInjective
#print axioms Erasure.spinOnto
#print axioms Erasure.spinState
#print axioms Erasure.spinClean
#print axioms Erasure.spinHold
#print axioms Erasure.peers
#print axioms Erasure.twoValues
#print axioms Erasure.sevenMerge
#print axioms Erasure.sevenLive
#print axioms Erasure.sevenRepair
#print axioms Erasure.carry
#print axioms Erasure.orderedSeparation
#print axioms Erasure.orthogonalRecord
#print axioms Erasure.realized
#print axioms Erasure.activeForever
#print axioms Erasure.noRest
#print axioms Erasure.noRepeat
