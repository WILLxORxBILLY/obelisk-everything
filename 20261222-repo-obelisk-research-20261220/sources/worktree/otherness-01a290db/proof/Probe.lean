import Obelisk
import Fundamental
import ObeliskV6.Analysis.Propagation.Memory
open ObeliskFundamental
open Obelisk.Readings.PortRecovery (Rec square square_law shear markBit signBit plusR)
open ObeliskV6.Bridges.FourStates (d1)
namespace Live
variable {U Y : Type} {D : U → U → Bool} {v : Term U → Y}
abbrev add (x y : Term U) := Term.other x y
abbrev atom (a : U) := Term.atom a
def respects (D : U → U → Bool) (v : Term U → Y) :=
  ∀ x y, Same D x y → v x = v y
def period (v : Term U → Y) (a : Term U) := ∀ t, v (add t a) = v t
def hidden (v : Term U → Y) (x y : Term U) :=
  ∀ t, v (add x t) = v (add y t)
theorem sum_period (hv : respects D v) {a b : Term U} (h : period v a) (k : period v b) :
    period v (add a b) := by
  intro t
  refine Eq.trans (hv _ (add (add t a) b) ?_) ((k _).trans (h t))
  intro i
  simp only [add,pair_left,Bool.xor_assoc]
theorem seed (hv : respects D v) (live : ∃ x y, v x ≠ v y) :
    ∃ i, ¬ period v (atom i) := by
  apply Classical.byContradiction
  intro neg
  have none (i : U) : period v (atom i) := Classical.byContradiction (fun e => neg ⟨i,e⟩)
  have all (x : Term U) : period v x := by
    induction x with
    | atom a => exact none a
    | other a b ha hb => exact sum_period hv ha hb
  obtain ⟨x,y,h⟩ := live
  apply h
  refine (all y x).symm.trans (Eq.trans (hv _ (add y x) ?_) (all x y))
  intro i
  simp only [add,pair_left,Bool.xor_comm]

theorem shifted (hv : respects D v) {x y : Term U} (h : hidden v x y) :
    period v (add x y) := by
  intro t
  refine Eq.trans (hv _ (add x (add y t)) ?_) ((h _).trans (hv _ t ?_))
  all_goals
    intro i
    simp only [add,pair_left]
    cases pair D x (.atom i) <;> cases pair D y (.atom i) <;>
      cases pair D t (.atom i) <;> rfl

theorem detect (hv : respects D v) {x y a : Term U}
    (e : pair D a x ≠ pair D a y) (h : hidden v x y)
    (k : hidden v (turn D a x) (turn D a y)) : period v a := by
  have m := sum_period hv (shifted hv h) (shifted hv k)
  intro t
  refine Eq.trans (hv _ _ ?_) (m t)
  intro i
  simp only [add,pair_left,pair_turn]
  revert e
  cases pair D a x <;> cases pair D a y <;> cases pair D a (.atom i) <;>
    cases pair D x (.atom i) <;> cases pair D y (.atom i) <;> simp

inductive Menu (U : Type) where
  | stay
  | one (a : U)
  | two (a b : U)
def act (D : U → U → Bool) (x : Term U) : Menu U → Term U
  | .stay => x
  | .one a => turn D (atom a) x
  | .two a b => turn D (add (atom a) (atom b)) x
def read (D : U → U → Bool) (v : Term U → Y) (x : Term U) :=
  fun (m : Menu U) (t : Term U) => v (add (act D x m) t)
theorem complete (hs : Sym D) (hv : respects D v) (live : ∃ x y, v x ≠ v y)
    (x y : Term U) (e : read D v x = read D v y) : Same D x y := by
  have h (m : Menu U) : hidden v (act D x m) (act D y m) := fun t => congrFun (congrFun e m) t
  have k : hidden v x y := h .stay
  obtain ⟨j,hj⟩ := seed hv live
  intro i
  rw [pair_sym hs x,pair_sym hs y]
  apply Classical.byContradiction
  intro ne
  have hi : period v (atom i) := detect hv ne k (h (.one i))
  apply hj
  by_cases b : pair D (atom j) x = pair D (atom j) y
  · have diff : pair D (add (atom i) (atom j)) x ≠ pair D (add (atom i) (atom j)) y := by
      rw [pair_left,pair_left,b]
      exact fun eq => ne (by simpa using eq)
    have ij := detect hv diff k (h (.two i j))
    have w := sum_period hv hi ij
    intro t
    refine Eq.trans (hv _ _ ?_) (w t)
    intro l
    simp only [add,pair_left]
    cases pair D (atom i) (.atom l) <;> cases pair D (atom j) (.atom l) <;> rfl
  · exact detect hv b k (h (.one j))
def profile (D : U → U → Bool) (x : Term U) := fun i => pair D x (.atom i)
theorem decode (hs : Sym D) (hv : respects D v) (live : ∃ x y, v x ≠ v y) :
    ∃ f : {r // ∃ x, read D v x = r} → (U → Bool),
    ∀ x, f ⟨read D v x,x,rfl⟩ = profile D x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y e => funext (complete hs hv live x y e)
end Live

namespace Live
variable {U Y : Type} {D : U → U → Bool} {v : Term U → Y}
variable (hs : Sym D) (hd : SilentDiag D) (a b : Term U) (edge : pair D a b = true)
def coords (D : U → U → Bool) (a b x : Term U) : Rec := (pair D a x, pair D b x)
def bridge (D : U → U → Bool) (a b x : Term U) := turn D (add a b) x
def carry (D : U → U → Bool) (a b x : Term U) := bridge D a b (add (bridge D a b x) a)
def loop (D : U → U → Bool) (a b x : Term U) :=
  turn D a (carry D a b (turn D a (carry D a b x)))
include hs hd edge
theorem acting (x : Term U) :
    coords D a b (turn D a x) = shear true (coords D a b x) := by
  unfold coords
  rw [pair_sym hs a (turn _ _ _),pair_sym hs b (turn _ _ _),pair_turn,pair_turn,
    pair_diag hs hd,edge,pair_sym hs x a,pair_sym hs x b]
  simp [shear]
theorem actual (x : Term U) :
    square 1 (coords D a b x) (coords D a b (turn D a x)) := by
  rw [square_law,acting hs hd a b edge]; rfl
theorem exchange (x : Term U) :
    coords D a b (bridge D a b x) = d1 (coords D a b x) := by
  unfold coords bridge
  rw [pair_sym hs a (turn _ _ _),pair_sym hs b (turn _ _ _),pair_turn,pair_turn,
    pair_left,pair_left,pair_left,pair_diag hs hd,pair_diag hs hd,
    pair_sym hs b a,edge,pair_sym hs x a,pair_sym hs x b]
  cases pair D a x <;> cases pair D b x <;> rfl

theorem seam (x : Term U) :
    coords D a b (add x b) = plusR (coords D a b x) markBit := by
  unfold coords
  rw [pair_right,pair_right,edge,pair_diag hs hd]; rfl

theorem sign (x : Term U) :
    coords D a b (add x a) = plusR (coords D a b x) signBit := by
  unfold coords
  rw [pair_right,pair_right,pair_sym hs b a,edge,pair_diag hs hd]; rfl

theorem transported (x : Term U) : Same D (carry D a b x) (add x b) := by
  intro i
  unfold carry bridge
  rw [pair_turn,pair_left,pair_turn,pair_right,
    pair_sym hs (add a b) (turn _ _ _),pair_turn,pair_diag hs hd,
    pair_sym hs x (add a b),pair_left D a b a,pair_diag hs hd,pair_sym hs b a,edge,
    pair_left D a b (.atom i),pair_left D x b]
  cases pair D (add a b) x <;> cases pair D x (.atom i) <;>
    cases pair D a (.atom i) <;> cases pair D b (.atom i) <;> rfl

theorem returned (x : Term U) : Same D (loop D a b x) (add x a) := by
  have e (y z : Term U) (h : Same D y z) : Same D (turn D a y) (turn D a z) := by
    intro i
    rw [pair_turn,pair_turn,h i,pair_sym hs a y,pair_sym hs a z,(same_iff_all D y z).mp h a]
  intro i
  unfold loop
  rw [e _ _ (transported hs hd a b edge _) i]
  rw [pair_turn,pair_left,pair_right,
      e _ _ (transported hs hd a b edge _) i]
  rw [pair_sym hs a (turn _ _ _),(same_iff_all _ _ _).mp (e _ _ (transported hs hd a b edge _)) a,
      pair_turn,pair_left,pair_right,pair_turn,pair_diag hs hd,pair_sym hs (add x b) a,
      pair_right,edge,pair_left]
  cases pair D a x <;> cases pair D a (.atom i) <;>
    cases pair D b (.atom i) <;> cases pair D x (.atom i) <;> rfl

theorem separates (hv : respects D v) (live : ∃ x y, v x ≠ v y) (x : Term U) :
    read D v x ≠ read D v (loop D a b x) := by
  intro eq
  have diff := (same_iff_all _ _ _).mp (complete hs hv live _ _ eq) b
  rw [(same_iff_all _ _ _).mp (returned hs hd a b edge x) b,pair_left,edge] at diff
  cases h : pair D x b <;> simp [h] at diff
end Live

namespace Live
variable {U : Type} {D : U → U → Bool}
-- The only nontrivial comparison-preserving edit along the actor.
def edit (a : Term U) (f : Term U → Bool) (x : Term U) :=
  if f x then add x a else x
theorem rigid (hs : Sym D) (hd : SilentDiag D) (a : Term U) (f : Term U → Bool)
    (vis : ∃ y, pair D a y = true) (active : ∃ x, f x = true)
    (keep : ∀ x y, pair D (edit a f x) (edit a f y) = pair D x y) :
    ∀ y, edit a f y = turn D a y := by
  obtain ⟨x,hx⟩ := active
  have h (y : Term U) : pair D a y = (f y && pair D a x) := by
    have e := keep x y
    unfold edit at e
    rw [ite_eq_left hx] at e
    cases q : f y
    · simp only [q,Bool.false_eq_true,ite_false,pair_left] at e
      cases u : pair D a y <;> cases t : pair D x y <;> simp_all
    · simp only [q,ite_true,pair_left,pair_right,pair_diag hs hd a,pair_sym hs x a] at e
      cases u : pair D a y <;> cases t : pair D x y <;> cases w : pair D a x <;>
        simp [u,t,w] at e ⊢
  obtain ⟨b,hb⟩ := vis
  have pos : pair D a x = true := by
    have e := h b
    rw [hb] at e
    exact (Bool.and_eq_true _ _ |>.mp e.symm).2
  intro y
  simp [edit,turn,h y,pos,add]

-- Physical port incidence on a two-leaf boundary.
inductive Port where | left | center | right deriving DecidableEq
open Port
def leaf (s : Bool) : Port := if s then right else left
def src (r : Rec) := if r.1 then center else leaf r.2
def dst (r : Rec) := if r.1 then leaf r.2 else center
theorem reconstruct (r t : Rec) : src r = src t → dst r = dst t → r = t := by
  rcases r with ⟨p,q⟩; rcases t with ⟨i,j⟩
  revert p q i j
  decide
theorem reverse_flag (r : Rec) : src (plusR r markBit) = dst r ∧
    dst (plusR r markBit) = src r := by
  rcases r with ⟨p,q⟩; revert p q; decide
theorem switch (r : Rec) : src (shear true r) = src r ∧
    (dst (shear true r) ≠ dst r ↔ src r = center) := by
  rcases r with ⟨p,q⟩; revert p q; decide
theorem minimum {Y : Type} (f : Rec → Y) (s d : Y → Port)
    (hs : ∀ r, s (f r) = src r) (hd : ∀ r, d (f r) = dst r) :
    Function.Injective f := by
  intro r t e
  exact reconstruct r t (by rw [←hs,←hs,e]) (by rw [←hd,←hd,e])
theorem no_frame (g : Rec → Rec) (equiv : ∀ x,
    g (plusR x signBit) = plusR (g x) signBit) (x : Rec) :
    (g (plusR x signBit)).1 = (g x).1 := by
  rw [equiv]; simp [plusR]
end Live
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskFundamental.turn_preserves
#print axioms Obelisk.Readings.ClosureMemory.central_sign
#print axioms Live.sum_period
#print axioms Live.seed
#print axioms Live.shifted
#print axioms Live.detect
#print axioms Live.complete
#print axioms Live.decode
#print axioms Live.acting
#print axioms Live.actual
#print axioms Live.exchange
#print axioms Live.seam
#print axioms Live.sign
#print axioms Live.transported
#print axioms Live.returned
#print axioms Live.separates
#print axioms Live.rigid
#print axioms Live.reconstruct
#print axioms Live.reverse_flag
#print axioms Live.switch
#print axioms Live.minimum
#print axioms Live.no_frame

namespace Ref
variable {H : Type}
def z (x : Rec × H) : Rec × H := ((x.1.1,!x.1.2),x.2)
def m (x : Rec × H) : Rec × H := ((!x.1.1,x.1.2),x.2)
def flip (h : H → H) (x : Rec × H) : Rec × H := ((x.1.1,!x.1.2),h x.2)
-- No hypothesis that the auxiliary coordinate is returned or that g is injective.
theorem obstruction (h : H → H) (g : Rec × H → Rec × H)
    (natural : ∀ x, g (flip h x) = flip h (g x))
    (act : ∀ x, (g (z x)).1.1 = !(g x).1.1) : ∀ i, h i ≠ i := by
  intro i hi
  let x : Rec × H := ((false,false),i)
  have e : flip h x = z x := by simp [x,flip,z,hi]
  have k := act x
  rw [←e,natural] at k
  change (g x).1.1 = !(g x).1.1 at k
  cases v : (g x).1.1 <;> simp [v] at k

def exchange (x : Rec × Bool) : Rec × Bool :=
  ((x.1.2 ^^ x.2,x.1.1 ^^ x.2),x.2)
theorem natural : ∀ x, exchange (flip Bool.not x) = flip Bool.not (exchange x) := by rintro ⟨⟨p,q⟩,t⟩; revert p q t; decide
theorem involutive : ∀ x, exchange (exchange x) = x := by rintro ⟨⟨p,q⟩,t⟩; revert p q t; decide
theorem exchange_sign : ∀ x, exchange (z (exchange x)) = m x := by rintro ⟨⟨p,q⟩,t⟩; revert p q t; decide
theorem returns_reference : ∀ x, (exchange x).2 = x.2 := by rintro ⟨⟨p,q⟩,t⟩; revert p q t; decide
def relative (x : Rec × Bool) : Rec := (x.1.1,x.1.2 ^^ x.2)
theorem exactly_d1 : ∀ x, relative (exchange x) = d1 (relative x) := by rintro ⟨⟨p,q⟩,t⟩; revert p q t; decide
theorem orbit : ∀ x y, relative x = relative y ↔ x = y ∨ flip Bool.not x = y := by rintro ⟨⟨p,q⟩,t⟩ ⟨⟨a,b⟩,c⟩; revert p q t a b c; decide
def g (i : Bool) (x : Rec) := (exchange (x,i)).1
theorem mismatch : ∀ i j x, g j (plusR (g i x) signBit) =
    if i = j then plusR x markBit else plusR x signBit := by rintro i j ⟨p,q⟩; revert i j p q; decide
end Ref
#print axioms Ref.obstruction
#print axioms Ref.natural
#print axioms Ref.involutive
#print axioms Ref.exchange_sign
#print axioms Ref.returns_reference
#print axioms Ref.exactly_d1
#print axioms Ref.orbit
#print axioms Ref.mismatch

namespace Forced
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
  {G : V → V → V} (alt : B.IsAlt) (nd : B.Nondegenerate)
  (iso : ∀ a x y, B (G a x) (G a y) = B x y)
  (nat : Otherness.Memory.Natural B G)
include nd iso
theorem injection (a : V) : Function.Injective (G a) := by
  intro x y e
  apply sub_eq_zero.mp
  apply nd.1
  intro z
  rw [map_sub,LinearMap.sub_apply,←iso a x z,←iso a y z,e,sub_self]
theorem extend {a : V} (ha : a ≠ 0) (H : V → V)
    (ih : ∀ x y, B (H x) (H y) = B x y) (onto : Function.Surjective H)
    (agree : ∀ t, B a t = 1 → G a t = H t) : G a = H := by
  have ex : ∃ q, B a q = 1 := by
    by_contra! hn
    exact ha (nd.1 a fun q => (binary _).resolve_right (hn q))
  obtain ⟨q,hq⟩ := ex
  funext y
  apply sub_eq_zero.mp
  let d := G a y - H y
  have zero (t : V) (e : B a t = 1) : B d (H t) = 0 := by
    dsimp only [d]
    rw [map_sub,LinearMap.sub_apply,ih,←agree t e,iso,sub_self]
  apply nd.1
  intro z
  obtain ⟨w,rfl⟩ := onto z
  rcases binary (B a w) with e|e
  · have plus : H (w+q) = H w + H q := by
      apply (reading nd _ _ _).mp
      intro t
      obtain ⟨v,rfl⟩ := onto t
      rw [ih,ih,ih,map_add,LinearMap.add_apply]
    have k := zero (w+q) (by rw [map_add,e,hq,zero_add])
    rw [plus,map_add,zero q hq,add_zero] at k
    exact k
  · exact zero _ e

include alt nat
theorem dichotomy : (∀ a : V, a ≠ 0 → G a = id) ∨ (∀ a : V, a ≠ 0 → G a = turn B a) := by
  by_cases h : ∃ s t, B s t = 1 ∧ G s t ≠ t
  · right
    obtain ⟨s,t,e,move⟩ := h
    have ne : turn B s (G s t) ≠ G s t := by
      intro bad
      have eq := nat s s t e
      rw [self alt,bad] at eq
      have k := (fixed _ _).mp (injection nd iso s eq)
      rw [Otherness.Return.symm alt t s,e] at k
      exact one_ne_zero k
    have nz : G s t ≠ 0 := by intro z; rw [z,zero] at ne; exact ne rfl
    have ns : G s t ≠ s := by intro z; rw [z,self alt] at ne; exact ne rfl
    intro a ha
    apply extend nd iso ha _ (isometry alt a) (involutive alt a).surjective
    intro x hx
    rw [Otherness.Memory.oneWitness alt nd nat e nz ns move hx,
      hit ((Otherness.Return.symm alt x a).trans hx),add_comm]
  · left
    intro a ha
    apply extend nd iso ha id (fun _ _ => rfl) Function.surjective_id
    exact fun t ht => Classical.byContradiction fun bad => h ⟨a,t,ht,bad⟩

theorem force {a x : V} (ha : a ≠ 0) (live : G a x ≠ x) :
    ∀ b : V, b ≠ 0 → G b = turn B b := by
  refine (dichotomy alt nd iso nat).resolve_left ?_
  intro h
  rw [h a ha] at live
  exact live rfl
end Forced
#print axioms Otherness.Memory.oneWitness
#print axioms Forced.injection
#print axioms Forced.extend
#print axioms Forced.dichotomy
#print axioms Forced.force
namespace Forced
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
  {G : V → V → V} {adm : V → Prop}
  (alt : B.IsAlt) (nd : B.Nondegenerate)
  (stable : ∀ q b, adm b → adm (turn B q b))
  (iso : ∀ a, adm a → ∀ x y, B (G a x) (G a y) = B x y)
  (nat : ∀ q a x, adm a → B a x = 1 →
      G (turn B q a) (turn B q x) = turn B q (G a x))
  {a w : V} (ha : a ≠ 0) (ok : adm a) (live : G a w ≠ w)
include alt nd stable ha ok
theorem permission (b : V) (hb : b ≠ 0) : adm b := by
  obtain ⟨p,q,e⟩ := Separation.transitive alt nd ha hb
  rw [←e]
  exact stable q _ (stable p _ ok)

include iso nat live
theorem realized (b : V) (hb : b ≠ 0) : adm b ∧ G b = turn B b := by
  classical
  have all := permission alt nd stable ha ok
  let K := fun (s x : V) => if s = 0 then x else G s x
  have kiso : ∀ s x y, B (K s x) (K s y) = B x y := by
    intro s x y
    by_cases h : s = 0
    · simp [K,h]
    · simp only [K,h,ite_false]; exact iso s (all _ h) x y
  have knat : Otherness.Memory.Natural B K := by
    intro q s x e
    have h := (edge_nonzero alt e).1
    have hn := (edge_nonzero alt ((isometry alt q s x).trans e)).1
    simp only [K,h,hn,ite_false]
    exact nat q s x (all _ h) e
  have act : K a w ≠ w := by simpa [K,ha] using live
  have forced := force alt nd kiso knat ha act b hb
  exact ⟨all b hb,by simpa [K,hb] using forced⟩

def tests (adm : V → Prop) (G : V → V → V) (a x : V) :=
  (G a x = x, fun c : {v // adm v} => G a (G c.val x) = G c.val x)

theorem self_read : Function.Injective (tests adm G a) := by
  intro x y e
  have ga := (realized alt nd stable iso nat ha ok live a ha).2
  have equal (u v : V) (eq : (G a u = u) = (G a v = v)) : B u a = B v a := by
    rw [ga] at eq
    have ee := Iff.of_eq eq
    rw [fixed,fixed] at ee
    rcases binary (B u a) with h|h <;> rcases binary (B v a) with k|k <;>
      simp [h,k] at ee ⊢
  have base : B x a = B y a := equal x y (congrArg Prod.fst e)
  have pos (c : V) (hc : B c a = 1) : B x c = B y c := by
    obtain ⟨ac,gc⟩ := realized alt nd stable iso nat ha ok live c (edge_nonzero alt hc).1
    have pair := equal (G c x) (G c y) (congrFun (congrArg Prod.snd e) ⟨c,ac⟩)
    rw [gc] at pair
    simpa [Otherness.Return.turn,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,hc,base] using pair
  have ex : ∃ q, B q a = 1 := by
    by_contra! hn
    exact ha (nd.2 a fun q => (binary _).resolve_right (hn q))
  obtain ⟨q,hq⟩ := ex
  apply sub_eq_zero.mp
  apply nd.1
  intro c
  rw [map_sub,LinearMap.sub_apply,sub_eq_zero]
  rcases binary (B c a) with h|h
  · have k := pos (c+q) (by rw [map_add,LinearMap.add_apply,h,hq,zero_add])
    rwa [map_add,map_add,pos q hq,add_left_inj] at k
  · exact pos c h
end Forced
#print axioms Forced.permission
#print axioms Forced.realized
#print axioms Forced.self_read
