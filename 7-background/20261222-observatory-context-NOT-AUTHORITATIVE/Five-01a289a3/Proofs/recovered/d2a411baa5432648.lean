import Trace

/-! Named composition on a fixed observed edge. -/
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V : Type} [Fintype V] {q : ℤ}

namespace Chart
variable (C : Chart V q)

theorem twinEdge {x t : V} (hx : C.U x) :
    C.A.Full C.h x t = 1 ↔ C.O t ∨ C.O (C.A.add x t) := by
  constructor
  · intro a
    obtain ⟨b,_,ht,hz⟩ : C.A.b x t = -1 ∧ C.h x = 1 ∧ C.h t = 1 ∧
        C.h (C.A.add x t) = 1 := by simpa [Full,line,allBit] using a
    have n := C.A.distinct b
    have nx (u : V) (v : C.A.b x u = -1) : u ≠ C.e := by
      intro k
      rw [k,C.A.sym,hx.1.2] at v
      contradiction
    rcases C.c.base.2.1 t with v|v
    · have g : C.g (C.A.add x t) = -1 := by
        rw [C.c.base.2.2.1,hx.1.1.1,v,b]; decide
      exact .inr ⟨by simp [ins,n.2.2.2.2.2,hz,g],nx _ ((C.A.radd _ _).trans b)⟩
    exact .inl ⟨by simp [ins,n.2.2.2.2.1,ht,v],nx _ b⟩
  · have pos (y : V) (hy : C.O y) : C.A.Full C.h x y = 1 := by
      rw [(C.A.reg C.h).2.1]
      obtain ⟨b,u,v,w,_⟩ := C.partner hx hy
      simp [Full,line,allBit,b,u,v,w]
    rintro (u|u)
    · exact pos _ u
    rw [←(C.A.reg C.h).2.2.1 x t]
    exact pos _ u

theorem twinRows {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S)
    (t : V) : C.A.Full C.h x t = C.A.Full C.h y t := by
  have tr (x y : V) (v : C.A.add x y ∈ C.S) (a : C.O (C.A.add x t)) :
      C.O (C.A.add y t) := by
    have u := C.step a v
    rwa [C.A.comm x t,join,C.A.comm t y] at u
  have h : C.A.Full C.h x t = 1 ↔ C.A.Full C.h y t = 1 := by
    rw [C.twinEdge hx,C.twinEdge hy]
    exact or_congr Iff.rfl ⟨tr _ _ s,tr _ _ (C.rev s)⟩
  rcases (C.A.reg C.h).2.2.2 x t with v|⟨v,_⟩ <;>
    rcases (C.A.reg C.h).2.2.2 y t with w|⟨w,_⟩ <;> omega

theorem twinSwap {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S)
    (p t : V) : C.A.Full C.h (Equiv.swap x y p) (Equiv.swap x y t) = C.A.Full C.h p t := by
  have row (z w : V) : C.A.Full C.h (Equiv.swap x y z) w = C.A.Full C.h z w := by
    by_cases l : z = x
    · rw [l,Equiv.swap_apply_left,C.twinRows hx hy s]
    by_cases k : z = y
    · rw [k,Equiv.swap_apply_right,C.twinRows hx hy s]
    rw [Equiv.swap_apply_of_ne_of_ne l k]
  rw [row,(C.A.reg C.h).2.1,row,(C.A.reg C.h).2.1]

theorem twinNeighborLow {p z : V} (hp : C.O p) (h : C.edge p z) : C.g z = 1 := by
  obtain ⟨b,_,u,v⟩ := C.details h
  have n := C.A.distinct b
  refine (C.c.base.2.1 z).resolve_right (fun ng => ?_)
  have g : C.g (C.A.add p z) = -1 := by
    rw [C.c.base.2.2.1,(C.bitsO hp).2,ng,b]; decide
  exact C.c.noInternal _ _ hp.1 b
    ⟨by simp [ins,n.2.2.2.2.1,u,ng],by simp [ins,n.2.2.2.2.2,v,g]⟩

/-- Every common neighbor of an ordinary addition and a survivor is a possible third,
realized by transposing two survivors with identical rows. -/
theorem commonTwist {p x z : V} (hp : C.O p) (hx : C.U x)
    (a : C.edge p z) (b : C.edge x z) :
    ∃ F : V ≃ V, (∀ i j, C.A.Full C.h (F i) (F j) = C.A.Full C.h i j) ∧
      C.tri (F p) (F x) (F z) := by
  let y := C.A.add p z
  obtain ⟨hy,s⟩ := C.trace hx (C.twinNeighborLow hp a) b hp a
  have A := C.A.distinct (C.details ((C.see _).mp hx _ hp)).1
  have B := C.A.distinct (C.details a).1
  have D := C.A.distinct (C.details b).1
  refine ⟨Equiv.swap x y,C.twinSwap hx hy s,?_⟩
  rw [Equiv.swap_apply_of_ne_of_ne A.1 B.2.1,Equiv.swap_apply_left,
    Equiv.swap_apply_of_ne_of_ne (Ne.symm D.1) B.2.2.1]
  have t := C.partner hy hp
  rwa [C.A.cancel] at t

theorem twinMany : ∃ x y, C.U x ∧ C.U y ∧ x ≠ y ∧ C.A.add x y ∈ C.S := by
  have n : 1 < C.S.card := by have := C.f.card; have := C.big; omega
  obtain ⟨a,ha,b,hb,ne⟩ := Finset.one_lt_card.mp n
  have s := C.f.add _ _ ha hb
  obtain ⟨x,hx,k⟩ := C.dense s
  refine ⟨_,_,hx,k,?_,by rwa [C.A.cancel]⟩
  intro h
  have w := congrArg (C.A.add x) h
  rw [C.A.double,C.A.cancel] at w
  apply ne
  rw [←C.A.zero a,w,C.A.cancel]

theorem commonTwo :
    ∃ p x z w, C.O p ∧ C.U x ∧ z ≠ w ∧
      (C.edge p z ∧ C.edge x z) ∧ (C.edge p w ∧ C.edge x w) := by
  obtain ⟨x,y,hx,hy,ne,s⟩ := C.twinMany
  have hz : C.edge C.a (C.A.add C.a x) :=
    ((C.A.reg C.h).2.2.1 _ _).trans ((C.see _).mp hx _ C.oa)
  have hw : C.edge C.a (C.A.add C.a y) :=
    ((C.A.reg C.h).2.2.1 _ _).trans ((C.see _).mp hy _ C.oa)
  refine ⟨C.a,x,_,_,C.oa,hx,(inject C.A C.a).ne ne,⟨hz,(C.safe hx C.oa).2⟩,hw,?_⟩
  exact (C.twinRows hx hy s _).trans (C.safe hy C.oa).2

end Chart

namespace Named
variable {N : Type} [Fintype N]
/-- The state retains the whole unknown ternary record. The named graph and the
specified argument pair are fixed. All tables satisfying the actual extremizer
hypotheses and all complete endpoint namings are admitted. -/
def Valid (T : N → N → N → Prop) : Prop :=
  ∃ I : Type, ∃ _ : Fintype I, ∃ A : Table I, ∃ m k, Minimum A m k ∧ Gives A.space A.H T

abbrev State (G : N → N → ℤ) (p x : N) :=
  {r : (N → N → N → Prop) × N // Valid r.1 ∧ projected r.1 = G ∧ r.1 p x r.2}

def common (G : N → N → ℤ) (p x : N) := univ.filter fun z => G p z = 1 ∧ G x z = 1

variable {G : N → N → ℤ} {p x : N}

theorem restriction (r : State G p x) : r.val.2 ∈ common G p x := by
  obtain ⟨v,h,t⟩ := r.property
  obtain ⟨I,fi,A,_,_,_,f,_,_,named⟩ := v
  have k := (named p x _).mp t
  obtain ⟨b,i,j,l,u⟩ := k
  have pp : r.val.1 p r.val.2 x := by
    apply (named _ _ _).mpr
    exact ⟨by rw [←u,A.space.radd,b],i,l,j,by rw [←u,A.space.cancel]⟩
  have xx : r.val.1 x r.val.2 p := by
    apply (named _ _ _).mpr
    exact ⟨by rw [←u,A.space.comm,A.space.radd,A.space.sym,b],j,l,i,
      by rw [←u,A.space.rcan]⟩
  rw [common,mem_filter]
  refine ⟨mem_univ _,(congrFun (congrFun h p) r.val.2).symm.trans ?_,
    (congrFun (congrFun h x) r.val.2).symm.trans ?_⟩
  · simp [projected,show ∃ i, r.val.1 p r.val.2 i from ⟨x,pp⟩]
  · simp [projected,show ∃ i, r.val.1 x r.val.2 i from ⟨p,xx⟩]

/-- Any nonzero node of an ordinary/survivor edge in the projected graph
admits every common neighbor as the actual third. -/
theorem fill {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (C : Chart A.V ((2:ℤ)^m)) (ac : C.A = A.space) (hc : C.h = A.H)
    (f : N → A.V) (inj : Function.Injective f)
    (cover : ∀ u v, C.A.Full C.h u v = 1 → ∃ j, f j = v)
    (edge : ∀ u v, G u v = C.A.Full C.h (f u) (f v))
    (hp : C.O (f p)) (hx : C.U (f x)) (z : N) (hz : z ∈ common G p x) :
    ∃ r : State G p x, r.val.2 = z := by
  obtain ⟨i,j⟩ := (mem_filter.mp hz).2
  rw [edge] at i j
  obtain ⟨F,pair,t⟩ := C.commonTwist hp hx i j
  let L := fun a b c => C.tri (F (f a)) (F (f b)) (F (f c))
  have full (u v : A.V) (w : C.A.Full C.h u v = 1) : ∃ j, F (f j) = v := by
    have e := pair (F.symm u) (F.symm v)
    rw [F.apply_symm_apply,F.apply_symm_apply] at e
    obtain ⟨j,r⟩ := cover _ _ (e.symm.trans w)
    exact ⟨j,by rw [r,F.apply_symm_apply]⟩
  have valid : Valid L := by
    refine ⟨I,inferInstance,A,m,k,a,?_⟩
    rw [←ac,←hc]
    exact ⟨F ∘ f,F.injective.comp inj,full,fun _ _ _ => Iff.rfl⟩
  refine ⟨⟨(L,z),valid,?_,t⟩,rfl⟩
  change projected L = G
  funext u v
  have h : (∃ w, L u v w) ↔ C.A.Full C.h (F (f u)) (F (f v)) = 1 := by
    refine ⟨fun ⟨w,l⟩ => C.toEdge l,fun l => ?_⟩
    obtain ⟨w,r⟩ := full _ _ (((C.A.reg C.h).2.2.1 _ _).trans l)
    refine ⟨w,?_⟩
    unfold L
    rw [r]
    obtain ⟨b,u',v',w'⟩ := C.details l
    exact ⟨b,u',v',w',rfl⟩
  rw [projected,h,pair,edge]
  rcases (C.A.reg C.h).2.2.2 (f u) (f v) with w|⟨w,_⟩ <;> simp [w]

/-- Number of symbols needed with G and the specified pair fixed.
The state type ranges over all compatible extremizers and namings. -/
def Fits (G : N → N → ℤ) (p x : N) (n : ℕ) :=
  ∃ aux : State G p x → Fin n, ∃ d : {y // ∃ r, aux r = y} → N,
    ∀ r, d ⟨aux r,r,rfl⟩ = r.val.2

theorem minimum (real : ∀ z ∈ common G p x, ∃ r : State G p x, r.val.2 = z) (n : ℕ) :
    Fits G p x n ↔ (common G p x).card ≤ n := by
  unfold Fits
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  let Z := common G p x
  constructor
  · rintro ⟨code,correct⟩
    have pick (a : ↥Z) := real _ a.property
    let send (a : ↥Z) := code (pick a).choose
    have inj : Function.Injective send := by
      intro a b e
      exact Subtype.ext ((pick a).choose_spec.symm.trans
        ((correct _ _ e).trans (pick b).choose_spec))
    simpa only [Fintype.card_coe,Fintype.card_fin] using Fintype.card_le_of_injective _ inj
  · intro h
    let label (r : State G p x) : ↥Z := ⟨r.val.2,restriction r⟩
    let f := Fintype.equivFin ↥Z
    have s : Fintype.card ↥Z ≤ n := by rwa [Fintype.card_coe]
    refine ⟨fun r => Fin.castLE s (f (label r)),fun i j e => ?_⟩
    exact congrArg Subtype.val (f.injective (Fin.castLE_injective s e))

theorem layerCount {C : Chart V q} (f : N → V) (inj : Function.Injective f)
    (cover : ∀ u v, C.A.Full C.h u v = 1 → ∃ j, f j = v)
    (edge : ∀ u v, G u v = C.A.Full C.h (f u) (f v))
    (hp : C.O (f p)) (hx : C.U (f x)) :
    (common G p x).card =
     (univ.filter (fun y => C.U y ∧ C.A.add (f x) y ∈ C.S)).card := by
  apply card_bij (fun z _ => C.A.add (f p) (f z))
  · intro z hz
    obtain ⟨i,j⟩ := (mem_filter.mp hz).2
    rw [edge] at i j
    exact mem_filter.mpr ⟨mem_univ _,C.trace hx (C.twinNeighborLow hp i) j hp i⟩
  · exact fun _ _ _ _ e => inj (inject _ _ e)
  · intro y hy
    obtain ⟨u,s⟩ := (mem_filter.mp hy).2
    have v : C.edge (f p) (C.A.add (f p) y) :=
      ((C.A.reg C.h).2.2.1 _ _).trans ((C.see _).mp u _ hp)
    obtain ⟨z,hz⟩ := cover _ _ v
    refine ⟨z,mem_filter.mpr ⟨mem_univ _,?_⟩,by rw [hz,C.A.cancel]⟩
    rw [edge,edge,hz]
    exact ⟨v,(C.twinRows hx u s _).trans (C.safe u hp).2⟩

theorem cap {C : Chart V q} (f : N → V) (inj : Function.Injective f)
    (edge : ∀ u v, G u v = C.A.Full C.h (f u) (f v))
    (hp : C.O (f p)) (hx : C.U (f x)) :
    (common G p x).card ≤ C.S.card := by
  let g (z : N) := C.A.add (f x) (C.A.add (f p) (f z))
  have j : Function.Injective g := (inject _ _).comp ((inject _ _).comp inj)
  rw [←card_image_of_injective _ j]
  apply card_le_card
  intro y h
  obtain ⟨z,hz,rfl⟩ := mem_image.mp h
  obtain ⟨a,b⟩ := (mem_filter.mp hz).2
  rw [edge] at a b
  exact (C.trace hx (C.twinNeighborLow hp a) b hp a).2

/-- An intrinsic obstruction with sharp cost for an unlabelled survivor layer.
The endpoints p and x, the count and both competitors use the supplied names. -/
def Obstruction (G : N → N → ℤ) (p x : N) :=
  G p x = 1 ∧ 2 ≤ (common G p x).card ∧
  (∀ z ∈ common G p x, ∃ r : State G p x, r.val.2 = z) ∧
  (∀ n, Fits G p x n ↔ (common G p x).card ≤ n)

theorem anyExtremizer {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (L : N → N → N → Prop) (give : Gives A.space A.H L) :
    ∃ p x, Obstruction (projected L) p x ∧
      8*((common (projected L) p x).card : ℤ) ≤ (2:ℤ)^m := by
  obtain ⟨C,ac,hc⟩ := chartOf A m k a
  rw [←ac,←hc] at give
  obtain ⟨f,inj,cover,named⟩ := give
  have edge (u v : N) : projected L u v = C.A.Full C.h (f u) (f v) := by
    have h : (∃ w, L u v w) ↔ C.A.Full C.h (f u) (f v) = 1 := by
      refine ⟨fun ⟨w,l⟩ => C.toEdge ((named _ _ _).mp l),fun l => ?_⟩
      obtain ⟨w,r⟩ := cover _ _ (((C.A.reg C.h).2.2.1 _ _).trans l)
      refine ⟨w,(named _ _ _).mpr ?_⟩
      rw [r]
      obtain ⟨b,u',v',w'⟩ := C.details l
      exact ⟨b,u',v',w',rfl⟩
    rw [projected,h]
    rcases (C.A.reg C.h).2.2.2 (f u) (f v) with w|⟨w,_⟩ <;> simp [w]
  obtain ⟨p,x,z,w,hp,hx,ne,⟨pz,xz⟩,pw,xw⟩ := C.commonTwo
  have h := (C.see x).mp hx p hp
  obtain ⟨i,rfl⟩ := cover _ _ (C.flipEdge h)
  obtain ⟨j,rfl⟩ := cover _ _ h
  obtain ⟨v,rfl⟩ := cover _ _ pz
  obtain ⟨t,rfl⟩ := cover _ _ pw
  have wv : v ≠ t := fun e => ne (congrArg f e)
  have real := fill A m k a C ac hc f inj cover edge hp hx
  refine ⟨i,j,⟨(edge _ _).trans h,?_,real,minimum real⟩,?_⟩
  · apply Finset.one_lt_card.mpr
    exact ⟨v,mem_filter.mpr ⟨mem_univ _,(edge _ _).trans pz,(edge _ _).trans xz⟩,
           t,mem_filter.mpr ⟨mem_univ _,(edge _ _).trans pw,(edge _ _).trans xw⟩,wv⟩
  · have l := cap f inj edge hp hx
    have := C.f.card
    omega

theorem answers (h : Obstruction G p x) :
    ∃ L M, Valid L ∧ Valid M ∧ projected L = G ∧ projected M = G ∧ L ≠ M ∧
      ∃ z w, z ≠ w ∧ L p x z ∧ M p x w := by
  obtain ⟨z,hz,w,hw,ne⟩ := Finset.one_lt_card.mp h.2.1
  obtain ⟨⟨⟨L,t⟩,valid,g,l⟩,e⟩ := h.2.2.1 _ hz
  obtain ⟨⟨⟨M,u⟩,vm,k,m⟩,d⟩ := h.2.2.1 _ hw
  change t = z at e
  change u = w at d
  subst z w
  refine ⟨L,M,valid,vm,g,k,?_,_,_,ne,l,m⟩
  intro q
  subst M
  obtain ⟨I,fi,A,_,_,_,_,inj,_,named⟩ := valid
  exact ne (inj (((named _ _ _).mp l).2.2.2.2.symm.trans
    ((named _ _ _).mp m).2.2.2.2))

/-- The first allowed dimension already has two possible answers to one named
composition query. The naming covers exactly the nonisolated vertices. -/
theorem firstCollision :
    ∃ I : Type, ∃ _ : Fintype I, ∃ A : Table I, Minimum A 4 9 ∧
    ∃ N : Type, ∃ _ : Fintype N, ∃ L : N → N → N → Prop, Gives A.space A.H L ∧
    (∀ x, ∃ y z, L x y z) ∧
    ∃ p x, Obstruction (projected L) p x ∧ (common (projected L) p x).card = 2 ∧
      (∀ n, Fits (projected L) p x n ↔ 2 ≤ n) := by
  obtain ⟨I,fi,A,a,_⟩ := inhabitedEveryRank 4 9 (by decide) (by decide)
  obtain ⟨C,ac,hc⟩ := chartOf A 4 9 a
  let N := {x // ∃ y, C.edge y x}
  let f : N → A.V := Subtype.val
  let L (x y z : N) := C.tri (f x) (f y) (f z)
  have cov (x y : A.V) (h : C.edge x y) : ∃ j, f j = y := ⟨⟨y,x,h⟩,rfl⟩
  have give : Gives A.space A.H L := by
    rw [←ac,←hc]
    exact ⟨f,Subtype.val_injective,cov,fun _ _ _ => Iff.rfl⟩
  refine ⟨I,fi,A,a,N,inferInstance,L,give,?_,?_⟩
  · intro x
    obtain ⟨y,k⟩ := x.property
    have l := C.flipEdge k
    obtain ⟨j,rfl⟩ := cov _ _ l
    obtain ⟨z,hz⟩ := cov _ _ (((C.A.reg C.h).2.2.1 _ _).trans l)
    refine ⟨j,z,?_⟩
    unfold L
    rw [hz]
    obtain ⟨b,u,v,w⟩ := C.details l
    exact ⟨b,u,v,w,rfl⟩
  · obtain ⟨p,x,h,cap'⟩ := anyExtremizer A _ _ a L give
    have c : (common (projected L) p x).card = 2 := by have := h.2.1; norm_num at cap'; omega
    exact ⟨p,x,h,c,fun n => by rw [h.2.2.2,c]⟩
end Named
end Orbit
end

/-! The hardest ordinary/survivor query always requires exactly m-3 bits. -/
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Named
variable {V N : Type} [Fintype V] [Fintype N] {q : ℤ} (C : Chart V q)

def members (i : Fin 3) := univ.filter fun x => C.U x ∧ C.indexAt x = i

theorem denseLayer : ∃ x, C.U x ∧
    C.S.card < 2*(univ.filter (fun y => C.U y ∧ C.A.add x y ∈ C.S)).card := by
  let w (i : Fin 3) (x : V) : ℤ := if C.U x ∧ C.indexAt x = i then 1 else 0
  have k (x : V) : (if C.U x then (1:ℤ) else 0) = w 0 x + w 1 x + w 2 x := by
    have t : C.indexAt x = 0 ∨ C.indexAt x = 1 ∨ C.indexAt x = 2 := by omega
    rcases t with i|i|i <;> simp [w,i]
  have mass := C.survivors
  simp only [k,sum_add_distrib] at mass
  have cnt (i : Fin 3) : (∑ x, w i x) = ((members C i).card : ℤ) := by
    unfold w
    rw [sum_boole]
    rfl
  rw [cnt,cnt,cnt] at mass
  have size := C.f.card
  obtain ⟨i,big⟩ : ∃ i, C.S.card < 2*(members C i).card := by
    by_contra! no
    have u := no 0
    have v := no 1
    have r := no 2
    have := C.big
    omega
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (members C i).card by omega)
  obtain ⟨u,l⟩ := (mem_filter.mp hx).2
  refine ⟨x,u,big.trans_le (Nat.mul_le_mul_left _ (card_le_card ?_))⟩
  intro y hy
  obtain ⟨v,j⟩ := (mem_filter.mp hy).2
  have w' := C.atRoot u
  rw [l,←j] at w'
  exact mem_filter.mpr ⟨mem_univ _,v,C.path (C.rev w') (C.atRoot v)⟩

theorem bitsBound (m b : ℕ) (hm : q = (2:ℤ)^m) :
    C.S.card ≤ 2^b ↔ m ≤ b+3 := by
  have s := C.f.card.trans hm
  have r : 8*C.S.card = 2^m := by exact_mod_cast s
  constructor
  · intro a
    by_contra! no
    have x := Nat.pow_le_pow_right (by decide : 0 < 2) (show b+4 ≤ m by omega)
    rw [pow_add] at x
    norm_num at x
    have pos : 0 < (2:ℕ)^b := Nat.pow_pos (by decide)
    omega
  · intro a
    have x := Nat.pow_le_pow_right (by decide : 0 < 2) a
    rw [pow_add] at x
    norm_num at x
    omega

variable {G : N → N → ℤ}
theorem ordinaryBudget {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (D : Chart A.V ((2:ℤ)^m)) (ac : D.A = A.space) (hc : D.h = A.H)
    (f : N → A.V) (inj : Function.Injective f)
    (cover : ∀ u v, D.A.Full D.h u v = 1 → ∃ j, f j = v)
    (edge : ∀ u v, G u v = D.A.Full D.h (f u) (f v)) :
    (∀ b, m ≤ b+3 → ∀ p x, D.O (f p) → D.U (f x) → Fits G p x (2^b)) ∧
    ∃ p x, D.O (f p) ∧ D.U (f x) ∧ Obstruction G p x ∧
      ∀ b, Fits G p x (2^b) ↔ m ≤ b+3 := by
  have upper (b : ℕ) (hb : m ≤ b+3) (p x : N) (hp : D.O (f p)) (hx : D.U (f x)) :
      Fits G p x (2^b) := by
    have r := fill A m k a D ac hc f inj cover edge hp hx
    exact (minimum r _).mpr ((cap f inj edge hp hx).trans ((bitsBound D m b rfl).mpr hb))
  refine ⟨upper,?_⟩
  obtain ⟨x,hx,w⟩ := denseLayer D
  have u := (D.see _).mp hx _ D.oa
  obtain ⟨j,rfl⟩ := cover _ _ u
  obtain ⟨p,h⟩ := cover _ _ (D.flipEdge u)
  have hp : D.O (f p) := h.symm ▸ D.oa
  have real := fill A m k a D ac hc f inj cover edge hp hx
  have e := layerCount f inj cover edge hp hx
  rw [←e] at w
  have s := D.f.card
  have n := D.big
  have l : 2 ≤ (common G p j).card := by omega
  refine ⟨p,j,hp,hx,⟨(edge _ _).trans ((D.see _).mp hx _ hp),l,real,minimum real⟩,
    fun b => ⟨?_,fun hb => upper _ hb _ _ hp hx⟩⟩
  intro z
  have le := (minimum real _).mp z
  by_contra! no
  have r : 8*D.S.card = 2^m := by exact_mod_cast s
  have y := Nat.pow_le_pow_right (by decide : 0 < 2) (show b+4 ≤ m by omega)
  rw [pow_add] at y
  norm_num at y
  omega
end Orbit.Named
end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.Chart.twinEdge
#print axioms Orbit.Chart.twinRows
#print axioms Orbit.Chart.twinSwap
#print axioms Orbit.Chart.twinNeighborLow
#print axioms Orbit.Chart.commonTwist
#print axioms Orbit.Chart.twinMany
#print axioms Orbit.Chart.commonTwo
#print axioms Orbit.Named.restriction
#print axioms Orbit.Named.fill
#print axioms Orbit.Named.minimum
#print axioms Orbit.Named.layerCount
#print axioms Orbit.Named.cap
#print axioms Orbit.Named.anyExtremizer
#print axioms Orbit.Named.answers
#print axioms Orbit.Named.firstCollision
#print axioms Orbit.Named.denseLayer
#print axioms Orbit.Named.bitsBound
#print axioms Orbit.Named.ordinaryBudget
