import LiveConclusion

/-! A single endpoint is a different observation from a current write.
With both strict handoffs available no endpoint-only controller can
even choose a valid continuation. Arbitrary coding costs, retaining
the endpoint, distinguish free choice from a fixed field request. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

variable {g : Moves}

def now (g : Moves) (x : Point) (h : Hist s) := eval g x h.path
def AllowedNext (q : Hist s → Label) := ∀ h, q h ≠ h.last
def saved (g : Moves) (x : Point) (q : Hist s → Label) (h : Hist s) := (now g x h,q h)

theorem misses (p : Base g x) (s : Label) (y : Point) (j : Label) :
    ∃ h : Hist s, now g x h = y ∧ ¬menu h j := by
  obtain ⟨h,k⟩ := all_edges p s y j
  exact ⟨h,congrArg Prod.fst k,fun n => n (congrArg Prod.snd k).symm⟩

theorem no_choice (p : Base g x) (s : Label) (q : Hist s → Label) (ok : AllowedNext q) :
    ¬Recovers (now g x (s := s)) q := by
  intro r
  let h := initial s
  obtain ⟨k,e,t⟩ := misses p s (now g x h) (q h)
  exact t (by unfold menu; rw [← criterion.mp r k h e]; exact ok k)

theorem all_answers (r : Reuse m x) (s : Label) (b d : Bool) (y : Point) (j : Label) :
    ∃ h : Hist s, saved (moves m) x (reply (follow d) b) h = (y,j) := by
  obtain ⟨w,k⟩ := (abc r).onto y
  obtain ⟨i,a⟩ := (by decide : ∀ c d j, ∃ i, answer i c d = j) (color b w) d j
  obtain ⟨v,l,e,t⟩ := pad (abc r).cancel x s w i
  refine ⟨⟨i,v,l⟩,Prod.ext (e.trans k) ?_⟩
  change answer i (color b v) d = j
  unfold color at a ⊢
  rw [t,a]

theorem fixed_price (r : Reuse m x) (s : Label) (b d : Bool) (n : Nat) :
    FitsIn (saved (moves m) x (reply (follow d) b) (s := s)) n ↔ 48 ≤ n := by
  apply count (fun h => small (saved (moves m) x (reply (follow d) b) h))
  · exact fun _ _ => small_eq _ _
  · intro t
    obtain ⟨y,i,l⟩ := small_full t
    obtain ⟨h,k⟩ := all_answers r s b d y i
    exact ⟨h,(congrArg small k).trans l⟩

def free (h : Hist s) : Label := if h.last = 0 then 1 else 0
theorem free_ok (s : Label) : AllowedNext (free (s := s)) := by
  intro h
  unfold free
  split <;> grind

def addr (t : Fin 32) : Point :=
  (⟨t.val%4,by omega⟩,⟨t.val/4%4,by omega⟩)
theorem addr_inj (a b : Fin 32) (e : addr a = addr b) (k : (a.val < 16 ↔ b.val < 16)) : a = b := by
  simp only [addr,Prod.ext_iff,Fin.ext_iff] at e
  exact Fin.ext (by omega)

theorem lower (p : Base g x) (q : Hist s → Label) (a : AllowedNext q) {n : Nat}
    (fit : FitsIn (saved g x q) n) : 32 ≤ n := by
  classical
  have two (y : Point) : ∃ h k : Hist s, now g x h = y ∧ now g x k = y ∧ q h ≠ q k := by
    obtain ⟨h,l⟩ := all_edges p s y 0
    obtain ⟨k,e,t⟩ := misses p s y (q h)
    exact ⟨h,k,congrArg Prod.fst l,e,fun z => t (z.symm ▸ a k)⟩
  let h (y) := Classical.choose (two y)
  let k (y) := Classical.choose (Classical.choose_spec (two y))
  have info (y) : now g x (h y) = y ∧ now g x (k y) = y ∧ q (h y) ≠ q (k y) :=
    Classical.choose_spec (Classical.choose_spec (two y))
  let u (i : Fin 32) := if i.val < 16 then h (addr i) else k (addr i)
  obtain ⟨f,t⟩ := fit
  have inj (i j) (e : f (u i) = f (u j)) : i = j := by
    have eq := criterion.mp t _ _ e
    have at_addr (i) : now g x (u i) = addr i := by
      unfold u; split; exact (info _).1; exact (info _).2.1
    obtain ⟨l,r⟩ := Prod.mk.inj eq
    rw [at_addr,at_addr] at l
    apply addr_inj _ _ l
    unfold u at r
    rw [l] at r
    split at r <;> split at r <;> first | contradiction | omega |
      exact False.elim ((info _).2.2 r) | exact False.elim ((info _).2.2 r.symm)
  let v := (List.finRange 32).map (fun i => f (u i))
  have nd : v.Nodup := (List.pairwise_map (f := fun i => f (u i))).mpr
    (List.Pairwise.imp (fun ne eq => ne (inj _ _ eq)) (List.nodup_finRange 32))
  have sub : v ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  simpa only [v,List.length_map,List.length_finRange] using nd.length_le_of_subset sub

theorem free_price (p : Base g x) (s : Label) (n : Nat) :
    (∃ q : Hist s → Label, AllowedNext q ∧ FitsIn (saved g x q) n) ↔ 32 ≤ n := by
  refine ⟨fun ⟨_,a,h⟩ => lower p _ a h,fun t => ⟨free,free_ok _,?_⟩⟩
  let code (h : Hist s) : Fin n :=
    ⟨(index (now g x h)).val + (if h.last = 0 then 16 else 0),by
      have := (index (now g x h)).isLt; split <;> omega⟩
  refine ⟨code,criterion.mpr fun h k e => ?_⟩
  have l := congrArg Fin.val e
  simp only [code] at l
  have i := (index (now g x h)).isLt
  have j := (index (now g x k)).isLt
  apply Prod.ext
  · change now g x h = now g x k
    apply inj_index
    exact Fin.ext (by split at l <;> split at l <;> omega)
  · change free h = free k
    unfold free
    split <;> split <;> first | rfl | simp_all <;> omega

#print axioms misses
#print axioms no_choice
#print axioms all_answers
#print axioms fixed_price
#print axioms free_ok
#print axioms addr_inj
#print axioms lower
#print axioms free_price
end TwistStudy.Memory.React.Formation.Handoff
