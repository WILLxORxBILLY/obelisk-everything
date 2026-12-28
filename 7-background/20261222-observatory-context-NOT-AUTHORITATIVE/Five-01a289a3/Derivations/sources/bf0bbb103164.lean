import LiveReference

/-! Deterministic records of unrestricted length. Keep the observed
write, and optionally the reply to one given side request. The encoder
and decoder may be arbitrary. Counts concern reachable data values. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

variable {A B : Type} {n k₀ : Nat}
def FitsIn (f : A → B) (n : Nat) := ∃ code : A → Fin n, Recovers code f

theorem count {t : A → B} (c : A → Fin k₀) (e : ∀ u v, c u = c v ↔ t u = t v)
    (full : ∀ i, ∃ w, c w = i) :
    FitsIn t n ↔ k₀ ≤ n := by
  classical
  constructor
  · rintro ⟨a,h⟩
    let rep := fun i => Classical.choose (full i)
    have back (i) : c (rep i) = i := Classical.choose_spec (full i)
    have inj (i j) (eq : a (rep i) = a (rep j)) : i = j :=
      (back i).symm.trans (((e _ _).mpr (criterion.mp h _ _ eq)).trans (back j))
    let l := (List.finRange k₀).map (fun i => a (rep i))
    have nd : l.Nodup := List.pairwise_map.mpr
      (List.Pairwise.imp (fun ne p => ne (inj _ _ p)) (List.nodup_finRange k₀))
    have sub : l ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
    simpa only [l,List.length_map,List.length_finRange] using nd.length_le_of_subset sub
  · intro p
    exact ⟨fun u => Fin.castLE p (c u),criterion.mpr fun u v q =>
      (e _ _).mp (Fin.ext (congrArg (@Fin.val n) q))⟩

def small (a : Point × Label) : Fin 48 := ⟨3*(index a.1).val+a.2.val,by omega⟩
def large (a : Point × Label) (c : Bool) : Fin 96 :=
  ⟨(small a).val + (if c then 48 else 0),by split <;> omega⟩

theorem small_eq (a b : Point × Label) : small a = small b ↔ a = b := by
  constructor
  · intro h
    simp only [small,Fin.ext_iff] at h
    exact Prod.ext (inj_index _ _ (Fin.ext (by omega))) (Fin.ext (by omega))
  · exact congrArg small

theorem small_full (t : Fin 48) : ∃ y i, small (y,i) = t := by
  refine ⟨(⟨t.val/3%4,by omega⟩,⟨t.val/12,by omega⟩),⟨t.val%3,by omega⟩,?_⟩
  simp only [small,index,Fin.ext_iff]
  omega

theorem large_eq (a z : Point × Label) (b c : Bool) :
    large a b = large z c ↔ a = z ∧ b = c := by
  rw [← small_eq]
  cases b <;> cases c <;> simp [large,Fin.ext_iff] <;> omega

theorem large_full (t : Fin 96) : ∃ y i b, large (y,i) b = t := by
  obtain ⟨y,i,h⟩ := small_full ⟨t.val%48,by omega⟩
  refine ⟨y,i,decide (48 ≤ t.val),?_⟩
  apply Fin.ext; simp only [large,h,decide_eq_true_eq]; split <;> omega

theorem edge_cost (p : Base g x) (s : Label) (n : Nat) :
    FitsIn (observe g x (s := s)) n ↔ 48 ≤ n := by
  apply count (fun h => small (edge g x h))
  · intro h k; rw [small_eq,observed p]
  · intro t
    obtain ⟨y,i,e⟩ := small_full t
    obtain ⟨h,q⟩ := all_edges p s y i
    exact ⟨h,(congrArg small q).trans e⟩

def task (g : Moves) (x : Point) (d : Bool) (u : Trial s) := (hidden g x u,absolute d u)
def pack (g : Moves) (x : Point) (u : Trial s) :=
  large (edge g x u.2) (color u.1 u.2.path)

theorem pack_iff (p : Base g x) (d : Bool) (u v : Trial s) :
    pack g x u = pack g x v ↔ task g x d u = task g x d v := by
  simp only [pack,large_eq,task,hidden,Prod.mk.injEq,observed p]
  apply and_congr_right
  intro e
  have a : u.2.last = v.2.last := congrArg Prod.snd e
  unfold absolute reply follow
  rw [a,unique_color]

theorem unknown_cost (p : Base g x) (s : Label) (d : Bool) (n : Nat) :
    FitsIn (task g x d (s := s)) n ↔ 96 ≤ n := by
  apply count (pack g x) (pack_iff p d)
  intro t
  obtain ⟨y,i,b,e⟩ := large_full t
  obtain ⟨u,q,k⟩ := hidden_full p s y i b
  exact ⟨u,by unfold pack; rw [q,k,e]⟩

def ordered (g : Moves) (x : Point) (b d : Bool) (h : Hist s) := task g x d (b,h)

theorem fixed_cost (p : Base g x) (a : Fixed g x) (s : Label) (b d : Bool) (n : Nat) :
    FitsIn (ordered g x b d (s := s)) n ↔ 48 ≤ n := by
  apply count (fun h => small (edge g x h))
  · intro h k
    rw [small_eq,← observed p]
    constructor
    · intro e
      exact Prod.ext e (criterion.mp ((policy_iff p (.inl a) s b (follow d)).mpr (.inl a)) _ _ e)
    · exact fun e => congrArg Prod.fst e
  · intro t
    obtain ⟨y,i,e⟩ := small_full t
    obtain ⟨h,q⟩ := all_edges p s y i
    exact ⟨h,(congrArg small q).trans e⟩

theorem double_cost (p : Base g x) (a : Double g x) (s : Label) (b d : Bool) (n : Nat) :
    FitsIn (ordered g x b d (s := s)) n ↔ 96 ≤ n := by
  apply count (fun h => pack g x (b,h)) (fun _ _ => pack_iff p d _ _)
  intro t
  obtain ⟨y,i,c,e⟩ := large_full t
  obtain ⟨h,q,k⟩ := all_fibres p a s b y i c
  exact ⟨h,by change large (edge g x h) (color b h.path) = t; rw [q,k,e]⟩

#print axioms count
#print axioms small_eq
#print axioms small_full
#print axioms large_eq
#print axioms large_full
#print axioms edge_cost
#print axioms pack_iff
#print axioms unknown_cost
#print axioms fixed_cost
#print axioms double_cost
end TwistStudy.Memory.React.Formation.Handoff
