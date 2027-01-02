import Std
set_option autoImplicit false

namespace Source48

/- These are conditional algebraic laws. They provide no source or time channel. -/
structure Law (G : Type) where
  join : G → G → G
  ask : G → G → Bool
  commute : ∀ a r, join a r = join r a
  twice : ∀ a r, join a (join a r) = r
  symmetric : ∀ a r, ask a r = ask r a
  alternating : ∀ a, ask a a = false
  distribute : ∀ a r p, ask (join a r) p = (ask a p ^^ ask r p)

variable {G : Type} (L : Law G)

theorem recover (a r : G) : L.join r (L.join a r) = a := by
  rw [L.commute a r, L.twice]

theorem keepLeft (a r : G) : L.ask a (L.join a r) = L.ask a r := by
  rw [L.symmetric, L.distribute, L.alternating, Bool.false_xor, L.symmetric]

theorem keepRight (a r : G) : L.ask (L.join a r) r = L.ask a r := by
  rw [L.distribute, L.alternating, Bool.xor_false]

theorem output_ne {a r : G} (h : L.ask a r = true) :
    L.join a r ≠ a ∧ L.join a r ≠ r := by
  constructor
  · intro he
    have t := keepLeft L a r
    rw [he, L.alternating, h] at t
    contradiction
  · intro he
    have t := keepRight L a r
    rw [he, L.alternating, h] at t
    contradiction

def turn (a r : G) := if L.ask a r then L.join a r else r

theorem endogenous (a r : G) : L.ask r (turn L a r) = L.ask a r := by
  rw [L.symmetric]
  unfold turn
  split
  · exact keepRight L a r
  · rename_i h
    simpa [L.alternating] using (Bool.eq_false_iff.mpr h).symm

theorem turn_twice (a r : G) : turn L a (turn L a r) = r := by
  cases h : L.ask a r <;> simp [turn, h, keepLeft, L.twice]

theorem inactive {a r : G} : turn L a r = r ↔ L.ask a r = false := by
  constructor
  · intro h
    rw [← endogenous L a r, h, L.alternating]
  · intro h
    simp [turn, h]

/- Distinct old grades, observing only support, with all ordered hits allowed. -/
def Edit (S T : G → Prop) (a r : G) : Prop :=
  S a ∧ S r ∧ L.ask a r = true ∧
  ∀ p, T p ↔ (S p ∧ p ≠ r) ∨ p = L.join a r

def Delta (S T : G → Prop) (r z : G) : Prop :=
  (∀ p, (S p ∧ ¬T p) ↔ p = r) ∧ (∀ p, (T p ∧ ¬S p) ↔ p = z)

variable {S T : G → Prop} {a r z : G}

theorem missing (e : Edit L S T a r) : ∀ p, (S p ∧ ¬T p) ↔ p = r := by
  intro p
  constructor
  · rintro ⟨hp,hn⟩
    exact Classical.byContradiction fun nh => hn ((e.2.2.2 p).mpr (.inl ⟨hp,nh⟩))
  · intro h
    subst p
    refine ⟨e.2.1,fun ht => ?_⟩
    rcases (e.2.2.2 r).mp ht with h | h
    · exact h.2 rfl
    · exact (output_ne L e.2.2.1).2 h.symm

theorem delta_of_fresh (e : Edit L S T a r) (hf : ¬S (L.join a r)) :
    Delta S T r (L.join a r) := by
  refine ⟨missing L e,?_⟩
  intro p
  constructor
  · rintro ⟨ht,hn⟩
    rcases (e.2.2.2 p).mp ht with h | h
    · exact (hn h.1).elim
    · exact h
  · rintro rfl
    exact ⟨(e.2.2.2 _).mpr (.inr rfl),hf⟩

theorem delta_to_edit (d : Delta S T r z) (live : S (L.join r z))
    (legal : L.ask (L.join r z) r = true) : Edit L S T (L.join r z) r := by
  obtain ⟨hr,nr⟩ := (d.1 r).mpr rfl
  obtain ⟨hz,_⟩ := (d.2 z).mpr rfl
  refine ⟨live,hr,legal,?_⟩
  rw [L.commute (L.join r z) r, L.twice]
  intro p
  constructor
  · intro ht
    by_cases h : S p
    · exact .inl ⟨h,fun hp => nr (hp ▸ ht)⟩
    · exact .inr ((d.2 p).mp ⟨ht,h⟩)
  · rintro (⟨hs,hn⟩ | h)
    · exact Classical.byContradiction fun nh => hn ((d.1 p).mp ⟨hs,nh⟩)
    · exact h.symm ▸ hz

theorem read_delta (d : Delta S T r z) {u v : G} (e : Edit L S T u v) :
    u = L.join r z ∧ v = r := by
  have vr := (d.1 v).mp ((missing L e v).mpr rfl)
  subst v
  obtain ⟨ht,hn⟩ := (d.2 z).mpr rfl
  rcases (e.2.2.2 z).mp ht with h | h
  · exact (hn h.1).elim
  · exact ⟨by rw [h,recover],rfl⟩

theorem delta_iff (d : Delta S T r z) :
    (∃ u v, Edit L S T u v) ↔ S (L.join r z) ∧ L.ask z r = true := by
  constructor
  · rintro ⟨u,v,e⟩
    obtain ⟨rfl,rfl⟩ := read_delta L d e
    exact ⟨e.1,by simpa [L.distribute,L.alternating] using e.2.2.1⟩
  · rintro ⟨h,l⟩
    exact ⟨_,_,delta_to_edit L d h (by simp [L.distribute,L.alternating,l])⟩

theorem collided_actor (e : Edit L S T a r) (hc : S (L.join a r)) :
    Edit L S T (L.join a r) r ∧ L.join a r ≠ a := by
  have hp := output_ne L e.2.2.1
  have ha : a ≠ r := by
    intro h
    have := e.2.2.1
    rw [h,L.alternating] at this
    contradiction
  refine ⟨⟨hc,e.2.1,(keepRight L a r).trans e.2.2.1,?_⟩,hp.1⟩
  rw [L.commute (L.join a r), recover]
  intro p
  rw [e.2.2.2 p]
  constructor
  · rintro (h|h)
    · exact .inl h
    · subst p
      exact .inl ⟨hc,hp.2⟩
  · rintro (h|h)
    · exact .inl h
    · subst p
      exact .inl ⟨e.1,ha⟩

theorem support_exact (e : Edit L S T a r) :
    (∀ u v, Edit L S T u v → u = a ∧ v = r) ↔ ¬ S (L.join a r) := by
  constructor
  · intro uniq hc
    obtain ⟨alt,ne⟩ := collided_actor L e hc
    exact ne (uniq _ _ alt).1
  · intro hf u v ep
    simpa [recover] using read_delta L (delta_of_fresh L e hf) ep

theorem reverse_edit (e : Edit L S T a r) (hf : ¬ S (L.join a r)) :
    Edit L T S a (L.join a r) := by
  have d := delta_of_fresh L e hf
  have ha : a ≠ r := by
    intro h
    have := e.2.2.1
    rw [h,L.alternating] at this
    contradiction
  have eq : L.join (L.join a r) r = a := by rw [L.commute,recover]
  have res := delta_to_edit L (S := T) (T := S) (r := L.join a r) (z := r)
    ⟨d.2,d.1⟩ (by rw [eq];exact (e.2.2.2 _).mpr (.inl ⟨e.1,ha⟩))
    (by rw [eq,keepLeft];exact e.2.2.1)
  rwa [eq] at res

/- Anonymous finite lists up to permutation. The two lists are reordered independently.
   Bag describes one effective update. Resident identities are absent. -/
def Bag (s t : List G) (a r : G) : Prop :=
  a ∈ s ∧ L.ask a r = true ∧
  ∃ rest : List G, s.Perm (r :: rest) ∧ t.Perm (L.join a r :: rest)

variable {s t s' t' : List G} {b u : G}
variable {I : Type} (P : I → G)

def row (x : G) (i : I) : Bool := L.ask x (P i)
def view (xs : List G) : List (I → Bool) := xs.map (row L P)

def parity {D : Type} (f : D → Bool) : List D → Bool
  | [] => false
  | x::xs => f x ^^ parity f xs

theorem flip_bit (x y z : Bool) : (x ^^ (y ^^ z)) = (y ^^ (x ^^ z)) := by
  cases x <;> cases y <;> cases z <;> rfl

theorem perm_parity {D : Type} {m n : List D} (f : D → Bool) (p : m.Perm n) :
    parity f m = parity f n := by
  induction p with
  | nil => rfl
  | cons x _ h => exact congrArg (fun v => f x ^^ v) h
  | swap x y xs => exact flip_bit _ _ _
  | trans _ _ h k => exact h.trans k

theorem joint_bit (e : Bag L s t a r) (i : I) :
    (parity (fun f => f i) (view L P s) ^^ parity (fun f => f i) (view L P t)) =
      row L P a i := by
  obtain ⟨_,_,tail,ps,pt⟩ := e
  unfold view
  rw [perm_parity _ (ps.map (row L P)),perm_parity _ (pt.map (row L P))]
  simp only [List.map_cons,parity,row,L.distribute]
  generalize parity (fun f : I → Bool => f i) _ = q
  cases L.ask a (P i) <;> cases L.ask r (P i) <;> cases q <;> rfl

theorem same_actor_row (e : Bag L s t a r) (g : Bag L s' t' b u)
    (h : (view L P s).Perm (view L P s')) (k : (view L P t).Perm (view L P t')) :
    row L P a = row L P b := by
  funext i
  rw [← joint_bit L P e, ← joint_bit L P g, perm_parity _ h, perm_parity _ k]

theorem same_deficit {D : Type} {x y u v : D} {m n : List D}
    (h : (x::m).Perm (u::n)) (k : (y::m).Perm (v::n)) (ne : y ≠ x) : u = x := by
  classical
  refine Classical.byContradiction fun hne => ?_
  have left := h.count_eq x
  have right := k.count_eq x
  rw [List.count_cons_self,List.count_cons_of_ne hne] at left
  rw [List.count_cons_of_ne ne,List.count_cons] at right
  split at right <;> omega

theorem gain_iff : row L P (L.join a r) ≠ row L P r ↔ ∃ i, row L P a i = true := by
  constructor
  · intro ne
    apply Classical.byContradiction
    intro hn
    apply ne
    funext i
    have hv : L.ask a (P i) = false := Bool.eq_false_iff.mpr (fun ev => hn ⟨i,ev⟩)
    simp [row,L.distribute,hv]
  · rintro ⟨i,hi⟩ he
    have heq := congrFun he i
    unfold row at hi heq
    rw [L.distribute,hi] at heq
    cases L.ask r (P i) <;> simp_all

theorem invisible_iff (e : Bag L s t a r) :
    (view L P s).Perm (view L P t) ↔ ∀ i, row L P a i = false := by
  constructor
  · intro h i
    rw [← joint_bit L P e i,perm_parity _ h,Bool.xor_self]
  · intro zero
    obtain ⟨_,_,rest,ps,pt⟩ := e
    have eq : row L P (L.join a r) = row L P r := by
      funext i
      have h := zero i
      unfold row at h ⊢
      rw [L.distribute,h,Bool.false_xor]
    exact (ps.map (row L P)).trans (by simpa [eq,view] using (pt.map (row L P)).symm)

theorem visible_exact (e : Bag L s t a r) (g : Bag L s' t' b u)
    (h : (view L P s).Perm (view L P s')) (vis : ∃ i, row L P a i = true) :
    (view L P t).Perm (view L P t') ↔
      row L P a = row L P b ∧ row L P r = row L P u := by
  have actor := same_actor_row L P e g h
  obtain ⟨_,_,m,ps,pt⟩ := e
  obtain ⟨_,_,n,qs,qt⟩ := g
  have l := (ps.map (row L P)).symm.trans (h.trans (qs.map (row L P)))
  simp only [List.map_cons] at l
  constructor
  · intro k
    have gain := (pt.map (row L P)).symm.trans (k.trans (qt.map (row L P)))
    simp only [List.map_cons] at gain
    exact ⟨actor k,(same_deficit l gain ((gain_iff L P).mpr vis)).symm⟩
  · rintro ⟨ha,hr⟩
    rw [hr] at l
    have z : row L P (L.join a r) = row L P (L.join b u) := by
      funext i
      have x := congrFun ha i
      have y := congrFun hr i
      unfold row at x y ⊢
      rw [L.distribute,L.distribute,x,y]
    apply (pt.map (row L P)).trans
    apply List.Perm.trans _ (qt.map (row L P)).symm
    simp only [List.map_cons,z]
    exact l.cons_inv.cons _

theorem old_hit_visible (e : Bag L s t a r) (full : ∀ x, x ∈ s → ∃ i, P i = x) :
    ∃ i, row L P a i = true := by
  obtain ⟨_,hit,rest,ps,_⟩ := e
  obtain ⟨i,hi⟩ := full r (ps.mem_iff.mpr (List.mem_cons.mpr (.inl rfl)))
  exact ⟨i,by simp [row,hi,hit]⟩

theorem bag_unique (e : Bag L s t a r) (g : Bag L s t' b u)
    (vis : ∃ i, row L P a i = true)
    (sep : ∀ x ∈ s, ∀ y ∈ s, row L P x = row L P y → x = y)
    (k : (view L P t).Perm (view L P t')) : a = b ∧ r = u := by
  obtain ⟨ha,hr⟩ := (visible_exact L P e g (.refl _) vis).mp k
  obtain ⟨am,_,m,ps,_⟩ := e
  obtain ⟨bm,_,n,qs,_⟩ := g
  exact ⟨sep _ am _ bm ha,sep _ (ps.mem_iff.mpr (by simp)) _ (qs.mem_iff.mpr (by simp)) hr⟩

def Arc (xs : List G) (x y : G) : Prop := x ∈ xs ∧ y ∈ xs ∧ L.ask x y = true

theorem bag_arc (e : Bag L s t a r) : Arc L s a r := by
  obtain ⟨ha,h,rest,p,_⟩ := e
  exact ⟨ha,p.mem_iff.mpr (by simp),h⟩

theorem arc_bag (h : Arc L s a r) : ∃ t, Bag L s t a r := by
  classical
  exact ⟨_,h.1,h.2.2,s.erase r,List.perm_cons_erase h.2.1,.refl _⟩

def VisibleArcs (xs : List G) : Prop :=
  ∀ x y, Arc L xs x y → ∃ i, row L P x i = true

def DistinctArcs (xs : List G) : Prop :=
  ∀ x y v w, Arc L xs x y → Arc L xs v w →
    row L P x = row L P v → row L P y = row L P w → x = v ∧ y = w

def Identifies (xs : List G) : Prop :=
  ∀ x y zs, Bag L xs zs x y →
    ¬(view L P xs).Perm (view L P zs) ∧
    ∀ v w ws, Bag L xs ws v w → (view L P zs).Perm (view L P ws) → x = v ∧ y = w

theorem all_arcs_exact :
    Identifies L P s ↔ VisibleArcs L P s ∧ DistinctArcs L P s := by
  constructor
  · intro iden
    have vis : VisibleArcs L P s := by
      intro x y h
      obtain ⟨zs,e⟩ := arc_bag L h
      apply Classical.byContradiction
      intro n
      exact (iden _ _ _ e).1 ((invisible_iff L P e).mpr
        fun i => Bool.eq_false_iff.mpr (fun eq => n ⟨i,eq⟩))
    refine ⟨vis,?_⟩
    intro x y v w h k e1 e2
    obtain ⟨zs,e⟩ := arc_bag L h
    obtain ⟨ws,g⟩ := arc_bag L k
    exact (iden _ _ _ e).2 _ _ _ g
      ((visible_exact L P e g (.refl _) (vis _ _ h)).mpr ⟨e1,e2⟩)
  · rintro ⟨vis,dist⟩ x y zs e
    have ex := bag_arc L e
    have positive := vis _ _ ex
    constructor
    · intro silent
      obtain ⟨i,hi⟩ := positive
      rw [(invisible_iff L P e).mp silent i] at hi
      contradiction
    · intro v w ws g h
      obtain ⟨e1,e2⟩ := (visible_exact L P e g (.refl _) positive).mp h
      exact dist _ _ _ _ ex (bag_arc L g) e1 e2

/- Any use beyond the cut is a relation on histories. -/
variable {H V W A : Type}

def Separates (v : H → V) (q : H → A) : Prop :=
  ∀ h k, v h = v k → q h = q k

theorem restored_blind (s0 : H → V) (read : V → W) (q : H → A)
    (h k : H) (same : s0 h = s0 k) (diff : q h ≠ q k) :
    ¬ Separates (fun x => read (s0 x)) q := by
  intro sep
  exact diff (sep h k (congrArg read same))

theorem silent_gap (a r : G) (miss : L.ask a r = false) (read : G → V) :
    ¬ Separates (fun b : Bool => read (if b then turn L a r else r)) id := by
  intro sep
  have diff : (true : Bool) ≠ false := by decide
  exact diff (sep true false (by simp [(inactive L).mpr miss]))

/- A payload can be independently replaced whenever allowed history and payload
   combinations have product support inside each retained base-view class. -/
theorem detachable_iff (base : H → V) (payload : H → W) (q : H → A)
    (mix : ∀ h k, base h = base k →
      ∃ z, base z = base h ∧ q z = q h ∧ payload z = payload k) :
    Separates (fun h => (base h,payload h)) q ↔ Separates base q := by
  constructor
  · intro sep h k same
    obtain ⟨z,vz,qz,pz⟩ := mix h k same
    exact qz.symm.trans (sep z k (Prod.ext (vz.trans same) pz))
  · intro sep h k e
    exact sep h k (congrArg Prod.fst e)

theorem disjoint_exact (base : H → V) (payload : H → W) (q : H → A) :
    Separates (fun h => (base h,payload h)) q ↔
    ∀ h k, base h = base k → q h ≠ q k → payload h ≠ payload k := by
  constructor
  · intro sep h k same diff e
    exact diff (sep h k (Prod.ext same e))
  · intro dist h k same
    exact Classical.byContradiction fun ne =>
      dist h k (congrArg Prod.fst same) ne (congrArg Prod.snd same)

/- A complete positive proof can select only some views. On those, all histories
   sharing that view must have the asserted property. -/
theorem positive_view_iff (base : H → V) (q : H → Prop) (v : V) :
    (∃ ok : V → Prop, ok v ∧ (∀ h, ok (base h) → q h)) ↔
    ∀ h, base h = v → q h := by
  constructor
  · rintro ⟨ok,hv,sound⟩ h e
    exact sound h (e.symm ▸ hv)
  · intro all
    exact ⟨fun w => w = v,rfl,all⟩

theorem detachable_positive (base : H → V) (payload : H → W) (q : H → Prop)
    (mix : ∀ h k, base h = base k →
      ∃ z, base z = base h ∧ q z = q h ∧ payload z = payload k) (k : H) :
    (∃ ok : V × W → Prop, ok (base k,payload k) ∧
      (∀ h, ok (base h,payload h) → q h)) ↔
    ∃ ok : V → Prop, ok (base k) ∧ (∀ h, ok (base h) → q h) := by
  constructor
  · rintro ⟨ok,accept,sound⟩
    apply (positive_view_iff base q (base k)).mpr
    intro h eq
    obtain ⟨z,bz,qz,pz⟩ := mix h k eq
    rw [← qz]
    apply sound
    rw [bz,eq,pz]
    exact accept
  · rintro ⟨ok,accept,sound⟩
    exact ⟨fun x => ok x.1,accept,sound⟩

theorem reverse_bag (e : Bag L s t a r) : Bag L t s a (L.join a r) := by
  obtain ⟨ha,h,rest,ps,pt⟩ := e
  have diff : a ≠ r := by
    intro h'
    rw [h',L.alternating] at h
    contradiction
  have tail := (List.mem_cons.mp (ps.mem_iff.mp ha)).resolve_left diff
  refine ⟨pt.mem_iff.mpr (List.mem_cons.mpr (.inr tail)),(keepLeft L a r).trans h,
          rest,pt,?_⟩
  rwa [L.twice]

theorem erased_pair (a r : G) (read : G → V) :
    ¬ Separates (fun b : Bool => read (if b then turn L a (turn L a r) else r)) id := by
  intro sep
  have diff : (true : Bool) ≠ false := by decide
  exact diff (sep true false (by simp [turn_twice]))

end Source48
#print axioms Source48.recover
#print axioms Source48.keepLeft
#print axioms Source48.keepRight
#print axioms Source48.output_ne
#print axioms Source48.endogenous
#print axioms Source48.turn_twice
#print axioms Source48.inactive
#print axioms Source48.missing
#print axioms Source48.delta_of_fresh
#print axioms Source48.delta_to_edit
#print axioms Source48.read_delta
#print axioms Source48.delta_iff
#print axioms Source48.collided_actor
#print axioms Source48.support_exact
#print axioms Source48.reverse_edit
#print axioms Source48.flip_bit
#print axioms Source48.perm_parity
#print axioms Source48.joint_bit
#print axioms Source48.same_actor_row
#print axioms Source48.same_deficit
#print axioms Source48.gain_iff
#print axioms Source48.invisible_iff
#print axioms Source48.visible_exact
#print axioms Source48.old_hit_visible
#print axioms Source48.bag_unique
#print axioms Source48.bag_arc
#print axioms Source48.arc_bag
#print axioms Source48.all_arcs_exact
#print axioms Source48.restored_blind
#print axioms Source48.silent_gap
#print axioms Source48.detachable_iff
#print axioms Source48.disjoint_exact
#print axioms Source48.positive_view_iff
#print axioms Source48.detachable_positive
#print axioms Source48.reverse_bag
#print axioms Source48.erased_pair
