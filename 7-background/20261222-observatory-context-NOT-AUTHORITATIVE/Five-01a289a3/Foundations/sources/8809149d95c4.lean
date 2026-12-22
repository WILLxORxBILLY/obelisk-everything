import FullAccessControl

/-! The joint minima can be realized online, with reversible updates
on the whole code alphabet. Unused labels may be left fixed. The
code also admits composition of two independently stored histories. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def Stream (m : Machine) (x : X) (d : Path) (n : Nat) :=
  ∃ code : Path → Fin n, ∃ advance : Key → Fin n → Fin n,
    (∀ u v, code u = code v ↔ joint m x d u = joint m x d v) ∧
    (∀ a w, advance a (code w) = code (a::w)) ∧
    (∀ a y z, advance a y = advance a z → y = z) ∧
    (∀ a y, ∃ z, advance a z = y) ∧
    Reads (fun p : Path × Path => (code p.1,code p.2)) (fun p => code (p.1 ++ p.2))

theorem onto_fin {n : Nat} (f : Fin n → Fin n) (injF : ∀ a b, f a = f b → a = b)
    (y : Fin n) : ∃ z, f z = y := by
  have nd : ((List.finRange n).map f).Nodup :=
    List.pairwise_map.mpr
      (List.Pairwise.imp (fun ne eq => ne (injF _ _ eq)) (List.nodup_finRange n))
  by_cases p : y ∈ (List.finRange n).map f
  · obtain ⟨i,_,e⟩ := List.mem_map.mp p
    exact ⟨i,e⟩
  have sub : y :: (List.finRange n).map f ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  have k := (List.nodup_cons.mpr ⟨p,nd⟩).length_le_of_subset sub
  rw [List.length_cons,List.length_map] at k; omega

theorem prefix_eq (m : Machine) (x : X) (d : Path) (a : Key) (u v : Path) :
    joint m x d (a::u) = joint m x d (a::v) ↔ joint m x d u = joint m x d v := by
  simp only [joint,Prod.mk.injEq,next]
  change (step m a (act m u x) = step m a (act m v x) ∧ _) ↔ _
  exact ⟨fun e => ⟨inj m a _ _ e.1,inj m a _ _ (Back.injective_word m d _ _ e.2)⟩,
    fun e => ⟨congrArg _ e.1,congrArg _ (congrArg _ e.2)⟩⟩

theorem distribute (d u v : Path) : change d (u ++ v) = change d u ++ change d v := by
  induction u with
  | nil => rfl
  | cons a w ih => simp only [List.cons_append,change,ih,List.append_assoc]

theorem online (r : Reuse m x) (d : Path) (n : Nat) :
    Stream m x d n ↔ FitsBoth m x d n := by
  classical
  constructor
  · rintro ⟨code,_,e,_⟩
    exact ⟨code,(fibres _ _).mpr fun u v => (e u v).mp⟩
  rintro ⟨raw,read⟩
  let choose := fun s : X × X => if h : ∃ w, joint m x d w = s then Classical.choose h else []
  let code := fun w => raw (choose (joint m x d w))
  have ok (w) : joint m x d (choose (joint m x d w)) = joint m x d w := by
    unfold choose
    rw [dite_eq_left (show ∃ u, joint m x d u = joint m x d w from ⟨w,rfl⟩)]
    exact Classical.choose_spec (show ∃ u, joint m x d u = joint m x d w from ⟨w,rfl⟩)
  have eq (u v) : code u = code v ↔ joint m x d u = joint m x d v := by
    refine ⟨fun e => (ok u).symm.trans (((fibres _ _).mp read _ _ e).trans (ok v)),?_⟩
    intro e; unfold code; rw [e]
  let advance := fun a y => if h : ∃ w, code w = y then code (a::Classical.choose h) else y
  have advance_ok (a w) : advance a (code w) = code (a::w) := by
    unfold advance
    rw [dite_eq_left (show ∃ u, code u = code w from ⟨w,rfl⟩)]
    apply (eq _ _).mpr
    apply (prefix_eq _ _ _ _ _ _).mpr
    exact (eq _ _).mp (Classical.choose_spec (show ∃ u, code u = code w from ⟨w,rfl⟩))
  have inject (a y z) (e : advance a y = advance a z) : y = z := by
    by_cases l : ∃ w, code w = y
    · obtain ⟨u,rfl⟩ := l
      rw [advance_ok] at e
      by_cases k : ∃ w, code w = z
      · obtain ⟨v,rfl⟩ := k
        rw [advance_ok] at e
        exact (eq _ _).mpr ((prefix_eq _ _ _ _ _ _).mp ((eq _ _).mp e))
      rw [show advance a z = z from dite_eq_right k] at e
      exact False.elim (k ⟨_,e⟩)
    rw [show advance a y = y from dite_eq_right l] at e
    by_cases k : ∃ w, code w = z
    · obtain ⟨v,rfl⟩ := k
      rw [advance_ok] at e
      exact False.elim (l ⟨_,e.symm⟩)
    rwa [show advance a z = z from dite_eq_right k] at e
  refine ⟨code,advance,eq,advance_ok,inject,fun a => onto_fin _ (inject a),(fibres _ _).mpr ?_⟩
  rintro ⟨u,v⟩ ⟨p,q⟩ e
  obtain ⟨a,b⟩ := Prod.mk.inj e
  have l := Prod.mk.inj ((eq u p).mp a)
  have k := Prod.mk.inj ((eq v q).mp b)
  apply (eq _ _).mpr
  simp only [joint,distribute]
  exact Prod.ext (comp r _ _ _ _ l.1 k.1) (comp r _ _ _ _ l.2 k.2)

theorem stream_minimum (r : Reuse m x) {k : Nat} (h : Exact m x d k) :
    Minimum (Stream m x d) (16*k) :=
  ⟨(online r _ _).mpr h.1.1,fun _ e => h.1.2 _ ((online r _ _).mp e)⟩

#print axioms onto_fin
#print axioms prefix_eq
#print axioms distribute
#print axioms online
#print axioms stream_minimum
end TwistStudy.Memory.React
