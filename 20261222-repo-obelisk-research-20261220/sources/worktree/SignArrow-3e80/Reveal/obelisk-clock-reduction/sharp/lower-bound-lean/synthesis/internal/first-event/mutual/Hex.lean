import FirstEvent
namespace Hex
open Coupled Sensor Line Centers Encounter
-- The shared coordinate and the latch can both be defined with words in the two matchings.
def rel (z : Z) (t : ℤ) := opposite z ∧ total z = t
theorem relative (z : Z) (t : ℤ) :
    rel z t ↔ roll^[t.toNat] (pair false z.1) = roll^[(-t).toNat] z.2 := by
  rw [orbit,orbit]
  rcases z with ⟨⟨m,a⟩,q,b⟩
  cases a <;> cases b <;> simp [rel,opposite,total,pair] <;> omega
theorem transport (u : X → X) (hu : sym u) (z : Z) (t : ℤ) :
    rel (u z.1,u z.2) t ↔ rel z t := by
  have e (i : ℕ) (x : X) : u (roll^[i] x) = roll^[i] (u x) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',← ih]
      simp only [roll,hu.2]
  rw [relative,relative]
  simp only [← hu.2,← e,hu.1.1.eq_iff]
theorem intrinsic (u : X → X) (hu : sym u) (z : Z) :
    go (u z.1,u z.2) = (u (go z).1,u (go z).2) ∧
    pulse (u z.1,u z.2) = pulse z ∧ frame (u z.1,u z.2) = frame z := by
  have opp : opposite (u z.1,u z.2) ↔ opposite z :=
    ⟨fun h => ((transport u hu z _).mp ⟨h,rfl⟩).1,fun h => ((transport u hu z _).mpr ⟨h,rfl⟩).1⟩
  have g (y : Z) (b : Bool) :
      joint b (u y.1,u y.2) = (u (joint b y).1,u (joint b y).2) := by
    have h : opposite (u y.1,u y.2) ↔ opposite y :=
      ⟨fun h => ((transport u hu y _).mp ⟨h,rfl⟩).1,fun h => ((transport u hu y _).mpr ⟨h,rfl⟩).1⟩
    have a : mode b (u y.1,u y.2) = mode b y := by
      have v : (u y.1).2 = (u y.2).2 ↔ y.1.2 = y.2.2 := not_iff_not.mp h
      simp only [mode,v]
    simp only [joint,a,hu.2]
  refine ⟨by unfold go;rw [g,g], ready.natural _ hu _ _,?_⟩
  by_cases s : opposite z
  · have t := ((transport u hu z _).mpr ⟨s,rfl⟩).2
    simp only [frame,opp,t]
  · simp [frame,opp,s]
theorem past (z : Z) (b : Bool) :
    frame z = some b ↔ ∃ i : ℕ, z.2 = roll^[2*(i+1)] (pair b z.1) := by
  have eq (i : ℕ) : z.2 = roll^[2*(i+1)] (pair b z.1) ↔
      opposite z ∧ total z = value b + 2*((i:ℤ)+1) := by
    rw [orbit]
    rcases z with ⟨⟨m,c⟩,q,d⟩
    cases c <;> cases d <;> simp [pair,total,opposite,value] <;> omega
  simp only [eq,frame]
  constructor
  · split
    · rename_i h;intro e
      refine ⟨(total z/2-1).toNat,h.1,?_⟩
      cases b <;> simp [value] at e ⊢ <;> omega
    · simp
  · rintro ⟨i,h,t⟩
    cases b <;> simp [h,t,value]
-- Conditional compulsion for every device with the stipulated interfaces.
theorem forced (M : Origin.Device Z) (f : Rule) (h : Valid f)
    (r : M.run = go) (s : ∀ z, M.send z = f z.1 z.2)
    (live : ∃ z, M.view (M.run z) ≠ M.view z) (k : ℕ) (b : Bool)
    (startBlank : M.view (start k b) = full) :
    Event.writes M (start k b) k ∧
    ∀ i, M.view (M.run^[i] (start k b)) = observe.view (observe.run^[i] (start k b)) := by
  obtain ⟨z,a⟩ := live
  have fE : f = emit := by
    apply compelled f h
    refine ⟨z.1,z.2,?_⟩
    intro e;rw [M.record,s,e] at a;exact a rfl
  have p (i : ℕ) : M.send (M.run^[i] (start k b)) = observe.send (observe.run^[i] (start k b)) := by
    rw [s,fE,r];rfl
  have d (i : ℕ) : M.view (M.run^[i] (start k b)) = observe.view (observe.run^[i] (start k b)) := by
    induction i with
    | zero =>
      rw [history,ite_eq_left (by omega)];exact startBlank
    | succ i ih =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',M.record,observe.record,ih,p]
  have bothW := (both k b).1
  exact ⟨⟨(d k).trans bothW.1,fun e => bothW.2 ((p _).symm.trans e)⟩,d⟩
theorem finiteClosed {Y : Type} [Fintype Y] (M : Origin.Device Y)
    (r : Function.Bijective M.run) (z : Y) (i : ℕ) : ¬ Event.writes M z i :=
  fun h => h.2 (Origin.noStart M r _ h.1)
abbrev V := Fin 6
def F (b : Bool) := (Return.pairing b).mate
theorem six (x y : V) :
    (∃ n b, meets F x y n b) ↔ x.val%2 ≠ y.val%2 := by
  have a : ∀ i : V, (turn F i).val%2 = i.val%2 := by decide +kernel
  have g : ∀ (b : Bool) (i : V), (F b i).val%2 ≠ i.val%2 := by decide +kernel
  have t (n : ℕ) (i : V) : ((turn F)^[n] i).val%2 = i.val%2 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply',a,ih]
  constructor
  · rintro ⟨n,b,h⟩
    have j := g b ((turn F)^[n] x)
    unfold meets at h
    rw [← h,t,t] at j
    exact Ne.symm j
  · intro ne
    obtain ⟨n,b,e⟩ := (hexagon.1 x y).mpr ne
    exact ⟨n.val,b,e⟩
-- Even giving one party its entire microscopic motion does not reveal the contact.
def localMotion (z : Z) (i : ℕ) := (go^[i] z).1
def examples : S → Z
  | none => start 1 false
  | some b => start 0 b
lemma examples_same (s : S) : localMotion (examples s) = (fun i : ℕ => ((i:ℤ),false)) ∧
    pulse (examples s) = s := by
  have fact (k : ℕ) (b : Bool) : localMotion (start k b) = (fun i : ℕ => ((i:ℤ),false)) := by
    funext i;unfold localMotion;rw [path]
  cases s with
  | none => exact ⟨fact 1 false,pulseTime 1 0 false⟩
  | some b => exact ⟨fact 0 b,pulseTime 0 0 b⟩
theorem referenceCost {Y : Type} (tag : Z → Y)
    (h : Return.solve (fun z => (localMotion z,tag z)) pulse) :
    Function.Injective (tag ∘ examples) := by
  unfold Return.solve at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  intro a b e
  have v := h (examples a) (examples b)
    (Prod.ext ((examples_same a).1.trans (examples_same b).1.symm) e)
  rwa [(examples_same a).2,(examples_same b).2] at v
theorem ternary : Fintype.card S = 3 ∧
    Return.solve (fun z => (localMotion z,pulse z)) pulse ∧
    ∀ tag : Z → Bool, ¬ Return.solve (fun z => (localMotion z,tag z)) pulse := by
  refine ⟨by simp [S,Origin.Signal],?_,?_⟩
  · unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
    intro z w h;exact congrArg Prod.snd h
  · intro tag h
    have c := Fintype.card_le_of_injective _ (referenceCost tag h)
    simp [S,Origin.Signal] at c
-- A change from blank needs either loss of global invertibility or infinitely many states.
theorem noFinitePair (M P : Origin.Device (Seven.Q × Seven.Q))
    (same : P.run = M.run) (rev : Function.Bijective M.run)
    (z : Seven.Q × Seven.Q) (i : ℕ) :
    ¬ (Event.writes M z i ∨ Event.writes P z i) :=
  not_or.mpr ⟨finiteClosed M rev z i,finiteClosed P (same.symm ▸ rev) z i⟩
-- audit lines
#print axioms relative
#print axioms transport
#print axioms intrinsic
#print axioms past
#print axioms forced
#print axioms finiteClosed
#print axioms six
#print axioms examples_same
#print axioms referenceCost
#print axioms ternary
#print axioms noFinitePair
