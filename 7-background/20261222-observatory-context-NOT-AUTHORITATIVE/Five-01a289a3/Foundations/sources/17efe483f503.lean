import Frontier

namespace OrderCost
open Forced Price

def Works {Y : Type} (f : Square → Y) :=
  ∀ a ∈ left, ∀ c ∈ right, Rec (fun x => (obs a c x,f x))

theorem decoder {Y : Type} (f : Square → Y) :
    Works f ↔ ∀ x y, hides x y → f x ≠ f y := by
  constructor
  · exact fun h _ _ z => clash f h z
  · intro h a ha c hc
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro x y g
    exact Classical.byContradiction fun n =>
      h x y ⟨n,a,ha,c,hc,congrArg Prod.fst g⟩ (congrArg Prod.snd g)

def before {Y : Type} (f : Square → Y) (select : Y → Site) (p : Square) :=
  (f p,ask (select (f p)) p)
def after {Y : Type} (i : Site) (f : Bool → Square → Y) (p : Square) :=
  (ask i p,f (ask i p) p)

def tag (a b d : Bool) : Fin 3 :=
  if d then (if a || b then 2 else 1) else (if a then 0 else if b then 1 else 0)
def pick (v : Fin 3) : Site := if v = 1 then 1 else 0
def label3 (p : Square) := tag (ask 0 p) (ask 1 p) (sharedBits p).2
def decode (t : Fin 3 × Bool) : Bool × Bool :=
  if t.1 = 2 then (true,true) else (t.2,t.1 == 1 && !t.2)

theorem small : ∀ a b d : Bool,
    decode (tag a b d, if tag a b d = 1 then b else a) = (a || b,d) := by decide +kernel

theorem recoverBits (p : Square) : decode (before label3 pick p) = sharedBits p := by
  have h : before label3 pick p =
      (label3 p, if label3 p = 1 then ask 1 p else ask 0 p) := by
    unfold before pick
    split <;> rfl
  rw [h]
  have e := small (ask 0 p) (ask 1 p) (sharedBits p).2
  exact e.trans (Prod.ext (low_first p).symm rfl)

theorem three_first : Works (before label3 pick) := by
  rw [decoder]
  intro x y z e
  exact clash _ bits_min.1 z (by rw [← recoverBits x,← recoverBits y,e])

theorem two_first_fail (f : Square → Bool) (sel : Bool → Site) :
    ¬ Works (before f sel) := by
  intro h
  let t := Plan.label f (q (sel false) Plan.stop) (q (sel true) Plan.stop)
  have ht : Enough t := by
    rw [separated]
    intro x y z g
    apply (decoder _).mp h x y z
    cases e : f x <;> cases d : f y <;> simp [t,rb,q,rs,ended,e,d,before] at g ⊢ <;> exact g
  have v := adaptive_lower t ht
  have c : cost t = 3 := rfl
  omega

theorem three_last_fail (i : Site) (f : Bool → Square → Fin 3) :
    ¬ Works (after i f) := by
  intro h
  apply four_survive i (f false)
  intro x y z a b e
  apply (decoder _).mp h x y z
  simp [after,a,b,e]

theorem four_last (i : Site) : Works (after i (fun _ => sharedBits)) := by
  rw [decoder]
  exact fun _ _ z h => clash sharedBits bits_min.1 z (congrArg Prod.snd h)

theorem order_gap :
    (∃ f : Square → Fin 3, ∃ sel, Works (before f sel)) ∧
    (∀ f : Square → Bool, ∀ sel, ¬ Works (before f sel)) ∧
    (∀ i, ∀ f : Bool → Square → Fin 3, ¬ Works (after i f)) ∧
    (∀ i, ∃ f : Bool → Square → Bool × Bool, Works (after i f)) :=
  ⟨⟨label3,pick,three_first⟩,two_first_fail,three_last_fail,fun i => ⟨_,four_last i⟩⟩
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms decoder
#print axioms small
#print axioms recoverBits
#print axioms three_first
#print axioms two_first_fail
#print axioms three_last_fail
#print axioms four_last
#print axioms order_gap
end OrderCost
