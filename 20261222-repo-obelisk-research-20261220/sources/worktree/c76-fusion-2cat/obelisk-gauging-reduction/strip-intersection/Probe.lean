import Obelisk
import Mathlib.Tactic
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

namespace Strips
-- Ring calculations on local tangles. No commutativity is assumed.
section Local
variable {A : Type} [Ring A]
def cross (e : A) := 1 - 4*e

theorem twice (e : A) (ee : e*e = 8*e) :
    cross e * cross e - 1 = 120*e := by
  unfold cross
  calc
    _ = 16*(e*e)-8*e := by noncomm_ring
    _ = _ := by rw [ee]; noncomm_ring

theorem braidDefect (e f : A) (ee : e*e = 8*e) (ff : f*f = 8*f)
    (ef : e*f*e = e) (fe : f*e*f = f) :
    cross e*cross f*cross e - cross f*cross e*cross f = 60*(e-f) := by
  unfold cross
  calc
    _ = -4*(e-f)+16*(e*e-f*f)-64*(e*f*e-f*e*f) := by noncomm_ring
    _ = _ := by rw [ee,ff,ef,fe]; noncomm_ring

theorem slideDefect (e f u v : A) (eu : e*u = 8*u) (fu : f*u = v) (ev : e*v = u) :
    cross e*(cross f*u) = -4*v - 15*u := by
  unfold cross
  simp only [sub_mul, one_mul, mul_assoc, fu, mul_sub, eu]
  have h : e*(4*v) = 4*u := by rw [← ev]; noncomm_ring
  rw [h]
  noncomm_ring

theorem distant (e f : A) (h : e*f = f*e) : cross e*cross f = cross f*cross e := by
  unfold cross
  calc
    _ = 1-4*(e+f)+16*(e*f) := by noncomm_ring
    _ = _ := by rw [h]; noncomm_ring

theorem localRules (h : (15:A) = 0) (e f u v : A)
    (ee : e*e = 8*e) (ff : f*f = 8*f) (ef : e*f*e = e) (fe : f*e*f = f)
    (eu : e*u = 8*u) (fu : f*u = v) (ev : e*v = u) :
    cross e*cross e = 1 ∧ cross e*cross f*cross e = cross f*cross e*cross f ∧
    cross e*(cross f*u) = -4*v ∧ cross e*u = -u := by
  have h30 : (30:A) = 0 := by rw [show (30:A) = 2*15 by norm_num,h,mul_zero]
  have h60 : (60:A) = 0 := by rw [show (60:A) = 4*15 by norm_num,h,mul_zero]
  have h120 : (120:A) = 0 := by rw [show (120:A) = 8*15 by norm_num,h,mul_zero]
  refine ⟨sub_eq_zero.mp ?_, sub_eq_zero.mp ?_, ?_, ?_⟩
  · rw [twice e ee,h120,zero_mul]
  · rw [braidDefect e f ee ff ef fe,h60,zero_mul]
  · rw [slideDefect e f u v eu fu ev,h,zero_mul,sub_zero]
  · unfold cross
    rw [sub_mul,one_mul,mul_assoc,eu]
    calc
      _ = -u - 30*u := by noncomm_ring
      _ = _ := by rw [h30,zero_mul,sub_zero]

theorem units : (4:ZMod 15)*4 = 1 ∧ (-4:ZMod 15)*(-4) = 1 ∧
    (8:ZMod 15)*2 = 1 := by decide +kernel
end Local
end Strips

namespace Repair
def amp (cs : List (Nat × Nat × Nat × Int)) (t : Bool) (i : Nat) : Int :=
  (cs.map fun (x,y,z,w) => w * (if t then (y.testBit i).toInt - (z.testBit i).toInt
     else (x.testBit i).toInt)).sum

def forward : List (Nat × Nat × Nat × Int) := [(40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 0, 1), (467873717770909927225937361906576358238174036257157262963223761493412891528399479084949092282844727226662963, 467873717770909927225937361906576358238174036257157262963223761493412891528399479084949092282844727226662963, 0, 1), (31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0, -1), (155957905923636642408645787302192119412724678752385754321074587164470963842799826361649697427614909075554321, 155957905923636642408645787302192119412724678752385754321074587164470963842799826361649697427614909075554321, 0, -2), (31521203989339453700015599451795737108032147629833431994245418452626027236067384888938861502075050747193684052943377, 20973279232404436271222012805026907562589188697622155909613524095594113538900800127047800545199162604220539176493585, 10547924756935017428793586646768829545442958932211276084631894357031913697166584761891060956875888142973144876449792, 1)]
theorem forward_only : (∀ j : Fin 512, amp forward false j.val = 0) ∧
    amp forward true 19 ≠ 0 := by decide +kernel
#print axioms forward_only

def reverse : List (Nat × Nat × Nat × Int) := [(120243545467123851297065902009990124067210727318089416581548506703807113122798666124831916716691094897252381491, 120243545467123851297065902009990124067210727318089416581548506703807113122798666124831916716691094897252381491, 0, 1), (40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 0, -1), (56294136361779, 56294136361779, 0, -1), (18764712120593, 18764712120593, 0, 2), (4345610440760506954909398999918083767803700784489097481003141478669208053956680326913724689, 4345610440760506954909398999918083767803700784489097481003141478669208053956680326913724689, 0, -1), (3689348814741910323, 3689348814741910323, 0, 2), (1229782938247303441, 1229782938247303441, 0, -4), (7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448, -1), (2626760331911142906201505824180791303876384863205602627404671546963959899753984962623067499252382843411656504054033, 142399135728060672151948641128815727945275569156530990806251441543771944116080094183941511123217, 2626760331911142906059106688452730631724436222076786899459395977807428908947733521079295555136302749227714992930816, 1), (7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0, -1), (2626800413092965280818602673342907586997596478748542031501648161282468924242952060607703108620594762093743108591889, 2626800413092965280818602673342907586997596478748542031501648161282468924242952060607703108620594762093743108591889, 0, 1), (284798271456121344303897282257631455890551138313061981612502883087543888232158958584944774942993, 284798271456121344303897282257631455890551138313061981612502883087543888232158958584944774942993, 0, 2)]
theorem reverse_only : (∀ j : Fin 512, amp reverse true j.val = 0) ∧
    amp reverse false 81 ≠ 0 := by decide +kernel
#print axioms reverse_only

def square : List (Nat × Nat × Nat × Int) := [(31521123982933714874418050334922512224235321266171731897479103446913988596109155037340155979592351315793965732344627, 1708770073489744643542086601250289103966351713224841688736352784388609317956718325061385817174835, 31521123982933714872709280261432767580693234664921442793512751733689146907372802252951546661635632990732579915169792, -1), (7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448, 1), (31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0, 1), (7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0, -1)]
theorem square_only : (∀ j : Fin 512, amp square false j.val = 0) ∧
    amp square true 80 ≠ 0 := by decide +kernel
#print axioms square_only
end Repair

namespace Strips
abbrev Row := Fin 512
def patterns : Array (Nat × Nat) :=
  #[(1,0),(2,0),(3,0),(4,0),(0,1),(0,3),(0,4),(1,1),(2,2),(4,4)]

theorem cover : ∀ i : Fin 10, ∀ u : Fin 5, u.val ≠ 0 →
    let (x,y) := patterns[i.val]!
    (u.val*x)%5 ≠ 0 ∨ (u.val*y)%5 ≠ 0 := by decide +kernel

-- The external sieve supplies either a common nonzero trit or the residue
-- pair at rows 1 and 65, up to a projective unit. Input amplitudes are
-- integers after removing nonzero common normalization.
structure Screen (a : Bool → Row → ℤ) : Prop where
  trit : (∃ j, a false j = a true j ∧ a false j % 3 ≠ 0) ∨
    ∃ i : Fin 10, ∃ u : Fin 5, u.val ≠ 0 ∧
      ∀ t, (a t 1 % 5).toNat = (u.val * (patterns[i.val]!).1)%5 ∧
        (a t 65 % 5).toNat = (u.val * (patterns[i.val]!).2)%5

theorem common {a : Bool → Row → ℤ} (h : Screen a) :
    ∃ j, ∀ t, a t j ≠ 0 := by
  rcases h.trit with ⟨j,e,x⟩ | ⟨i,u,hu,hh⟩
  · have v : a false j ≠ 0 := fun z => x (by rw [z]; rfl)
    exact ⟨j,fun t => by cases t; exact v; rw [← e]; exact v⟩
  · rcases cover i u hu with x|y
    · refine ⟨1,fun t z => x ?_⟩
      exact (hh t).1.symm.trans (by rw [z];rfl)
    · refine ⟨65,fun t z => y ?_⟩
      exact (hh t).2.symm.trans (by rw [z];rfl)

theorem outside {a : Bool → Row → ℤ} (h : Screen a) (t : Bool) :
    ¬ (∀ j, a t j = 0) := by
  obtain ⟨j,hj⟩ := common h
  exact fun v => hj t (v j)

-- The terminal effect can be pulled back through subunital instruments.
-- A first split into nonempty orthogonal sectors leaves a strict miss.
def Split (p : ℝ) : Prop := ∃ x y a : ℝ, 0 < x ∧ 0 < y ∧ x+y ≤ 1 ∧
    0 ≤ a ∧ a ≤ 1 ∧ p ≤ a*x+(1-a)*y

theorem splitStrict {p : ℝ} (h : Split p) : p < 1 := by
  obtain ⟨x,y,a,hx,hy,hl,ha,hb,hp⟩ := h
  have e : a*x+(1-a)*y ≤ max x y := by
    rcases le_total x y with m|m
    · rw [max_eq_right m]; nlinarith
    · rw [max_eq_left m]; nlinarith
  exact lt_of_le_of_lt (hp.trans e) (max_lt (by linarith) (by linarith))

-- An intact prefix either continues identically or has a first loss.
inductive Trace : (Bool → ℝ) → Prop where
  | close (p : ℝ) : Trace (fun _ => p)
  | reject (p : Bool → ℝ) (b : ℝ) (loss : b < 1) (sub : ∀ t, p t ≤ b) : Trace p
  | sectors (p : Bool → ℝ) (both : ∀ t, Split (p t)) : Trace p
  | pass {p : Bool → ℝ} (rest : Trace p) : Trace p

theorem missed {p : Bool → ℝ} (h : Trace p) (s t : Bool) :
    0 < 1-p s → 0 < 1-p t := by
  induction h with
  | close a => exact id
  | reject p b u h => intro _; linarith [h t]
  | sectors p e => intro _; linarith [splitStrict (e t)]
  | pass _ ih => exact ih

structure Trial where
  a : Bool → Row → ℤ
  sieve : Screen a
  p : Bool → ℝ
  trace : Trace p
  pool : ∀ t j, a t j ≠ 0 → 0 < p t
  bound : ∀ t, p t ≤ 1

def out (p : Trial) (t r : Bool) := if r then p.p t else 1-p.p t
theorem bit (p : Trial) (s t r : Bool) : 0 < out p s r → 0 < out p t r := by
  cases r
  · exact missed p.trace s t
  · obtain ⟨j,h⟩ := common p.sieve
    exact fun _ => p.pool t j (h t)

abbrev History := List (Trial × Bool)
def mass (t : Bool) : History → ℝ
  | [] => 1
  | (p,r)::h => out p t r * mass t h
theorem nn (p : Trial) (t r : Bool) : 0 ≤ out p t r := by
  cases r
  · exact sub_nonneg.mpr (p.bound t)
  · obtain ⟨j,h⟩ := common p.sieve
    exact (p.pool t j (h t)).le
theorem shared (s t : Bool) (w : History) : 0 < mass s w → 0 < mass t w := by
  induction w with
  | nil => exact id
  | cons a w h =>
    rcases a with ⟨p,r⟩
    simp only [mass]
    intro e
    have x := pos_of_mul_pos_right e (nn p s r)
    have y := pos_of_mul_pos_left e x.le
    exact mul_pos (bit p s t r y) (h x)
def read (w : {x : Bool × History // 0 < mass x.1 x.2}) := w.val.2
def goal (w : {x : Bool × History // 0 < mass x.1 x.2}) := w.val.1
theorem collision (w : History) (h : 0 < mass false w) :
    ¬ ∃ f : {y // ∃ x, read x = y} → Bool, ∀ x, f ⟨read x,x,rfl⟩ = goal x := by
  intro e
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres read goal).mp e
    ⟨(false,w),h⟩ ⟨(true,w),shared false true w h⟩ rfl)
theorem abstain (ans : History → Option Bool)
    (safe : ∀ w t r, 0 < mass t w → ans w = some r → r = t)
    (w : History) (u : Bool) (hw : 0 < mass u w) : ans w = none := by
  cases h : ans w with
  | none => rfl
  | some r => exact False.elim (Bool.false_ne_true
      ((safe w false r (shared u false w hw) h).symm.trans (safe w true r (shared u true w hw) h)))

def exampleTrial : Trial where
  a := fun _ j => if j.val &&& 146 = 0 then 1 else 0
  sieve := ⟨Or.inl ⟨0,rfl,by decide +kernel⟩⟩
  p := fun _ => 1
  trace := Trace.pass (Trace.pass (Trace.pass (Trace.close _)))
  pool := by intros;norm_num
  bound := by intros;norm_num

theorem nonempty : 0 < mass false [(exampleTrial,true)] := by
  norm_num [mass,out,exampleTrial]
end Strips
#print axioms Strips.twice
#print axioms Strips.braidDefect
#print axioms Strips.slideDefect
#print axioms Strips.distant
#print axioms Strips.localRules
#print axioms Strips.units
#print axioms Strips.cover
#print axioms Strips.common
#print axioms Strips.outside
#print axioms Strips.splitStrict
#print axioms Strips.missed
#print axioms Strips.bit
#print axioms Strips.nn
#print axioms Strips.shared
#print axioms Strips.collision
#print axioms Strips.abstain
#print axioms Strips.nonempty
