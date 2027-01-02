import Overlap
namespace Participation
open Autonomous Overlap
open Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

-- Last transfer in the seventh round. Skip just this one transfer once,
-- then resume the original rule. No other write changes at the intervention.
def middle := before 6 7
def after (keep : Bool) (p : X) :=
  (if keep then stage send middle 7 else middle, put p 3)

theorem intervene (p : X) :
    after true p = tick (bank 6,p) ∧
    (after false p).2 = (after true p).2 ∧
    pair middle = (1,3) ∧ F middle.a.1 middle.f.1 = 2 ∧
    (tick (after false p)).2 = put p 3 ∧
    (tick (after true p)).2 = put (put p 3) 3 ∧
    (tick (after false p)).2.1 ≠ (tick (after true p)).2.1 := by
  rw [hit]
  have idleP : pulses middle = [0,0,0,0,0,0,0] := by decide +kernel
  have on : after true p = (bank 0,put p 3) :=
    Prod.ext (by decide +kernel : stage send middle 7 = bank 0) rfl
  have off : (tick (after false p)).2 = put p 3 := by
    change (pulses middle).foldl put (put p 3) = _
    rw [idleP]
    rfl
  rw [on,hit,off]
  refine ⟨rfl,rfl,by decide +kernel,by decide +kernel,rfl,rfl,?_⟩
  simp only [vis]
  exact (by decide +kernel : ∀ a : V, xor a 3 ≠ xor (xor a 3) 3) p.1

theorem delay (p : X) :
    ¬ Reads (fun b => (after b p).2) id ∧
    Reads (fun b => (tick (after b p)).2.1) id := by
  obtain ⟨_,same,_,_,_,_,ne⟩ := intervene p
  constructor
  · intro h
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres
      (fun b => (after b p).2) id).mp h false true same)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro (_|_) (_|_) e
    · rfl
    · exact (ne e).elim
    · exact (ne e.symm).elim
    · rfl

-- Register every productive transfer, including a,f. The intermediate
-- pair appears only at the last stage of round seven.
def extra (s : Bank) :=
  let t := (route.take 7).foldl (stage send) s
  F t.a.1 t.f.1
def full (s : Bank × X) : Bank × X :=
  (relay s.1,put (tick s).2 (extra s.1))
def unfull (s : Bank × X) :=
  let b := (undoTick s).1
  undoTick (s.1,unput s.2 (extra b))
theorem complete : ∀ i : Fin 7, extra (bank i) = if i = 6 then 2 else 0 := by decide +kernel

theorem shearInv (t u : Bank × X → Bank × X)
    (rev : ∀ z, u (t z) = z ∧ t (u z) = z)
    (ind : ∀ b p q, (u (b,p)).1 = (u (b,q)).1)
    (f : Bank → V) (s : Bank × X) :
    let a := fun z => ((t z).1,put (t z).2 (f z.1))
    let b := fun z : Bank × X => u (z.1,unput z.2 (f (u z).1))
    b (a s) = s ∧ a (b s) = s := by
  intro a b
  have e : (u (a s)).1 = s.1 :=
    (ind _ _ (t s).2).trans (congrArg Prod.fst (rev s).1)
  constructor
  · unfold b
    rw [e]
    simp only [a,unput,four,(rev s).1]
  · simp only [a,b,(rev _).2]
    rw [ind s.1 (unput s.2 (f (u s).1)) s.2]
    exact Prod.ext rfl (four s.2 (f (u s).1))

theorem reversibleFull (s : Bank × X) :
    unfull (full s) = s ∧ full (unfull s) = s :=
  shearInv tick undoTick Overlap.reversible (fun _ _ _ => rfl) extra s

def iterate (s : Bank × X) : Nat → Bank × X
  | 0 => s
  | n+1 => full (iterate s n)
theorem step (i : Fin 7) (p : X) :
    full (bank i,p) = (bank (next i),put (put p (cmd i)) (if i = 6 then 2 else 0)) := by
  unfold full
  simp only [hit,advance,complete]

theorem st0 (p : X) : full (bank 0,p) = (bank 1,put p 3) := by rw [step]; rfl
theorem st1 (p : X) : full (bank 1,p) = (bank 2,put p 1) := by rw [step]; rfl
theorem st2 (p : X) : full (bank 2,p) = (bank 3,put p 3) := by rw [step]; rfl
theorem st3 (p : X) : full (bank 3,p) = (bank 4,put p 1) := by rw [step]; rfl
theorem st4 (p : X) : full (bank 4,p) = (bank 5,put p 2) := by rw [step]; rfl
theorem st5 (p : X) : full (bank 5,p) = (bank 6,put p 1) := by rw [step]; rfl
theorem st6 (p : X) : full (bank 6,p) = (bank 0,put (put p 3) 2) := by rw [step]; rfl
theorem more (p : X) : iterate (bank 0,p) 7 = (bank 0,put p 2) := by
  have h := lap p
  simp only [Overlap.run,hit] at h
  simp only [iterate,st0,st1,st2,st3,st4,st5,st6]
  exact Prod.ext rfl (congrArg (fun q => put q 2) (congrArg Prod.snd h))

-- Distinct registered transfer counts at two completed round boundaries.
def total : Nat → Nat := fun n => n + n / 7
theorem points (p : X) :
    iterate (bank 0,p) 1 = (bank 1,put p 3) ∧
    iterate (bank 0,p) 20 = (bank 6,put p 3) := by
  have lapAdd (y : X) (k : Nat) :
      iterate (bank 0,y) (k+7) = iterate (bank 0,put y 2) k := by
    induction k with
    | zero => exact more y
    | succ k ih => exact congrArg full ih
  let q := put p 3
  have e : iterate (bank 0,p) 20 = (bank 6,q) := by
    rw [show 20 = 6+7+7 by rfl,lapAdd,lapAdd]
    simp only [iterate,st0,st1,st2,st3,st4,st5]
    exact Prod.ext rfl ((by decide +kernel : ∀ a b : V, put (a,b) 3 =
      put (put (put (put (put (put (put (put (a,b) 2) 2) 3) 1) 3) 1) 2) 1) p.1 p.2).symm
  exact ⟨st0 p,e⟩

theorem future (p : X) :
    (iterate (bank 0,p) 2).2 ≠ (iterate (bank 0,p) 21).2 := by
  obtain ⟨a,b⟩ := points p
  rw [iterate,a,st1,iterate,b,st6]
  exact (by decide +kernel : ∀ i j : V, put (i,j) 1 ≠ put (put (i,j) 3) 2)
    (put p 3).1 (put p 3).2

theorem still (p : X) :
    ¬ Reads (fun n => (iterate (bank 0,p) n).2) (fun n => Count.alt (total n)) := by
  obtain ⟨a,b⟩ := points p
  have eq : (iterate (bank 0,p) 1).2 = (iterate (bank 0,p) 20).2 := by rw [a,b]
  intro h
  exact (by decide : Count.alt (total 1) ≠ Count.alt (total 20))
    ((Obelisk.recovery_iff_constant_on_fibres
      (fun n => (iterate (bank 0,p) n).2) (fun n => Count.alt (total n))).mp h 1 20 eq)
end Participation
#print axioms Participation.intervene
#print axioms Participation.delay
#print axioms Participation.reversibleFull
#print axioms Participation.complete
#print axioms Participation.more
#print axioms Participation.still
#print axioms Participation.future
