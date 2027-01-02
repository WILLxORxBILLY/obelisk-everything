import Trace
namespace Anonymous
open Obelisk.One PortPairs PortPairs.Line PortChoice Classical
noncomputable section
variable {P Q : Type} {H : Op P} {K : Op Q}

theorem forward_exact [Nontrivial P] (h : Axiom H) (m : Room P) (k : Axiom K) (n : Room Q)
    (e : Act H ≃ Act K) (fwd : ∀ x y, agrees H x y → agrees K (e x) (e y)) :
    Preserves e := by
  have find (p : P) : ∃ q, ∀ w : Act H, w.val p = p → (e w).val q = q := by
    obtain ⟨x,y,u,v⟩ := (ports_exact h m _).mpr ⟨p,rfl⟩
    obtain ⟨q,i,j,ne⟩ := stationary k _ _ (fwd x y u)
    obtain ⟨a,qa,l⟩ := rebase k n (e x) i
    obtain ⟨b,qb,r⟩ := rebase k n (e y) j
    have ab : a ≠ b := by rintro rfl; exact ne (l.trans r.symm)
    have t : fan (agrees K) (e x) (e y) = Through K q := by
      rw [l,r,fan_is_port k n qa qb ab]
    have g {x y} (w : meets (agrees H) x y) : meets (agrees K) (e x) (e y) :=
      w.imp (congrArg e) (fwd x y)
    refine ⟨q,?_⟩
    intro w wp
    change Through H p w at wp
    rw [v] at wp
    obtain ⟨u1,u2,d,dx,dy,dw,d1,d2,d3⟩ := wp
    change Through K q (e w)
    rw [← t]
    exact ⟨g u1,g u2,e d,e.injective.ne dx,e.injective.ne dy,e.injective.ne dw,
      g d1,g d2,g d3⟩
  choose i hi using find
  have image {p q : P} (pq : p ≠ q) (ne : i p ≠ i q) : e (pair H pq) = pair K ne := by
    obtain ⟨a,b⟩ := (fixes_both h m (pair H pq) pq).mpr rfl
    exact (fixes_both k n _ _).mp ⟨hi p _ a,hi q _ b⟩
  have inj : Function.Injective i := by
    intro p q eq
    by_contra pq
    obtain ⟨u,v,uv,_⟩ := (e (pair H pq)).property
    obtain ⟨a,ap⟩ : ∃ a, i p ≠ a := by
      by_cases t : i p = u
      · exact ⟨v,t ▸ uv⟩
      · exact ⟨u,t⟩
    obtain ⟨b,bp,ab⟩ := n (i p) a ap
    obtain ⟨w,ew⟩ := e.surjective (pair K ab)
    obtain ⟨r,other,rs,wr⟩ := w.property
    have ipr : i p ≠ i r := by
      intro z
      have a' := hi r w (by rw [wr]; exact ((axiom_iff H).mp h).anchor m _ _ rs)
      rw [← z,ew,fixed k n] at a'
      exact a'.elim ap bp
    have iqr : i q ≠ i r := eq ▸ ipr
    have pr : p ≠ r := fun t => ipr (congrArg _ t)
    have qr : q ≠ r := fun t => iqr (congrArg _ t)
    have same : pair H pr = pair H qr := by
      apply e.injective
      rw [image pr ipr,image qr iqr]
      apply Subtype.ext
      change s K (i p) (i r) = s K (i q) (i r)
      rw [eq]
    have k' := ((fixes_both h m (pair H pr) pr).mpr rfl).1
    rw [same,fixed h m] at k'
    exact k'.elim pq pr
  intro x y
  refine ⟨?_,fwd x y⟩
  intro xy
  obtain ⟨a,b,ab,u⟩ := x.property
  obtain ⟨c,d,cd,v⟩ := y.property
  have hx : x = pair H ab := Subtype.ext u
  have hy : y = pair H cd := Subtype.ext v
  subst x y
  rw [image ab (inj.ne ab),image cd (inj.ne cd),agrees,shared k n] at xy
  obtain ⟨⟨z,g,l⟩,_⟩ := xy
  rw [fixed k n] at g l
  rw [agrees,shared h m]
  refine ⟨?_,?_⟩
  · simp only [fixed h m]
    rcases g with rfl|rfl
    · exact ⟨a,.inl rfl,l.imp (@inj _ _) (@inj _ _)⟩
    · exact ⟨b,.inr rfl,l.imp (@inj _ _) (@inj _ _)⟩
  · intro eq
    have r := congrArg e eq
    rw [image ab (inj.ne ab),image cd (inj.ne cd)] at r
    exact ‹pair K (inj.ne ab) ≠ pair K (inj.ne cd)› r

theorem rational_auto (u : Act table ≃ Act table) (g : Iso u) : Preserves u := by
  intro a b
  rw [← anonymous_line.1]
  exact invariant u g a b

variable (h : Axiom H) (m : Room P)
include h m
theorem at_axis (e : Act H ≃ Act table) (g : Iso e) (x : Act H) (ex : e x = axisVertex)
    (y : Act H) (xy : agrees H x y) : agrees table (e x) (e y) := by
  let R := fun j => ∃ y : Act H, agrees H x y ∧
    ∃ a b : ℚ, ∃ ab : a ≠ b, a ≠ 0 ∧ b ≠ 0 ∧ e y = finitePair ab ∧ j = J a b
  have step (j) (rj : R j) : ∃ k, R k ∧ j = (k-2)^2 := by
    obtain ⟨w,xw,a,b,ab,an,bn,ew,rfl⟩ := rj
    obtain ⟨z,xz,eq⟩ := midpoint h m x w xw
    have move := intertwine h rational_model space rational_auto e g z x
    rw [eq,ew,ex] at move
    obtain ⟨u,v,uv,un,vn,ez,t⟩ := trace_step ab an bn _ move.symm
    exact ⟨_,⟨z,xz,u,v,uv,un,vn,ez,rfl⟩,t⟩
  have out (j) (rj : R j) : j ≠ 0 ∧ j ≠ 1 ∧ j ≠ 4 := by
    obtain ⟨w,xw,a,b,ab,an,bn,ew,rfl⟩ := rj
    have den := pow_ne_zero 2 (sub_ne_zero.mpr ab)
    refine ⟨?_,?_,?_⟩
    · intro bad
      have num := (div_eq_iff den).mp bad
      have eq : -a = b := by nlinarith [sq_nonneg (a+b)]
      have orf : OrderFree x w := by
        apply (g _ _).mp
        rw [ex,ew,finitePair,switch rational_model space,reflected,eq]
      obtain ⟨p,xp,wp,_⟩ := stationary h x w xw
      exact disjoint h m x w orf p (xp.trans wp.symm)
    · intro bad
      apply no_braid h m x w xw
      apply e.injective
      rw [intertwine h rational_model space rational_auto e g,
        intertwine h rational_model space rational_auto e g,ex,ew]
      exact trace_one ab bad
    · intro bad
      have num := (div_eq_iff den).mp bad
      exact (mul_ne_zero an bn) (by linarith)
  have diff := e.injective.ne ((shared h m x y).mp xy).2
  refine (shared rational_model space _ _).mpr ⟨?_,diff⟩
  obtain ⟨a,b,ab,t⟩ := (e y).property
  have ey : e y = pair table ab := Subtype.ext t
  rw [ex,ey,axisVertex]
  simp only [fixed rational_model space]
  by_contra nope
  have na : a ≠ none := fun z => nope ⟨a,.inl z,.inl rfl⟩
  have nb : b ≠ none := fun z => nope ⟨b,.inl z,.inr rfl⟩
  obtain ⟨u,rfl⟩ : ∃ u, a = some u := by cases a <;> simp_all
  obtain ⟨v,rfl⟩ : ∃ v, b = some v := by cases b <;> simp_all
  exact no_chain R step out (J u v) ⟨y,xy,u,v,by simpa using ab,
    fun z => nope ⟨some u,.inr (congrArg _ z),.inl rfl⟩,
    fun z => nope ⟨some v,.inr (congrArg _ z),.inr rfl⟩,ey,rfl⟩

theorem no_rival [Nontrivial P] (e : Act H ≃ Act table) (g : Iso e) :
    Preserves e ∧ ∃! i : P ≃ Pt, (∀ x p, (e x).val (i p) = i (x.val p)) ∧
      ∀ a b c, s table (i a) (i b) (i c) = i (s H a b c) := by
  suffices goal : Preserves e from ⟨goal,(comparison_lift h m rational_model space e g).mp goal⟩
  apply forward_exact h m rational_model space e
  intro x y xy
  obtain ⟨a,b,ab,eq⟩ := (e x).property
  obtain ⟨f,hf,fa,fb⟩ := frame ab
  have t : carries table f := commute hf f.injective
  have is := permute_iso t
  have gh : Iso (e.trans (permute t)) := fun u v => (is (e u) (e v)).trans (g u v)
  have axis : (e.trans (permute t)) x = axisVertex := by
    have ex : e x = pair table ab := Subtype.ext eq
    rw [Equiv.trans_apply,ex,permute_pair]
    apply Subtype.ext
    change s table (f a) (f b) = s table none (some 0)
    rw [fa,fb]
  exact (rational_auto _ is _ _).mp (at_axis h m _ gh x axis y xy)
end
end Anonymous
-- AUDIT
#print axioms Anonymous.forward_exact
#print axioms Anonymous.rational_auto
#print axioms Anonymous.at_axis
#print axioms Anonymous.no_rival
