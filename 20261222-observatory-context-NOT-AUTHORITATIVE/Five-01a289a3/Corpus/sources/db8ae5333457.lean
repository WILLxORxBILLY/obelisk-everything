import ContactAction

/-! Allow a report on histories with arbitrary range. Only two values
need occur. Even an occasional response that is unchanged on every quiet
extension costs a full additional bit in the asymmetric models. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {Y : Type} {f : Path → Y} {n : Nat}

def Report (m : Machine) (x : X) (f : Path → Y) :=
  (∀ a w, hit m a (act m w x) = false → f (a::w) = f w) ∧ ∃ u v, f u ≠ f v

theorem quiet_keep (p : Report m x f) (w : Path) (q : Quiet m (act m w x) u) :
    f (u ++ w) = f w := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    rw [List.cons_append,p.1,ih q.1]
    unfold act; rw [Auxiliary.at_append]; exact q.2

theorem independent_report (r : Reuse m x) (bad : ¬m.Regular) (p : Report m x f)
    (y : X) (w : Path) : ∃ t, act m t x = y ∧ f t = f w := by
  obtain ⟨u,_,q,e⟩ := bypass r bad (act m w x) y
  exact ⟨u ++ w,by unfold act; rw [Auxiliary.at_append]; exact e,quiet_keep p w q⟩

theorem trace_report (m : Machine) (x : X) : Report m x (trace m x) := by
  obtain ⟨w,_,e⟩ := single_hit m x
  exact ⟨fun a u h => by rw [trace,h,Bool.xor_false],w,[],by rw [e,trace]; decide⟩

def Fits (m : Machine) (x : X) (n : Nat) :=
  ∃ (code : Path → Fin n) (Y : Type) (f : Path → Y),
    Report m x f ∧ Reads code (Joint.actual m x) ∧ Reads code f

theorem bound {k : Nat} (code : Path → Fin n) (target : Path → Fin k)
    (h : ∀ u v, code u = code v → target u = target v)
    (sur : ∀ a, ∃ w, target w = a) : k ≤ n := by
  classical
  let index := fun a => Classical.choose (sur a)
  have e (a) : target (index a) = a := Classical.choose_spec (sur a)
  have injC (a b) (eq : code (index a) = code (index b)) : a = b :=
    (e a).symm.trans ((h _ _ eq).trans (e b))
  let l := (List.finRange k).map (fun a => code (index a))
  have nd : l.Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (injC _ _ e)) (List.nodup_finRange k))
  have sub : l ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  simpa only [l,List.length_map,List.length_finRange] using nd.length_le_of_subset sub

def tag (y : X) (b : Bool) : Fin 32 :=
  ⟨(name y).val + (if b then 16 else 0),by split <;> omega⟩

theorem tag_eq {a b : Bool} : tag y a = tag z b ↔ y = z ∧ a = b := by
  constructor
  · intro h
    have e : name y = name z ∧ a = b := by
      cases a <;> cases b <;> simp [tag,Fin.ext_iff] at h ⊢ <;> omega
    exact ⟨(pack_state _).symm.trans ((congrArg state e.1).trans (pack_state _)),e.2⟩
  · rintro ⟨rfl,rfl⟩; rfl

open Classical in
theorem minimum (r : Reuse m x) : Fits m x n ↔ (if m.Regular then 16 else 32) ≤ n := by
  classical
  have back : ∀ g : G, name (state g) = g := by decide +kernel
  constructor
  · rintro ⟨c,Y,f,p,h,j⟩
    split
    · apply bound c (fun w => name (act m w x)) (fun u v e =>
        congrArg name ((fibres _ _).mp h u v e))
      intro a
      obtain ⟨w,g⟩ := onto r x (state a)
      exact ⟨w,(congrArg name g).trans (back a)⟩
    · rename_i bad
      obtain ⟨u,v,diff⟩ := p.2
      apply bound c (fun w => tag (act m w x) (decide (f w = f u)))
      · intro a b e
        exact tag_eq.mpr ⟨(fibres _ _).mp h _ _ e,by rw [(fibres _ _).mp j a b e]⟩
      intro a
      let g : G := ⟨a.val%16,by omega⟩
      by_cases lo : a.val < 16
      · obtain ⟨w,l,q⟩ := independent_report r bad p (state g) v
        refine ⟨w,?_⟩
        apply Fin.ext; simp [tag,l,q,Ne.symm diff,back,g]; omega
      · obtain ⟨w,l,q⟩ := independent_report r bad p (state g) u
        refine ⟨w,?_⟩
        apply Fin.ext; simp [tag,l,q,back,g]; omega
  · intro e
    split at e
    · rename_i reg
      let c := fun w => Fin.castLE e (name (act m w x))
      have eq (a b) (q : c a = c b) : act m a x = act m b x := by
        have h : name (act m a x) = name (act m b x) := Fin.ext (congrArg (@Fin.val n) q)
        exact (pack_state _).symm.trans ((congrArg state h).trans (pack_state _))
      exact ⟨c,Bool,_,trace_report m x,(fibres _ _).mpr eq,
        (fibres _ _).mpr fun a b q => (fibres _ _).mp ((trace_iff r).mpr reg) _ _ (eq a b q)⟩
    · let c := fun w => Fin.castLE e (tag (act m w x) (trace m x w))
      have eq (a b) (q : c a = c b) : act m a x = act m b x ∧ trace m x a = trace m x b :=
        tag_eq.mp (Fin.ext (congrArg (@Fin.val n) q))
      exact ⟨c,Bool,_,trace_report m x,(fibres _ _).mpr fun a b q => (eq a b q).1,
        (fibres _ _).mpr fun a b q => (eq a b q).2⟩

#print axioms quiet_keep
#print axioms independent_report
#print axioms trace_report
#print axioms bound
#print axioms tag_eq
#print axioms minimum
end TwistStudy.Memory.React.Formation
