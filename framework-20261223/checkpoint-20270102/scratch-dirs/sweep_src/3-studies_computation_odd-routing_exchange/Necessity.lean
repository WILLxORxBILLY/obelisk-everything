import Past
namespace Exchange
open Provenance Provenance.Act Compatibility Continuing
open Moving (axis active)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000

-- Even permission to query all six guards does not allow A to affect
-- another participant. Only d or c can transmit A on these contacts.
def outgoing : Act → Bool
  | d | c => true
  | _ => false
def shadow (x : G) := if x.val % 2 == 1 then minus x else x
def twin (s : Sites) : Sites := ⟨s.u,shadow s.a,s.v,shadow s.b⟩
def closed (s : Sites) := s.u == 9 && (s.v == 0 || s.v == 10 || s.v == 14) &&
  (s.b == 0 || s.b == 3 || s.b == 7) &&
  (s.a == 0 || s.a == 3 || s.a == 7 || s.a == 9 || s.a == 13 || s.a == 10 || s.a == 14)
def guards (k r : Bool) (s : Sites) := [D,F,C,d,f,c].map (allow k r s)
def see (k r : Bool) (s : Sites) := (view s, guards k r s)
def paired (a v b : G) : Sites := ⟨9,a,v,b⟩

theorem same (s : Sites) (h : closed s) :
    see true false s = see true true (twin s) ∧
    ∀ t, !outgoing t → closed (attempt true false s t) ∧
      twin (attempt true false s t) = attempt true true (twin s) t := by
  have small : ∀ a v b,
      let x := paired a v b
      closed x → see true false x = see true true (twin x) ∧
        [D,F,C,f].all (fun t => closed (attempt true false x t) &&
          decide (twin (attempt true false x t) = attempt true true (twin x) t)) = true :=
    by decide +kernel
  obtain ⟨u,a,v,b⟩ := s
  have t : u = 9 := by
    simp only [closed,Bool.and_eq_true,beq_iff_eq] at h
    exact h.1.1.1
  subst u
  have g := small a v b h
  refine ⟨g.1,?_⟩
  intro t ok
  have mem : t ∈ [D,F,C,f] := by cases t <;> first | decide | contradiction
  have w := List.all_eq_true.mp g.2 _ mem
  rw [Bool.and_eq_true,decide_eq_true_eq] at w
  exact w

def trail (k r : Bool) (s : Sites) : List Act → List (List Obelisk.Readings.MixedWrites.Persistent.V × List Bool)
  | [] => [see k r s]
  | t::ts => see k r s :: trail k r (attempt k r s t) ts

theorem coupled (s : Sites) (h : closed s) (p : List Act) (no : ∀ t ∈ p, !outgoing t) :
    trail true false s p = trail true true (twin s) p := by
  induction p generalizing s with
  | nil => rw [trail,trail,(same s h).1]
  | cons t ts ih =>
    have a := same s h
    have b := a.2 t (no _ (by simp))
    rw [trail,trail,a.1,← b.2,ih _ b.1 (fun i hi => no _ (List.mem_cons_of_mem _ hi))]

def passive (x : Event) :=
  (record x, fun p : {p : List Act // ∀ t ∈ p, !outgoing t} => trail x.k x.r (board x) p.val)

theorem blind : passive (witness true) = passive (witness false) := by
  refine Prod.ext hidden ?_
  funext p
  exact (coupled ⟨9,9,10,7⟩ (by decide) p.val p.property).symm

def other (x : Event) := probe x.k x.r (board x) d C

theorem twoWays : ∀ u v, active u v → ∀ k r e,
    let s := seat r u v e
    roundTrip k r s d = true ∧ probe k r s d C = !(k == r) := by decide +kernel

theorem substitutes (x : Event) :
    other x = !(reverseOne x) ∧ roundTrip x.k x.r (board x) d = true := by
  unfold other reverseOne
  rw [normal x]
  have g := twoWays x.u x.v x.live x.k x.r (net x)
  rw [g.2,(twoTests x.u x.v x.live x.k x.r (net x)).2.2.2]
  exact ⟨rfl,g.1⟩

theorem required :
    ¬ Reads passive net ∧ Reads (fun x => (passive x,reverseOne x)) net ∧
    Reads (fun x => (passive x,other x)) net ∧
    ∀ (Z : Type) (tag : Event → Z), Reads (fun x => (passive x,tag x)) net →
      tag (witness true) ≠ tag (witness false) := by
  have sep : net (witness true) ≠ net (witness false) := by decide
  have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp minimum.2.1
  refine ⟨fun m => sep ((Obelisk.recovery_iff_constant_on_fibres _ _).mp m _ _ blind),?_,?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    have z : reverseOne x = reverseOne y := congrArg Prod.snd e
    exact a x y (Prod.ext (congrArg (fun z => z.1.1) e) z)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    have t : other x = other y := congrArg Prod.snd e
    rw [(substitutes x).1,(substitutes y).1] at t
    exact a x y (Prod.ext (congrArg (fun z => z.1.1) e) ((by decide : ∀ b c : Bool, (!b) = (!c) → b = c) _ _ t))
  · intro Z tag m e
    exact sep ((Obelisk.recovery_iff_constant_on_fibres _ _).mp m _ _ (Prod.ext blind e))
