import Emergence
import Positive
namespace Retain
open Persistent Persistent.Op Arbitrary Emergence Reuse Frame
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096

-- Chronology for s=(x,y) is {x,y}, {y,z}, {z,x}, with z=F(x,y).
-- Left source y, read-only right source x, target p and right scratch d.
def program (x : V) : List (Op × V) :=
  [(dxy,x),(rxy,x),(rxd,x),(dxy,x),(dxy,x),(dxy,x)]

theorem build (s : Seed) (left p d : H) (hl : left.1 = s.val.2) (hd : d.1 = 0) :
    (program s.val.1).foldl (step3 Positive.model) (left,p,d) =
      (left,two Positive.model p s,d) := by
  have comm : ∀ a b : V, F a b = F b a := by decide +kernel
  have z : ∀ a : V, xor 0 a = a := by decide +kernel
  have restore (i : V) := (persistent d i 0 0).1
  simp only [program,List.foldl_cons,List.foldl_nil,step3,Positive.model,two,second,first,hl,
    restore,show (push d (F s.val.2 s.val.1)).1 = F s.val.2 s.val.1 from
      (show xor d.1 (F s.val.2 s.val.1) = _ from by rw [hd,z])]
  rw [comm s.val.2 s.val.1]

-- A common fixed continuation cannot merge the six records.
theorem common {X : Type} (M : Memory X) (p : X) (l : W) :
    ∃ d : {z // ∃ s, record M (two M p s) l = z} → Seed,
      ∀ s, d ⟨record M (two M p s) l,s,rfl⟩ = s := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun s => record M (two M p s) l) id).mpr
  intro s t h
  have cancel (x y : X) : record M x l = record M y l → x = y := by
    clear h
    induction l generalizing x y with
    | nil => exact fun e => e
    | cons a w ih => exact fun e => M.cancel a x y (ih _ _ e)
  exact (Obelisk.recovery_iff_constant_on_fibres (two M p) id).mp
    (recoverTwo M p) s t (cancel _ _ h)

-- An unknown continuation may depend on which trial actually occurred.
-- A permanent decoder from this register alone would have to work even
-- after returning to the common preparation.
theorem noPermanent {X : Type} (M : Memory X) (p : X)
    (back : ∀ s, ∃ w, record M (two M p s) w = p) :
    let obs := fun t : Seed × W => record M (two M p t.1) t.2
    ¬ ∃ d : {z // ∃ t, obs t = z} → Seed, ∀ t, d ⟨obs t,t,rfl⟩ = t.1 := by
  intro obs dec
  let a : Seed := ⟨(1,2),by unfold live; decide⟩
  let b : Seed := ⟨(2,1),by unfold live; decide⟩
  obtain ⟨u,hu⟩ := back a
  obtain ⟨v,hv⟩ := back b
  have e := (Obelisk.recovery_iff_constant_on_fibres obs Prod.fst).mp dec
    (a,u) (b,v) (hu.trans hv.symm)
  exact (by decide : (1:V) ≠ 2) (congrArg (fun s : Seed => s.val.1) e)

-- The six trails in cyclic order, then reverse order.
def xy (i : Fin 6) : V × V :=
  if i = 0 then (1,2) else if i = 1 then (2,3) else if i = 2 then (3,1)
  else if i = 3 then (2,1) else if i = 4 then (3,2) else (1,3)
def seed (i : Fin 6) : Seed := ⟨xy i,(by
  have h : ∀ j, (xy j).1 ≠ 0 ∧ (xy j).2 ≠ 0 ∧ (xy j).1 ≠ (xy j).2 := by decide +kernel
  exact h i)⟩
def finish (p : H) (i : Fin 6) := push (two Positive.model p (seed i)) (third (seed i))
def sense (i : Fin 6) := decide (i.val < 3)
theorem closure : ∀ a b : V, ∀ i : Fin 6,
    finish (a,b) i = (a,xor b (if sense i then 1 else 3)) := by decide +kernel
theorem pattern (p : H) : ∀ i j : Fin 6, finish p i = finish p j ↔ sense i = sense j := by
  intro i j
  rcases p with ⟨a,b⟩
  rw [closure,closure]
  simp only [Prod.mk.injEq,true_and]
  exact (by decide +kernel : ∀ b : V, ∀ u v : Bool,
    xor b (if u then 1 else 3) = xor b (if v then 1 else 3) ↔ u = v) b _ _

def reads {Y Z : Type} (r : Fin 6 → Y) (t : Fin 6 → Z) :=
  ∃ d : {z // ∃ i, r i = z} → Z, ∀ i, d ⟨r i,i,rfl⟩ = t i

theorem retained (p : H) : reads (finish p) sense ∧ ¬ reads (finish p) id := by
  refine ⟨(Obelisk.recovery_iff_constant_on_fibres _ _).mpr (fun i j => (pattern p i j).mp),?_⟩
  intro h
  exact (by decide : (0:Fin 6) ≠ 1)
    ((Obelisk.recovery_iff_constant_on_fibres (finish p) id).mp h 0 1 ((pattern p 0 1).mpr rfl))

theorem necessary (p : H) {Y : Type} (tag : Fin 6 → Y)
    (h : reads (fun i => (finish p i,tag i)) id) :
    ∀ i j : Fin 6, sense i = sense j → tag i = tag j → i = j :=
  fun i j e z => (Obelisk.recovery_iff_constant_on_fibres
    (fun x => (finish p x,tag x)) id).mp h i j (Prod.ext ((pattern p i j).mpr e) z)

theorem enough (p : H) : reads (fun i => (finish p i,first (seed i))) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
  intro i j e
  have h : ∀ i j, sense i = sense j → first (seed i) = first (seed j) → i = j := by decide +kernel
  simp only [Prod.mk.injEq] at e
  exact h i j ((pattern p i j).mp e.1) e.2

#print axioms build
#print axioms common
#print axioms noPermanent
#print axioms closure
#print axioms retained
#print axioms necessary
#print axioms enough
end Retain
