import FirstEvent
namespace Twin
open Sensor Coupled Seven
abbrev Registers := Q × Q
abbrev State := Z × Registers
def advance (s : S) (q : Q) :=
  match s with
  | none => q
  | some b => step7 q b
def gate (s : S) (p : Registers) := (advance s p.1,advance s p.2)
def run (f : Rule) (x : State) : State := (go x.1,gate (f x.1.1 x.1.2) x.2)
def loaded (z : Z) : State := (z,Cost.index (frame z),Cost.index (frame z))
theorem simulate (z : Z) : run emit (loaded z) = loaded (go z) := by
  have a : advance (pulse z) (Cost.index (frame z)) = Cost.index (frame (go z)) := by
    rcases law z with ⟨h,e⟩|⟨_,h,e⟩
    · rw [h,e];rfl
    · rw [h,e]
      exact (by decide +kernel : ∀ s, advance s (Cost.index none) = Cost.index s) _
  exact Prod.ext rfl (Prod.ext a a)
theorem trajectory (z : Z) (i : ℕ) : (run emit)^[i] (loaded z) = loaded (go^[i] z) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,simulate]
theorem readout (z : Z) (i : ℕ) :
    let p := ((run emit)^[i] (loaded z)).2
    Cost.corner p.1 = observe.view (observe.run^[i] z) ∧
    Cost.corner p.2 = observe.view (observe.run^[i] z.swap) := by
  rw [trajectory,(parallelView _ _).1]
  have h : ∀ s, Cost.corner (Cost.index s) = Origin.move Centers.full s := by decide +kernel
  exact ⟨h _,h _⟩
theorem passive (z : Z) (p : Registers) (i : ℕ) :
    (run off)^[i] (z,p) = (go^[i] z,p) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih];rfl
theorem once (z : Z) (m : frame z ≠ none) (p : Registers) (i : ℕ) :
    (run emit)^[i] (z,p) = (go^[i] z,p) := by
  induction i generalizing z with
  | zero => rfl
  | succ i ih =>
    obtain ⟨a,e⟩ := (law z).resolve_right (fun g => m g.2.1)
    have j : run emit (z,p) = (go z,p) := by
      change (go z,gate (pulse z) p) = _;rw [a];rfl
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply,j,ih _ (e.symm ▸ m)]
-- A single choice distinguishes collisions at both ports.
def color (q : Q) := decide (q = 0 ∨ q = 5 ∨ q = 6)
def bits (x : State) := (color x.2.1,color x.2.2)
theorem single : ∀ (b : Bool) (p q : Q), step7 p b = step7 q b → color p = color q → p = q := by
  decide +kernel
theorem projection (f : Rule) (x : State) (i : ℕ) :
    ((run f)^[i] x).1 = go^[i] x.1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    exact congrArg go ih
theorem retain (i : ℕ) : Return.solve (fun x => ((run emit)^[i] x,bits x)) id := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  induction i with
  | zero => exact fun x y h => congrArg Prod.fst h
  | succ i ih =>
    rintro ⟨z,p⟩ ⟨w,q⟩ h
    have e : (run emit)^[i+1] (z,p) = (run emit)^[i+1] (w,q) := congrArg Prod.fst h
    have t : bits (z,p) = bits (w,q) := congrArg Prod.snd h
    have a := congrArg Prod.fst e
    rw [projection,projection] at a
    have eq : z = w := reversibleGo.1.iterate _ a
    subst w
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply] at e
    change (run emit)^[i] (go z,gate (pulse z) p) =
      (run emit)^[i] (go z,gate (pulse z) q) at e
    cases c : pulse z with
    | none =>
      rw [c] at e
      have v : (go z,p) = (go z,q) := ih (go z,p) (go z,q) (Prod.ext e t)
      exact Prod.ext rfl (Prod.mk.inj v).2
    | some b =>
      have u : frame (go z) ≠ none := by
        obtain ⟨_,_,g⟩ := (law z).resolve_left (fun h => by rw [c] at h;cases h.1)
        rw [g,c];simp
      rw [c,once _ u,once _ u] at e
      have r : gate (some b) p = gate (some b) q := congrArg Prod.snd e
      exact Prod.ext rfl (Prod.ext
        (single b _ _ (congrArg Prod.fst r) (congrArg Prod.fst t))
        (single b _ _ (congrArg Prod.snd r) (congrArg Prod.snd t)))
def choice (b a : Bool) : Q := if a then (if b then 2 else 1) else 0
def witness (b : Bool) (z : Z) (p : Bool × Bool) : State := (z,choice b p.1,choice b p.2)
theorem same (f : Rule) (z : Z) (b : Bool) (e : f z.1 z.2 = some b) (p : Bool × Bool) :
    run f (witness b z p) = (go z,step7 0 b,step7 0 b) := by
  change (go z,gate (f z.1 z.2) (choice b p.1,choice b p.2)) = _
  rw [e]
  have k : ∀ b a, step7 (choice b a) b = step7 0 b := by decide +kernel
  exact Prod.ext rfl (Prod.ext (k _ _) (k _ _))
theorem recoverChoice (b : Bool) (z : Z) (p : Bool × Bool) :
    bits (witness b z p) = (!p.1,!p.2) := by
  exact (by decide +kernel : ∀ b (p : Bool × Bool),
    (color (choice b p.1),color (choice b p.2)) = (!p.1,!p.2)) b p
theorem necessity {Y : Type} [Fintype Y] (f : Rule) (z : Z) (b : Bool)
    (e : f z.1 z.2 = some b) (i : ℕ) (tag : State → Y)
    (h : Return.solve (fun x => ((run f)^[i+1] x,tag x)) id) : 4 ≤ Fintype.card Y := by
  unfold Return.solve at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  have inj : Function.Injective (tag ∘ witness b z) := by
    intro p q a
    have r := h (witness b z p) (witness b z q) (Prod.ext (by
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply,same f z b e,same f z b e]) a)
    have u := congrArg bits r
    simp only [id_eq,recoverChoice,Prod.mk.injEq] at u
    exact Prod.ext (by simpa using congrArg Bool.not u.1) (by simpa using congrArg Bool.not u.2)
  simpa using Fintype.card_le_of_injective _ inj
theorem sharp (i : ℕ) :
    Return.solve (fun x => ((run emit)^[i+1] x,bits x)) id ∧
    Fintype.card (Bool × Bool) = 4 ∧
    ∀ {Y : Type} [Fintype Y] (tag : State → Y),
      Return.solve (fun x => ((run emit)^[i+1] x,tag x)) id → 4 ≤ Fintype.card Y :=
  ⟨retain _,by simp,fun tag => necessity emit (start 0 false) false (by decide +kernel) i tag⟩
theorem reversible_iff (f : Rule) : Function.Bijective (run f) ↔ f = off := by
  constructor
  · intro j;funext x y
    cases e : f x y with
    | none => rfl
    | some b =>
      have a := j.1 ((same f (x,y) b e (false,false)).trans (same f (x,y) b e (true,true)).symm)
      have h := congrArg bits a
      rw [recoverChoice,recoverChoice] at h;contradiction
  · rintro rfl
    exact ⟨fun p q h => by
      have v := congrArg Prod.snd h
      exact Prod.ext (reversibleGo.1 (congrArg Prod.fst h)) v,
      fun p => by obtain ⟨z,e⟩ := reversibleGo.2 p.1;exact ⟨(z,p.2),Prod.ext e rfl⟩⟩
-- Includes state-dependent ports, distinct readouts and arbitrary hidden systems.
theorem blankPreimage : ∀ (s : S) (q : Q), advance s q = 0 → q = 0 ∧ s = none := by
  decide +kernel
theorem fullProduct {H : Type} (T : H → H) (inj : Function.Injective T)
    (R : H × Registers → H × Registers) (onto : Function.Surjective R)
    (left right : H × Registers → S)
    (h : ∀ w, R w = (T w.1,advance (left w) w.2.1,advance (right w) w.2.2))
    (z : H) : left (z,0,0) = none ∧ right (z,0,0) = none := by
  obtain ⟨⟨a,p,q⟩,e⟩ := onto (T z,0,0)
  rw [h] at e
  obtain ⟨j,k⟩ := Prod.mk.inj e
  obtain ⟨f,g⟩ := Prod.mk.inj k
  have za : a = z := inj j
  have l : p = 0 ∧ left (a,p,q) = none := blankPreimage _ _ f
  have r : q = 0 ∧ right (a,p,q) = none := blankPreimage _ _ g
  have lp := l.1;have rq := r.1;subst p;subst q;subst z
  exact ⟨l.2,r.2⟩
-- audit lines
#print axioms simulate
#print axioms trajectory
#print axioms readout
#print axioms passive
#print axioms once
#print axioms single
#print axioms projection
#print axioms retain
#print axioms same
#print axioms recoverChoice
#print axioms necessity
#print axioms sharp
#print axioms reversible_iff
#print axioms blankPreimage
#print axioms fullProduct
