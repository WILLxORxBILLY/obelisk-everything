import Chain
namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4400000
set_option maxRecDepth 16000

def both (w : W) := (C w,origin false w,origin true w)
def summary (i : I) := (C (rep i),bit false i,bit true i)

theorem productRep (w : W) : C w=C (rep (idx w)) :=
  BoundaryFoundation.now (CommonOnly.normal (triangle.mp instance8).1 w)
theorem foldBoth (w : W) : both w=summary (idx w) :=
  Prod.ext (productRep w) rfl

def number (i : I) : Fin 16 :=
  if i.val=16 then 13 else if i.val=13 then 8 else ⟨i.val%16,Nat.mod_lt _ (by decide)⟩
def lift16 (i : Fin 16) : W := rep (if i.val=13 then 16 else ⟨i.val,by omega⟩)
def code16 (w : W) := number (idx w)

theorem couple (u v : W) :
    Future both u=Future both v ↔ code16 u=code16 v := by
  have k : ∀ i j : I, summary i=summary j ↔ number i=number j := by decide +kernel
  have t : ∀ i j : I, number i=number j →
      ∀ b : Bool, number (action i b)=number (action j b) := by decide +kernel
  constructor
  · intro e
    have p := BoundaryFoundation.now e
    rw [foldBoth,foldBoth] at p
    exact (k _ _).mp p
  · intro e
    have d (w : W) : code16 (u++w)=code16 (v++w) := by
      induction w using List.reverseRecOn with
      | nil => simpa only [List.append_nil] using e
      | append_singleton w b ih =>
        rw [← List.append_assoc,← List.append_assoc,code16,code16,CommonOnly.splits (u++w) [b],CommonOnly.splits (v++w) [b]]
        exact t _ _ ih b
    funext w
    change both (u++w)=both (v++w)
    rw [foldBoth,foldBoth]
    exact (k _ _).mpr (d w)

theorem sixteen :
    Reads code16 (Future both) ∧
    ∀ {Y : Type} (g : W → Y), Reads g (Future both) → Function.Injective (g ∘ lift16) := by
  have a : ∀ i : Fin 16, code16 (lift16 i)=i := by decide +kernel
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun u v => (couple _ _).mpr
  · intro Y g h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    intro i j e
    exact (a i).symm.trans (((couple _ _).mp (h _ _ e)).trans (a j))

def tri (w : W) : Fin 3 :=
  if origin false w = false then 0 else if origin true w = false then 1 else 2
def sample (i : Fin 3) : W := if i=0 then A else if i=1 then BAB else [false,false,false,false,false]

theorem three :
    Reads (fun w => (C w,tri w)) (Future both) ∧
    ∀ {Y : Type} (g : W → Y), Reads (fun w => (C w,g w)) (Future both) →
      Function.Injective (g ∘ sample) := by
  have k : ∀ i j : I, C (rep i)=C (rep j) →
      (if bit false i=false then (0 : Fin 3) else if bit true i=false then 1 else 2)=
      (if bit false j=false then (0 : Fin 3) else if bit true j=false then 1 else 2) →
      number i=number j := by decide +kernel
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v e
    have m := Prod.mk.inj e
    exact (couple u v).mpr (k _ _ ((productRep u).symm.trans (m.1.trans (productRep v))) m.2)
  · intro Y g h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    intro i j e
    obtain ⟨a,d⟩ := (by decide +kernel :
      ∀ i j : Fin 3, C (sample i)=C (sample j) ∧
        (both (sample i)=both (sample j) → i=j)) i j
    exact d (BoundaryFoundation.now (h _ _ (Prod.ext a e)))

theorem singleRate (c : Bool) :
    Reads (fun w => (C w,origin c w)) (Future (origin c)) ∧
    ¬ Reads C (Future (origin c)) := by
  let r := fun i : I => (C (rep i),bit c i)
  have k : ∀ i j : I, r i=r j → ∀ b : Bool, r (action i b)=r (action j b) := by
    cases c <;> unfold r <;> decide +kernel
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v e
    have h := Prod.mk.inj e
    have a : r (idx u)=r (idx v) :=
      Prod.ext ((productRep u).symm.trans (h.1.trans (productRep v))) h.2
    funext w
    suffices d : r (idx (u++w))=r (idx (v++w)) from congrArg Prod.snd d
    induction w using List.reverseRecOn with
    | nil => simpa using a
    | append_singleton w b ih =>
      rw [← List.append_assoc,← List.append_assoc,CommonOnly.splits (u++w) [b],CommonOnly.splits (v++w) [b]]
      exact k _ _ ih b
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have p := BoundaryFoundation.now (h A BAB (by decide +kernel))
    exact (by decide +kernel : ∀ b : Bool, origin b A ≠ origin b BAB) c p

-- All 4 admissible thresholds are recoverable from the same thirteen signed states.
theorem refine (k : K) :
    Reads (State expected) (Future (State (latch k))) := by
  let v := fun (j : K) (i : I) => (C (rep i),lamp j i)
  have a : ∀ j : K, ∀ i l : I, Receiver.unit i=Receiver.unit l → v j i=v j l := by
    unfold v
    decide +kernel
  have repl (w : W) : State (latch k) w=v k (idx w) := Prod.ext (productRep w) rfl
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  rw [point,point] at h
  funext t
  have d := congrFun ((Receiver.predicts _ _ _).mpr h) t
  change atWord first (x++t)=atWord first (y++t) at d
  rw [Receiver.trace,Receiver.trace] at d
  change State (latch k) (x++t)=State (latch k) (y++t)
  rw [repl,repl]
  exact a k _ _ d

theorem price (k : K) (ne : k≠3) :
    State (latch k) baba=State (latch k) aa ∧
    ¬Reads (State (latch k)) (Future (origin false)) ∧
    Reads (fun w => (State (latch k) w,origin false w)) (Future (origin false)) ∧
    ∀ {Y : Type} (g : W → Y), Reads (fun w => (State (latch k) w,g w)) (Future (origin false)) →
      g baba≠g aa := by
  have e : State (latch k) baba=State (latch k) aa :=
    (by decide +kernel : ∀ j : K, j≠3 → State (latch j) baba=State (latch j) aa) k ne
  have d : origin false baba≠origin false aa := by decide +kernel
  refine ⟨e,?_,?_,?_⟩
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun g => d (BoundaryFoundation.now (g _ _ e))
  · have a := (singleRate false).1
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at a ⊢
    intro u v j
    obtain ⟨p,q⟩ := Prod.mk.inj j
    exact a u v (Prod.ext (Prod.mk.inj p).1 q)
  · intro Y g h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    exact fun t => d (BoundaryFoundation.now (h _ _ (Prod.ext e t)))

theorem necessity (m : M) (h : Admissible m) :
    Reads (State m) (Future (origin false)) ↔ OneSource m := by
  rw [bySource h]
  constructor
  · intro g
    by_cases b : chooseIndex m=3
    · exact (classify h).trans ((congrArg latch b).trans late)
    · exact ((price _ b).2.1 (by rw [← classify h];exact g)).elim
  · intro e
    rw [e,← show origin false=expected from funext canonical]
    exact (singleRate false).1
end Vacancy
