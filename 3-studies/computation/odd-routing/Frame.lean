import Privilege
namespace Frame
open Persistent Arbitrary Privilege Reuse
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4096
attribute [local instance] Arbitrary.allPair
-- Ordered encounter (x,y). The remaining label is encoded as 1, x as 2, y as 3.
def enc (x y i : V) : V := if i = 0 then 0 else if i = x then 2 else if i = y then 3 else 1
def live (x y : V) := x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y
theorem respectsTable : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y →
    enc x y (F x y) = 1 ∧ enc x y x = 2 ∧ enc x y y = 3 ∧
    (∀ i j, enc x y i = enc x y j → i = j) ∧
    (∀ i j, enc x y (F i j) = F (enc x y i) (enc x y j)) ∧
    (∀ i j, enc x y (xor i j) = xor (enc x y i) (enc x y j)) := by decide +kernel
theorem noNames : ∀ x y t i : V, enc (route t x) (route t y) (route t i) = enc x y i :=
  by decide +kernel

def run (x y : V) (p : Pair) (w : W) := record rival p (w.map (enc x y))
theorem reusable (x y : V) (u v : W) :
    run x y origin (u ++ v) = Roles.prod (run x y origin u) (run x y origin v) := by
  unfold run
  rw [List.map_append]
  unfold record
  rw [List.foldl_append]
  exact Roles.compose _ _
def check (x y : V) (p : Pair) (a b : V) :=
  Can (run x y p [a,b]) (run x y p [b,a]) (run x y p [F a b])

theorem results (x y : V) (p : Pair) (hx : x ≠ 0) (hy : y ≠ 0) (ne : x ≠ y) :
    let t := F x y
    check x y p x y ∧ ¬ check x y p t x ∧ ¬ check x y p t y ∧
    run x y p [x,t] = run x y p [y] ∧ run x y p [t,y] = run x y p [x] := by
  simp only [check,Can,LocalTest.criterion]
  revert x y p
  decide +kernel

-- The observable orientation of the short equalities recovers the ordered seed.
abbrev Seed := {s : V × V // live s.1 s.2}
def pairRead (s : Seed) := F s.val.1 s.val.2
def signature (s : Seed) (i j : V) : Prop :=
  i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j ∧ run s.val.1 s.val.2 origin [i,j] =
                            run s.val.1 s.val.2 origin [F i j]
theorem oriented : ∃ d : {y // ∃ s, signature s = y} → Seed,
    ∀ s, d ⟨signature s,s,rfl⟩ = s := by
  apply (Obelisk.recovery_iff_constant_on_fibres signature id).mpr
  intro s t e
  have eq (i j : V) : signature s i j ↔ signature t i j := by rw [e]
  have unique : ∀ x y i j : V, x ≠ 0 → y ≠ 0 → x ≠ y →
      i ≠ 0 → j ≠ 0 → i ≠ j →
      run i j origin [x,F x y] = run i j origin [y] →
      run i j origin [F x y,y] = run i j origin [x] → (x,y) = (i,j) := by decide +kernel
  obtain ⟨hx,hy,hne⟩ := s.property
  have aux : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y →
      F x y ≠ 0 ∧ x ≠ F x y ∧ F x y ≠ y ∧ F x (F x y) = y ∧ F (F x y) y = x :=
    by decide +kernel
  obtain ⟨z,n,l,a,b⟩ := aux _ _ hx hy hne
  have r := results _ _ origin hx hy hne
  have u := (eq s.val.1 (pairRead s)).mp ⟨hx,z,n,by unfold pairRead; rw [a]; exact r.2.2.2.1⟩
  have v := (eq (pairRead s) s.val.2).mp ⟨z,hy,l,by unfold pairRead; rw [b]; exact r.2.2.2.2⟩
  apply Subtype.ext
  apply unique _ _ _ _ hx hy hne t.property.1 t.property.2.1 t.property.2.2
  · have h := u.2.2.2
    unfold pairRead at h
    rw [a] at h
    exact h
  · have h := v.2.2.2
    unfold pairRead at h
    rw [b] at h
    exact h

theorem unordered : ¬ ∃ d : {y // ∃ s, pairRead s = y} → Seed,
    ∀ s, d ⟨pairRead s,s,rfl⟩ = s := by
  intro d
  have e := (Obelisk.recovery_iff_constant_on_fibres pairRead id).mp d
    ⟨(1,2),by unfold live; decide⟩ ⟨(2,1),by unfold live; decide⟩ rfl
  exact (by decide : (1:V) ≠ 2) (congrArg (fun s : Seed => s.val.1) e)
#print axioms respectsTable
#print axioms noNames
#print axioms reusable
#print axioms results
#print axioms oriented
#print axioms unordered
end Frame
