import Obelisk
import Reference
set_option autoImplicit false
noncomputable section
namespace Emergence
open Interior Interior.Mutual Interior.Revision Interior.Witness
open Reference ObeliskSearch

-- The state can include the whole transcript, scheduler, memory and stopping flag.
theorem noElection {X : Type} (swap step : X → X) (x : X) (init : swap x = x)
    (law : ∀ u, step (swap u) = swap (step u))
    (read : X → Option Bool) (anon : ∀ u, read (swap u) = (read u).map Bool.not)
    (n : Nat) : read (step^[n] x) = none := by
  have fixed : swap (step^[n] x) = step^[n] x := by
    induction n with
    | zero => exact init
    | succ n ih => rw [Function.iterate_succ_apply', ← law, ih]
  have eq := anon (step^[n] x)
  rw [fixed] at eq
  generalize read (step^[n] x) = u at *
  cases u with
  | none => rfl
  | some b => cases b <;> contradiction

-- The two possible serialisations of a balanced round on a linked pair.
abbrev Pair := Bool × Bool
def round (first : Bool) (p : Pair) : Pair :=
  if first then (p.2,p.1 ^^ p.2) else (p.1 ^^ p.2,p.1)
def tie : Pair := (true,true)
def owner (q : Bool) : Pair := (q,!q)

theorem laws : (∀ q, round q tie = owner q) ∧
    (∀ q p, round (!q) (Prod.swap p) = Prod.swap (round q p)) ∧
    (∀ q p, round (!q) (round q p) = p) ∧
    (∀ q p, round q (round q (round q p)) = p) ∧
    (∀ q d, round d (owner q) = if d = q then owner (!q) else tie) := by
  decide +kernel

def rounds (p : Pair) : List Bool → Pair
  | [] => p
  | q :: l => rounds (round q p) l

theorem controlled (q : Bool) (n : Nat) :
    (fun p : Pair => round p.1 p)^[n] (owner q) = owner (Bool.not^[n] q) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,Function.iterate_succ_apply']
    exact (by decide +kernel : ∀ d, round (owner d).1 (owner d) = owner (!d)) _

-- Both parties can ask whether their own side is presently the source.
def test (p : Pair) (i : Bool) : Prop := (if i then p.1 else p.2) = true
def future (p : Pair) := fun u => Success pairs (Join (select (test p)) u)
theorem separates (p q : Pair) : future p = future q ↔ p = q := by
  have irr : Irredundant (pairs (I := Bool)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have hit : ∀ (f : Bool → Prop) i, Hit (pairs i) (select f) ↔ f i := by
    intro f i
    constructor
    · rintro ⟨⟨j,_⟩,(rfl : j = i),h,_⟩
      exact h
    · intro h
      exact ⟨(i,true),rfl,h,rfl⟩
  unfold future
  rw [funext_iff]
  simp only [eq_iff_iff]
  change SameFuture _ _ _ ↔ _
  rw [memory_iff irr]
  simp only [hit]
  exact (by decide +kernel : ∀ a b : Pair, (∀ i : Bool, ((if i then a.1 else a.2)=true) ↔ ((if i then b.1 else b.2)=true)) ↔ a=b) p q

theorem minimum {M : Type} (tag : Bool → M) :
    Recovers (fun q => (round (!q) (round q tie),tag q)) (fun q => future (owner q))
    ↔ tag false ≠ tag true := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  simp only [laws.2.2.1,Prod.mk.injEq,true_and,separates]
  constructor
  · intro h e
    exact Bool.false_ne_true (congrArg Prod.fst (h false true e))
  · intro h x y e
    cases x <;> cases y <;> first | rfl | exact (h e).elim | exact (h e.symm).elim

theorem attaining :
    Recovers (fun q => (round (!q) (round q tie),(owner q).1)) (fun q => future (owner q)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro q d h
  exact congrArg (fun i => future (owner i)) (congrArg Prod.snd h : q = d)


section Geometry
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

-- x acts on y, then the updated y acts back. No original actor is retained.
include alt in
theorem serial (x y : V) (xy : B x y = 1) :
    (turn B (turn B x y) x, turn B x y) = (y,x+y) := by
  have yx := (sym B alt y x).trans xy
  have h : turn B x y = x+y := by rw [turn,yx,one_smul,add_comm]
  rw [h,turn,map_add,alt,xy,zero_add,one_smul,← add_assoc,twice,zero_add]

include alt in
theorem orient (x y j : V) (xy : B x y = 1) (xj : B x j = 1) (yj : B y j = 1) :
    legal B y j (x+y) ∧ ¬ legal B (x+y) j y ∧
    B (turn B (turn B x y) x) j = 1 ∧ B (turn B x y) j = 0 := by
  have e : B (x+y) j = 0 := by rw [map_add B,LinearMap.add_apply,xj,yj,twice]
  have a := serial B alt x y xy
  have l : turn B (turn B x y) x = y := congrArg Prod.fst a
  have r : turn B x y = x+y := congrArg Prod.snd a
  rw [l,r,forced B alt,forced B alt,sym B alt j y,sym B alt j (x+y),
      map_add B x y,LinearMap.add_apply,xy,alt,add_zero,yj]
  simp [map_add,LinearMap.add_apply,xj,yj,twice]

-- Before the first event s sees both, but neither of the alternatives.
include alt in
theorem attach (x y s j : V) (xy : B x y = 1) (xs : B x s = 1)
    (ys : B y s = 1) (yj : B y j = 1) (js : B j s = 0) :
    B y (turn B y s) = 1 ∧ B (x+y) (turn B y s) = 1 ∧ B j (turn B y s) = 1 := by
  have sy := (sym B alt s y).trans ys
  have jy := (sym B alt j y).trans yj
  simp only [turn,sy,one_smul,map_add,LinearMap.add_apply,alt,xy,xs,ys,js,jy,add_zero,
    zero_add,twice,and_self]

include alt in
theorem seedReference (x y s i : V) (ys : B y s = 1) (equal : B i x = B i y) :
    B i (x+y) = 0 ∧ B i (turn B y s) = B i s + B i y ∧
    B i (x+y) + B i y + B i (turn B y s) = B i s := by
  have sy := (sym B alt s y).trans ys
  simp only [turn,sy,one_smul,map_add,equal,twice,zero_add,true_and]
  exact (by decide +kernel : ∀ r f : F, f+(r+f)=r) _ _

-- In the normalised role order z receives the rehearsal and a supplies its input.
-- One real evaluation uses the existing two blocks of three paired turns each.
include alt in
theorem monitor (a b c z i s : V) (ba : legal B a b z) (ca : legal B a c z)
    (bc : B b c = 0) (zs : B z s = 1) (as' : B a s = 1)
    (bs : B b s = 1) (cs : B c s = 1) (h : Bool) :
    let w := repeated B a b c z i h
    let d := digit h * (B i b + B i c)
    B w z = B i z + d ∧ B w a = B i a ∧ B w s = B i s + d ∧
    B w (transfer B a b z h) + B w (transfer B a c z h) = B i b + B i c := by
  obtain ⟨ab,za,zb⟩ := (forced B alt a b z).mp ba
  obtain ⟨ac,_,zc⟩ := (forced B alt a c z).mp ca
  have uv := Trial.orthogonal B alt a b c z za ab ac zb zc bc
  have all (j : V) (bj : B j a = 1) (zj : B z j = 0) (js : B j s = 1) :
      B (Trial.actual B a j z) s = 1 ∧ B (Trial.actual B a j z) z = 1 ∧
      B (Trial.actual B a j z) a = 0 := by
    rw [(Trial.realizes B alt a j z za bj zj).2]
    simp only [map_add B,LinearMap.add_apply,js,zs,as',alt,za,bj,sym B alt a z,
      sym B alt j z,zj,zero_add,add_zero,twice,and_self]
  obtain ⟨us,uz,ua⟩ := all b ab zb bs
  obtain ⟨vs,vz,va⟩ := all c ac zc cs
  refine ⟨(repeat_reference B alt a b c z i z ba ca bc uz vz h).1, ?_,
    repeat_reference B alt a b c z i s ba ca bc us vs h⟩
  rw [repeat_charge B alt _ _ _ _ _ ba ca bc h]
  cases h
  · rfl
  · simp only [ite_true,Reference.step,Trial.output B _ _ _ _ uv,ua,va,mul_zero,add_zero]

-- A three-turn future available to either participant x, querying the other y.
def ask (x b c i : V) := turn B c (turn B b (turn B x i))
theorem localTest (x y b c i : V) (xy : B x y = 1) (bc : B b c = 0)
    (same : B x b = B x c) (same' : B b y = B c y)
    (complement : B b y = 1 + B x b) (d : B i b + B i c = 1) :
    B (ask B x b c i) y = 1 + B x b + (B i x + B i y) := by
  rw [ask,Trial.output B _ _ _ _ bc,response,response,response,xy,← same,← same',complement]
  have k : ∀ t u v w j : F, v+w=1 →
      u+t*1+(v+t*j)*(1+j)+(w+t*j)*(1+j) = 1+j+(t+u) := by decide +kernel
  exact k _ _ _ _ _ d
end Geometry


-- Reduced contact record (which side is the source, monitor parity, live link).
abbrev Record := Bool × Bool × Bool
def birth (q f r : Bool) : Record := (q,f,r ^^ f)
def move (h : Bool) (p : Record) : Record :=
  (p.1 ^^ h,p.2.1 ^^ h,p.2.2 ^^ h)
def probe (p : Record) : Bool := !(p.1 ^^ p.2.1)
def ref (p : Record) : Bool := p.2.2 ^^ p.2.1
def travel (p : Record) : List Bool → Record
  | [] => p
  | h :: hs => travel (move h p) hs

theorem conserved (p : Record) (w : List Bool) :
    (probe (travel p w),ref (travel p w)) = (probe p,ref p) := by
  induction w generalizing p with
  | nil => rfl
  | cons h t ih =>
    rw [travel,ih]
    exact (by decide +kernel : ∀ j v, (probe (move j v),ref (move j v)) =
      (probe v,ref v)) h p

theorem durable (q f r : Bool) (w : List Bool) :
    (probe (travel (birth q f r) w),ref (travel (birth q f r) w)) = (!(q ^^ f),r) := by
  rw [conserved]
  cases q <;> cases f <;> cases r <;> rfl

abbrev History := Bool × Bool × Bool × List Bool
def endpoint (x : History) := travel (birth x.1 x.2.1 x.2.2.1) x.2.2.2
def common (x : History) := x.2.1
def explain (p : Record) (f : Bool) := (!probe p) ^^ f

theorem decode (x : History) : explain (endpoint x) (common x) = x.1 := by
  have h := congrArg Prod.fst (durable x.1 x.2.1 x.2.2.1 x.2.2.2)
  change probe (endpoint x) = !(x.1 ^^ x.2.1) at h
  rw [explain,h,common]
  cases x.1 <;> cases x.2.1 <;> rfl

-- Concrete histories with the same full contact endpoint.
def left : History := (true,false,false,[true])
def right : History := (false,true,false,[false])

-- The reading can contain every later answer determined by that endpoint.
theorem fullMinimum {X M : Type} (read : History → X) (same : read left = read right)
    (project : X → Record) (ok : ∀ x, project (read x) = endpoint x)
    (tag : History → M) :
    (Recovers (fun x => (read x,tag x)) Prod.fst → tag left ≠ tag right) ∧
    Recovers (fun x => (read x,common x)) Prod.fst ∧
    Recovers read (fun x => (future (owner (!(x.1 ^^ common x))),x.2.2.1)) := by
  constructor
  · intro recov e
    exact (Ne.symm Bool.false_ne_true) ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      recov left right (Prod.ext same e))
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have f : endpoint x = endpoint y :=
      (ok x).symm.trans ((congrArg project (congrArg Prod.fst h)).trans (ok y))
    exact (decode x).symm.trans (by rw [f,show common x = common y from congrArg Prod.snd h,decode])
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have f : endpoint x = endpoint y := (ok x).symm.trans ((congrArg project h).trans (ok y))
    have k : ∀ a : History, (probe (endpoint a),ref (endpoint a)) = (!(a.1 ^^ common a),a.2.2.1) :=
      fun a => durable a.1 a.2.1 a.2.2.1 a.2.2.2
    have e := (k x).symm.trans ((congrArg (fun p => (probe p,ref p)) f).trans (k y))
    exact congrArg (fun p : Bool × Bool => (future (owner p.1),p.2)) e

theorem reducedMinimum {M : Type} (tag : History → M) :
    (Recovers (fun x => (endpoint x,tag x)) Prod.fst → tag left ≠ tag right) ∧
    Recovers (fun x => (endpoint x,common x)) Prod.fst :=
  ⟨(fullMinimum endpoint rfl id (fun _ => rfl) tag).1,
    (fullMinimum endpoint rfl id (fun _ => rfl) tag).2.1⟩

-- Seven rows, seven low bits each, packed with row zero at the low end.
-- Add the actor row to the target row and its column to the target column.
def change (g : Nat) (p : Nat × Nat) : Nat :=
  let a := p.1
  let b := p.2
  if g.testBit (7*a+b) then
    g ^^^ (((g >>> (7*a)) &&& 127) <<< (7*b)) ^^^ (((g >>> a) &&& 4432676798593) <<< b)
  else g
def applyWord (g : Nat) : List (Nat × Nat) → Nat
  | [] => g
  | p::ps => applyWord (change g p) ps

def west : Nat := applyWord 161535410194476 [(2, 5), (5, 2), (2, 6), (2, 5), (4, 5), (5, 0), (4, 5), (5, 4), (2, 5), (3, 1), (4, 1), (3, 1), (4, 1), (3, 1), (4, 1), (2, 5), (3, 5), (5, 0), (3, 5), (5, 3), (2, 5), (3, 1), (4, 1), (3, 1), (4, 1), (3, 1), (4, 1)]
theorem westResult : west = 275969836873780 := by
  unfold west
  rw [applyWord,show change 161535410194476 (2,5) = 17731248080908 by decide +kernel]
  rw [applyWord,show change 17731248080908 (5,2) = 17731248080908 by decide +kernel]
  rw [applyWord,show change 17731248080908 (2,6) = 270636236556364 by decide +kernel]
  rw [applyWord,show change 270636236556364 (2,5) = 128567375448172 by decide +kernel]
  rw [applyWord,show change 128567375448172 (4,5) = 271435167062124 by decide +kernel]
  rw [applyWord,show change 271435167062124 (5,0) = 267037386889398 by decide +kernel]
  rw [applyWord,show change 267037386889398 (4,5) = 124135235537046 by decide +kernel]
  rw [applyWord,show change 124135235537046 (5,4) = 124136342571158 by decide +kernel]
  rw [applyWord,show change 124136342571158 (2,5) = 266832268904630 by decide +kernel]
  rw [applyWord,show change 266832268904630 (3,1) = 266832268904630 by decide +kernel]
  rw [applyWord,show change 266832268904630 (4,1) = 275697085611060 by decide +kernel]
  rw [applyWord,show change 275697085611060 (3,1) = 266900455740980 by decide +kernel]
  rw [applyWord,show change 266900455740980 (4,1) = 266900455740980 by decide +kernel]
  rw [applyWord,show change 266900455740980 (3,1) = 275697085611060 by decide +kernel]
  rw [applyWord,show change 275697085611060 (4,1) = 266832268904630 by decide +kernel]
  rw [applyWord,show change 266832268904630 (2,5) = 124136342571158 by decide +kernel]
  rw [applyWord,show change 124136342571158 (3,5) = 266377068955798 by decide +kernel]
  rw [applyWord,show change 266377068955798 (5,0) = 266377068955798 by decide +kernel]
  rw [applyWord,show change 266377068955798 (3,5) = 124136342571158 by decide +kernel]
  rw [applyWord,show change 124136342571158 (5,3) = 124134153013398 by decide +kernel]
  rw [applyWord,show change 124134153013398 (2,5) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (3,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (4,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (3,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (4,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (3,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (4,1) = 275969836873780 by decide +kernel]
  rfl
def east : Nat := applyWord 161604129708588 [(5, 2), (2, 5), (5, 6), (2, 0), (5, 0), (4, 0), (5, 0), (2, 4), (2, 0), (3, 1), (4, 1), (3, 1), (4, 1), (3, 1), (4, 1), (2, 0), (5, 0), (3, 0), (5, 0), (2, 3), (2, 0), (3, 1), (4, 1), (3, 1), (4, 1), (3, 1), (4, 1)]
theorem eastResult : east = 275969836873780 := by
  unfold east
  rw [applyWord,show change 161604129708588 (5,2) = 144010860042280 by decide +kernel]
  rw [applyWord,show change 144010860042280 (2,5) = 144010860042280 by decide +kernel]
  rw [applyWord,show change 144010860042280 (5,6) = 280367617030248 by decide +kernel]
  rw [applyWord,show change 280367617030248 (2,0) = 280367617030248 by decide +kernel]
  rw [applyWord,show change 280367617030248 (5,0) = 275969836873910 by decide +kernel]
  rw [applyWord,show change 275969836873910 (4,0) = 280333523646548 by decide +kernel]
  rw [applyWord,show change 280333523646548 (5,0) = 280333523646548 by decide +kernel]
  rw [applyWord,show change 280333523646548 (2,4) = 280333523646548 by decide +kernel]
  rw [applyWord,show change 280333523646548 (2,0) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (3,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (4,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (3,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (4,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (3,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (4,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (2,0) = 271468711135446 by decide +kernel]
  rw [applyWord,show change 271468711135446 (5,0) = 271468711135446 by decide +kernel]
  rw [applyWord,show change 271468711135446 (3,0) = 271468711135446 by decide +kernel]
  rw [applyWord,show change 271468711135446 (5,0) = 271468711135446 by decide +kernel]
  rw [applyWord,show change 271468711135446 (2,3) = 271468711135446 by decide +kernel]
  rw [applyWord,show change 271468711135446 (2,0) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (3,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (4,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (3,1) = 275969836873780 by decide +kernel]
  rw [applyWord,show change 275969836873780 (4,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (3,1) = 267105024362678 by decide +kernel]
  rw [applyWord,show change 267105024362678 (4,1) = 275969836873780 by decide +kernel]
  rfl

theorem joined : west = east := westResult.trans eastResult.symm

def full (q : Bool) := if q then west else east
def raw (q : Bool) := !q

theorem twoTags {X M : Type} (full : Bool → X) (same : full false = full true) (tag : Bool → M) :
    (Recovers (fun q => (full q,tag q)) id → tag false ≠ tag true) ∧
    Recovers (fun q => (full q,raw q)) id := by
  constructor
  · intro h e
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true
      (Prod.ext same e))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have e : raw x = raw y := congrArg Prod.snd h
    exact (by decide +kernel : ∀ a b : Bool, (!a) = (!b) → a = b) x y e

theorem exactCollision {M : Type} (tag : Bool → M) :
    (Recovers (fun q => (full q,tag q)) id → tag false ≠ tag true) ∧
    Recovers (fun q => (full q,raw q)) id := by
  apply twoTags
  simp only [full,joined,ite_self]

section Read
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
def five (i z a : V) :=
  let z' := turn B i z
  let a' := turn B z' a
  let z'' := turn B i z'
  turn B (turn B a' z'') i

include alt in
theorem restoreReference (i z a s : V) (za : B z a = 1) (zs : B z s = 1)
    (as' : B a s = 1) :
    B (five B i z a) s = B i s + (B i z + B i a) := by
  let u := B i z
  let v := B i a
  let r := B i s
  let w := 1 + u*v
  let k := 1 + w*(u*u)
  let j := turn B i z
  let l := turn B j a
  have zi : B z i = u := sym B alt _ _
  have aj : B a j = w := by rw [sym B alt a j]; exact (response B z a i).trans (by rw [za,zi])
  have js : B j s = 1+u*r := (response B z s i).trans (by rw [zs,zi])
  have jz : B j z = u*u := (response B z z i).trans (by rw [alt,zi,zero_add])
  have ji : B j i = u := (same_probe B alt z i).trans zi
  have il : B i l = v+w*u := by
    rw [sym B alt i l]
    exact (response B a i j).trans (by rw [sym B alt a i,aj,ji])
  have zl : B z l = k := by
    rw [sym B alt z l]
    exact (response B a z j).trans (by rw [sym B alt a z,za,aj,jz])
  have ls : B l s = 1+w*(1+u*r) := (response B a s j).trans (by rw [as',aj,js])
  have eq : B i (turn B l z) = u + k*(v+w*u) := by
    rw [sym B alt i (turn B l z),response,zi,zl,sym B alt l i,il]
  unfold five
  dsimp only
  rw [twiceTurn B alt]
  change B (turn B (turn B l z) i) s = _
  rw [response,eq,response,zs,zl,ls]
  exact (by decide +kernel : ∀ x y t : F, let m := 1+x*y; let n := 1+m*(x*x)
    t+(x+n*(y+m*x))*(1+n*(1+m*(1+x*t))) = t+(x+y)) u v r
end Read


-- At a boundary the source has contact 1 to both alternatives.
-- Its own three-turn test returns P. The receiver's test returns !P.
-- The test is uncomputed and the observed gate chooses a whole legal routine.
def feedback (useSource : Bool) (p : Record) :=
  move (if useSource then p.2.1 else !p.2.1) p
def receiver (p : Record) := !p.1

theorem align : ∀ (p : Record) (s : Bool),
    (receiver (feedback s p) = probe p ↔ s = true) ∧
    (feedback s p).2.1 = (!s) ∧
    probe (feedback s p) = probe p ∧
    ref (feedback s p) = ref p ∧
    feedback s (feedback s p) = feedback s p := by
  decide +kernel

theorem stable (p : Record) (s : Bool) (n : Nat) :
    (feedback s)^[n+1] p = feedback s p := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply',ih,(align p s).2.2.2.2]

-- All stationary binary policies on this one local observation.
theorem uniqueRule (choose : Bool → Bool) :
    (∀ p : Record, receiver (move (choose p.2.1) p) = probe p) ↔ choose = id := by
  constructor
  · intro h
    funext b
    have eq := h (true,b,false)
    change (!(true ^^ choose b)) = (!(true ^^ b)) at eq
    exact (by decide +kernel : ∀ a k : Bool, (!(true ^^ a)) = (!(true ^^ k)) → a = k) _ _ eq
  · rintro rfl p
    exact (align p true).1.mpr rfl

-- No other independent invariant on this three-contact quotient.
def invariantPair (v : Record) : Pair := (probe v,ref v)
def liveLink (v : Record) := v.2.2
def twoContacts (v : Record) : Pair := (v.1,v.2.1)

theorem allCorners : ∀ p : Record, birth p.1 p.2.1 (ref p) = p := by decide +kernel

theorem diagonals : ∀ v w, invariantPair v = invariantPair w ↔
    v = w ∨ move true v = w := by decide +kernel

theorem complete {Z : Type} (g : Record → Z) :
    Recovers invariantPair g ↔ ∀ v, g (move true v) = g v := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h v
    exact (h v _ ((diagonals _ _).mpr (.inr rfl))).symm
  · intro h v w e
    rcases (diagonals v w).mp e with eq | eq
    · rw [eq]
    · rw [← eq,h]

theorem twoBitMinimum {M : Type} [Fintype M] (tag : Record → M) :
    (Recovers (fun v => (liveLink v,tag v)) invariantPair → 4 ≤ Fintype.card M) ∧
    Recovers (fun v => (liveLink v,twoContacts v)) invariantPair ∧ Fintype.card Pair = 4 := by
  let section0 : Pair → Record := fun p => (p.1,p.2,false)
  have sep : ∀ p q : Pair, invariantPair (section0 p) = invariantPair (section0 q) → p=q := by
    unfold section0
    decide +kernel
  constructor
  · intro h
    have inj : Function.Injective (fun p => tag (section0 p)) := fun i j e =>
      sep i j ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext rfl e))
    rw [show 4 = Fintype.card Pair by decide +kernel]
    exact Fintype.card_le_of_injective _ inj
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    exact (by decide +kernel : ∀ v w : Record, (liveLink v,twoContacts v) =
      (liveLink w,twoContacts w) → invariantPair v = invariantPair w)
  · decide +kernel

-- AXIOMS
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms noElection
#print axioms laws
#print axioms controlled
#print axioms separates
#print axioms minimum
#print axioms attaining
#print axioms serial
#print axioms orient
#print axioms attach
#print axioms seedReference
#print axioms monitor
#print axioms localTest
#print axioms conserved
#print axioms durable
#print axioms decode
#print axioms fullMinimum
#print axioms reducedMinimum
#print axioms westResult
#print axioms eastResult
#print axioms joined
#print axioms twoTags
#print axioms exactCollision
#print axioms restoreReference
#print axioms align
#print axioms stable
#print axioms uniqueRule
#print axioms allCorners
#print axioms diagonals
#print axioms complete
#print axioms twoBitMinimum
end Emergence
