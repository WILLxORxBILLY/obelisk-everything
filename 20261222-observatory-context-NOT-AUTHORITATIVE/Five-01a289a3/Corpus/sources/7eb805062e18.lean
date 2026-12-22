import HistoryWitnesses

/-! Keep every rational shift and phase of the original kit. Applying
the same program after each letter defines a second experiment on the
very same decoration. This construction also runs in the zero bulk. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

def after (c : Kit) (d : Path) : Kit := fun a => path c (d ++ [a])

theorem path_add (c : Kit) (u v : Path) :
    path c (u ++ v) = ((path c u).1 ^^ (path c v).1,
      composeT (path c u).1 (path c u).2 (path c v).2) := by
  induction u with
  | nil =>
    apply Prod.ext
    · simp [path]
    · funext b q; simp [path,composeT,Rat.zero_add]
  | cons i u ih =>
    simp only [List.cons_append,path,ih,Bool.xor_assoc]
    apply Prod.ext
    · rfl
    · funext b q; simp only [composeT,Bool.xor_assoc,Rat.add_assoc]

theorem same_paths (c : Kit) (d w : Path) : path (after c d) w = path c (change d w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [change,show d ++ (i::change d w) = (d ++ [i]) ++ change d w by simp,
      path_add,path,ih]
    rfl

theorem legal_after (tab : Table A (prod t)) (l : Legal A c) (d : Path) :
    Legal A (after c d) := by
  obtain ⟨_,_,_,j⟩ := tab
  have a (w : Path) : Allowed A (path c w).1 (path c w).2 := by
    induction w with
    | nil =>
      change Allowed A false (fun _ _ => 0)
      intro s g h
      refine ⟨0,?_⟩
      unfold delta; rw [Bool.xor_false]; grind
    | cons i w ih => exact (j _ _ _ _ (l i) ih).1
  exact fun i => a (d ++ [i])

theorem equiv_after (c : Kit) (d u v : Path) :
    Equivalent (after c d) u v ↔ Equivalent c (change d u) (change d v) := by
  unfold Equivalent; rw [same_paths,same_paths]

theorem sign (r : Reuse m x) (h : Swap m i j d)
    (p : Models c t s) (b : CommonBit m x c) : away t s d = 2 := by
  have eq := ((shares_iff r p).mp b).2 (d ++ [j,i]) [i,j] (by rw [at_append]; exact h.2 x)
  have e := (p _ _).mp eq
  rw [(Joint.append _ _ _ _).2] at e
  have all := orders r p b
  have ne : ¬Equivalent c [i,j] [j,i] := by
    obtain ⟨k,g⟩ := (by unfold perm; decide : ∀ a b : Key, a ≠ b → ∃ l, perm a b l) i j h.1
    simp only [allOrders,splitOrder,p _ _] at all ⊢
    rcases six g with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;> grind
  rw [p] at ne
  have two (a l : Key) : away t s [a,l] = prod t (s a) (s l) := by
    rw [away,away,away,(unitE _ _).2.1]
  rw [two,two] at ne e
  exact (by decide +kernel : ∀ q a b f, prod q a b ≠ prod q b a →
    prod q f (prod q b a) = prod q a b → f = 2) _ _ _ _ ne e

theorem changed_model (p : Models c t s) (f : away t s d = 2) :
    Models (after c d) t (fun i => prod t 2 (s i)) := by
  have ev (w) : away t s (change d w) = away t (fun i => prod t 2 (s i)) w := by
    induction w with
    | nil => rfl
    | cons i w ih =>
      rw [change,(Joint.append _ _ _ _).2,f,away,ih,away,assoc]
  intro u v; rw [equiv_after,p,ev,ev]

theorem different (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) :
    Separate c (after c d) ∧ allOrders (after c d) ∧
    (DirectAB (after c d) ↔ ¬DirectAB c) := by
  have a := orders r p b
  have q := changed_model p (sign r h p b)
  have k : allOrders (after c d) ∧ (DirectAB (after c d) ↔ ¬DirectAB c) ∧
      (Equivalent c [2] [0,1] ∧ ¬Equivalent (after c d) [2] [0,1] ∨
       Equivalent c [2] [1,0] ∧ ¬Equivalent (after c d) [2] [1,0]) := by
    simp only [allOrders,splitOrder,DirectAB,p _ _,q _ _,away] at a ⊢
    revert a
    generalize s 0 = u, s 1 = v, s 2 = w
    cases t <;> revert u v w <;> decide +kernel
  refine ⟨?_,k.1,k.2.1⟩
  rcases k.2.2 with e|e
  · exact ⟨_,_,e⟩
  · exact ⟨_,_,e⟩

#print axioms same_paths
#print axioms legal_after
#print axioms sign
#print axioms changed_model
#print axioms different
#print axioms path_add
#print axioms equiv_after
end TwistStudy.Memory.React
