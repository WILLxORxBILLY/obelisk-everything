import Ratio
namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V}

theorem fork_at (r : View G) (x y : V) (hit : r.val x y) : ∃ p q, fork G x y p q := by
  obtain ⟨_,_,h,m,_,e,g,i⟩ := r.property
  obtain ⟨p,q,sp,sq,ne,hp,hq,k⟩ := two_tests h m _ _ ((i x y).mp hit)
  obtain ⟨p,rfl⟩ := e.surjective p
  obtain ⟨q,rfl⟩ := e.surjective q
  have lift (z) (t : uniquePath OrderFree (e x) (e z)) : uniquePath G x z := by
    obtain ⟨n,w,⟨a,b⟩,only⟩ := t
    obtain ⟨w,rfl⟩ := e.surjective w
    exact ⟨mt (or_congr e.injective.eq_iff.symm (g _ _)).mp n,w,⟨(g _ _).mpr a,(g _ _).mpr b⟩,
      fun v s => e.injective (only _ ⟨(g _ _).mp s.1,(g _ _).mp s.2⟩)⟩
  exact ⟨p,q,lift _ sp,lift _ sq,fun eq => ne (congrArg e eq),(g _ _).mpr hp,(g _ _).mpr hq,
    fun w a b => e.injective (k _ ((g _ _).mp a) ((g _ _).mp b))⟩

def loss (G : Graph V) (x : V) (u v : Equiv.Perm V) :=
  {z | uniquePath G x z ∧ u z ≠ v z}

theorem narrow_transfer (r : View G) {x : V} {u : Equiv.Perm V}
    (k : IsMirror G x u) (small : (loss G x u (spin r x)).Finite) :
    (drift r x u).Finite := by
  apply (small.biUnion (fun z _ => finite_hit r x z)).subset
  rintro y ⟨hit,d⟩
  obtain ⟨p,q,sp,sq,_,yp,yq,un⟩ := fork_at r x y hit
  by_cases ep : u p = spin r x p
  · by_cases eq : u q = spin r x q
    · have edge (z) (e : G y z) (ok : u z = spin r x z) : G (spin r x (u y)) z := by
        have t := (k.1 _ _).mpr e
        rw [ok] at t
        have m := ((mirror r x).1 _ _).mpr t
        rwa [invol] at m
      have w := un _ (edge _ yp ep) (edge _ yq eq)
      exact (d ((invol r x (u y)).symm.trans (congrArg (spin r x) w))).elim
    exact Set.mem_iUnion₂.mpr ⟨q,⟨sq,eq⟩,hit,yq⟩
  exact Set.mem_iUnion₂.mpr ⟨p,⟨sp,ep⟩,hit,yp⟩

def Bottleneck (G : Graph V) (x : V) :=
  ∀ u v, IsMirror G x u → IsMirror G x v → (loss G x u v).Finite

theorem bottleneck (r : View G) (x : V) : (∃! u, IsMirror G x u) ↔ Bottleneck G x := by
  constructor
  · intro un u v k l
    simp [loss,un.unique k l]
  intro f
  apply (two_mirrors r.property x).mp
  apply (cofinite_criterion r x).mpr
  exact fun u k => narrow_transfer r k (f _ _ k (mirror r x))

theorem bottleneck_fibre (r : View G) (x : V) :
    (∃ d : {g // ∃ w, rec G w = g} → Graph V, ∀ w, d ⟨rec G w,w,rfl⟩ = goal G w) ↔
      Bottleneck G x := by
  rw [Obelisk.recovery_iff_constant_on_fibres (rec G) (goal G),← bottleneck r x,
    ← two_mirrors r.property x,criterion r.property,← all_cases (forget r.property)]
  exact ⟨fun f _ _ p q => f ⟨_,p⟩ ⟨_,q⟩ rfl,fun f u v _ => f _ _ u.property v.property⟩

theorem narrow_failure (r : View G) (x : V) (bad : ¬ Exact G) :
    ∃ u, IsMirror G x u ∧ (drift r x u).Infinite ∧ (loss G x u (spin r x)).Infinite := by
  obtain ⟨v,k,h,_⟩ := everywhere r x bad
  exact ⟨v,k,h,fun f => h (narrow_transfer r k f)⟩

variable {P : Type} {H : Op P} {a b : P}

def ratioBad (H : Op P) (a b d : P) (F : MapPair P) :=
  a ≠ d ∧ b ≠ d ∧ d ≠ four H a b d ∧
  ¬ same (F d (four H a b d)) (s H a b d) (s H a b (four H a b d))

theorem four_iff (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    Exact (OrderFree (H := H)) ↔
      ∀ u, IsMirror OrderFree (pair H ab) u →
        TrackFour H a b (u.trans (Anonymous.turn h (pair H ab))) := by
  let x := pair H ab
  have trueTurn : IsMirror OrderFree x (Anonymous.turn h x) := by
    have e := mirror (base h m ab) x
    rwa [base_spin] at e
  constructor
  · intro good u t d _ _ z
    rw [((two_mirrors (base h m ab).property x).mp good).unique t trueTurn]
    exact turn_twice h x _
  intro all
  apply (one_end h m ab).mpr
  intro u k y ya
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  by_cases bc : b = c
  · subst c
    exact ((k.2.2 _).mpr (.inl rfl)).trans ((trueTurn.2.2 _).mpr (.inl rfl)).symm
  have au : Aut OrderFree (u.trans (Anonymous.turn h x)) :=
    fun i j => (trueTurn.1 _ _).trans (k.1 i j)
  have eq := from_four h m ab ac bc _ au (all u k)
  exact (turn_twice h x _).symm.trans (congrArg (Anonymous.turn h x) eq)

theorem ratio_search (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    (¬ ∃ d : {g // ∃ w, rec (OrderFree (H := H)) w = g} → Graph (Act H),
       ∀ w, d ⟨rec OrderFree w,w,rfl⟩ = goal OrderFree w) ↔
      ∃ d F, Test H a b F ∧ ratioBad H a b d F := by
  rw [Obelisk.recovery_iff_constant_on_fibres (rec _) (goal _)]
  have e : (∀ u v, rec (OrderFree (H := H)) u = rec OrderFree v →
      goal OrderFree u = goal OrderFree v) ↔ Exact (OrderFree (H := H)) := by
    rw [criterion (base h m ab).property,← all_cases (forget (base h m ab).property)]
    exact ⟨fun f _ _ p q => f ⟨_,p⟩ ⟨_,q⟩ rfl,fun f u v _ => f _ _ u.property v.property⟩
  rw [e,four_iff h m ab]
  constructor
  · intro bad
    unfold TrackFour at bad
    push Not at bad
    obtain ⟨u,⟨au,inv,fix⟩,d,ad,bd,df,ne⟩ := bad
    obtain ⟨F,tr,o⟩ := rep_of_map h m u
    obtain ⟨w,eq⟩ := tr _ _ df
    refine ⟨d,F,(equations h m ab tr).mpr ⟨o,inv,fix,au⟩,ad,bd,df,?_⟩
    intro yes
    apply ne
    have v : u (pair H df) = Anonymous.turn h (pair H ab) (pair H df) := by
      rw [eq,Anonymous.turn_pair,pair_eq h m]
      exact yes
    rw [Equiv.trans_apply,v,turn_twice h]
  rintro ⟨d,F,t,ad,bd,df,no⟩ ok
  obtain ⟨v,tr⟩ := map_of_rep h m F t.distinct t.order
  obtain ⟨_,inv,k,g⟩ := (equations h m ab tr).mp t
  obtain ⟨w,eq⟩ := tr _ _ df
  have hit := ok inv.toPerm ⟨g,inv,k⟩ d ad bd df
  have u : v (pair H df) = Anonymous.turn h (pair H ab) (pair H df) :=
    (turn_twice h _ _).symm.trans (congrArg (Anonymous.turn h (pair H ab)) hit)
  rw [eq,Anonymous.turn_pair,pair_eq h m] at u
  exact no u
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Second.fork_at
#print axioms Second.narrow_transfer
#print axioms Second.bottleneck
#print axioms Second.bottleneck_fibre
#print axioms Second.narrow_failure
#print axioms Second.four_iff
#print axioms Second.ratio_search
