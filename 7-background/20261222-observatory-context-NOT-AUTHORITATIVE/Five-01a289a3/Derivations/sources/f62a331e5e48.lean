import LiveBridge

/-! The five-result bound concerns a fixed side request on any legal
handoff word. Append one common final label to a direct/product collision.
This is the handoff argument of odd-routing, here applied to actual
unordered writes, with an explicit sharp control. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

def Check (g : Moves) (x : Point) (s : Label) (b d : Bool) (n : Nat) :=
  ∀ u v : Hist s, u.path.length ≤ n → v.path.length ≤ n →
    observe g x u = observe g x v → reply (follow d) b u = reply (follow d) b v

theorem lead (s j : Label) : ∃ w, Goes s j w ∧ w.length ≤ 2 := by
  by_cases e : j = s
  · subst j; exact ⟨_,.beginAt,by simp⟩
  · exact ⟨_,.append .beginAt j e,by simp⟩

theorem force_five (r : Reuse m x) (h : Check (moves m) x s b d 5)
    (n : perm i j k) : step m i x ≠ step m j (step m k x) := by
  intro e
  obtain ⟨w,a,l⟩ := lead s j
  let u : Hist s := ⟨k,k::i::w,(a.append i n.1).append k n.2.1.symm⟩
  let v : Hist s := ⟨k,k::j::k::w,((a.append k n.2.2.symm).append j n.2.2).append k n.2.2.symm⟩
  have eq := Privilege.shift r (u := [i]) (v := [j,k]) e w
  have t : observe (moves m) x u = observe (moves m) x v := by
    rw [observed (abc r)]
    apply Prod.ext
    · change eval _ _ (k::i::w) = eval _ _ (k::j::k::w)
      rw [eval_same,eval_same]; exact congrArg (step m k) eq
    · rfl
  have z := h u v (by simp [u]; omega) (by simp [v]; omega) t
  have p := (unique_color k (color b u.path) (color b v.path) d).mp z
  simp only [u,v,change_color,Bool.not_not] at p
  exact (by decide : ∀ c : Bool, c ≠ !c) _ p

theorem five (r : Reuse m x) (s : Label) (b d : Bool) :
    Check (moves m) x s b d 5 ↔ m.Regular := by
  constructor
  · intro h
    have each (i j k) (n : perm i j k) : Pass m x i j k :=
      (decode _ _ _ _).mpr ⟨force_five r h n,force_five r h ⟨n.2.1,n.1,n.2.2.symm⟩⟩
    exact (classification r).2.1.mp ⟨each _ _ _ (by unfold perm; decide),
      each _ _ _ (by unfold perm; decide),each _ _ _ (by unfold perm; decide)⟩
  · intro a u v _ _ e
    exact criterion.mp ((policy_iff (abc r) (split_record r) s b (follow d)).mpr
      (.inl ((fixed_iff r).mpr a))) _ _ e

def short : List Word :=
  [[],[1],[0,1],[2,1],[1,0,1],[2,0,1],[0,2,1],[1,2,1]]

theorem prior {w : Word} (h : Goes 1 i w) (l : w.length ≤ 4) :
    w = i::w.tail ∧ w.tail ∈ short := by
  cases h with
  | beginAt => exact ⟨rfl,by decide⟩
  | @append j v p i n =>
    refine ⟨rfl,?_⟩
    change v ∈ short
    cases p with
    | beginAt => decide
    | @append k t p j a =>
      cases p with
      | beginAt => exact (by decide : ∀ j : Label, j ≠ 1 → [j,1] ∈ short) _ a
      | @append q w p k b =>
        cases p with
        | beginAt => exact (by decide : ∀ j k : Label, k ≠ 1 → j ≠ k → [j,k,1] ∈ short) _ _ b a
        | @append _ _ z _ _ => cases z <;> simp at l

abbrev rivalMoves := moves Return.Control.machine

theorem four (b d : Bool) : Check rivalMoves (0,0) 1 b d 4 := by
  have table : ∀ u ∈ short, ∀ v ∈ short,
      eval rivalMoves (0,0) u = eval rivalMoves (0,0) v → parity u = parity v := by decide +kernel
  intro u v l t e
  have r := reusable Rival.uniform_control (0,0)
  have eq := (observed (abc r) u v).mp e
  have j : u.last = v.last := congrArg Prod.snd eq
  have k : eval rivalMoves (0,0) u.path = eval rivalMoves (0,0) v.path := congrArg Prod.fst eq
  obtain ⟨a,c⟩ := prior u.allowed l
  obtain ⟨f,g⟩ := prior v.allowed t
  rw [a,f,j,eval,eval] at k
  have same := table _ c _ g ((abc r).cancel _ _ _ k)
  unfold reply color
  rw [a,f,j,parity,parity,same]

theorem sharp (b d : Bool) : Check rivalMoves (0,0) 1 b d 4 ∧ ¬Check rivalMoves (0,0) 1 b d 5 :=
  ⟨four b d,mt (five (reusable Rival.uniform_control (0,0)) 1 b d).mp Return.Control.failure.2⟩

#print axioms lead
#print axioms force_five
#print axioms five
#print axioms prior
#print axioms four
#print axioms sharp
end TwistStudy.Memory.React.Formation.Handoff
