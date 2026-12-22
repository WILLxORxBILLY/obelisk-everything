import Autonomy
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation Relational Catalog OriginInterval
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab idx I)
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

def answer (s : Seed) (w : W) := readBox s (device s w)
theorem outputs (s : Seed) (w : W) : answer s w=output (atWord first w) := by
  rw [answer,interaction,readable]
theorem examples (s : Seed) :
    answer s aa=false ∧ answer s bb=false ∧ answer s abab=false ∧ answer s baba=true ∧
    answer s aaab=false ∧ answer s aaba=true := by
  simp only [outputs]
  decide +kernel

def test (i : Fin 5) : W := match i.val with
  | 0 => [] | 1 => [false] | 2 => aa | 3 => [false,true] | _ => [true,false]
theorem separates : ∀ i j : I,
    (∀ k : Fin 5, output (Receiver.unit (CommonOnly.run i (test k))) =
      output (Receiver.unit (CommonOnly.run j (test k)))) → canon 10 i=canon 10 j :=
  by decide +kernel
theorem rich (s : Seed) : Fits (answer s) 10 := by
  intro u v
  constructor
  · intro h
    apply separates
    intro k
    have a := congrFun h (test k)
    simp only [Future,outputs,Receiver.trace,CommonOnly.splits] at a
    exact a
  · intro h
    have e := (rel (Or.inl rfl : Class first) u v).mpr h
    funext w
    simp only [Future,outputs,atWord,List.foldl_append,
      show u.foldl (move first) home=v.foldl (move first) home from e]

theorem observer (s : Seed) :
    Regime (answer s) ∧ Break (answer s) ∧ Turn (answer s) ∧
    Reads (fun w => inv13 (idx w)) (Future (answer s)) ∧
    ∀ {Y : Type} (tag : W → Y), Reads tag (Future (answer s)) →
      ∃ samples : Fin 13 → W, Function.Injective (tag ∘ samples) := by
  have k := rich s
  exact ⟨twentyEight.mpr ⟨10,k,fun _ z => uniquePattern z k⟩,
    fun h => (by decide +kernel : canon 10 (idx abab) ≠ canon 10 (idx baba)) ((k _ _).mp h),
    fun h => (by decide +kernel : canon 10 (idx aaab) ≠ canon 10 (idx aaba)) ((k _ _).mp h),
    Receiver.minimum _ k⟩
theorem full (s : Seed) (u v : W) :
    Future (answer s) u=Future (answer s) v ↔ device s u=device s v := by
  rw [rich,interaction,interaction,← rel (Or.inl rfl : Class first)]
  exact ⟨congrArg (embed s),fun e => faithful s e⟩
theorem physicalLoss (s : Seed) (c : Bool) :
    device s abab ≠ device s baba ∧ device s (abab++[c])=device s (baba++[c]) :=
  ⟨fun h => (observer s).2.1 ((full s _ _).mpr h),
    (full s _ _).mp (collapse _ (observer s).1.1 c)⟩

theorem visited : ∀ i : I, ∃ j : N, Receiver.unit i=node j := by decide +kernel
theorem covered (s : Seed) (u : W) : ∃ i : N, device s u=closed s i.val := by
  obtain ⟨i,h⟩ := visited (idx u)
  exact ⟨i,by rw [interaction,Receiver.trace,h,orbit,ages]⟩
def watch (s : Seed) (z : Box) (t : Fin 4) :=
  readBox s (run (freeStep s) (t.val*8) z)
theorem watches (s : Seed) (n : Nat) : watch s (closed s n)=packet s n := by
  funext t
  rw [watch,packet,stream,closed,closed,Nat.add_mul,Encounter.add]
theorem freedom (s : Seed) (u v : W) :
    watch s (device s u)=watch s (device s v) ↔ Future (answer s) u=Future (answer s) v := by
  obtain ⟨i,hi⟩ := covered s u
  obtain ⟨j,hj⟩ := covered s v
  rw [full,hi,hj,watches,watches,parse,distinct]
theorem sharp (s : Seed) :
    Reads (fun w => watch s (device s w)) (Future (answer s)) ∧
    (∀ (b : W → Fin 3 → Bool), ¬ Reads b (Future (answer s))) ∧
    (∀ (b : Nat → Fin 3 → Bool), ¬ Reads b (stream s)) := by
  refine ⟨?_,?_,?_⟩
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun u v h => (freedom s u v).mp h
  · intro b k
    obtain ⟨f,h⟩ := (observer s).2.2.2.2 b k
    have a := Fintype.card_le_of_injective _ h
    simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at a
    exact (by decide : ¬13≤2^3) a
  · intro b k
    have a := Fintype.card_le_of_injective _ ((precision s).2 b k)
    simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at a
    exact (by decide : ¬13≤2^3) a
end Native
