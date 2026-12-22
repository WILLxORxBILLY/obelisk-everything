import Rate

/-! How much actual coincidence is forced by different questions alone?
Data retain a count of disagreements for each of the 12 ordered settings
x ≠ y on a fixed population of pairs (p,q). No coincidence is promised. -/
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false

def settings : List (G × G) :=
  (allG.flatMap fun x => allG.map fun y => (x,y)).filter fun z => z.1 != z.2

def errors (w : Table) (t x y : G) : Nat :=
  (w.filter fun z => read z.1 z.2 x y != read t t x y).length

def score (w : Table) (t : G) :=
  (settings.map fun z => errors w t z.1 z.2).sum

def disagrees (w : Table) (x y : G) :=
  (w.filter fun z => read z.1 z.2 x y).length

def same (u v : Table) :=
  u.length = v.length ∧ ∀ x y, x ≠ y → disagrees u x y = disagrees v x y

theorem same_refl (u : Table) : same u u := ⟨rfl,fun _ _ _ => rfl⟩

theorem complement (w : Table) (t x y : G) :
    errors w t x y = if read t t x y then w.length - disagrees w x y else disagrees w x y := by
  have e (a : G × G) : (read a.1 a.2 x y != false) = read a.1 a.2 x y := by
    cases read a.1 a.2 x y <;> rfl
  have aux : (w.filter (fun z => read z.1 z.2 x y != true)).length +
      (w.filter (fun z => read z.1 z.2 x y)).length = w.length := by
    induction w with
    | nil => rfl
    | cons z w ih =>
      simp only [List.filter_cons,List.length_cons]
      cases h : read z.1 z.2 x y <;> simp at ih ⊢ <;> omega
  unfold errors disagrees
  cases h : read t t x y
  · simp only [e]; rfl
  · simp only [↓reduceIte]; omega

theorem score_same {u v : Table} (e : same u v) (t : G) : score u t = score v t := by
  unfold score
  congr 1
  apply List.map_congr_left
  intro z hz
  have ne : z.1 ≠ z.2 := by
    have h := (List.mem_filter.mp hz).2
    simpa using h
  rw [complement,complement,e.1,e.2 _ _ ne]

set_option maxRecDepth 4096 in
theorem one (p q t : G) :
    score [(p,q)] t + 8 * (decide ((p,q) = (t,t))).toNat =
    6 + 2 * (decide (p = q)).toNat := by
  revert p q t
  decide +kernel

theorem plus (u v : Table) (t : G) : score (u ++ v) t = score u t + score v t := by
  unfold score
  generalize settings = l
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    have h : errors (u ++ v) t a.1 a.2 = errors u t a.1 a.2 + errors v t a.1 a.2 := by
      simp only [errors,List.filter_append,List.length_append]
    rw [h]
    omega

theorem score_identity (w : Table) (t : G) :
    score w t + 8 * w.count (t,t) = 6 * w.length + 2 * matched w := by
  induction w with
  | nil => rfl
  | cons z w ih =>
    rcases z with ⟨p,q⟩
    rw [show (p,q)::w = [(p,q)] ++ w from rfl,plus,List.singleton_append,
      List.count_cons,List.length_cons]
    have h := one p q t
    unfold matched at ih ⊢
    rw [List.filter_cons]
    simp only [beq_iff_eq,decide_eq_true_eq]
    have convert (P : Prop) [Decidable P] : (decide P).toNat = if P then 1 else 0 := by
      by_cases hp : P <;> simp [hp]
    rw [convert,convert] at h
    by_cases eq : (p,q) = (t,t) <;> by_cases pq : p = q <;>
      simp only [eq,pq,↓reduceIte,List.length_cons] at * <;> omega

/-- Forgetting the four labels of an entire diagonal preserves all
different-question counts when it is replaced by any full shifted block. -/
def block (d : G) := allG.map fun p => (p,add p d)

theorem move (d x y : G) (ne : x ≠ y) :
    disagrees (block zero) x y = disagrees (block d) x y := by
  revert d x y
  decide +kernel

theorem peel (w : Table) (h : ∀ p, (p,p) ∈ w) :
    ∃ r, w.Perm (block zero ++ r) := by
  have a := List.perm_cons_erase (h zero)
  have b := List.perm_cons_erase (show (gX,gX) ∈ w.erase (zero,zero) from
    (List.mem_erase_of_ne (by decide : (gX,gX) ≠ (zero,zero))).mpr (h gX))
  have c := List.perm_cons_erase (show (gZ,gZ) ∈ (w.erase (zero,zero)).erase (gX,gX) from
    (List.mem_erase_of_ne (by decide : (gZ,gZ) ≠ (gX,gX))).mpr
      ((List.mem_erase_of_ne (by decide : (gZ,gZ) ≠ (zero,zero))).mpr (h gZ)))
  have d := List.perm_cons_erase (show (gXZ,gXZ) ∈
      ((w.erase (zero,zero)).erase (gX,gX)).erase (gZ,gZ) from
    (List.mem_erase_of_ne (by decide : (gXZ,gXZ) ≠ (gZ,gZ))).mpr
      ((List.mem_erase_of_ne (by decide : (gXZ,gXZ) ≠ (gX,gX))).mpr
      ((List.mem_erase_of_ne (by decide : (gXZ,gXZ) ≠ (zero,zero))).mpr (h gXZ))))
  exact ⟨_,a.trans (.cons _ (b.trans (.cons _ (c.trans (.cons _ d)))))⟩

theorem reduce (w : Table) : ∃ v, same w v ∧ ∃ t, (t,t) ∉ v := by
  by_cases h : ∃ t, (t,t) ∉ w
  · exact ⟨w,same_refl w,h⟩
  obtain ⟨r,e⟩ := peel w (fun p => Classical.byContradiction (fun a => h ⟨p,a⟩))
  have size := e.length_eq
  rw [List.length_append, show (block zero).length = 4 from rfl] at size
  have lt : r.length < w.length := by omega
  obtain ⟨v,⟨len,data⟩,t,miss⟩ := reduce r
  refine ⟨block gX ++ v,⟨?_,?_⟩,t,?_⟩
  · rw [List.length_append,show (block gX).length = 4 from rfl,← len,size]
  · intro x y ne
    have eq : disagrees w x y = disagrees (block zero ++ r) x y :=
      (e.filter _).length_eq
    have split (a b : Table) :
        disagrees (a ++ b) x y = disagrees a x y + disagrees b x y := by
      simp only [disagrees,List.filter_append,List.length_append]
    rw [eq,split,split,move _ _ _ ne,data _ _ ne]
  · have absent : ∀ z : G, (z,z) ∉ block gX := by decide
    exact fun e' => (List.mem_append.mp e').elim (absent t) miss
termination_by w.length

/-- A sharp lower bound and a matching completion, with no division. -/
theorem sharp (w : Table) :
    ∃ v t, same w v ∧ score w t = 6 * w.length + 2 * matched v ∧
      (∀ u, same w u → matched v ≤ matched u) ∧
      (∀ z, score w z ≤ score w t) := by
  obtain ⟨v,h,t,m⟩ := reduce w
  have e := score_identity v t
  rw [List.count_eq_zero_of_not_mem m,← score_same h,← h.1] at e
  refine ⟨v,t,h,by omega,?_,?_⟩
  · intro u g
    have k := score_identity u t
    rw [← score_same g,← g.1] at k
    omega
  · intro z
    have k := score_identity v z
    rw [← score_same h,← h.1] at k
    omega

theorem forced_iff (w : Table) :
    (∀ u, same w u → 0 < matched u) ↔ (∃ t, 6 * w.length < score w t) := by
  obtain ⟨v,t,h,e,lo,hi⟩ := sharp w
  constructor
  · intro all
    have pos := all v h
    exact ⟨t,by omega⟩
  · rintro ⟨z,p⟩ u same'
    have a := hi z
    have b := lo u same'
    omega
end SharedProbe.Charge
#print axioms SharedProbe.Charge.one
#print axioms SharedProbe.Charge.score_identity
#print axioms SharedProbe.Charge.reduce
#print axioms SharedProbe.Charge.sharp
#print axioms SharedProbe.Charge.forced_iff
