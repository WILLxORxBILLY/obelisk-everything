import Obelisk
import Root
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P} {x y z w v : Act H} {p q : ℕ}

def trial (h : Axiom H) (x w v : Act H) (p q : ℕ) (y : Act H) :=
  one x y ∧ one w y ∧ ∃ z, one x z ∧ one v z ∧ tally h x y p = tally h x z q

variable (h : Axiom H) (m : Room P)
include h m

theorem toggle (t : Act H) (fx : turn h t x = x) (fw : turn h t w = w)
    (ok : trial h x w v p q y) :
    trial h x w (turn h t v) p q (turn h t y) := by
  obtain ⟨u,g,z,i,j,e⟩ := ok
  have f {b : Act H} (k : one x b) : one x (turn h t b) := by
    have d := (through h m t).mpr k
    rwa [fx] at d
  have d := (through h m t).mpr g
  rw [fw] at d
  have l := congrArg (turn h t) e
  rw [turned h m,turned h m,fx] at l
  exact ⟨f u,d,_,f i,(through h m t).mpr j,l⟩

theorem pinned_at (u : OrderFree x v) {d : P} (fix : v.val d = d) (nd : d ≠ x.val d) :
    v = pair H nd := by
  apply (fixes_both h m _ nd).mp
  exact ⟨fix,(u.2 d).symm.trans (congrArg x.val fix)⟩

variable (r : Rail H a)

theorem linked {i : ℕ} (pi : 0 < i) (u : OrderFree (r.ray 0) v) :
    one v (r.ray i) ↔ v = r.w h i pi := by
  constructor
  · intro e
    obtain ⟨d,vd,yd,_⟩ := stationary h _ _ e
    rcases (fixed h m (r.out i) d).mp yd with t|t
    · rw [t] at vd
      exact (disjoint h m _ _ u a (((fixed h m (r.out 0) _).mpr (.inl rfl)).trans vd.symm)).elim
    rw [t] at vd
    exact pinned_at h m u vd _
  intro e
  refine (shared h m _ _).mpr ⟨⟨r.u i,?_,(fixed h m _ _).mpr (.inr rfl)⟩,?_⟩
  · rw [e]; exact (fixed h m _ _).mpr (.inl rfl)
  intro eq
  rw [eq] at u
  exact disjoint h m _ _ u a (((fixed h m (r.out 0) _).mpr (.inl rfl)).trans
    ((fixed h m (r.out i) _).mpr (.inl rfl)).symm)

theorem start {i : ℕ} (pi : 0 < i) (ay : y.val a = a) (l : one (r.w h i pi) y) :
    y = r.ray i ∨ turn h (r.ray 0) y = r.ray i := by
  obtain ⟨d,wd,yd,_⟩ := stationary h _ _ l
  rcases (fixed h m (r.ne h i pi) _).mp wd with t|t
  · rw [t] at yd
    exact .inl ((fixes_both h m _ (r.out i)).mp ⟨ay,yd⟩)
  have f := image_fix h (r.ray 0) y ay
  have g := image_fix h (r.ray 0) y yd
  have e : (r.ray 0).val a = a := (fixed h m _ _).mpr (.inl rfl)
  have t' : d = (r.ray 0).val (r.u i) := t
  rw [e] at f
  rw [t',twice h] at g
  exact .inr ((fixes_both h m _ (r.out i)).mp ⟨f,g⟩)

theorem basic (pp : 0 < p) (pq : 0 < q) (u : OrderFree (r.ray 0) v) :
    trial h (r.ray 0) (r.w h (p*q) (by positivity)) v p q (r.ray (p*q)) ↔
      v = r.w h (p*p) (by positivity) := by
  have e : tally h (r.ray 0) (r.ray (p*q)) p = tally h (r.ray 0) (r.ray (p*p)) q := by
    rw [chain_count h m,chain_count h m,show p*q*p=p*p*q by ac_rfl]
  have k := step_hit h m r (Nat.mul_pos pp pp)
  constructor
  · rintro ⟨_,_,z,mz,vz,t⟩
    have j := root_unique h m pq mz k (t.symm.trans e)
    rw [j] at vz
    exact (linked h m r _ u).mp vz
  intro g
  exact ⟨step_hit h m r (by positivity),(linked h m r _ (r.pin h m (by positivity))).mpr rfl,
    _,k,(linked h m r _ u).mpr g,e⟩

theorem first_side (pp : 0 < p) (pq : 0 < q) (u : OrderFree (r.ray 0) v)
    (ay : y.val a = a) (k : trial h (r.ray 0) (r.w h (p*q) (by positivity)) v p q y) :
    v = r.w h (p*p) (by positivity) := by
  apply (basic h m r pp pq u).mp
  rcases start h m r (Nat.mul_pos pp pq) ay k.2.1 with f|f
  · rwa [← f]
  have e := toggle h m (r.ray 0) ((turn_fixed h _ _).mpr (.inl rfl))
    ((turn_fixed h _ _).mpr (.inr (r.pin h m (Nat.mul_pos pp pq)))) k
  rwa [f,(turn_fixed h _ _).mpr (.inr u)] at e

theorem two_sides (pp : 0 < p) (pq : 0 < q) (u : OrderFree (r.ray 0) v) :
    counting one (turn h) (r.ray 0) (r.w h (p*q) (by positivity)) v p q ↔
      v = r.w h (p*p) (by positivity) ∨ v = r.w h (q*q) (by positivity) := by
  let X := r.ray 0
  let W := r.w h (p*q) (Nat.mul_pos pp pq)
  have wx : OrderFree W X := (PortChoice.reverse _ _).mp (r.pin h m _)
  have f := (turn_fixed h W X).mpr (.inr wx)
  have s := (turn_fixed h W W).mpr (.inl rfl)
  have swap := r.swap h m (p*p) (q*q) (p*q) (by positivity) (by positivity)
    (by positivity) (by ac_rfl)
  constructor
  · rintro ⟨y,z,xy,wy,xz,vz,eq⟩
    have k : trial h X W v p q y := ⟨xy,wy,z,xz,vz,eq⟩
    obtain ⟨d,xd,yd,_⟩ := stationary h _ _ xy
    rcases (fixed h m (r.out 0) _).mp xd with t|t
    · rw [t] at yd
      exact .inl (first_side h m r pp pq u yd k)
    rw [t] at yd
    have b := image_fix h W y yd
    have e := (switch h m W (r.out 0)).mp wx
    have g : W.val (r.u 0) = a := (congrArg W.val e.symm).trans (twice h W a)
    rw [g] at b
    have a' : OrderFree (turn h W X) (turn h W v) := (permute_iso (acts h W) X v).mpr u
    rw [f] at a'
    have res := first_side h m r pp pq a' b (toggle h m W f s k)
    exact .inr (((turn_twice h W v).symm.trans (congrArg (turn h W) res)).trans swap)
  have k := (basic h m r pp pq (r.pin h m (Nat.mul_pos pp pp))).mpr rfl
  have give {y z : Act H} (l : trial h X W z p q y) :
      counting one (turn h) X W z p q := by
    obtain ⟨i,j,t,a',b',d⟩ := l
    exact ⟨_,t,i,j,a',b',d⟩
  rintro (rfl|rfl)
  · exact give k
  rw [← swap]
  exact give (toggle h m W f s k)

theorem generated (u : OrderFree x w) {n : ℕ} (pn : 0 < n) :
    ∃ a, ∃ r : Rail H a, x = r.ray 0 ∧ w = r.w h n pn := by
  obtain ⟨a,b,ab,t⟩ := x.property
  have ex : x = pair H ab := Subtype.ext t
  subst x
  obtain ⟨c,d,cd,g⟩ := w.property
  have f : w.val c = c := by
    rw [g]; exact (fixed h m cd _).mpr (.inl rfl)
  have n0 : c ≠ (pair H ab).val c :=
    fun e => disjoint h m _ _ u c (e.symm.trans f.symm)
  have ac : a ≠ c := fun e => n0 ((fixed h m ab c).mpr (.inl e.symm)).symm
  have bc : b ≠ c := fun e => n0 ((fixed h m ab c).mpr (.inr e.symm)).symm
  obtain ⟨U,inj,e0,en,out,step,mul⟩ := grid h ab ac bc n pn
  let l : Rail H a := ⟨U,inj,out,step,mul⟩
  refine ⟨a,l,Subtype.ext (congrArg (s H a) e0.symm),?_⟩
  rw [pinned_at h m u f n0]
  apply Subtype.ext
  change s H c (s H a b c) = s H (U n) (s H a (U 0) (U n))
  rw [e0,en]

theorem graph_fraction (good : Exact (OrderFree (H := H))) (u : OrderFree x w)
    (pp : 0 < p) (pq : 0 < q) :
    ∃ a, ∃ l : Rail H a, x = l.ray 0 ∧ w = l.w h (p*q) (by positivity) ∧
      ∀ b, OrderFree x b →
        (ratioQuery OrderFree x w b p q ↔
          b = l.w h (p*p) (by positivity) ∨ b = l.w h (q*q) (by positivity)) := by
  obtain ⟨a,l,rfl,rfl⟩ := generated h m u (Nat.mul_pos pp pq)
  refine ⟨a,l,rfl,rfl,?_⟩
  intro b k
  rw [query (base h m (l.out 0)) good,base_spin]
  exact two_sides h m l pp pq k
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.toggle
#print axioms AnonymousScale.pinned_at
#print axioms AnonymousScale.linked
#print axioms AnonymousScale.start
#print axioms AnonymousScale.basic
#print axioms AnonymousScale.first_side
#print axioms AnonymousScale.two_sides
#print axioms AnonymousScale.generated
#print axioms AnonymousScale.graph_fraction
