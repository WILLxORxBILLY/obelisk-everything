import Obelisk
import Obelisk.SharedPorts
import Obelisk.Readings.PortRecovery
import ObeliskV6.Bridges.ToricDatum
open Obelisk.ExteriorField Obelisk.Distinctions Obelisk.SharedPorts
open ObeliskV6.Bridges.FourStates
open Obelisk.Readings.PortRecovery (Rec Rel join plusR)
namespace SubstPort
set_option maxHeartbeats 4000000
abbrev State := Rec
abbrev Triple := State × State × State
def col (u : State) : Nat := (if u.1 then 0 else 1) + (if u.2 then 2 else 0)
def port (u : State) : Port Int := if u.1 then (if u.2 then isNot else is)
  else (if u.2 then both else neither)
def det (a b : State) := (a.1 && b.2) ^^ (a.2 && b.1)
def sig (t : Triple) : State :=
  (t.1.1 ^^ t.2.1.1 ^^ t.2.2.1,t.1.2 ^^ t.2.1.2 ^^ t.2.2.2 ^^ t.2.1.1)
def compare3 (a b : Triple) := det a.1 b.1 ^^ det a.2.1 b.2.1 ^^ det a.2.2 b.2.2
def mid (c : State) : State := (c.1,c.2 ^^ c.1)
def turn (a b : State) : State := if det a b then (a.1 ^^ b.1,a.2 ^^ b.2) else b
def rail (a : State) : S := (a.1 ^^ a.2,a.2)
def plus (a b : State) : State := (a.1 ^^ b.1,a.2 ^^ b.2)
def num (t : Triple) := (col t.1,col t.2.1,col t.2.2)
def rho (x y : State) : State := (y.1,y.2 ^^ x.1 ^^ y.1)
theorem frame : ∀ a : State, bracket (exchIs (port a)) (port (mid a)) = 0 ∧
    rail (mid a) = d1 (rail a) := by
  rintro ⟨a,b⟩
  revert a b
  decide +kernel
theorem braid : ∀ a b : State, Bq (col a,col b) = (col (rho a b),col a) ∧
    rail (plus a b) = fuse (rail a) (rail b) := by
  rintro ⟨x,y⟩ ⟨z,w⟩
  revert x y z w
  decide +kernel
theorem on_wall (a b : State) : norm (⟨port a, port b⟩ : Excitation Int) = 0 ↔ a = b := by
  rw [norm_eq_zero_iff]
  unfold Coincide
  rcases a with ⟨x,y⟩
  rcases b with ⟨z,w⟩
  revert x y z w
  decide +kernel
open ObeliskV6.Bridges.ToricDatum
open ObeliskV6.Bridges.LadderSurface
theorem link_from_datum : ∀ p a q b : Bool,
    let x := col (p,a)
    let y := col (q,b)
    ((chi (over x) (over y) == 1) = (p ^^ q)) ∧
    ((Bq (Bq (x,y)) != (x,y)) = (p ^^ q)) := by decide +kernel
def Z : State := (false,false)
def E : State := (true,false)
def M : State := (true,true)
def F : State := (false,true)
def Family (S : State → Prop) (a b c : State) := S (sig (a,b,c))
def leftRel (S : State → Prop) : Rel := fun a b => ∃ c, Family S a b c
def rightRel (S : State → Prop) : Rel := fun b c => ∃ a, Family S a b c
theorem cancel : ∀ a b : State, sig (a,b,plus a (mid b)) = Z ∧
    sig (plus a (mid b),b,a) = Z ∧ sig (a,mid (plus a b),b) = Z := by
  rintro ⟨p,q⟩ ⟨r,s⟩
  revert p q r s
  decide +kernel
theorem joined {S : State → Prop} (h : S Z) (a c : State) :
    join (leftRel S) (rightRel S) a c := by
  refine ⟨E, ⟨plus a (mid E), ?_⟩, ⟨plus c (mid E), ?_⟩⟩
  · unfold Family
    rwa [(cancel a E).1]
  · unfold Family
    rwa [(cancel c E).2.1]
theorem shared_root (a b c w : Port Int) (h : bracket a c ≠ 0) :
    cross ⟨a,b⟩ ⟨b,c⟩ w = 0 ↔ bracket b w = 0 := by
  rw [cross_shared]
  simp [Int.mul_eq_zero,h]
def clearAt (S : State → Prop) (c : State) :=
  ∃ b, Family S F b c ∧ b ≠ F ∧ b ≠ c
def line (q x : State) := x = Z ∨ x = q
theorem collapse : ∀ q b : State, q ≠ Z →
    (line q (sig (F,b,mid (plus F q))) ↔ b = F ∨ b = mid (plus F q)) := by
  rintro ⟨p,r⟩ ⟨s,t⟩
  unfold line
  revert p r s t
  decide +kernel
theorem gaps : ∀ q : State, q ≠ Z →
    mid (plus F q) = E ∨ mid (plus F q) = M ∨ mid (plus F q) = Z := by
  rintro ⟨p,r⟩
  revert p r
  decide +kernel
theorem obstruction {S : State → Prop} {q : State} (hq : q ≠ Z)
    (h : ∀ x, S x → line q x) : ¬ clearAt S (mid (plus F q)) := by
  rintro ⟨b,hb,hl,hr⟩
  exact ((collapse q b hq).mp (h _ hb)).elim hl hr
theorem isolated : ∀ q : State, sig (Z,mid q,Z) = q := by
  rintro ⟨p,r⟩
  revert p r
  decide +kernel
theorem incident {S : State → Prop} (h : S Z)
    (sub : ∀ a b c x y z, Family S a b c → Family S x y z → Family S a y c) :
    ∀ q, S q := by
  intro q
  have t := sub Z Z Z Z (mid q) (plus Z (mid (mid q))) (show Family S Z Z Z from h)
    (by unfold Family; rwa [(cancel Z (mid q)).1])
  unfold Family at t
  rwa [isolated] at t
theorem proper {S : State → Prop} (h : S Z)
    (add : ∀ x y, S x → S y → S (plus x y)) (bad : ¬ ∀ x, S x) :
    ∃ q, q ≠ Z ∧ ∀ x, S x → line q x := by
  have four : ∀ x : State, x = Z ∨ x = E ∨ x = M ∨ x = F := by
    rintro ⟨p,r⟩; revert p r; decide +kernel
  have no (a : S E) (b : S M) (c : S F) : False := by
    apply bad
    intro x
    rcases four x with rfl|rfl|rfl|rfl <;> assumption
  by_cases e : S E
  · refine ⟨E,by decide,?_⟩
    intro x t
    rcases four x with rfl|rfl|rfl|rfl
    · exact .inl rfl
    · exact .inr rfl
    · exact (no e t (add E M e t)).elim
    · exact (no e (add E F e t) t).elim
  by_cases m : S M
  · refine ⟨M,by decide,?_⟩
    intro x t
    rcases four x with rfl|rfl|rfl|rfl
    · exact .inl rfl
    · exact (e t).elim
    · exact .inr rfl
    · exact (e (add M F m t)).elim
  refine ⟨F,by decide,?_⟩
  intro x t
  rcases four x with rfl|rfl|rfl|rfl
  · exact .inl rfl
  · exact (e t).elim
  · exact (m t).elim
  · exact .inr rfl
theorem criterion {S : State → Prop} (h : S Z)
    (add : ∀ x y, S x → S y → S (plus x y)) :
    (clearAt S E ∧ clearAt S M ∧ clearAt S Z) ↔
    (∀ a b c x y z, Family S a b c → Family S x y z → Family S a y c) := by
  constructor
  · intro h3
    have all : ∀ x, S x := by
      apply Classical.byContradiction
      intro bad
      obtain ⟨q,hq,hline⟩ := proper h add bad
      apply obstruction hq hline
      rcases gaps q hq with e|e|e
      · rw [e]; exact h3.1
      · rw [e]; exact h3.2.1
      · rw [e]; exact h3.2.2
    intro a b c x y z _ _
    exact all _
  · intro sub
    have all := incident h sub
    exact ⟨⟨M,all _,by decide,by decide⟩,⟨E,all _,by decide,by decide⟩,
      ⟨E,all _,by decide,by decide⟩⟩
def sum3 (x y : Triple) : Triple :=
  (plus x.1 y.1,plus x.2.1 y.2.1,plus x.2.2 y.2.2)
def delta (u : State) (x : Triple) :=
  let a : Triple := (Z,u,Z)
  sum3 x (if compare3 a x then sum3 a x else x)
def project (x : Triple) := sum3 (delta E (delta M x)) (delta M (delta E x))
theorem projector : ∀ a b c : State, project (a,b,c) = (Z,b,Z) := by
  rintro ⟨p,q⟩ ⟨r,s⟩ ⟨t,u⟩
  revert p q r s t u
  decide +kernel
theorem replace_middle (x y : Triple) :
    sum3 x (project (sum3 x y)) = (x.1,y.2.1,x.2.2) := by
  have h : ∀ a b : State, plus a Z = a ∧ plus a (plus a b) = b := by
    rintro ⟨p,q⟩ ⟨r,s⟩; revert p q r s; decide +kernel
  unfold sum3
  rw [projector]
  exact Prod.ext (h _ Z).1 (Prod.ext (h _ _).2 (h _ Z).1)
end SubstPort
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms SubstPort.frame
#print axioms SubstPort.braid
#print axioms SubstPort.on_wall
#print axioms SubstPort.link_from_datum
#print axioms SubstPort.cancel
#print axioms SubstPort.joined
#print axioms SubstPort.shared_root
#print axioms SubstPort.collapse
#print axioms SubstPort.gaps
#print axioms SubstPort.obstruction
#print axioms SubstPort.isolated
#print axioms SubstPort.incident
#print axioms SubstPort.proper
#print axioms SubstPort.criterion
#print axioms SubstPort.projector
#print axioms SubstPort.replace_middle
namespace SubstPort
set_option maxHeartbeats 4000000
def first (t : Triple) : Triple := (rho t.1 t.2.1,t.1,t.2.2)
def last (t : Triple) : Triple := (t.1,rho t.2.1 t.2.2,t.2.1)
def U (x : State) : Triple := (mid x,x,Z)
def V (x : State) : Triple := (Z,mid x,x)
def pure (q : State) : Triple := (Z,mid q,Z)
def mixed (t : Triple) := (t.1.1 != t.2.1.1) || (t.2.1.1 != t.2.2.1)
theorem moves : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    num (first t) = B12 (num t) ∧ num (last t) = B23 (num t) ∧
    sig (first t) = sig t ∧ sig (last t) = sig t ∧
    sum3 t (first t) = U (plus t.1 t.2.1) ∧ sum3 t (last t) = V (plus t.2.1 t.2.2) ∧
    (mixed t = true → (plus t.1 t.2.1).1 = true ∨ (mid (plus t.2.1 t.2.2)).1 = true) := by
  decide +kernel
theorem transfer : ∀ x : State,
    sum3 (U x) (last (U x)) = V x ∧ sum3 (V x) (first (V x)) = U (mid x) ∧
    (x.1 = true → sum3 (U x) (first (U x)) = U F) ∧
    (x.1 = true → ∀ y : State, y = x ∨ y = F ∨ U y = sum3 (U x) (U F) ∨
      U y = sum3 (U x) (U x)) := by
  rintro ⟨p,a⟩
  constructor
  · revert p a; decide +kernel
  refine ⟨?_,?_,?_⟩
  · revert p a; decide +kernel
  · revert p a; decide +kernel
  · intro e
    rintro ⟨r,s⟩
    revert r s
    revert e
    revert p a
    decide +kernel
theorem decompose : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    let k := sum3 (U (mid t.1)) (V t.2.2)
    sum3 t k = pure (sig t) ∧ sum3 (pure (sig t)) k = t := by decide +kernel
theorem additive : ∀ a b : State, sum3 (pure a) (pure b) = pure (plus a b) := by
  rintro ⟨p,q⟩ ⟨r,s⟩
  revert p q r s
  decide +kernel
structure Closed (H : Triple → Prop) : Prop where
  add : ∀ {x y}, H x → H y → H (sum3 x y)
  one : ∀ {x}, H x → H (first x)
  two : ∀ {x}, H x → H (last x)
  seed : ∃ t, H t ∧ mixed t = true
variable {H : Triple → Prop}
theorem kernel (h : Closed H) : ∀ y, H (U y) ∧ H (V y) := by
  obtain ⟨⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩,ht,hm⟩ := h.seed
  obtain ⟨_,_,_,_,h1,h2,h3⟩ := moves p a q b r c
  obtain ⟨x,hx,hh⟩ : ∃ x : State, x.1 = true ∧ H (U x) := by
    rcases h3 hm with e|e
    · exact ⟨_,e,h1 ▸ h.add ht (h.one ht)⟩
    · have hv := h.add ht (h.two ht)
      rw [h2] at hv
      have hu := h.add hv (h.one hv)
      rw [(transfer _).2.1] at hu
      exact ⟨_,e,hu⟩
  have hf := h.add hh (h.one hh)
  rw [(transfer x).2.2.1 hx] at hf
  intro y
  have ht' : H (U y) := by
    rcases (transfer x).2.2.2 hx y with e|e|e|e
    · rwa [e]
    · rwa [e]
    · rw [e]; exact h.add hh hf
    · rw [e]; exact h.add hh hh
  exact ⟨ht', (transfer y).1 ▸ h.add ht' (h.two ht')⟩
theorem classification (h : Closed H) (t : Triple) : H t ↔ H (pure (sig t)) := by
  obtain ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ := t
  have hk := h.add (kernel h (mid (p,a))).1 (kernel h (r,c)).2
  obtain ⟨e,f⟩ := decompose p a q b r c
  exact ⟨fun ht => e ▸ h.add ht hk,fun ht => f ▸ h.add ht hk⟩
def live (H : Triple → Prop) (c : State) := ∃ b, H (F,b,c) ∧ b ≠ F ∧ b ≠ c
theorem main (h : Closed H) :
    (live H E ∧ live H M ∧ live H Z) ↔
    (∀ a b c x y z, H (a,b,c) → H (x,y,z) → H (a,y,c)) := by
  let S := fun q => H (pure q)
  have hz : S Z := (kernel h Z).1
  have ha : ∀ x y, S x → S y → S (plus x y) := by
    intro x y hx hy
    show H (pure (plus x y))
    rw [← additive]
    exact h.add hx hy
  have he : ∀ a b c, H (a,b,c) ↔ Family S a b c :=
    fun a b c => classification h (a,b,c)
  simp only [live,he]
  exact criterion hz ha
end SubstPort
#print axioms SubstPort.moves
#print axioms SubstPort.transfer
#print axioms SubstPort.decompose
#print axioms SubstPort.additive
#print axioms SubstPort.kernel
#print axioms SubstPort.classification
#print axioms SubstPort.main
namespace SubstPort
variable {H : Triple → Prop}
def act (t : Triple) : Triple :=
  (turn t.2.1 t.1,t.2.1,turn t.2.1 t.2.2)
def tilt (b : State) : Triple := (Z,b,mid b)
theorem parity : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    sig (act t) = if det t.2.1 t.1 ^^ det t.2.1 t.2.2 then plus (sig t) t.2.1 else sig t :=
  by decide +kernel
theorem inputs (h : Closed H) : H (tilt E) ∧ H (tilt M) :=
  ⟨(kernel h M).2,(kernel h E).2⟩
theorem responding : ∀ u : Bool, let b : State := (true,u)
    det b Z = false ∧ det b (mid b) = true ∧
    act (tilt b) = (Z,b,F) ∧ sig (act (tilt b)) = b ∧
    (∀ p q : Bool, det b (p,q) = true → (p,q) ≠ mid b → (p,q) = F) := by
  decide +kernel
theorem two_responses (h : Closed H) :
    (H (act (tilt E)) ∧ H (act (tilt M))) ↔ ∀ t, H t := by
  constructor
  · rintro ⟨e,m⟩ t
    have he : H (pure E) := (classification h _).mp e
    have hm : H (pure M) := (classification h _).mp m
    have hf : H (pure F) := h.add he hm
    have hz : H (pure Z) := h.add he he
    apply (classification h t).mpr
    generalize sig t = x
    rcases x with ⟨p,q⟩
    cases p <;> cases q
    · exact hz
    · exact hf
    · exact he
    · exact hm
  · intro all
    exact ⟨all _,all _⟩
theorem balanced (h : Closed H) {t : Triple} (ht : H t)
    (eq : det t.2.1 t.1 = det t.2.1 t.2.2) : H (act t) := by
  obtain ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ := t
  apply (classification h _).mpr
  rw [parity p a q b r c,eq]
  simpa using (classification h _).mp ht
theorem calibration (a b c u : Port Int) (h : bracket a c ≠ 0) :
    bracket b a * bracket u c = bracket b c * bracket u a ↔ bracket b u = 0 := by
  have t := three_term b a u c
  rw [bracket_swap u a,bracket_swap b u] at t
  have r : bracket b a * bracket u c - bracket b c * bracket u a =
      bracket b u * bracket a c := by grind
  rw [← Int.sub_eq_zero,r,Int.mul_eq_zero]
  simp [h]
end SubstPort
#print axioms SubstPort.parity
#print axioms SubstPort.inputs
#print axioms SubstPort.responding
#print axioms SubstPort.two_responses
#print axioms SubstPort.balanced
#print axioms SubstPort.calibration
namespace SubstPort
set_option maxHeartbeats 6000000
def dif1 (t : Triple) := sum3 t (first t)
def dif2 (t : Triple) := sum3 t (last t)
def change (x y : Triple) := sum3 y (if compare3 x y then sum3 x y else y)
def prepare (t : Triple) :=
  let x := dif1 t
  let y := dif2 t
  dif2 (sum3 (sum3 x (dif1 y)) (change x (dif2 y)))
def nextInput (t : Triple) := dif2 (dif1 t)
def gain (t : Triple) := last (sum3 t (act t))
theorem prepare_mixed : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    mixed t = true → prepare t = tilt E ∨ prepare t = tilt M := by decide +kernel
theorem exchange_inputs :
    nextInput (tilt E) = tilt M ∧ nextInput (tilt M) = tilt E ∧
    gain (tilt E) = (Z,M,Z) ∧ gain (tilt M) = (Z,E,Z) := by decide +kernel
def operate (v z : Triple) :=
  let a := gain v
  let b := gain (nextInput v)
  sum3 (change a (change b z)) (change b (change a z))
theorem computed : ∀ p a q b r c : Bool,
    let z : Triple := ((p,a),(q,b),(r,c))
    operate (tilt E) z = project z ∧ operate (tilt M) z = project z := by decide +kernel
theorem no_selector (t x y : Triple) (h : mixed t = true) :
    sum3 x (operate (prepare t) (sum3 x y)) = (x.1,y.2.1,x.2.2) := by
  have op : ∀ z, operate (prepare t) z = project z := by
    obtain ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ := t
    rintro ⟨⟨i,j⟩,⟨k,l⟩,⟨m,n⟩⟩
    rcases prepare_mixed p a q b r c h with e|e
    · rw [e]; exact (computed i j k l m n).1
    · rw [e]; exact (computed i j k l m n).2
  rw [op]
  exact replace_middle x y
end SubstPort
#print axioms SubstPort.prepare_mixed
#print axioms SubstPort.exchange_inputs
#print axioms SubstPort.computed
#print axioms SubstPort.no_selector
