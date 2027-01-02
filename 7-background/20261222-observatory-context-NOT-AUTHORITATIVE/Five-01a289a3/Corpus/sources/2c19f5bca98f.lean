import ChangedTransport

/-! Despite the possible four-way ambiguity of the changed record,
a single changed transport adds at most a binary choice to the
original record. On every asymmetric history both choices occur. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

theorem two_values (f : away t s d = 2) (w : Path) :
    away t s (change d w) = away t s w ∨
    away t s (change d w) = prod t 2 (away t s w) := by
  induction w with
  | nil => exact .inl rfl
  | cons a w ih =>
    rw [change,(Joint.append _ _ _ _).2,f,away,away]
    rcases ih with e|e
    · exact .inr (by rw [e])
    · rw [e]; exact .inl ((by decide +kernel : ∀ t u v,
        prod t 2 (prod t u (prod t 2 v)) = prod t u v) _ _ _)

def bitCode (m : Machine) (x : X) (d : Path) (t : Bool) (s : Send) (w : Path) : Fin 32 :=
  ⟨(name (act m w x)).val + (if away t s (change d w) = away t s w then 0 else 16),
    by split <;> omega⟩

theorem bit_exact (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (u v : Path) :
    bitCode m x d t s u = bitCode m x d t s v ↔
    act m u x = act m v x ∧ Equivalent (after c d) u v := by
  have e : act m u x = act m v x → away t s u = away t s v :=
    fun a => (p _ _).mp (((shares_iff r p).mp b).2 u v a)
  rw [equiv_after,p]
  constructor
  · intro q
    have y : name (act m u x) = name (act m v x) := by
      simp only [bitCode,Fin.ext_iff] at q ⊢; split at q <;> split at q <;> omega
    have a := (pack_state _).symm.trans ((congrArg state y).trans (pack_state _))
    refine ⟨a,?_⟩
    have l := two_values (sign r h p b) u
    have k := two_values (sign r h p b) v
    simp only [bitCode,Fin.ext_iff,y,e a] at q l
    grind
  · rintro ⟨q,k⟩
    simp only [bitCode,q,k,e q]

theorem full_code (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (p : Models c t s) (b : CommonBit m x c) (a : Fin 32) :
    ∃ w, bitCode m x d t s w = a := by
  let g : G := ⟨a.val%16,by omega⟩
  have e : name (state g) = g := (by decide +kernel : ∀ j : G, name (state j) = j) g
  have desc (u v) (q : act m u x = act m v x) :=
    (p _ _).mp (((shares_iff r p).mp b).2 u v q)
  have base := diagonal r bad d (state g)
  by_cases n : a.val < 16
  · obtain ⟨w,l,q⟩ := base
    have same := desc _ _ (q.trans l.symm)
    refine ⟨w,?_⟩
    apply Fin.ext; simp only [bitCode,l,e,same,ite_true,g]; omega
  · obtain ⟨w,l,q⟩ := (independent r bad _ _).mpr base
    have mve : act m (change d w) x = act m (d ++ w) x := by
      rw [q]; unfold act at l ⊢; rw [at_append,l]
    have eq := desc _ _ mve
    rw [(Joint.append _ _ _ _).2,sign r h p b] at eq
    have no : away t s (change d w) ≠ away t s w := by
      rw [eq]; exact (by decide : ∀ t u, prod t 2 u ≠ u) _ _
    refine ⟨w,?_⟩
    apply Fin.ext; simp only [bitCode,l,e,ite_eq_right no,g]; omega

theorem extra_bit (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (p : Models c t s) (b : CommonBit m x c) : Least m x (after c d) 32 := by
  classical
  refine ⟨⟨_,fun u v => (bit_exact r h p b u v).mp⟩,?_⟩
  rintro n ⟨code,good⟩
  let index := fun a => Classical.choose (full_code r bad h p b a)
  have hit (a) : bitCode m x d t s (index a) = a := Classical.choose_spec (full_code r bad h p b a)
  have injC (a v) (eq : code (index a) = code (index v)) : a = v :=
    (hit a).symm.trans (((bit_exact r h p b _ _).mpr (good _ _ eq)).trans (hit v))
  let l := (List.finRange 32).map (fun a => code (index a))
  have nd : l.Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (injC _ _ e)) (List.nodup_finRange 32))
  have sub : l ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  simpa only [l,List.length_map,List.length_finRange] using nd.length_le_of_subset sub

#print axioms two_values
#print axioms bit_exact
#print axioms full_code
#print axioms extra_bit
end TwistStudy.Memory.React
