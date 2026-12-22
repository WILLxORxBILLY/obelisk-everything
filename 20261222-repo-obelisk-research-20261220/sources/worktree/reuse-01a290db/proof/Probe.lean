import Obelisk
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
open Obelisk.Readings.PortRecovery
open Obelisk.Readings.ClosureMemory
namespace Return
variable {H : Type}
abbrev X (H : Type) := Bool × Bool × H
def sq (x : X H) : X H := (x.1, x.2.1 ^^ x.1, x.2.2)
def leads (x : X H) : Rec := (x.1,x.2.1)
theorem actual_square (x : X H) : square 1 (leads x) (leads (sq x)) := by
  rw [square_law]
  simp [sq,leads,shear]

theorem sq_sq (x : X H) : sq (sq x) = x := by
  simp [sq]
theorem quiet (x : X H) : sq x = x ↔ x.1 = false := by
  rcases x with ⟨p,s,h⟩
  cases p <;> cases s <;> simp [sq]
def R (u : X H → X H) (x : X H) := sq (u x)
def OpenLoop (u : X H → X H) := ∀ x, R u (R u x) ≠ x
def Toggle (u : X H → X H) := ∀ x, (u x).1 = !x.1
variable (u : X H → X H) (hu : ∀ x, u (u x) = x)
include hu
theorem commutes_at (x : X H) : R u (R u x) = x ↔ sq (u x) = u (sq x) := by
  unfold R
  constructor
  · intro e
    have h := congrArg u (congrArg sq e)
    simpa only [sq_sq,hu] using h
  · intro e
    rw [e,hu,sq_sq]

theorem forced [Fintype H] (h : OpenLoop u) : Toggle u := by
  have active (v : Bool × H) : (u (false,v)).1 = true := by
    by_contra hh
    have hq := (quiet (u (false,v))).mpr (by simpa using hh)
    exact h (false,v) ((commutes_at u hu _).mpr (by rw [hq,(quiet (false,v)).mpr rfl]))
  let f := fun v : Bool × H => (u (false,v)).2
  have e (v) : u (false,v) = (true,f v) := Prod.ext (active v) rfl
  have inj : Function.Injective f := by
    intro v w he
    have eq : u (false,v) = u (false,w) := by rw [e v,e w,he]
    have hh := congrArg u eq
    rw [hu,hu] at hh
    exact congrArg Prod.snd hh
  rintro ⟨p,v⟩
  cases p
  · exact active v
  · obtain ⟨w,rfl⟩ := Finite.surjective_of_injective inj v
    change (u (true,f w)).1 = false
    rw [← e,hu]

theorem criterion_iff [Fintype H] : OpenLoop u ↔ Toggle u := by
  refine ⟨forced u hu, ?_⟩
  intro t x eq
  have e := (commutes_at u hu x).mp eq
  cases hx : x.1 with
  | false =>
    rw [(quiet x).mpr hx] at e
    have k := (quiet _).mp e
    rw [t,hx] at k
    contradiction
  | true =>
    have k : (u x).1 = false := by rw [t,hx]; rfl
    rw [(quiet _).mpr k] at e
    have l := congrArg u e
    rw [hu,hu] at l
    exact Bool.false_ne_true (((quiet x).mp l.symm).symm.trans hx)

def tile (a : X H) : Rec → X H
  | (false,false) => a
  | (true,false) => u a
  | (true,true) => sq (u a)
  | (false,true) => u (sq (u a))
omit hu in
theorem square_tile (t : Toggle u) (a : X H) (ha : a.1 = false) (v : Rec) :
    tile u a (shear true v) = sq (tile u a v) := by
  have d : (u (sq (u a))).1 = false := by
    rw [t,show (sq (u a)).1 = (u a).1 from rfl,t,ha]; rfl
  rcases v with ⟨p,s⟩
  cases p <;> cases s <;> simp [shear,tile,sq_sq,(quiet _).mpr ha,(quiet _).mpr d]
theorem seam_tile (a : X H) (v : Rec) :
    tile u a (plusR v markBit) = u (tile u a v) := by
  rcases v with ⟨p,s⟩
  cases p <;> cases s <;> simp [plusR,tile,hu]

def run : Word → X H → X H
  | [], x => x
  | b::w, x => run w (if b then sq x else u x)
theorem paths (t : Toggle u) (a : X H) (ha : a.1 = false) (w : Word) (v y : Rec)
    (e : net w v y) : run u w (tile u a v) = tile u a y := by
  induction w generalizing v with
  | nil => exact congrArg (tile u a) (show y = v from e).symm
  | cons b w ih =>
    obtain ⟨d,h,hd⟩ := e
    cases b
    · change slip markBit v d at h
      rw [slip_law] at h
      rw [run,← ih d hd,h,seam_tile u hu]; rfl
    · change square 1 v d at h
      rw [square_law] at h
      rw [run,← ih d hd,h]
      exact congrArg (run u w) (square_tile u t a ha v).symm
theorem regenerates (t : Toggle u) (a : X H) (ha : a.1 = false) (v : Rec) :
    R u (R u (tile u a v)) = tile u a (plusR v signBit) := by
  apply paths u hu t a ha [false,true,false,true] v
  rw [central_sign]

omit hu in
theorem tile_mark (t : Toggle u) (a : X H) (ha : a.1 = false) (v : Rec) :
    (tile u a v).1 = v.1 := by
  rcases v with ⟨p,s⟩
  cases p <;> cases s <;> simp [tile,show ∀ x, (u x).1 = !x.1 from t,sq,ha]

theorem tile_injective [Fintype H] (t : Toggle u) (a : X H) (ha : a.1 = false) :
    Function.Injective (tile u a) := by
  intro v w he
  have m : v.1 = w.1 := by rw [← tile_mark u t a ha v,he,tile_mark u t a ha w]
  have k : plusR v signBit ≠ w := by
    intro bad
    apply (criterion_iff u hu).mpr t (tile u a v)
    rw [regenerates u hu t a ha,bad,he]
  rcases v with ⟨p,s⟩
  rcases w with ⟨q,d⟩
  cases p <;> cases s <;> cases q <;> cases d <;> simp_all [plusR]

theorem cover (t : Toggle u) (x : X H) :
    ∃ a v, a.1 = false ∧ x = tile u a v := by
  cases hx : x.1 with
  | false => exact ⟨x,blank,hx,rfl⟩
  | true =>
    exact ⟨u x,markBit,by rw [t,hx]; rfl,(hu x).symm⟩

def closes (w : Word) := ∃ x, run u w x = x
theorem restored [Fintype H] [Nonempty H] (t : Toggle u) (w : Word) :
    closes u w ↔ Shut w := by
  constructor
  · rintro ⟨x,e⟩
    obtain ⟨a,v,ha,rfl⟩ := cover u hu t x
    let y := act (code w) v
    have ny : net w v y := (actual w v y).mpr rfl
    rw [paths u hu t a ha w v y ny] at e
    have eq := tile_injective u hu t a ha e
    exact ⟨v,eq ▸ ny⟩
  · rintro ⟨v,hv⟩
    obtain ⟨i⟩ := ‹Nonempty H›
    exact ⟨_,paths u hu t (false,false,i) rfl w v v hv⟩

theorem recovery [Fintype H] [Nonempty H] (t : Toggle u) (v w : Word) :
    (∀ l r, closes u (l ++ v ++ r) ↔ closes u (l ++ w ++ r)) ↔ code v = code w := by
  simp only [restored u hu t]
  exact quotient v w

theorem one_test [Fintype H] [Nonempty H] :
    (¬ closes u [false,true,false,true]) ↔ ∀ w, closes u w ↔ Shut w := by
  constructor
  · intro h
    exact restored u hu (forced u hu (fun x hx => h ⟨x,hx⟩))
  · intro h he
    have e := (closure _).mp ((h _).mp he)
    exact (by decide : yes (code [false,true,false,true]) ≠ true) e

end Return
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.ClosureMemory.quotient
#print axioms Return.actual_square
#print axioms Return.sq_sq
#print axioms Return.quiet
#print axioms Return.commutes_at
#print axioms Return.forced
#print axioms Return.criterion_iff
#print axioms Return.square_tile
#print axioms Return.seam_tile
#print axioms Return.paths
#print axioms Return.regenerates
#print axioms Return.tile_mark
#print axioms Return.tile_injective
#print axioms Return.cover
#print axioms Return.restored
#print axioms Return.recovery
#print axioms Return.one_test

namespace Return
open ObeliskV6.Bridges.FourStates (d1)
variable {H : Type}
def z (x : X H) : X H := (x.1,!x.2.1,x.2.2)
theorem zz (x : X H) : z (z x) = x := by simp [z]
def carry (g : X H → X H) (x : X H) := g (z (g x))
def view (g : X H → X H) (x : X H) : Rec := (x.1,(g x).1)
variable (g : X H → X H) (hg : ∀ x, g (g x) = x)
include hg
theorem carried (x : X H) : carry g (carry g x) = x := by simp only [carry,hg,zz]
theorem across (x : X H) : view g (g x) = d1 (view g x) := by
  simp [view,d1,hg]
variable [Fintype H] (h : OpenLoop (carry g))
include h
theorem reads (x : X H) : view g (z x) = plusR (view g x) signBit := by
  have t := forced _ (carried g hg) h (g x)
  unfold carry at t
  rw [hg] at t
  exact Prod.ext (by simp [view,plusR,z]) (by simpa [view,plusR] using t)
theorem marks (x : X H) : view g (carry g x) = plusR (view g x) markBit := by
  unfold carry
  rw [across g hg,reads g hg h,across g hg]
  simp [d1,plusR]
theorem responds (x : X H) : view g (sq x) = shear true (view g x) := by
  cases hx : x.1 with
  | false => rw [(quiet x).mpr hx]; simp [view,shear,hx]
  | true =>
    have e : sq x = z x := by simp [sq,z,hx]
    rw [e,reads g hg h]
    simp [view,shear,plusR,hx]
theorem braid (x : X H) :
    view g (g (sq (g x))) = view g (sq (g (sq x))) := by
  rw [across g hg,responds g hg h,across g hg,responds g hg h,across g hg,responds g hg h]
  exact (by decide : ∀ v, d1 (shear true (d1 v)) = shear true (d1 (shear true v))) _
theorem regenerated (x : X H) :
    view g (R (carry g) (R (carry g) x)) = view g (z x) := by
  unfold R
  rw [responds g hg h,marks g hg h,responds g hg h,marks g hg h,reads g hg h]
  exact (by decide : ∀ v, shear true (plusR (shear true (plusR v markBit)) markBit) =
    plusR v signBit) _

inductive Letter where | cross | square | sign
def move (b : Letter) (x : X H) := match b with
  | .cross => g x
  | .square => sq x
  | .sign => z x
def future (w : List Letter) (x : X H) := w.foldl (fun a b => move g b a) x
theorem minimal (x y : X H) :
    (∀ w, (future g w x).1 = (future g w y).1) ↔ view g x = view g y := by
  constructor
  · intro e
    exact Prod.ext (e []) (e [.cross])
  · intro eq w
    induction w generalizing x y with
    | nil => exact congrArg (fun v : Rec => v.1) eq
    | cons b w ih =>
      apply ih (move g b x) (move g b y)
      cases b
      · simp only [move,across g hg,eq]
      · simp only [move,responds g hg h,eq]
      · simp only [move,reads g hg h,eq]

end Return
#print axioms Return.zz
#print axioms Return.carried
#print axioms Return.across
#print axioms Return.reads
#print axioms Return.marks
#print axioms Return.responds
#print axioms Return.braid
#print axioms Return.regenerated
#print axioms Return.minimal

namespace Return.Normal
variable {H : Type}
def G (a b : H → H) : X H → X H
  | (false,false,i) => (false,false,a i)
  | (true,true,i) => (true,true,b i)
  | (p,q,i) => (q,p,i)
def step (a b : H → H) (x : X H) := sq (G a b x)
def cube (a b : H → H) (x : X H) := step a b (step a b (step a b x))
def gen (a b : H → H) (x : X H) := R (carry (G a b)) (R (carry (G a b)) x)
variable (a b : H → H) (ha : ∀ i, a (a i) = i) (hb : ∀ i, b (b i) = i)
include ha hb
theorem reciprocal (x : X H) : G a b (G a b x) = x := by
  rcases x with ⟨p,q,i⟩
  cases p <;> cases q <;> simp [G,ha,hb]
omit hb in
theorem full_cube (p q : Bool) (i : H) :
    cube a b (p,q,i) = (p,q,if p || q then b i else a i) := by
  cases p <;> cases q <;> simp [cube,step,sq,G,ha]
theorem sixth (x : X H) : cube a b (cube a b x) = x := by
  rcases x with ⟨p,q,i⟩
  cases p <;> cases q <;> simp [full_cube a b ha,ha,hb]
theorem sign_formula (p q : Bool) (i : H) :
    gen a b (p,q,i) = (p,!q,if p then i else if q then a (b i) else b (a i)) := by
  cases p <;> cases q <;> simp [gen,R,sq,carry,z,G,ha,hb]
theorem sign_iff : (∀ x, gen a b x = z x) ↔ a = b := by
  constructor
  · intro e
    funext i
    have eq := congrArg (fun x : X H => b x.2.2) (e (false,false,i))
    simpa [sign_formula a b ha hb,z,hb] using eq
  · intro e
    rintro ⟨p,q,i⟩
    rw [sign_formula a b ha hb]
    cases p <;> cases q <;> simp [z,e,hb]
omit hb in

theorem braid_iff : (∀ x, G a b (sq (G a b x)) = sq (G a b (sq x))) ↔ a = id ∧ b = id := by
  constructor
  · intro e
    constructor
    · funext i
      have eq := congrArg (fun x : X H => x.2.2) (e (false,false,i))
      change a (a i) = a i at eq
      exact (ha i).symm.trans eq |>.symm
    · funext i
      exact congrArg (fun x : X H => x.2.2) (e (false,true,i))
  · rintro ⟨rfl,rfl⟩ ⟨p,q,i⟩
    cases p <;> cases q <;> rfl
end Return.Normal
#print axioms Return.Normal.reciprocal
#print axioms Return.Normal.full_cube
#print axioms Return.Normal.sixth
#print axioms Return.Normal.sign_formula
#print axioms Return.Normal.sign_iff
#print axioms Return.Normal.braid_iff

namespace Return.Normal
variable {H : Type}
def second (a b : H → H) (x : X H) :=
  G a b (gen a b (G a b x))
theorem twice (a b : H → H) (ha : ∀ i, a (a i) = i) (hb : ∀ i, b (b i) = i)
    (x : X H) : R (second a b) (R (second a b) x) = z x := by
  rcases x with ⟨p,q,i⟩
  cases p <;> cases q <;> simp [R,second,G,sign_formula a b ha hb,sq,z,ha,hb]
end Return.Normal
#print axioms Return.Normal.twice
