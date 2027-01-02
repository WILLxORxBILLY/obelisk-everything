import Layer

/-! Exact reachable frame sets. Frame equality is equality of the
entire future raw response by Layer.raw_iff. The lower bound holds
for every implementation, including implementations with unreachable
or unobserved extra states. -/
namespace ChangeQuestion.Cost
open Return Triangle Realize Factor Layer
set_option autoImplicit false

variable {Q S : Type} {M : Machine Q S} {s : S}
abbrev Key (Q : Type) := (Q → Bool) × (Q → Bool)
def Seen (M : Machine Q S) (s : S) (r : Q) (p : Key Q) :=
  ∃ w, frame M r (go M s w) = p

def row (E : Q → Q → Bool) (i : Q) (b : Bool) (j : Q) := xor b (skew E i j)
def Mixed (M : Machine Q S) (s : S) (r : Q) (p : Key Q) :=
  (∃ u, x M r (go M s u) = p.1) ∧
  (∃ i b, row (outer M s) i b = p.2)

/-- The all-ones ambiguity in the potential is fixed by an anchor
answer. Either the ambient skew has a triangle defect, or the
residual is just the anchored row up to a common bit. -/
def Ready (M : Machine Q S) (s : S) (r : Q) :=
  h M r s = row (outer M s) r (h M r s r)

theorem attain (E C : Q → Q → Bool) (r : Q) (d : ∀ i, E i i = false)
    (b : Binary C) : ∃ p, Stable (machine E) p ∧ Coherent (machine E) p ∧
    outer (machine E) p = E ∧ last (machine E) p = C ∧ Ready (machine E) p r := by
  obtain ⟨p,st,co,e,c,a⟩ := realize E C d b (fun i => xor (C i r) (skew E r i))
  refine ⟨p,st,co,e,c,?_⟩
  unfold Ready
  funext j
  rw [h,row,h,a,a,x,x,c,e,skew_diag]
  cases C r r <;> cases C j r <;> cases skew E r j <;> rfl

theorem mixed_upper (st : Stable M s) (co : Coherent M s) (r : Q)
    (init : Ready M s r) (p : Key Q) (seen : Seen M s r p) : Mixed M s r p := by
  obtain ⟨w,rfl⟩ := seen
  refine ⟨⟨w,rfl⟩,?_⟩
  cases e : w.reverse with
  | nil =>
    have z : w = [] := by simpa using congrArg List.reverse e
    subst w
    exact ⟨r,h M r s r,init.symm⟩
  | cons i u =>
    have z : w = u.reverse ++ [i] := by simpa using congrArg List.reverse e
    rw [z]
    refine ⟨i,xor (h M r (go M s u.reverse) i) (outer M s r i),?_⟩
    funext j
    change row _ _ _ _ = h M r (go M s (u.reverse ++ [i])) j
    rw [row,transition st co,Bool.xor_assoc,Bool.xor_comm (outer M s r i)]

theorem mixed_lower (st : Stable M s) (co : Coherent M s) (r : Q)
    (defect : ¬ Binary (skew (outer M s))) (p : Key Q)
    (hp : Mixed M s r p) : Seen M s r p := by
  obtain ⟨⟨w,hw⟩,l,b,hb⟩ := hp
  unfold Binary at defect
  obtain ⟨i,hi⟩ := Classical.not_forall.mp defect
  obtain ⟨j,hj⟩ := Classical.not_forall.mp hi
  obtain ⟨k,hk⟩ := Classical.not_forall.mp hj
  let a := dbl w i
  let v := dbl (dbl (dbl a j) k) i
  have flip : h M r (go M s v) l = !(h M r (go M s a) l) :=
    (cycle st co r w i j k hk).2 l
  have choose : ∃ u, x M r (go M s u) = p.1 ∧ h M r (go M s u) l = b := by
    by_cases g : h M r (go M s a) l = b
    · exact ⟨a,(double_x st co r w i).trans hw,g⟩
    refine ⟨v,by simp only [v,a,double_x st co,hw],?_⟩
    rw [flip]
    revert g
    cases b <;> cases h M r (go M s a) l <;> decide
  obtain ⟨u,ex,eh⟩ := choose
  refine ⟨dbl u l,Prod.ext ((double_x st co r u l).trans ex) ?_⟩
  rw [← hb]
  funext t
  exact (double_h st co r u l t).trans (by rw [eh]; rfl)

def tag (M : Machine Q S) (s : S) (r : Q) (w : List Q) : Key Q :=
  (x M r (go M s w),row (outer M s) r (xor (h M r s r) (column (outer M s) w r)))

theorem tag_iff (st : Stable M s) (co : Coherent M s) (r : Q) (w v : List Q) :
    tag M s r w = tag M s r v ↔ column (outer M s) w = column (outer M s) v := by
  rw [tag,tag,Prod.mk.injEq,x_iff st co,future st co]
  constructor
  · rintro ⟨e,f⟩
    have atR := congrFun f r
    simp only [row,skew_diag,Bool.xor_false,Bool.xor_right_inj] at atR
    funext j
    have a := congrFun (congrFun e j) r
    rw [effect,effect,atR] at a
    exact Bool.xor_left_inj.mp a
  · intro eq
    unfold effect
    rw [eq]
    exact ⟨rfl,rfl⟩

private theorem extend (st : Stable M s) (co : Coherent M s) (r : Q)
    (ok : Binary (skew (outer M s))) (u : List Q) (c : Bool)
    (eq : h M r (go M s u) = row (outer M s) r c) (v : List Q) :
    h M r (go M s (u ++ v)) = row (outer M s) r (xor c (column (outer M s) v r)) := by
  induction v generalizing c u with
  | nil => simpa [column,parity] using eq
  | cons i v ih =>
    have a : h M r (go M s (u ++ [i])) = row (outer M s) r (xor c (outer M s r i)) := by
      funext j
      rw [transition st co,eq,row,row,← ok r i j]
      generalize skew (outer M s) r i = y
      generalize skew (outer M s) i j = z
      cases c <;> cases y <;> cases z <;> cases outer M s r i <;> rfl
    rw [show u ++ i::v = (u ++ [i]) ++ v by simp,ih _ _ a,column,column,parity,Bool.xor_assoc]

theorem binary_upper (st : Stable M s) (co : Coherent M s) (r : Q)
    (ok : Binary (skew (outer M s))) (init : Ready M s r) (w : List Q) :
    frame M r (go M s w) = tag M s r w := by
  exact Prod.ext rfl (extend st co r ok [] (h M r s r) init w)

theorem binary_lower (st : Stable M s) (co : Coherent M s) (r : Q)
    (ok : Binary (skew (outer M s))) (w : List Q) :
    Seen M s r (tag M s r w) := by
  have e : h M r (go M s (dbl [] r)) = row (outer M s) r (h M r s r) :=
    funext fun j => double_h st co r [] r j
  refine ⟨dbl [] r ++ w,Prod.ext ?_ (extend st co r ok _ _ e w)⟩
  change x M r (go M s (dbl [] r ++ w)) = x M r (go M s w)
  rw [x_iff st co]
  apply Triangle.same st co
  intro f
  simp [dbl,parity]

end ChangeQuestion.Cost
#print axioms ChangeQuestion.Cost.attain
#print axioms ChangeQuestion.Cost.mixed_upper
#print axioms ChangeQuestion.Cost.mixed_lower
#print axioms ChangeQuestion.Cost.tag_iff
#print axioms ChangeQuestion.Cost.binary_upper
#print axioms ChangeQuestion.Cost.binary_lower
