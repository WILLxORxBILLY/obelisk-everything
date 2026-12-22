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

namespace PortReturn
open SubstPort
set_option maxHeartbeats 6000000
def J (q : State) : Triple := (q,mid q,q)
def yE := act (tilt E)
def yM := act (tilt M)
def control : Triple := (M,F,E)
def now (H : Triple → Prop) (y z : Triple) :=
  ∀ w, H w → compare3 w z = compare3 w y
def functional (H : Triple → Prop) (y : Triple) := ∃ z, H z ∧ now H y z
def later (z : Triple) := compare3 (tilt E) (first z)
def retained (H : Triple → Prop) :=
  (∃ z, H z ∧ now H yE z ∧ later z = later yE) ∧ functional H yM
theorem duality : ∀ u v p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    compare3 (J (u,v)) t = det (u,v) (sig t) ∧ sig (J (u,v)) = (u,v) :=
  by decide +kernel
theorem parity_test : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    (compare3 control t ^^ later t) = (sig t).1 := by decide +kernel
theorem opposite : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    (sig t).1 = true → sig t = E ∨ sig t = M := by decide +kernel
theorem from_tests : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    (compare3 (J E) t = true → sig t = M ∨ sig t = F) ∧
    (compare3 (J M) t = true → sig t = E ∨ sig t = F) ∧
    (compare3 (J F) t = true → sig t = E ∨ sig t = M) := by decide +kernel
variable {H : Triple → Prop}
theorem represented (h : Closed H) {z : Triple} (hz : H z) : H (J (sig z)) := by
  apply (classification h _).mpr
  have j : ∀ s, sig (J s) = s := by
    rintro ⟨p,a⟩; revert p a; decide +kernel
  rw [j]
  exact (classification h _).mp hz
theorem independent (h : Closed H) {z w : Triple} (hz : H z) (hw : H w)
    (e : compare3 (J (sig z)) w = true) : ∀ t, H t := by
  have a := (classification h _).mp hz
  have b := (classification h _).mp hw
  have f := h.add a b
  rw [additive] at f
  have ne : det (sig z) (sig w) = true := by
    rcases z with ⟨⟨i,j⟩,⟨k,l⟩,⟨m,n⟩⟩
    rcases w with ⟨⟨p,x⟩,⟨q,y⟩,⟨r,u⟩⟩
    rw [(duality _ _ p x q y r u).1] at e
    exact e
  have four : ∀ i j k l p q : Bool, det (i,j) (k,l) = true →
      (p,q) = Z ∨ (p,q) = (i,j) ∨ (p,q) = (k,l) ∨ (p,q) = plus (i,j) (k,l) :=
    by decide +kernel
  intro t
  apply (classification h _).mpr
  rcases four (sig z).1 (sig z).2 (sig w).1 (sig w).2 (sig t).1 (sig t).2 ne with g|g|g|g
  · change sig t = Z at g
    rw [g]; exact (kernel h Z).1
  · change sig t = sig z at g
    rwa [g]
  · change sig t = sig w at g
    rwa [g]
  · change sig t = plus (sig z) (sig w) at g
    rwa [g]
theorem current_forces (h : Closed H) (he : functional H yE) (hm : functional H yM)
    {z : Triple} (hz : H z) (nz : sig z ≠ Z) : ∀ t, H t := by
  obtain ⟨x,hx,xe⟩ := he
  obtain ⟨y,hy,ym⟩ := hm
  have see : ∀ a b : Bool, (a,b) ≠ Z →
      compare3 (J (a,b)) yE = true ∨ compare3 (J (a,b)) yM = true := by decide +kernel
  rcases see (sig z).1 (sig z).2 nz with e|e
  · exact independent h hz hx ((xe _ (represented h hz)).trans e)
  · exact independent h hz hy ((ym _ (represented h hz)).trans e)
theorem exact_return (h : Closed H) : retained H ↔ ∀ t, H t := by
  constructor
  · rintro ⟨⟨x,hx,xe,xf⟩,hm⟩
    have hc : H control := by
      apply (classification h _).mpr
      exact (kernel h Z).1
    apply current_forces h ⟨x,hx,xe⟩ hm hx
    have odd : (sig x).1 = true := by
      rcases x with ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩
      rw [← parity_test p a q b r c,xe _ hc,xf]
      decide +kernel
    intro g
    rw [g] at odd
    contradiction
  · intro all
    exact ⟨⟨_,all yE,fun _ _ => rfl,rfl⟩,⟨_,all yM,fun _ _ => rfl⟩⟩
def K (t : Triple) := sig t = Z
theorem shadows : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    sig t = Z → compare3 t (E,F,M) = compare3 t yE ∧
      compare3 t control = compare3 t yM := by decide +kernel
theorem collision : K (E,F,M) ∧ K control ∧ ¬ K yE ∧ ¬ K yM ∧
    later (E,F,M) ≠ later yE ∧ later control ≠ later yM := by
  unfold K; decide +kernel
def whole (x y : Triple) := if compare3 x y then sum3 x y else y
theorem self_contact : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    let gap := det t.2.1 t.1 ^^ det t.2.1 t.2.2
    compare3 (act t) t = gap ∧ act (act t) = t ∧
    (gap = true → sum3 t (whole (act t) t) = act t) := by decide +kernel
def inv (x : Triple) := last (last (last x))
def cycle (x : Triple) := act (inv (act x))
def crossing (x : Triple) : Triple := (x.1,turn x.2.1 x.2.2,x.2.1)
def contact (t : Triple) : Bool :=
  (t.1 != t.2.1) && (t.1 != t.2.2) && (t.2.1 != t.2.2) &&
    !(det t.2.1 t.1) && det t.2.1 t.2.2
theorem cycle_law : ∀ q : Bool,
    let t := tilt (true,q)
    contact t = true ∧ contact (act t) = true ∧ contact (inv (act t)) = true ∧
    contact (cycle t) = true ∧ last (inv (act t)) = act t ∧
    cycle t = crossing t ∧ cycle t = (Z,F,(true,q)) ∧
    sig (cycle t) = mid (true,q) ∧ sum3 (cycle t) t = act (tilt (true,!q)) :=
  by decide +kernel
theorem typed_return (h : Closed H) (loop : ∀ b : Bool, H (cycle (tilt (true,b)))) :
    ∀ t, H t := by
  apply (two_responses h).mp
  exact ⟨h.add (loop true) (inputs h).2,h.add (loop false) (inputs h).1⟩
end PortReturn
#print axioms PortReturn.duality
#print axioms PortReturn.parity_test
#print axioms PortReturn.opposite
#print axioms PortReturn.from_tests
#print axioms PortReturn.represented
#print axioms PortReturn.independent
#print axioms PortReturn.current_forces
#print axioms PortReturn.exact_return
#print axioms PortReturn.shadows
#print axioms PortReturn.collision
#print axioms PortReturn.self_contact
#print axioms PortReturn.cycle_law
#print axioms PortReturn.typed_return

namespace PortReturn
open SubstPort
def distinct (t : Triple) : Bool :=
  (t.1 != t.2.1) && (t.1 != t.2.2) && (t.2.1 != t.2.2)
def sends (t : Triple) := distinct t && det t.2.1 t.2.2
def transparent (t : Triple) := distinct t && (t.2.1 == Z)
variable {H G : Triple → Prop}
theorem neutral_return (h : Closed H)
    (fuseG : ∀ {x y}, G x → G y → G (sum3 x y))
    (send : ∀ t, H t → sends t = true → G (act t))
    (back : ∀ t, G t → transparent t = true → H t) : ∀ t, H t := by
  have a : G (Z,E,F) := send (tilt E) (inputs h).1 (by decide)
  have b : G (Z,M,F) := send (tilt M) (inputs h).2 (by decide)
  have k : H control := (classification h _).mpr (kernel h Z).1
  have c : G (E,F,M) := send control k (by decide)
  have r : H (E,Z,M) := back (E,Z,M) (fuseG c (fuseG a b)) (by decide)
  have e : H (E,M,F) := h.add r (inputs h).2
  have d : G (F,M,E) := send (E,M,F) e (by decide)
  have s : H (F,Z,M) := back (F,Z,M) (fuseG d b) (by decide)
  exact independent h r s (by decide +kernel)
theorem K_closed : Closed K := by
  constructor
  · intro x y hx hy
    have add : ∀ a b c d : State, mid (plus a b) = plus (mid a) (mid b) ∧
        plus (plus a b) (plus c d) = plus (plus a c) (plus b d) := by
      rintro ⟨i,j⟩ ⟨k,l⟩ ⟨p,q⟩ ⟨r,s⟩
      revert i j k l p q r s
      decide +kernel
    have form : ∀ t : Triple, sig t = plus (plus t.1 (mid t.2.1)) t.2.2 := by
      rintro ⟨⟨i,j⟩,⟨k,l⟩,⟨p,q⟩⟩
      revert i j k l p q
      decide +kernel
    unfold K at *
    rw [form] at hx hy ⊢
    change plus (plus (plus x.1 y.1) (mid (plus x.2.1 y.2.1))) (plus x.2.2 y.2.2) = Z
    rw [(add _ _ Z Z).1,(add x.1 y.1 _ _).2,(add _ _ x.2.2 y.2.2).2,hx,hy]
    rfl
  · rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ ht
    unfold K
    rw [(moves p a q b r c).2.2.1]; exact ht
  · rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ ht
    unfold K
    rw [(moves p a q b r c).2.2.2.1]; exact ht
  · exact ⟨tilt E,rfl,rfl⟩
theorem imitation : functional K yE ∧ functional K yM ∧ ¬ retained K := by
  refine ⟨⟨_,collision.1,?_⟩,⟨_,collision.2.1,?_⟩,?_⟩
  · rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ ht
    exact (shadows p a q b r c ht).1
  · rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ ht
    exact (shadows p a q b r c ht).2
  · exact fun g => collision.2.2.1 ((exact_return K_closed).mp g yE)
end PortReturn
#print axioms PortReturn.neutral_return
#print axioms PortReturn.K_closed
#print axioms PortReturn.imitation

namespace PortReturn
open SubstPort
set_option maxHeartbeats 8000000
def mirror : Triple := (E,F,M)
def key : Triple := (F,Z,F)
def zero3 : Triple := (Z,Z,Z)
def pick (b : Bool) (t : Triple) := if b then t else zero3
def pack (x : Triple) :=
  let d := x.1.2
  let c := x.1.1 ^^ d
  let b := x.2.1.2 ^^ x.1.1
  let a := x.2.1.1 ^^ b
  sum3 (sum3 (pick a yE) (pick b yM)) (sum3 (pick c mirror) (pick d control))
def shift (x t : Triple) := sum3 x (pack (sum3 x t))
def sees (G : Triple → Prop) := ∃ x, G x ∧ compare3 key x = true
def agrees (G : Triple → Prop) :=
  (∀ x, G x → compare3 mirror x = compare3 control x) →
  compare3 (tilt E) (act mirror) = compare3 (tilt E) (act control)
theorem key_test : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    compare3 key t = (p ^^ r) ∧
    (compare3 mirror t ≠ compare3 control t ↔ compare3 key t = true) :=
    by decide +kernel
theorem pair_test (G : Triple → Prop) : agrees G ↔ sees G := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have bad := h (by
      rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ hx
      apply Classical.byContradiction
      exact fun e => no ⟨_,hx,(key_test p a q b r c).2.mp e⟩)
    exact (by decide +kernel : compare3 (tilt E) (act mirror) ≠
      compare3 (tilt E) (act control)) bad
  · rintro ⟨⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩,hx,e⟩ h
    exact ((key_test p a q b r c).2.mpr e (h _ hx)).elim
theorem shift_cases : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    compare3 key t = true →
    (shift t (Z,F,E) = (Z,F,E) ∧ shift t (F,M,E) = (F,M,E)) ∨
    (shift t (Z,F,M) = (Z,F,M) ∧ shift t (E,M,F) = (E,M,F)) := by decide +kernel
structure Mutual (H G : Triple → Prop) : Prop where
  localH : Closed H
  add : ∀ {x y}, G x → G y → G (sum3 x y)
  send : ∀ t, H t → sends t = true → G (act t)
  back : ∀ t, G t → sends t = true → H (act t)
variable {H G : Triple → Prop}
theorem available (m : Mutual H G) : G yE ∧ G yM ∧ G mirror ∧ G control ∧ G key := by
  have a : G yE := m.send _ (inputs m.localH).1 (by decide)
  have b : G yM := m.send _ (inputs m.localH).2 (by decide)
  have c : H control := (classification m.localH _).mpr (kernel m.localH Z).1
  have d : H mirror := (classification m.localH _).mpr (kernel m.localH Z).1
  have u : G mirror := m.send control c (by decide)
  have v : G control := m.send mirror d (by decide)
  exact ⟨a,b,u,v,m.add u v⟩
theorem available_shift (m : Mutual H G) (x : Triple) (hx : G x) (t : Triple) :
    G (shift x t) := by
  obtain ⟨a,b,c,d,_⟩ := available m
  have z : G zero3 := m.add a a
  have step : ∀ {u}, G u → ∀ i, G (pick i u) := by
    intro u h i; cases i
    · exact z
    · exact h
  exact m.add hx (m.add (m.add (step a _) (step b _)) (m.add (step c _) (step d _)))
theorem detector (m : Mutual H G) : sees G ↔ ∀ t, H t := by
  constructor
  · rintro ⟨x,hx,e⟩
    have f := available_shift m x hx
    rcases x with ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩
    rcases shift_cases p a q b r c e with ⟨u,v⟩|⟨u,v⟩
    · have g : G (Z,F,E) := u ▸ f (Z,F,E)
      have j : G (F,M,E) := v ▸ f (F,M,E)
      exact independent m.localH (m.back _ g (by decide)) (m.back _ j (by decide)) (by decide +kernel)
    · have g : G (Z,F,M) := u ▸ f (Z,F,M)
      have j : G (E,M,F) := v ▸ f (E,M,F)
      exact independent m.localH (m.back _ g (by decide)) (m.back _ j (by decide)) (by decide +kernel)
  · intro h
    exact ⟨_,m.send (Z,F,M) (h _) (by decide),by decide⟩
theorem reusable (m : Mutual H G) :
    agrees G ↔ H yE ∧ H yM :=
  (pair_test G).trans ((detector m).trans (two_responses m.localH).symm)
theorem separated (m : Mutual H G) (sep : ∀ x, G x → x ≠ zero3 →
    ∃ t, G t ∧ compare3 x t = true) : ∀ t, H t :=
  (detector m).mp (sep key (available m).2.2.2.2 (by decide))
end PortReturn
#print axioms PortReturn.key_test
#print axioms PortReturn.pair_test
#print axioms PortReturn.shift_cases
#print axioms PortReturn.available
#print axioms PortReturn.available_shift
#print axioms PortReturn.detector
#print axioms PortReturn.reusable
#print axioms PortReturn.separated

namespace PortReturn
open SubstPort
def hidden (t : Triple) : Prop := t.1.1 = t.2.2.1
theorem typed_control : Mutual K hidden := by
  refine ⟨K_closed,?_,?_,?_⟩
  · intro x y hx hy
    change (x.1.1 ^^ y.1.1) = (x.2.2.1 ^^ y.2.2.1)
    rw [show x.1.1 = x.2.2.1 from hx,show y.1.1 = y.2.2.1 from hy]
  · rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩
    unfold hidden K
    revert p a q b r c
    decide +kernel
  · rintro ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩
    unfold hidden K
    revert p a q b r c
    decide +kernel
theorem impossible : ¬ agrees hidden ∧ ¬ sees hidden ∧ ¬ K yE ∧ ¬ K yM := by
  have e := collision.2.2.1
  have f : ¬ sees hidden := fun h => e ((detector typed_control).mp h yE)
  exact ⟨fun g => f ((pair_test _).mp g), f, e, collision.2.2.2.1⟩
theorem nonzero_path {H G : Triple → Prop} (m : Mutual H G)
    {x : Triple} (hx : H x) (nz : sig x ≠ Z) : ∀ t, H t := by
  have old := (classification m.localH x).mp hx
  apply (detector m).mp
  have which : ∀ p q : Bool, (p,q) ≠ Z → (p,q) = E ∨ (p,q) = M ∨ (p,q) = F :=
    by decide +kernel
  rcases which (sig x).1 (sig x).2 nz with h|h|h
  · change sig x = E at h
    rw [h] at old
    have t : H (Z,F,M) := (classification m.localH _).mpr old
    exact ⟨_,m.send _ t (by decide),by decide⟩
  · change sig x = M at h
    rw [h] at old
    have t : H (Z,F,E) := (classification m.localH _).mpr old
    exact ⟨_,m.send _ t (by decide),by decide⟩
  · change sig x = F at h
    rw [h] at old
    have t : H (E,M,F) := (classification m.localH _).mpr old
    exact ⟨_,m.send _ t (by decide),by decide⟩
end PortReturn
#print axioms PortReturn.typed_control
#print axioms PortReturn.impossible
#print axioms PortReturn.nonzero_path

namespace PortReturn
open SubstPort
set_option maxHeartbeats 8000000
def asym (x : Triple) := distinct x && (det x.2.1 x.1 ^^ det x.2.1 x.2.2)
def leftKey : Triple := (E,F,E)
def rightKey : Triple := (M,F,M)
def canTest (G : Triple → Prop) (u : Triple) := ∃ x, G x ∧ compare3 u x = true
structure Asymmetric (H G : Triple → Prop) : Prop where
  base : Closed H
  add : ∀ {x y}, G x → G y → G (sum3 x y)
  send : ∀ t, H t → asym t = true → G (act t)
  back : ∀ t, G t → asym t = true → H (act t)
def encode (x : Triple) :=
  sum3 (pick x.1.2 (F,E,Z))
    (sum3 (pick x.2.2.2 yE) (pick x.2.1.2 (Z,F,Z)))
def via (x y : Triple) := sum3 x (encode (sum3 x y))
theorem select_coset : ∀ p a q b r c : Bool,
    let x : Triple := ((p,a),(q,b),(r,c))
    compare3 key x = true →
    ((via x (Z,E,M) = (Z,E,M) ∨ via x (M,E,Z) = (M,E,Z)) ∧
        compare3 rightKey x = true ∧ compare3 leftKey x = false) ∨
    ((via x (Z,M,E) = (Z,M,E) ∨ via x (E,M,Z) = (E,M,Z)) ∧
        compare3 leftKey x = true ∧ compare3 rightKey x = false) := by decide +kernel
variable {H G : Triple → Prop}
theorem via_ok (m : Asymmetric H G) (x : Triple) (hx : G x) (t : Triple) : G (via x t) := by
  have a : G yE := m.send _ (inputs m.base).1 (by decide)
  have b : G yM := m.send _ (inputs m.base).2 (by decide)
  have c : H (M,E,Z) := (kernel m.base E).1
  have d : G (F,E,Z) := m.send _ c (by decide)
  have e : G (Z,F,Z) := m.add a b
  have z : G zero3 := m.add a a
  have step : ∀ {u}, G u → ∀ i, G (pick i u) := by
    intro u h i; cases i
    · exact z
    · exact h
  exact m.add hx (m.add (step d _) (m.add (step a _) (step e _)))
theorem both_keys (m : Asymmetric H G) : G key := by
  have a : G yE := m.send _ (inputs m.base).1 (by decide)
  have d : G (F,E,Z) := m.send _ (kernel m.base E).1 (by decide)
  exact m.add a d
theorem first_gain (m : Asymmetric H G) (x : Triple) (hx : G x) (e : compare3 key x = true) :
    (H (pure E) ∧ compare3 rightKey x = true ∧ compare3 leftKey x = false) ∨
    (H (pure M) ∧ compare3 leftKey x = true ∧ compare3 rightKey x = false) := by
  have v := via_ok m x hx
  rcases x with ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩
  rcases select_coset p a q b r c e with ⟨u,d⟩|⟨u,d⟩
  · refine .inl ⟨?_,d⟩
    rcases u with w|w
    · have g : G (Z,E,M) := w ▸ v (Z,E,M)
      exact (classification m.base _).mp (m.back _ g (by decide))
    · have g : G (M,E,Z) := w ▸ v (M,E,Z)
      exact (classification m.base _).mp (m.back _ g (by decide))
  · refine .inr ⟨?_,d⟩
    rcases u with w|w
    · have g : G (Z,M,E) := w ▸ v (Z,M,E)
      exact (classification m.base _).mp (m.back _ g (by decide))
    · have g : G (E,M,Z) := w ▸ v (E,M,Z)
      exact (classification m.base _).mp (m.back _ g (by decide))
theorem grow (m : Asymmetric H G) (hv : H (pure E) ∨ H (pure M)) :
    G leftKey ∧ G rightKey := by
  have a : G yE := m.send _ (inputs m.base).1 (by decide)
  have b : G yM := m.send _ (inputs m.base).2 (by decide)
  have c : G (F,E,Z) := m.send _ (kernel m.base E).1 (by decide)
  have d : G (F,M,Z) := m.send _ (kernel m.base M).1 (by decide)
  rcases hv with t|t
  · have u : H (F,E,Z) := (classification m.base _).mpr t
    have v : H (Z,F,M) := (classification m.base _).mpr t
    have w := m.add (m.send _ u (by decide)) (m.send _ v (by decide))
    exact ⟨m.add w c,m.add w a⟩
  · have u : H (F,M,Z) := (classification m.base _).mpr t
    have v : H (Z,F,E) := (classification m.base _).mpr t
    have w := m.add (m.send _ u (by decide)) (m.send _ v (by decide))
    exact ⟨m.add w b,m.add w d⟩
theorem bit_sum (u x y : Triple) :
    compare3 u (sum3 x y) = (compare3 u x ^^ compare3 u y) := by
  have dl : ∀ a b c : State, det a (plus b c) = (det a b ^^ det a c) := by
    rintro ⟨i,j⟩ ⟨k,l⟩ ⟨r,s⟩
    revert i j k l r s
    decide +kernel
  have reorder : ∀ a b c d e f : Bool, ((a ^^ b) ^^ (c ^^ d) ^^ (e ^^ f)) =
      ((a ^^ c ^^ e) ^^ (b ^^ d ^^ f)) := by decide +kernel
  simp only [compare3,sum3,dl]
  exact reorder _ _ _ _ _ _
theorem gain_any (m : Asymmetric H G) (e : canTest G key) :
    H (pure E) ∨ H (pure M) := by
  obtain ⟨x,hx,w⟩ := e
  exact (first_gain m x hx w).imp And.left And.left
theorem augment (m : Asymmetric H G) (e : canTest G key) (u : Triple)
    (hu : canTest G u) : ∃ y, G y ∧ compare3 key y = true ∧ compare3 u y = true := by
  obtain ⟨x,hx,w⟩ := e
  obtain ⟨t,ht,f⟩ := hu
  by_cases a : compare3 u x = true
  · exact ⟨x,hx,w,a⟩
  by_cases b : compare3 key t = true
  · exact ⟨t,ht,b,f⟩
  refine ⟨_,m.add hx ht,?_,?_⟩
  · simp [bit_sum,w,b]
  · simp [bit_sum,a,f]
theorem asym_return (m : Asymmetric H G) (e : canTest G key)
    (l : canTest G leftKey) (r : canTest G rightKey) : ∀ t, H t := by
  obtain ⟨x,hx,p,q⟩ := augment m e leftKey l
  obtain ⟨y,hy,i,j⟩ := augment m e rightKey r
  rcases first_gain m x hx p with ⟨_,_,f⟩|⟨a,_⟩
  · rw [q] at f; contradiction
  rcases first_gain m y hy i with ⟨b,_⟩|⟨_,_,f⟩
  · exact independent m.base a b (by decide +kernel)
  · rw [j] at f; contradiction
theorem asym_f8 (m : Asymmetric H G)
    (sep : ∀ x, G x → x ≠ zero3 → canTest G x) : ∀ t, H t := by
  have e := sep key (both_keys m) (by decide)
  obtain ⟨l,r⟩ := grow m (gain_any m e)
  exact asym_return m e (sep _ l (by decide)) (sep _ r (by decide))
end PortReturn
#print axioms PortReturn.select_coset
#print axioms PortReturn.via_ok
#print axioms PortReturn.both_keys
#print axioms PortReturn.first_gain
#print axioms PortReturn.grow
#print axioms PortReturn.bit_sum
#print axioms PortReturn.gain_any
#print axioms PortReturn.augment
#print axioms PortReturn.asym_return
#print axioms PortReturn.asym_f8
