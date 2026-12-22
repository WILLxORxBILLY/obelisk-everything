import Four
import Presence
open Recursive Recursive.Term Presence Four
set_option autoImplicit false
namespace TwoWorlds

def f : Term Idx := diff (atom 4) (atom 39)
def g : Term Idx := diff (diff (atom 4) (atom 15)) (atom 48)
def yes := extend D (fun _ : Unit => f)
def no := extend D (fun _ : Unit => g)
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

theorem missing : ¬ present D f := by
  rintro ⟨z,h⟩
  exact incompatibility ⟨z,(h 5).symm,(h 8).symm,(h 16).symm,(h 21).symm⟩

theorem whereDifferent : ∀ t : Idx,
    ((pair D f (atom t) ≠ pair D g (atom t)) ↔ t.val % 8 = 2 ∨ t.val % 8 = 3) := by
  decide +kernel

theorem gMissing : ¬ present D g := by
  rintro ⟨z,h⟩
  have e (t : Idx) (ok : ¬ (t.val % 8 = 2 ∨ t.val % 8 = 3)) : D z t = F t := by
    exact (h t).symm.trans (Classical.byContradiction (mt (whereDifferent t).mp ok)).symm
  exact incompatibility ⟨z,e 5 (by decide),e 8 (by decide),e 16 (by decide),e 21 (by decide)⟩

theorem sameInput :
    (∀ a b, yes (.inl a) (.inl b) = no (.inl a) (.inl b)) ∧
    (∀ t, yes (.inl 4) t = no (.inl 4) t ∧ yes (.inl 39) t = no (.inl 39) t) ∧
    ∀ s t, Same yes (old s) (old t) ↔ Same no (old s) (old t) := by
  refine ⟨fun _ _ => rfl,?_,?_⟩
  · rintro (x|⟨⟩)
    · exact ⟨rfl,rfl⟩
    · exact ⟨rfl,rfl⟩
  · intro s t
    unfold yes no
    rw [conservative,conservative]

theorem opposite : present yes (old f) ∧ ¬ present no (old f) := by
  unfold yes no
  rw [exactPresence,exactPresence]
  refine ⟨.inr ⟨(),fun _ => rfl⟩,?_⟩
  rintro (h|⟨i,h⟩)
  · exact missing h
  · exact (whereDifferent 2).mpr (by decide) (h 2)

theorem sound :
    (Sym yes ∧ Diag yes) ∧ (Sym no ∧ Diag no) := by
  have sy : Sym D := by unfold Sym; decide +kernel
  have di : Diag D := by unfold Diag; decide +kernel
  have p := valid D (fun _ : Unit => f) sy di
  have q := valid D (fun _ : Unit => g) sy di
  exact ⟨⟨p.1,p.2.1⟩,q.1,q.2.1⟩

end TwoWorlds
#print axioms TwoWorlds.missing
#print axioms TwoWorlds.gMissing
#print axioms TwoWorlds.whereDifferent
#print axioms TwoWorlds.sameInput
#print axioms TwoWorlds.opposite
#print axioms TwoWorlds.sound
