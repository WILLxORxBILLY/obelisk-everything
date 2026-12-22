import RawReturn

/-! Lift an injection of the reachable subset by fixing its complement.
Finiteness then gives surjectivity. The derived return of ABC supplies
a left inverse on the reachable subset by reuse. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def OneOne (a : Reach f x → Reach f x) := ∀ y z, a y = a z → y = z

theorem surj {a : Reach f x → Reach f x} (h : OneOne a) (y : Reach f x) :
    ∃ z, a z = y := by
  classical
  let g (s : X) := if p : ∃ w, run f x w = s then (a ⟨s,p⟩).val else s
  have injG (u v : X) (e : g u = g v) : u = v := by
    unfold g at e
    split at e <;> split at e
    · exact congrArg Subtype.val (h _ _ (Subtype.ext e))
    · rename_i p n
      exact False.elim (n (e ▸ (a ⟨u,p⟩).property))
    · rename_i n p
      exact False.elim (n (e.symm ▸ (a ⟨v,p⟩).property))
    · exact e
  have injN (s t : X) (e : name s = name t) : s = t :=
    (pack_state _).symm.trans ((congrArg state e).trans (pack_state _))
  have same : ∀ i : Fin 16, name (state i) = i := by decide +kernel
  obtain ⟨i,e⟩ := onto_fin (fun i => name (g (state i))) (fun i j e =>
    (same i).symm.trans ((congrArg name (injG _ _ (injN _ _ e))).trans (same j))) (name y.val)
  have q := injN _ _ e
  change g (state i) = y.val at q
  unfold g at q
  split at q
  · exact ⟨_,Subtype.ext q⟩
  · rename_i n; exact False.elim (n (q.symm ▸ y.property))

theorem cancel (r : Tests f x) (i : Key) : OneOne (put (f := f) (x := x) i) := by
  obtain ⟨w,e⟩ := returns r
  have l : play (w ++ [0,1,2]) o = play [] o := by
    apply Subtype.ext; rw [play_val,join,← play_val (y := o),← play_val]
    exact congrArg Subtype.val e
  have left (y : Reach f x) : play w (T y) = y := by
    have h := congrArg Subtype.val (slide r _ _ l y)
    rw [play_val,join] at h
    exact Subtype.ext ((play_val _ _).trans h)
  have t : OneOne (T (f := f) (x := x)) :=
    fun a b p => (left a).symm.trans ((congrArg (play w) p).trans (left b))
  have c : OneOne (put (f := f) (x := x) 2) :=
    fun a b p => t _ _ (congrArg (fun z => put 0 (put 1 z)) p)
  have ab : OneOne (fun y : Reach f x => put 0 (put 1 y)) := by
    intro y z p
    obtain ⟨u,rfl⟩ := surj c y
    obtain ⟨v,rfl⟩ := surj c z
    exact congrArg (put 2) (t u v p)
  have b : OneOne (put (f := f) (x := x) 1) := fun y z p => ab _ _ (congrArg (put 0) p)
  rcases (by decide : ∀ a : Key, a = 0 ∨ a = 1 ∨ a = 2) i with rfl|rfl|rfl
  · intro y z p
    obtain ⟨u,rfl⟩ := surj b y
    obtain ⟨v,rfl⟩ := surj b z
    exact congrArg (put 1) (ab u v p)
  · exact b
  · exact c

theorem keep (r : Tests f x) (w : Path) : OneOne (play (f := f) (x := x) w) := by
  induction w with
  | nil => exact fun _ _ e => e
  | cons i w ih => exact fun _ _ e => ih _ _ (cancel r i _ _ e)

#print axioms surj
#print axioms cancel
#print axioms keep
end TwistStudy.Memory.React.Formation.Raw
