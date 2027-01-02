import Obelisk
import Enacted
namespace Encounter
open Generation Capacity
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000
variable {C : Type} (B : C → C → Bool)

-- The input is a probe. Each member of S returns one bit.
def record (S : C → Prop) (v : C) (s : {i // S i}) := B s.val v
def Hull (S : C → Prop) (y : C) := Recover (record B S) (B y)
def Agrees (S : C → Prop) (u v : C) := ∀ i, S i → B i u = B i v
def Quiet (S : C → Prop) (v : C) := ∀ i, S i → B i v = false
def Polar (S : C → Prop) (y : C) := ∀ v, Quiet B S v → B y v = false
def Fixed (S : C → Prop) (y : C) :=
  ∀ g, Blocking.Permutes B g → (∀ i, S i → g i = i) → g y = y

theorem inside {S : C → Prop} {y : C} :
    Hull B S y ↔ ∀ u v, Agrees B S u v → B y u = B y v := by
  unfold Hull Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => h u v (funext fun i => e i.val i.property),
    fun h u v e => h u v (fun i k => congrFun e ⟨i,k⟩)⟩

theorem memberInside {S : C → Prop} {i : C} (h : S i) : Hull B S i :=
  (inside B).mpr fun _ _ e => e i h

theorem maximal (S U : C → Prop) :
    (∀ i, U i → Hull B S i) ↔
    (∀ u v, Agrees B S u v → Agrees B U u v) := by
  constructor
  · exact fun h u v e i k => (inside B).mp (h i k) u v e
  · exact fun h i k => (inside B).mpr fun u v e => h u v e i k

theorem idempotent (S : C → Prop) : Hull B (Hull B S) = Hull B S := by
  funext i
  apply propext
  refine ⟨fun h => (inside B).mpr ?_,memberInside B⟩
  intro u v e
  exact (inside B).mp h u v (fun _ j => (inside B).mp j u v e)

theorem hullPolar (sym : ∀ a x, B a x = B x a) (cl : Closed B) (S : C → Prop) (z : C) :
    Hull B S z ↔ Polar B S z := by
  rw [inside]
  constructor
  · intro h v q
    obtain ⟨o,f⟩ := cl v v
    have zero (i : C) : B i o = false := by rw [sym,f]; simp
    exact (h v o (fun i hi => (q i hi).trans (zero i).symm)).trans (zero z)
  · intro h u v e
    obtain ⟨d,f⟩ := cl u v
    have q : Quiet B S d := by
      intro i hi
      rw [sym,f,sym u i,sym v i,e i hi]
      simp
    have k := h d q
    rw [sym,f,sym u z,sym v z] at k
    cases hu : B z u <;> cases hv : B z v <;> simp_all

theorem hullFixed (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v) (S : C → Prop) (z : C) :
    Hull B S z ↔ Fixed B S z := by
  constructor
  · intro h g iso f
    apply sep
    funext v
    have same : Agrees B S (g v) v := by
      intro i hi
      have e := iso.2 i v
      rw [f i hi] at e
      exact e
    have r := iso.2 z (g v)
    rw [iso.1 v] at r
    exact r.trans ((inside B).mp h _ _ same)
  · intro h
    obtain ⟨T,t⟩ := Blocking.makeShears B sym alt cl sep
    apply (hullPolar B sym cl S z).mpr
    intro d q
    have f := h (T d) ⟨t.1 d,t.2.2.1 d⟩ (fun i hi => t.2.1 d i (q i hi))
    cases e : B z d with
    | false => rfl
    | true =>
      have bad := t.2.2.2 d z e
      rw [f,alt] at bad
      contradiction

def pair (x y : C) (t : C) := t = x ∨ t = y
def lost (x y p : C) := B x p = true ∧ B y p = false
def externalLoss (x y p : C) := lost B x y p ∧ p ≠ y
def unanimous (L : C → Prop) (z : C) := ∀ p r, L p → L r → B z p = B z r

theorem fromLoss (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {x y : C} (hit : B x y = true) (z : C) :
    Hull B (pair x y) z ↔ unanimous B (lost B x y) z := by
  constructor
  · intro h p r hp hr
    apply (inside B).mp h
    rintro i (rfl|rfl)
    · exact hp.1.trans hr.1.symm
    · exact hp.2.trans hr.2.symm
  · intro h
    apply (hullPolar B sym cl _ _).mpr
    intro d quiet
    obtain ⟨u,hu⟩ := cl y d
    have xu : B x u = true := by
      rw [sym,hu,sym y x,sym d x,hit,quiet x (Or.inl rfl)]; rfl
    have yu : B y u = false := by
      rw [sym,hu,sym d y,alt,quiet y (Or.inr rfl)]; rfl
    have e := h y u ⟨hit,alt y⟩ ⟨xu,yu⟩
    rw [sym z u,hu,sym y z,sym d z] at e
    revert e
    cases B z y <;> cases B z d <;> decide

theorem external (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {x y : C} (hit : B x y = true) (room : Blocking.Room B y x) (z : C) :
    Hull B (pair x y) z ↔ unanimous B (externalLoss B x y) z := by
  rw [fromLoss B sym alt cl hit]
  constructor
  · exact fun h p r u v => h p r u.1 v.1
  · intro h
    obtain ⟨p,r,s,np,nr,ns,yp,yr,ys,xp,xr,xs,join⟩ := room
    have kp : externalLoss B x y p := ⟨⟨xp,yp⟩,np⟩
    have zy := join z
    rw [h r p ⟨⟨xr,yr⟩,nr⟩ kp,h s p ⟨⟨xs,ys⟩,ns⟩ kp] at zy
    have k (i : C) (li : lost B x y i) : B z i = B z p := by
      by_cases e : i = y
      · rw [e,zy]; cases B z p <;> rfl
      · exact h i p ⟨li,e⟩ kp
    exact fun i j u v => (k i u).trans (k j v).symm


theorem agreementPair (x y u v : C) :
    Agrees B (pair x y) u v ↔ B x u = B x v ∧ B y u = B y v := by
  constructor
  · exact fun h => ⟨h x (Or.inl rfl),h y (Or.inr rfl)⟩
  · rintro ⟨i,j⟩ t (rfl|rfl) <;> assumption

-- Unknown writer, observed old and new target. Active answers, movement
-- in profile and absence of new witnesses suffice. No choice of update law.
theorem transition (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a x y : C} (hit : B a x = true)
    (quiet : ∀ d, B d a = false → B d x = false → B d y = false)
    (active : ∃ p, B y p = true) (moves : B y ≠ B x) :
    B x y = true ∧ Hull B (pair a x) = Hull B (pair x y) := by
  have h := Capacity.confinement B sym alt (project B cl) hit quiet
  have xy : B x y = true := by
    cases e : B x y with
    | true => rfl
    | false =>
      cases g : B a y with
      | false =>
        obtain ⟨p,j⟩ := active
        simp [h p,e,g] at j
      | true =>
        apply False.elim
        apply moves
        funext p
        simp [h p,e,g]
  have eq (u v : C) : Agrees B (pair a x) u v ↔ Agrees B (pair x y) u v := by
    rw [agreementPair,agreementPair,h u,h v,xy]
    cases B x u <;> cases B x v <;> cases B a u <;> cases B a v <;> cases B a y <;> decide
  refine ⟨xy,?_⟩
  funext z
  apply propext
  rw [inside,inside]
  exact ⟨fun k u v e => k u v ((eq u v).mpr e),fun k u v e => k u v ((eq u v).mp e)⟩

theorem anonymous (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a x y : C} (hit : B a x = true)
    (quiet : ∀ d, B d a = false → B d x = false → B d y = false)
    (active : ∃ p, B y p = true) (moves : B y ≠ B x)
    (room : Blocking.Room B y x) :
    Hull B (pair a x) = unanimous B (externalLoss B x y) := by
  obtain ⟨xy,h⟩ := transition B sym alt cl hit quiet active moves
  rw [h]
  exact funext (fun z => propext (external B sym alt cl xy room z))

def trio (a x p : C) (z : C) := z = a ∨ z = x ∨ z = p
theorem internalBlind (sym : ∀ u v, B u v = B v u) (alt : ∀ u, B u u = false)
    {a p x : C} (ax : B a x = true) (px : B p x = true) (ap : B a p = false)
    {z : C} (insideZ : Hull B (trio a x p) z) : B z a = B z p := by
  apply (inside B).mp insideZ
  rintro t (e|e|e) <;> subst t
  · exact (alt _).trans ap.symm
  · rw [sym x a,sym x p,ax,px]
  · rw [sym p a,ap,alt]

theorem crosses (sym : ∀ u v, B u v = B v u) (alt : ∀ u, B u u = false)
    {a p x z : C} (ax : B a x = true) (px : B p x = true) (az : B a z = true)
    (opens : Enacted.downstream B a p x z = true) : ¬ Hull B (trio a x p) z := by
  rw [(Enacted.causal B sym alt ax px az).2,Obelisk.BinarySign.crossing_eq_and] at opens
  obtain ⟨ap,pz⟩ := Bool.and_eq_true_iff.mp opens
  intro h
  have e := internalBlind B sym alt ax px (by simpa using ap) h
  rw [sym z a,sym z p,az] at e
  simp [← e] at pz

-- Sensor model: all internal comparisons may be read together, and one
-- supplemental reading m is permitted. Identify which of a or p is present.
def pick (a p : C) (k : Bool) := if k then a else p
theorem escapeCost {U : Type} (sym : ∀ u v, B u v = B v u) (alt : ∀ u, B u u = false)
    {a p x : C} (ax : B a x = true) (px : B p x = true) (ap : B a p = false)
    (m : C → U) :
    Recover (fun k => (record B (Hull B (trio a x p)) (pick a p k),m (pick a p k))) id ↔
      m a ≠ m p := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have same : record B (Hull B (trio a x p)) a = record B (Hull B (trio a x p)) p :=
    funext fun z => internalBlind B sym alt ax px ap z.property
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext same e))
  · intro ne i j eq
    have v : m (pick a p i) = m (pick a p j) := congrArg Prod.snd eq
    cases i <;> cases j <;> simp_all [pick]

-- An inert local population cannot acquire the missing witness from its
-- own arbitrarily deep comparison-neutral compositions.
theorem stays (sym : ∀ u v, B u v = B v u) (cl : Closed B)
    (F : C → C → C) (q : Enacted.Quiet B F)
    {S : C → Prop} {u v : C} (hu : Hull B S u) (hv : Hull B S v) :
    Hull B S (F u v) := by
  rw [hullPolar B sym cl] at hu hv ⊢
  exact fun d quiet => q d u v (hu d quiet) (hv d quiet)


-- To test if a larger anonymous, observationally complete boundary can
-- surround a positive pair, build the comparison permutations explicitly.
theorem shearWitness (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v) (d : C) :
    ∃ g, Blocking.Permutes B g ∧
      (∀ v, B v d = false → g v = v) ∧
      (∀ v w, B (g v) w = (B v w != (B v d && B d w))) := by
  let g (v : C) := if B v d then Classical.choose (cl v d) else v
  have act (v w : C) : B (g v) w = (B v w != (B v d && B d w)) := by
    unfold g
    split
    · rename_i h
      simpa [h] using Classical.choose_spec (cl v d) w
    · rename_i h
      simp [h]
  refine ⟨g,⟨?_,?_⟩,fun v hv => by simp [g,hv],act⟩
  · intro v
    apply sep
    funext w
    rw [act,act,act,alt]
    cases B v w <;> cases B v d <;> cases B d w <;> rfl
  · intro v w
    rw [act,sym v (g w),act,sym d (g w),act,alt,sym w v,sym d v]
    cases B v w <;> cases B v d <;> cases B w d <;> rfl

theorem joint (sym : ∀ a x, B a x = B x a) (cl : Closed B)
    {S : C → Prop} {z w r t : C} (qr : Quiet B S r) (qt : Quiet B S t)
    (zr : B z r = true) (wt : B w t = true) :
    ∃ d, Quiet B S d ∧ B z d = true ∧ B w d = true := by
  cases wr : B w r with
  | true => exact ⟨r,qr,zr,wr⟩
  | false =>
    cases zt : B z t with
    | true => exact ⟨t,qt,zt,wt⟩
    | false =>
      obtain ⟨d,hd⟩ := cl r t
      have add (u : C) : B u d = (B u r != B u t) := by rw [sym,hd,sym r u,sym t u]
      exact ⟨d,fun i k => by rw [add,qr i k,qt i k]; rfl,
        by rw [add,zr,zt]; rfl,by rw [add,wr,wt]; rfl⟩

-- A sharp uniqueness theorem. Closed under taking all recoverable rows,
-- invariant under symmetries fixing the pair, and proper, imply uniqueness.
theorem uniqueProper (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v)
    {a x : C} (hit : B a x = true) (U : C → Prop)
    (ua : U a) (ux : U x) (complete : ∀ z, Hull B U z → U z)
    (inv : ∀ g, Blocking.Permutes B g → g a = a → g x = x → ∀ z, U z → U (g z))
    (proper : ∃ y, ¬ U y) : U = Hull B (pair a x) := by
  obtain ⟨y,ny⟩ := proper
  have miss : ¬ Polar B U y := fun h => ny (complete y ((hullPolar B sym cl U y).mpr h))
  unfold Polar at miss
  obtain ⟨w,nw⟩ := Classical.not_forall.mp miss
  have qw : Quiet B U w := Classical.byContradiction (fun n => nw (fun k => False.elim (n k)))
  have wy : B w y = true := by
    rw [sym]
    cases e : B y w with
    | true => rfl
    | false => exact False.elim (nw (fun _ => e))
  obtain ⟨t,ht⟩ := project B cl y a x
  have qt : Quiet B (pair a x) t := by
    intro v hv
    rw [sym,ht,projected]
    rcases hv with e|e <;> subst v
    · rw [alt,sym x a,hit]
      cases B y a <;> cases B y x <;> rfl
    · rw [alt,hit]
      cases B y a <;> cases B y x <;> rfl
  have wt : B w t = true := by
    rw [sym,ht,projected,qw a ua,qw x ux,sym y w,wy]
    simp
  funext z
  apply propext
  constructor
  · intro uz
    apply (hullPolar B sym cl _ _).mpr
    intro r qr
    cases zr : B z r with
    | false => rfl
    | true =>
      obtain ⟨d,qd,zd,wd⟩ := joint B sym cl qr qt zr wt
      obtain ⟨g,hg,f,act⟩ := shearWitness B sym alt cl sep d
      have gz := inv g hg (f a (qd a (Or.inl rfl))) (f x (qd x (Or.inr rfl))) z uz
      have bad := qw _ gz
      rw [act,qw _ uz,zd,sym d w,wd] at bad
      contradiction
  · intro h
    apply complete
    exact (inside B).mpr (fun u v e => (inside B).mp h u v
      ((agreementPair B a x u v).mpr ⟨e a ua,e x ux⟩))


-- The previous triple condition has a precise interpretation as a
-- boundary-recovery condition on histories with one fixed actor.
def post (F : C → C → C) (a : C) :=
  Recover (fun x : {x // B a x = true} => B (F a x.val))
    (fun x => Hull B (pair a x.val))

theorem shapeOf (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (F : C → C → C) (quiet : Enacted.Quiet B F)
    {a x : C} (hit : B a x = true) (active : ∃ p, B (F a x) p = true)
    (moves : B (F a x) ≠ B x) :
    B (F a x) = B a ∨ ∀ p, B (F a x) p = (B x p != B a p) := by
  by_cases e : B (F a x) = B a
  · exact Or.inl e
  right
  apply Capacity.newAnswer B sym alt (project B cl) hit _ active e moves
  intro d da dx
  rw [sym]
  exact quiet d a x ((sym a d).trans da) ((sym x d).trans dx)

theorem postIff (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (F : C → C → C) (a : C) (quiet : Enacted.Quiet B F)
    (active : ∀ x, B a x = true → ∃ p, B (F a x) p = true)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    post B F a ↔ LineLimit B F a := by
  unfold post Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have choice (x : C) (h : B a x = true) :=
    shapeOf B sym alt cl F quiet h (active x h) (moves x h)
  constructor
  · intro recov p r s ap ar' as' dep blocks
    have source (v : C) (av : B a v = false) (h : Blocks B F a v) :
        ∃ x, B a x = true ∧ B x v = true ∧ B (F a x) = B a := by
      obtain ⟨_,x,ax,xv,e⟩ := h
      refine ⟨x,ax,xv,?_⟩
      rcases choice x ax with copyX|add
      · exact copyX
      · rw [add,xv,av] at e
        contradiction
    obtain ⟨x,ax,xp,cx⟩ := source p ap blocks.1
    have sees (v : C) (av : B a v = false) (h : Blocks B F a v) : B x v = true := by
      obtain ⟨t,at',tv,ct⟩ := source v av h
      have eq : Hull B (pair a x) = Hull B (pair a t) :=
        recov ⟨x,ax⟩ ⟨t,at'⟩ (cx.trans ct.symm)
      have insideT : Hull B (pair a x) t := by
        rw [eq]
        exact memberInside B (Or.inr rfl)
      cases xv : B x v with
      | true => rfl
      | false =>
        have bad := (hullPolar B sym cl _ _).mp insideT v
          (by rintro j (e|e) <;> subst j <;> assumption)
        rw [tv] at bad
        contradiction
    have bad := dep x
    rw [xp,sees r ar' blocks.2.1,sees s as' blocks.2.2] at bad
    contradiction
  · intro lim u v same
    obtain ⟨x,ax⟩ := u
    obtain ⟨t,at'⟩ := v
    change B (F a x) = B (F a t) at same
    change Hull B (pair a x) = Hull B (pair a t)
    have eq : ∀ w, (B x w != B t w) = (B x t && B a w) := by
      rcases choice x ax with cx|cx
      · exact onlyPartners B sym alt cl F lim ax at' cx (same.symm.trans cx)
      rcases choice t at' with ct|ct
      · exact onlyPartners B sym alt cl F lim ax at' (same.trans ct) ct
      have xt : B x = B t := by
        funext w
        have e := congrFun same w
        rw [cx,ct] at e
        revert e
        cases B x w <;> cases B t w <;> cases B a w <;> decide
      intro w
      rw [xt,alt]
      simp
    have shift (w : C) : B t w = (B x w != (B x t && B a w)) := by
      rw [← eq]
      cases B t w <;> cases B x w <;> rfl
    have agree (d e : C) : Agrees B (pair a x) d e ↔ Agrees B (pair a t) d e := by
      rw [agreementPair,agreementPair,shift d,shift e]
      cases B a d <;> cases B a e <;> cases B x d <;> cases B x e <;> cases B x t <;> decide
    funext y
    apply propext
    rw [inside,inside]
    exact ⟨fun h d e k => h d e ((agree d e).mpr k),fun h d e k => h d e ((agree d e).mp k)⟩

-- The same surviving pair may encode four different preceding boundaries.
abbrev Tag := Bool × Bool
def old (t : Tag) := 2 + (if t.1 then 4 else 0) + (if t.2 then 8 else 0)
def new (t : Tag) := old t ^^^ 1
def traceBits (t : Tag) (p : Nat) := paired (old t) p != paired (new t) p
def two (t : Tag) :=
  ((paired (old t) 2 != paired (old t) 10),(paired (old t) 2 != paired (old t) 6))
theorem commonRead (t : Tag) (p : Fin 16) : traceBits t p.val = paired 1 p.val := by
  have k : ∀ i j : Bool, ∀ w : Fin 16, traceBits (i,j) w.val = paired 1 w.val := by decide +kernel
  exact k _ _ p
theorem twoRead (t : Tag) : two t = t := by
  obtain ⟨i,j⟩ := t
  cases i <;> cases j <;> decide +kernel

-- Planes indexed by Tag have active masks {1,old t,new t}.
def plane (t : Tag) := [1,old t,new t]
def toggle (t : Tag) (p : Fin 16) := traceBits t p.val
theorem flipCost {U : Type} (m : Tag → U) :
    Recover (fun t => (toggle t,m t)) plane ↔ Function.Injective m := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have s : toggle i = toggle j := funext fun p => (commonRead i p).trans (commonRead j p).symm
    have k := h i j (Prod.ext s e)
    have eq : old i = old j := (List.cons.inj (List.cons.inj k).2).1
    rw [← twoRead i,← twoRead j,two,two,eq]
  · exact fun h i j e => congrArg plane (h (congrArg Prod.snd e))

theorem attain : Recover (fun t => (toggle t,two t)) plane := by
  apply (flipCost two).mpr
  exact fun i j e => (twoRead i).symm.trans (e.trans (twoRead j))

-- Without a distinguished seed there is no proper invariant active region.
theorem unmarked (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v)
    (U : C → Prop) (inv : ∀ g, Blocking.Permutes B g → ∀ z, U z → U (g z))
    {a x r t : C} (ar' : B a r = true) (xt : B x t = true) (ua : U a) : U x := by
  have step (v w : C) (vw : B v w = true) (uv : U v) : U w := by
    obtain ⟨d,h,vd,_⟩ := commonCentre B sym alt cl vw
    obtain ⟨g,hg,_,act⟩ := shearWitness B sym alt cl sep d
    have gw : g v = w := by
      apply sep
      funext i
      rw [act,h,vd]
      cases B v i <;> cases B w i <;> rfl
    exact gw ▸ inv g hg v uv
  obtain ⟨d,_,ad,xd⟩ := joint B sym cl (S := fun _ => False)
    (fun _ k => False.elim k) (fun _ k => False.elim k) ar' xt
  exact step d x ((sym d x).trans xd) (step a d ad ua)

-- If the actor is held fixed, no comparison-neutral law can copy even
-- once and decode the original boundary from its own surviving pair.
theorem neutralPost (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v)
    (F : C → C → C) (nat : ∀ g, Blocking.Permutes B g → Capacity.respects F g)
    (a : C) (room : ∀ x, B a x = true → Blocking.Room B a x)
    (active : ∀ x, B a x = true → ∃ p, B (F a x) p = true)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    post B F a ↔ Blocking.Shift B F a a := by
  have q := Enacted.neutralQuiet B sym alt cl sep F nat
  rw [postIff B sym alt cl F a q active moves]
  constructor
  · intro lim x ax
    rcases shapeOf B sym alt cl F q ax (active x ax) (moves x ax) with cx|add
    · obtain ⟨r,_,_,ne,_,_,ar',_,_,xr,_⟩ := room x ax
      obtain ⟨g,hg,f,act⟩ := shearWitness B sym alt cl sep r
      have ga := f a ar'
      have ag := hg.2 a x
      rw [ga,ax] at ag
      have fg := nat g hg a x
      rw [ga,sep _ _ cx,ga] at fg
      have neq : B x ≠ B (g x) := by
        intro h
        have e := congrFun h x
        rw [act,xr,sym r x,xr,alt] at e
        contradiction
      have forced := atMostTwo B sym alt cl F lim ax ag cx (congrArg B fg) neq
      apply False.elim
      apply ne
      apply sep
      funext w
      have eq := forced w
      rw [act,xr] at eq
      revert eq
      cases B x w <;> cases B r w <;> cases B a w <;> decide
    · exact add
  · intro h
    exact coverImpliesLimit B F (fun p b => ((Blocking.self B sym alt cl F h) p b.1).mp b)

-- Even allowing all potential charges determined by the surviving pair
-- cannot restore contact when the rival and actor have become silent.
theorem noPartner (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a p : C} (ap : B a p = false) {v : C}
    (h : Hull B (pair a p) v) : B v p = false := by
  apply (hullPolar B sym cl _ _).mp h
  rintro i (e|e) <;> subst i
  · exact ap
  · exact alt _


-- For any finite record the optimal unrestricted auxiliary alphabet must
-- distinguish exactly the distinct requested values inside each fibre.
theorem codeCost {X Y Z U : Type} (read : X → Y) (target : X → Z) (tag : X → U) :
    Recover (fun x => (read x,tag x)) target ↔
      ∀ x y, read x = read y → target x ≠ target y → tag x ≠ tag y := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y e ne same => ne (h x y (Prod.ext e same))
  · intro h x y e
    exact Classical.byContradiction (fun ne =>
      h x y (congrArg Prod.fst e) ne (congrArg Prod.snd e))

-- Concrete mask witnesses independent of the native enumeration.
def side (i : Nat) := [5,9,13].map (paired i)
theorem decodeExample :
    (Generation.rivals ++ [1]).filter (fun i => (side i).all id || (side i).all (!·)) = [2,3,1] ∧
    (List.range 16 |>.filter fun p => paired 2 p && !paired 1 p && p != 1) = [5,9,13] ∧
    paired 10 1 = true ∧ paired 10 5 = false := by decide +kernel

theorem different : Hull paired (pair 1 2) ≠ Hull paired (pair 1 6) := by
  intro h
  have z : Hull paired (pair 1 2) 6 := by
    rw [h]
    exact memberInside paired (Or.inr rfl)
  have bad := (inside paired).mp z 0 8 ((agreementPair paired 1 2 0 8).mpr (by decide))
  exact (by decide : paired 6 0 ≠ paired 6 8) bad

theorem failedCopy : ¬ post paired (copy paired) 1 := by
  unfold post Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have eq : copy paired 1 2 = copy paired 1 6 := by decide +kernel
  exact different (h ⟨2,by decide⟩ ⟨6,by decide⟩ (congrArg paired eq))

-- A lost external probe is not the writer. For a noncopy write the actor
-- is silent to itself and therefore did not change its own contact.
theorem absent (alt : ∀ u, B u u = false)
    {a x y : C} (acts : y = a ∨ ∀ p, B y p = (B x p != B a p))
    {p : C} (h : externalLoss B x y p) : p ≠ a ∧ p ≠ x ∧ p ≠ y := by
  refine ⟨?_,?_,h.2⟩
  · intro eq
    subst p
    rcases acts with e|e
    · exact h.2 e.symm
    · have k := h.1.2
      rw [e,alt,h.1.1] at k
      contradiction
  · intro eq
    subst p
    exact Bool.noConfusion ((alt x).symm.trans h.1.1)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms inside
#print axioms memberInside
#print axioms maximal
#print axioms idempotent
#print axioms hullPolar
#print axioms hullFixed
#print axioms fromLoss
#print axioms external
#print axioms agreementPair
#print axioms transition
#print axioms anonymous
#print axioms internalBlind
#print axioms crosses
#print axioms escapeCost
#print axioms stays
#print axioms shearWitness
#print axioms joint
#print axioms uniqueProper
#print axioms shapeOf
#print axioms postIff
#print axioms commonRead
#print axioms twoRead
#print axioms flipCost
#print axioms attain
#print axioms unmarked
#print axioms neutralPost
#print axioms noPartner
#print axioms codeCost
#print axioms decodeExample
#print axioms different
#print axioms failedCopy
#print axioms absent
end Encounter
