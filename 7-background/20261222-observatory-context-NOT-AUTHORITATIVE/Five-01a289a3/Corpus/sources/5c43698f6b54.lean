import HistorySwitch

/-! Paired reachability and cancellation. The two copies can be driven
by a common word. No inverse command is added to the language. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def Pair (m : Machine) (x : X) (d : Path) (a b : X) :=
  ∃ w, act m w x = a ∧ act m (change d w) x = b

theorem forward (a : Key) (p : Pair m x d y z) :
    Pair m x d (step m a y) (act m d (step m a z)) := by
  obtain ⟨w,rfl,rfl⟩ := p
  exact ⟨a::w,rfl,next _ _ _ _ _⟩

theorem same_view (h : Swap m i j d) (p : Pair m x d y z) : z.1 = y.1 := by
  obtain ⟨w,rfl,rfl⟩ := p
  induction w with
  | nil => rfl
  | cons a w ih =>
    change (act m (change d (a::w)) x).1 = (step m a (act m w x)).1
    rw [next,hidden h,visible,visible,ih]

theorem pack_state (x : X) : state (name x) = x := by
  rcases x with ⟨a,b⟩; revert a b; decide

def encode (s : X × X) : Fin 256 := ⟨(name s.1).val + 16*(name s.2).val,by omega⟩
def unpack (n : Fin 256) : X × X :=
  (state ⟨n.val%16,by omega⟩,state ⟨n.val/16,by omega⟩)
theorem unpack_encode (s : X × X) : unpack (encode s) = s := by
  have e (a b : G) : (a.val + 16*b.val)%16 = a.val ∧ (a.val + 16*b.val)/16 = b.val := by omega
  obtain ⟨p,q⟩ := e (name s.1) (name s.2)
  unfold unpack encode
  exact Prod.ext ((congrArg state (Fin.ext p)).trans (pack_state s.1))
    ((congrArg state (Fin.ext q)).trans (pack_state s.2))

theorem backwards (P : X × X → Prop) (f : X × X → X × X)
    (injF : ∀ a b, f a = f b → a = b) (cl : ∀ s, P s → P (f s))
    (s : X × X) (p : P (f s)) : P s := by
  classical
  let code := fun a => encode (f a)
  let l := (List.finRange 256).filter (fun n => decide (P (unpack n)))
  have mem (t) : encode t ∈ l ↔ P t := by simp [l,unpack_encode]
  have un (n : Fin 256) : encode (unpack n) = n :=
    (by decide +kernel : ∀ j, encode (unpack j) = j) n
  have nd : l.Nodup := List.Pairwise.filter _ (List.nodup_finRange 256)
  have good : (l.map (fun n => code (unpack n))).Nodup := by
    apply List.pairwise_map.mpr
    refine List.Pairwise.imp (fun {a b} ne eq => ne ?_) nd
    have e := injF _ _ ((unpack_encode _).symm.trans
      ((congrArg unpack eq).trans (unpack_encode _)))
    exact (un a).symm.trans ((congrArg encode e).trans (un b))
  by_cases t : code s ∈ l.map (fun n => code (unpack n))
  · obtain ⟨n,u,v⟩ := List.mem_map.mp t
    have eq := injF _ _ ((unpack_encode _).symm.trans
      ((congrArg unpack v).trans (unpack_encode _)))
    rw [← eq]; exact of_decide_eq_true (List.mem_filter.mp u).2
  · have sub : code s :: l.map (fun n => code (unpack n)) ⊆ l := by
      intro n u
      rcases List.mem_cons.mp u with rfl|a
      · exact (mem _).mpr p
      obtain ⟨j,v,rfl⟩ := List.mem_map.mp a
      exact (mem _).mpr (cl _ (of_decide_eq_true (List.mem_filter.mp v).2))
    have lt := (List.nodup_cons.mpr ⟨t,good⟩).length_le_of_subset sub
    rw [List.length_cons,List.length_map] at lt
    omega

theorem cancel_step (a : Key) :
    Pair m x d (step m a y) (act m d (step m a z)) ↔ Pair m x d y z := by
  refine ⟨?_,forward a⟩
  apply backwards (fun s => Pair m x d s.1 s.2)
    (fun s => (step m a s.1,act m d (step m a s.2))) _ (fun _ => forward a) (y,z)
  intro u v e
  exact Prod.ext (inj m a _ _ (congrArg Prod.fst e))
    (inj m a _ _ (Back.injective_word m d _ _ (congrArg Prod.snd e)))

#print axioms same_view
#print axioms backwards
#print axioms cancel_step
#print axioms forward
#print axioms pack_state
#print axioms unpack_encode
end TwistStudy.Memory.React
