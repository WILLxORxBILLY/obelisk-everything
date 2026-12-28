import RawOrbit

/-! Every genuine endpoint distinction can be used on either side of a
composition. After any such use a common probe can send one alternative
to any specified target and the other elsewhere, with a common undo.
The theorem supplies experiments, without postulating a controller. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

theorem inject (r : Tests f x) (w : Path) (y z : X) (e : run f y w = run f z w) : y = z := by
  let a : Reach f x := ⟨y,all_slots r y⟩
  let b : Reach f x := ⟨z,all_slots r z⟩
  exact congrArg Subtype.val (keep r w a b (Subtype.ext (by rw [play_val,play_val]; exact e)))

theorem onto_word (r : Tests f x) (w : Path) (y : X) : ∃ z, run f z w = y := by
  obtain ⟨z,e⟩ := surj (keep r w) ⟨y,all_slots r y⟩
  exact ⟨z.val,(play_val w z).symm.trans (congrArg Subtype.val e)⟩

theorem transfer (r : Tests f x) (a b : Path) (e : run f x a = run f x b) (y : X) :
    run f y a = run f y b := by
  obtain ⟨w,rfl⟩ := all_slots r y
  rw [← join,← join]
  exact (fibres _ _).mp r.reuse (a,w) (b,w) (congrArg (fun z => (z,run f x w)) e)

theorem uniform_eq (r : Tests f x) (a b : Path) (y z : X) (e : run f y a = run f y b) :
    run f z a = run f z b := by
  obtain ⟨w,rfl⟩ := all_slots r y
  obtain ⟨v,rfl⟩ := onto_word r w z
  rw [← join,← join] at e ⊢
  exact transfer r _ _ e v

theorem survives (r : Tests f x) (u v l t : Path) (y : X) :
    run f y (l ++ u ++ t) ≠ run f y (l ++ v ++ t) ↔ run f x u ≠ run f x v := by
  simp only [join]
  exact ⟨fun n e => n (congrArg (fun s => run f s l) (transfer r _ _ e _)),
    fun n e => n (uniform_eq r _ _ _ _ (inject r l _ _ e))⟩

theorem probe (r : Tests f x) (y z goal : X) (d : y ≠ z) :
    ∃ a b, run f y a = goal ∧ run f z a ≠ goal ∧ ∀ t, run f (run f t a) b = t := by
  obtain ⟨w,rfl⟩ := all_slots r y
  obtain ⟨u,e⟩ := all_slots r goal
  obtain ⟨t,h⟩ := onto_word r w x
  obtain ⟨p,rfl⟩ := all_slots r t
  have back (v) : run f (run f v w) p = v := by
    apply inject r w
    have l : run f x (w ++ p) = run f x [] := (join _ _ _ _).trans h
    have k := transfer r _ _ l (run f v w)
    rw [join] at k
    exact k
  let a := u ++ p
  have yes : run f (run f x w) a = goal := by unfold a; rw [join,back,e]
  obtain ⟨q,hq⟩ := onto_word r a x
  obtain ⟨b,rfl⟩ := all_slots r q
  have k : run f x (a ++ b) = run f x [] := (join _ _ _ _).trans hq
  have undo (v) : run f (run f v a) b = v := by
    apply inject r a
    exact (join _ _ _ _).symm.trans (transfer r _ _ k (run f v a))
  exact ⟨a,b,yes,fun h => d (inject r a _ _ (yes.trans h.symm)),
    undo⟩

#print axioms inject
#print axioms onto_word
#print axioms transfer
#print axioms uniform_eq
#print axioms survives
#print axioms probe
end TwistStudy.Memory.React.Formation.Raw
