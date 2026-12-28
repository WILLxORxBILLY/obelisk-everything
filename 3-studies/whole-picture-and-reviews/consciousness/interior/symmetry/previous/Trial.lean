import Obelisk
import Witness
set_option autoImplicit false
noncomputable section
namespace Trial
open Interior Interior.Mutual Interior.Revision Interior.Witness

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

-- Charge at z after the actual proposed path a→b, b→z.
def actual (a b z : V) := turn B (turn B a b) z
-- Only z changes in these two turns a→z, b→z.
def model (a b z : V) := turn B b (turn B a z)
def trial (a b z t : V) :=
  let v := model B a b z
  (turn B a (turn B b v), turn B v t)

include alt in
theorem realizes (a b z : V) (za : B z a = 1) (ba : B b a = 1) (zb : B z b = 0) :
    model B a b z = actual B a b z ∧ actual B a b z = z + a + b := by
  have h : B a b = 1 := (sym B alt a b).trans ba
  simp only [model,actual,turn,za,ba,one_smul,map_add,LinearMap.add_apply,zb,h,
    zero_add]
  constructor <;> ac_rfl

include alt in
theorem restore (a b z t : V) (za : B z a = 1) (ba : B b a = 1) (zb : B z b = 0) :
    trial B a b z t = (z,turn B (actual B a b z) t) := by
  have eq := (realizes B alt a b z za ba zb).1
  change (turn B a (turn B b (turn B b (turn B a z))), turn B (model B a b z) t) = _
  rw [twiceTurn B alt,twiceTurn B alt,eq]

include alt in
theorem prediction (a b z t : V) (za : B z a = 1) (ba : B b a = 1) (zb : B z b = 0) :
    B t (actual B a b z) = B t z + B t a + B t b := by
  rw [(realizes B alt a b z za ba zb).2,map_add,map_add]

include alt in
theorem orthogonal (a b c z : V) (za : B z a = 1) (ba : B b a = 1)
    (ca : B c a = 1) (zb : B z b = 0) (zc : B z c = 0) (bc : B b c = 0) :
    B (actual B a b z) (actual B a c z) = 0 := by
  rw [(realizes B alt a b z za ba zb).2,(realizes B alt a c z za ca zc).2]
  simp only [map_add, LinearMap.add_apply,alt,za,ba,zc,bc,sym B alt a z,
    sym B alt b z,sym B alt a c,zb,ca]
  decide +kernel

include alt in
theorem commute (u v t : V) (uv : B u v = 0) :
    turn B v (turn B u t) = turn B u (turn B v t) := by
  have vu := (sym B alt v u).trans uv
  change turn B u t + B (turn B u t) v • v = turn B v t + B (turn B v t) u • u
  rw [response,response,uv,vu,mul_zero,mul_zero,add_zero,add_zero]
  exact add_right_comm t _ _

theorem output (u v t q : V) (uv : B u v = 0) :
    B (turn B v (turn B u t)) q = B t q + B t u * B u q + B t v * B v q := by
  rw [response,response,response,uv,mul_zero,add_zero]

include alt in
theorem preserved (u v t : V) (uv : B u v = 0) :
    B (turn B v (turn B u t)) u = B t u ∧ B (turn B v (turn B u t)) v = B t v := by
  simp only [output B u v t _ uv, alt, (sym B alt v u).trans uv,uv,mul_zero,add_zero, and_self]

-- The candidate pair is visible in two existing links, relative to their baselines.
def encode (p : F × F) := (p.2,p.1+p.2)
def decode (r : F × F) := (r.2+r.1,r.1)
theorem inverse (p : F × F) : decode (encode p) = p := by
  simp only [encode,decode,add_assoc,twice,add_zero]

theorem ports (u v t i s : V) (uv : B u v = 0) (ui : B u i = 0)
    (vi : B v i = 1) (us : B u s = 1) (vs : B v s = 1) :
    let r := turn B v (turn B u t)
    (B r i + B t i, B r s + B t s) = encode (B t u, B t v) := by
  simp only [output B u v t _ uv, ui,vi,us,vs,mul_zero,add_zero,mul_one,encode]
  exact (by decide +kernel : ∀ a b x y : F, (a+y+a,b+x+y+b) = (y,x+y)) _ _ _ _

-- Parameterize four admissible inputs by their two predictions.
-- The old two observed links are fixed. The supplementary alphabet is unrestricted.
abbrev Pair := F × F
def prior (_ : Pair) : Pair := (0,0)
theorem loses : ¬Recovers prior id := by
  intro h
  exact (by decide +kernel : (0,0) ≠ ((1,0) : Pair))
    ((Obelisk.recovery_iff_constant_on_fibres prior id).mp h (0,0) (1,0) rfl)

theorem minimum {M : Type} [Fintype M] (tag : Pair → M)
    (h : Recovers (fun p => (prior p,tag p)) id) : 4 ≤ Fintype.card M := by
  have inj : Function.Injective tag := fun i j e =>
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j (Prod.ext rfl e)
  simpa only [Pair,Fintype.card_prod,F,ZMod.card] using Fintype.card_le_of_injective tag inj

theorem attained : Recovers (fun p => (prior p,encode p)) id ∧ Fintype.card Pair = 4 := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    exact (inverse i).symm.trans ((congrArg decode (congrArg Prod.snd h)).trans (inverse j))
  · rw [Fintype.card_prod,ZMod.card]

-- The common middle source is 0 after a temporary hit by s.
-- Both recipients get the same rule. A last s→0 restores 0.
include alt in
theorem gate_eq (t s b a : V) :
    B (turn B (turn B s t) b) a =
      B b a + (B t b + B t s * B s b) * (B t a + B t s * B s a) := by
  rw [response,sym B alt b (turn B s t),response,response]

include alt in
theorem gate (t s b a : V) (p q : F) (ts : B t s = p+q)
    (tb : B t b = 1+q) (ta : B t a = 0)
    (sb : B s b = 1) (sa : B s a = 1) (ba : B b a = 1) :
    B (turn B (turn B s t) b) a = (if p=q then 1 else p) ∧
    (p = 1 → turn B (turn B s t) b = b) ∧ turn B s (turn B s t) = t := by
  refine ⟨?_,?_,twiceTurn B alt s t⟩
  · rw [gate_eq B alt,ts,tb,ta,sb,sa,ba]
    exact (by decide +kernel : ∀ x y : F, 1+(1+y+(x+y)*1)*(0+(x+y)*1) =
      (if x=y then 1 else x)) p q
  · intro h
    have hz : B b (turn B s t) = 0 := by
      rw [sym B alt,response,tb,ts,sb,h]
      exact (by decide +kernel : ∀ y : F, 1+y+(1+y)*1=0) q
    change b + B b (turn B s t) • turn B s t = b
    rw [hz,zero_smul,add_zero]

include alt in
theorem shortcut (t z b a : V) (tz : B t z = 1) (ta : B t a = 0)
    (za : B z a = 1) (ba : B b a = 1) (zb : B z b = 0) :
    B (turn B (turn B z t) b) a = B t (actual B a b z) := by
  rw [gate_eq B alt,prediction B alt a b z t za ba zb,tz,ta,za,ba,zb]
  simp

-- Reuse the guarded relay as a separate two-history control for the same target test.
open ObeliskV6.Bridges.LiveRelay
open ObeliskV6.Bridges.ExchangeSelectors.Return
def now (x : X) (i : Bool) := (Participation.after i x).2
def later (x : X) (i : Bool) := (Overlap.tick (Participation.after i x)).2.1
theorem relay (x : X) {M : Type} (f : Bool → M) :
    Recovers (fun i => (now x i,f i)) (later x) ↔ f false ≠ f true := by
  have k := Participation.intervene x
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    exact k.2.2.2.2.2.2 (h false true (Prod.ext k.2.1 eq))
  · intro d i j h
    have e : f i = f j := congrArg Prod.snd h
    cases i <;> cases j
    · rfl
    · exact (d e).elim
    · exact (d e.symm).elim
    · rfl

-- The comparison pair stays fixed even though the test changes the acting participant.
def move (u v t : V) := turn B v (turn B u t)
def answers (u v t : V) := (B t u, B t v)

include alt in
theorem involutive (u v : V) (uv : B u v = 0) : Function.Involutive (move B u v) := by
  intro t
  unfold move
  rw [← commute B alt u v (turn B u t) uv,twiceTurn B alt,twiceTurn B alt]

-- Any fixed downstream observation. Compare against suppressing both writes.
include alt in
def sameCount (u v : V) (uv : B u v = 0) (score : Pair → V → Prop) :
    {t // score (answers B u v t) (move B u v t)} ≃
    {t // score (answers B u v t) t} where
  toFun x := ⟨move B u v x.val, by
    have e : answers B u v (move B u v x.val) = answers B u v x.val :=
      Prod.ext (preserved B alt u v x.val uv).1 (preserved B alt u v x.val uv).2
    rw [e]; exact x.property⟩
  invFun x := ⟨move B u v x.val, by
    have e : answers B u v (move B u v x.val) = answers B u v x.val :=
      Prod.ext (preserved B alt u v x.val uv).1 (preserved B alt u v x.val uv).2
    rw [e,involutive B alt u v uv x.val]; exact x.property⟩
  left_inv x := Subtype.ext (involutive B alt u v uv x.val)
  right_inv x := Subtype.ext (involutive B alt u v uv x.val)

include alt in
theorem balance (u v : V) (uv : B u v = 0) (score : Pair → V → Prop)
    [Fintype {t // score (answers B u v t) (move B u v t)}]
    [Fintype {t // score (answers B u v t) t}] :
    Fintype.card {t // score (answers B u v t) (move B u v t)} =
    Fintype.card {t // score (answers B u v t) t} :=
  Fintype.card_congr (sameCount B alt u v uv score)

-- d,e,s are old links to 2,5,6. x,y are old links to 3,4.
def gateBit (x e s : F) := 1 + (x+s)*(e+s)
def both (x y e s : F) := (gateBit x e s, gateBit y e s)
def forecast (x y d e : F) := (d+e+x,d+e+y)

set_option maxHeartbeats 4000000 in
theorem classify : ∀ x y d e s : F, x ≠ y →
    (both y x e (s+(x+y)) = forecast x y d e ↔ d=1 ∧ e=s) ∧
    (both x y e s = forecast x y d e ↔ d=0 ∧ e≠s) ∧
    ((1+x*(e+d),1+y*(e+d)) = forecast x y d e ↔ d≠e) := by
  decide +kernel

-- On disagreement call the live recipient b and the blocked recipient c.
-- Their two actions on z commute when the respective sources are orthogonal.
def execute (a b c z : V) :=
  turn B (turn B a c) (turn B (turn B a b) (turn B c (turn B b z)))

include alt in
theorem enact (a b c z : V) (cb : B c b = 0) (ca : B c a = 0)
    (zb : B z b = 0) : execute B a b c z = actual B a b z := by
  have h : B c (turn B a b) = 0 := by
    rw [turn,map_add,map_smul,cb,ca,smul_zero,add_zero]
  have hc : turn B a c = c := by rw [turn,ca,zero_smul,add_zero]
  have hz : turn B b z = z := by rw [turn,zb,zero_smul,add_zero]
  rw [execute,hc,hz,commute B alt c (turn B a b) z h,twiceTurn B alt]
  rfl

include alt in
theorem enact_other (a b c z : V) (cb : B c b = 0) (ca : B c a = 0)
    (zb : B z b = 0) : execute B a c b z = actual B a b z := by
  have hc : turn B a c = c := by rw [turn,ca,zero_smul,add_zero]
  rw [execute,hc,commute B alt c b z cb,twiceTurn B alt]
  have hz : turn B b z = z := by rw [turn,zb,zero_smul,add_zero]
  rw [hz]
  rfl

-- Compilation into turns targeting t alone, with no temporary change at z.
include alt in
theorem isometry (a x y : V) : B (turn B a x) (turn B a y) = B x y := by
  rw [response,show turn B a y = y + B y a • a from rfl,map_add,map_add,
    map_smul,map_smul,smul_eq_mul,smul_eq_mul,alt,mul_zero,add_zero,
    sym B alt a y,mul_comm (B y a),add_assoc,twice,add_zero]

include alt in
theorem conjugate (a b t : V) :
    turn B (turn B a b) t = turn B a (turn B b (turn B a t)) := by
  have h : ∀ x, turn B (turn B a b) (turn B a x) = turn B a (turn B b x) := by
    intro x
    change turn B a x + B (turn B a x) (turn B a b) • turn B a b = _
    rw [isometry B alt]
    simp only [turn,map_add B,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
      smul_add,add_smul,mul_smul]
    ac_rfl
  simpa only [twiceTurn B alt] using h (turn B a t)

include alt in
theorem swapView (a b z : V) (za : B z a = 1) (ba : B b a = 1) (zb : B z b = 0) :
    actual B a b z = turn B z (turn B a b) := by
  have h : B (turn B a b) z = 1 := by
    rw [sym B alt,turn,map_add,map_smul,smul_eq_mul,za,ba,zb,one_mul,zero_add]
  rw [actual,turn, sym B alt z (turn B a b),h,one_smul]
  change z + turn B a b = turn B a b + B (turn B a b) z • z
  rw [h,one_smul,add_comm]

def compiled (a b c z t : V) :=
  turn B z (turn B a (turn B c (turn B b (turn B a (turn B z t)))))

include alt in
theorem identical (a b c z t : V) (za : B z a = 1) (ba : B b a = 1)
    (ca : B c a = 1) (zb : B z b = 0) (zc : B z c = 0) :
    move B (actual B a b z) (actual B a c z) t = compiled B a b c z t := by
  unfold move
  rw [swapView B alt a b z za ba zb,swapView B alt a c z za ca zc,
    conjugate B alt z (turn B a c),conjugate B alt z (turn B a b),
    twiceTurn B alt,conjugate B alt a c,conjugate B alt a b,twiceTurn B alt]
  rfl

-- A record can include any collection of later observations of the common endpoint.
def eitherRun (a b c z t : V) (flag : Bool) :=
  if flag then move B (actual B a b z) (actual B a c z) t else compiled B a b c z t

def intermediate (a b z : V) (flag : Bool) :=
  B (if flag then turn B a z else z) b

include alt in
theorem mechanism {R M : Type} (a b c z t : V) (za : B z a = 1)
    (ba : B b a = 1) (ca : B c a = 1) (zb : B z b = 0) (zc : B z c = 0)
    (future : V → R) (tag : Bool → M) :
    Recovers (fun i => (future (eitherRun B a b c z t i),tag i)) id ↔
    tag false ≠ tag true := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have k : eitherRun B a b c z t false = eitherRun B a b c z t true :=
      (identical B alt a b c z t za ba ca zb zc).symm
    exact Bool.false_ne_true (h false true (Prod.ext (congrArg future k) e))
  · intro d i j h
    have eq := congrArg Prod.snd h
    cases i <;> cases j
    · rfl
    · exact (d eq).elim
    · exact (d eq.symm).elim
    · rfl

include alt in
theorem oneBit {R : Type} (a b c z t : V) (za : B z a = 1)
    (ba : B b a = 1) (ca : B c a = 1) (zb : B z b = 0) (zc : B z c = 0)
    (future : V → R) :
    Recovers (fun i => (future (eitherRun B a b c z t i),intermediate B a b z i)) id ∧
    (∀ i, intermediate B a b z i = if i then 1 else 0) := by
  have k : ∀ i, intermediate B a b z i = if i then 1 else 0 := by
    intro i
    cases i
    · exact zb
    · change B (turn B a z) b = 1
      rw [response,za,sym B alt a b,ba,zb,one_mul,zero_add]
  refine ⟨?_,k⟩
  apply (mechanism B alt a b c z t za ba ca zb zc future _).mpr
  rw [k,k]
  decide +kernel

-- First trial uses b = 4. At tick two, 2→1 is scheduled in both runs.
-- i = 1 is otherwise untargeted and unused until the later test with s = 6.
def retained (a b z i s : V) (flag : Bool) :=
  B (turn B (if flag then model B a b z else z) i) s

include alt in
theorem internal {R : Type} (a b c z t i s : V)
    (za : B z a = 1) (ba : B b a = 1) (ca : B c a = 1)
    (zb : B z b = 0) (zc : B z c = 0) (iz : B i z = 0)
    (ia : B i a = 0) (ib : B i b = 1) (is₀ : B i s = 1)
    (zs : B z s = 1) (as₀ : B a s = 1) (bs : B b s = 1) (future : V → R) :
    Recovers (fun j => (future (eitherRun B a b c z t j),retained B a b z i s j)) id ∧
    (∀ j, retained B a b z i s j = if j then 0 else 1) := by
  have h : ∀ j, retained B a b z i s j = if j then 0 else 1 := by
    intro j
    cases j
    · change B (turn B z i) s = 1
      rw [response,iz,zero_mul,add_zero,is₀]
    · change B (turn B (model B a b z) i) s = 0
      obtain ⟨e,f⟩ := realizes B alt a b z za ba zb
      rw [response,e,f]
      simp only [map_add,LinearMap.add_apply,iz,ia,ib,is₀,zs,as₀,bs]
      decide +kernel
  refine ⟨?_,h⟩
  apply (mechanism B alt a b c z t za ba ca zb zc future _).mpr
  rw [h,h]
  decide +kernel

-- Compilation retains exactly the two tests as encounter conditions.
include alt in
theorem compiledTest (a b z t : V) (za : B z a = 1) (ba : B b a = 1)
    (zb : B z b = 0) :
    B (turn B a (turn B z t)) b = B t (actual B a b z) := by
  rw [swapView B alt a b z za ba zb]
  have h := isometry B alt a (turn B z t) (turn B a b)
  rw [twiceTurn B alt] at h
  have k := isometry B alt z t (turn B z (turn B a b))
  rw [twiceTurn B alt] at k
  exact h.trans k

-- Contacts of 1 with the fixed original charges 2,3,4,5,6 in that order.
-- The program below is a five-contact finite reduction. Its derivation and
-- its full graph cross-check are in Report.md and periodic.py.
namespace Periodic
abbrev Row := Bool × Bool × Bool × Bool × Bool
def hitZ (r : Row) : Row :=
  let (z,b,c,a,s) := r
  (z,b,c,a ^^ z,s ^^ z)
def hitB (r : Row) : Row :=
  let (z,b,c,a,s) := r
  (z,b,c,a ^^ b,s ^^ b)
def hitC (r : Row) : Row :=
  let (z,b,c,a,s) := r
  (z,b,c,a ^^ c,s ^^ c)
def hitZA (r : Row) : Row :=
  let (z,b,c,a,s) := r
  let k := z ^^ a
  (z ^^ k,b ^^ k,c ^^ k,a ^^ k,s)
def hitV (j : Bool) (r : Row) : Row :=
  let (z,b,c,a,s) := r
  let k := z ^^ a ^^ (if j then c else b)
  (z ^^ k,b ^^ k,c ^^ k,a,s ^^ k)

def round (j : Bool) (tail : Row → Row) (r : Row) : Row :=
  let d := tail ∘ hitZA
  let v := tail ∘ hitV j
  tail (hitZ (d (v (v (d r)))))
def rounds (j : Bool) (tail : Row → Row) (r : Row) := round (!j) tail (round j tail r)
def both := hitC ∘ hitB
def contact (r : Row) := r.2.2.2.2
def distinguishes (r : Row) := r.2.1 ^^ r.2.2.1
def steadyRow (r : Row) := ((both ∘ hitZ)^[10]) r

set_option maxHeartbeats 4000000 in
theorem repeated : ∀ (j : Bool) (r : Row),
    rounds j id r = r ∧ steadyRow r = r ∧
    contact (rounds j both r) = (contact r ^^ distinguishes r) := by
  decide +kernel

def read (r : Row) (j flag : Bool) :=
  contact (if flag then rounds j both r else steadyRow r)
theorem condition (j : Bool) (r : Row) :
    Recovers (read r j) id ↔ distinguishes r = true := by
  have h := repeated j r
  have e : read r j false = contact r := by
    change contact (steadyRow r) = contact r
    rw [h.2.1]
  have f : read r j true = (contact r ^^ distinguishes r) := h.2.2
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k
    cases he : distinguishes r with
    | false =>
      rw [he,Bool.xor_false] at f
      exact (Bool.false_ne_true (k false true (e.trans f.symm))).elim
    | true => rfl
  · intro he x y eq
    have d : read r j false ≠ read r j true := by
      rw [e,f,he]
      cases contact r <;> decide
    cases x <;> cases y
    · rfl
    · exact (d eq).elim
    · exact (d eq.symm).elim
    · rfl
end Periodic

-- If the original orientation is unspecified, the five final contacts alone
-- cannot identify the mechanism even on the subfamily that distinguishes 3,4.
namespace Origin
open Periodic
abbrev Input := {r : Row // distinguishes r = true} × Bool
def finalRow (j : Bool) (x : Input) :=
  if x.2 then rounds j Periodic.both x.1.val else steadyRow x.1.val
def initial (x : Input) := contact x.1.val
def which (x : Input) := x.2

theorem retainedDifference : ∀ (j : Bool) (r : Row),
    distinguishes (rounds j Periodic.both r) = distinguishes r := by decide +kernel

def first : Input := (⟨(false,false,true,false,true),rfl⟩,true)
def second (j : Bool) : Input :=
  (⟨rounds j Periodic.both first.1.val,(retainedDifference j _).trans first.1.property⟩,false)

theorem needed (j : Bool) {M : Type} (tag : Input → M)
    (h : Recovers (fun x => (finalRow j x,tag x)) which) :
    tag first ≠ tag (second j) := by
  intro eq
  have same : finalRow j first = finalRow j (second j) :=
    (repeated j (rounds j Periodic.both first.1.val)).2.1.symm
  exact (Ne.symm Bool.false_ne_true)
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h first (second j) (Prod.ext same eq))

theorem repair (j : Bool) :
    Recovers (fun x => (finalRow j x,initial x)) which ∧
    (∀ x, (contact (finalRow j x) ^^ initial x) = which x) := by
  have k : ∀ x, (contact (finalRow j x) ^^ initial x) = which x := by
    rintro ⟨⟨r,h⟩,b⟩
    have p := repeated j r
    cases b
    · change (contact (steadyRow r) ^^ contact r) = false
      rw [p.2.1]; cases contact r <;> rfl
    · change (contact (rounds j Periodic.both r) ^^ contact r) = true
      rw [p.2.2,h]; cases contact r <;> rfl
  refine ⟨?_,k⟩
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  rw [← k x,← k y]
  exact congrArg (fun z : Row × Bool => contact z.1 ^^ z.2) e
end Origin
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms realizes
#print axioms restore
#print axioms prediction
#print axioms orthogonal
#print axioms commute
#print axioms output
#print axioms preserved
#print axioms inverse
#print axioms ports
#print axioms loses
#print axioms minimum
#print axioms attained
#print axioms gate_eq
#print axioms gate
#print axioms shortcut
#print axioms relay
#print axioms involutive
#print axioms balance
#print axioms classify
#print axioms enact
#print axioms enact_other
#print axioms isometry
#print axioms conjugate
#print axioms swapView
#print axioms identical
#print axioms mechanism
#print axioms oneBit
#print axioms internal
#print axioms compiledTest
#print axioms Periodic.repeated
#print axioms Periodic.condition
#print axioms Origin.retainedDifference
#print axioms Origin.needed
#print axioms Origin.repair
#print axioms sameCount
end Trial
