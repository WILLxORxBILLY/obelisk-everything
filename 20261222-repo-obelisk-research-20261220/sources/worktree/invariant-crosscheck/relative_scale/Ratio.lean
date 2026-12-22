import Obelisk
import Depth
import Same
namespace Ratio
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous PortGap
noncomputable section
variable {P : Type} {H : Op P} {x y w v z : Act H} {a b c d : P}

def named (x y w : Act H) : Prop :=
  OrderFree x w ∧ ∃ p, y.val p = p ∧ w.val p = p


def relative (u v : Act H) (t : P) := v.val (u.val t)
def onTests (h : Axiom H) (u v : Act H) (t : Act H) := turn h v (turn h u t)
def pin (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :=
  pair H (Ne.symm (h.fourth a b c ab ac bc).2.2.1)

variable (h : Axiom H) (m : Room P)
include h m

theorem no_edge (u : OrderFree x w) (t : OrderFree x v) : ¬ OrderFree w v :=
  fun e => no_triangle h m u ⟨v,e,t⟩

theorem at_pin (u : OrderFree x w) {p : P} (fix : w.val p = p)
    (np : p ≠ x.val p) : w = pair H np := by
  apply (fixes_both h m _ np).mp
  exact ⟨fix,(u.2 p).symm.trans (congrArg x.val fix)⟩

theorem edge (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    OrderFree (pair H ab) (pin h ab ac bc) := (switch h m _ _).mpr rfl

theorem select (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (v : Act H) :
    named (pair H ab) (pair H ac) v ↔ v = pin h ab ac bc := by
  constructor
  · rintro ⟨u,p,fp,vp⟩
    rcases (fixed h m ac p).mp fp with rfl|rfl
    · exact (disjoint h m _ _ u _ (((fixed h m ab _).mpr (.inl rfl)).trans vp.symm)).elim
    exact at_pin h m u vp _
  rintro rfl
  exact ⟨edge h m ab ac bc,c,(fixed h m ac _).mpr (.inr rfl),
    (fixed h m _ _).mpr (.inl rfl)⟩

theorem intrinsic (t : one x y) : ∃! w, named x y w := by
  obtain ⟨a,xa,ya,d⟩ := stationary h x y t
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact d rfl
  exact ⟨_,(select h m ab ac bc _).mpr rfl,fun v => (select h m ab ac bc v).mp⟩

theorem pin_eq (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (ad : a ≠ d) (bd : b ≠ d) :
    pin h ab ad bd = pin h ab ac bc ↔ d = c ∨ d = (pair H ab).val c := by
  have e := edge h m ab ad bd
  have fd : (pin h ab ad bd).val d = d := (fixed h m _ _).mpr (.inl rfl)
  constructor
  · intro eq
    rw [eq] at fd
    exact (fixed h m _ _).mp fd
  · intro k
    have g : (pin h ab ac bc).val d = d := (fixed h m _ _).mpr k
    exact (at_pin h m (edge h m ab ac bc) g _).symm

theorem returns (u : OrderFree x w) (t : OrderFree x v) :
    onTests h w v w = w ↔ v = w := by
  have r := (turn_fixed h w w).mpr (.inl rfl)
  rw [onTests,r,turn_fixed,or_iff_left (no_edge h m t u)]

theorem only (u : OrderFree x w) (t : OrderFree x v) :
    turn h v w = w ↔ v = w := by
  rw [turn_fixed,or_iff_left (no_edge h m t u)]

theorem one_port (u : OrderFree x w) (t : OrderFree x v) {p : P}
    (f : w.val p = p) (np : p ≠ x.val p) :
    relative w v p = p ∨ relative w v p = x.val p ↔ v = w := by
  rw [relative,f]
  constructor
  · rintro (k | k)
    · exact (at_pin h m t k np).trans (at_pin h m u f np).symm
    have j := (switch h m v np).mpr k
    rw [← at_pin h m u f np] at j
    exact (no_edge h m t u j).elim
  rintro rfl
  exact .inl f

omit m in
theorem compose (w v z : Act H) (p : P) :
    relative v z (relative w v p) = relative w z p := by
  simp only [relative,twice h]

omit m in
theorem compose_tests (w v z t : Act H) :
    onTests h v z (onTests h w v t) = onTests h w z t := by
  unfold onTests
  rw [turn_twice h v (turn h w t)]

theorem frame (ab : a ≠ b) (u : OrderFree (pair H ab) w)
    (t : OrderFree (pair H ab) v) :
    relative w v a = a ∧ relative w v b = b ∧
    ∀ i j k, relative w v (s H i j k) = s H (relative w v i) (relative w v j) (relative w v k) := by
  have f (q : Act H) (o : OrderFree (pair H ab) q) : q.val a = b ∧ q.val b = a := by
    have e := (switch h m q ab).mp ((PortChoice.reverse _ _).mp o)
    exact ⟨e,(congrArg q.val e.symm).trans (twice h _ _)⟩
  obtain ⟨wa,wb⟩ := f w u
  obtain ⟨va,vb⟩ := f v t
  refine ⟨(congrArg v.val wa).trans vb,(congrArg v.val wb).trans va,?_⟩
  intro i j k
  have g (q : Act H) (l r p : P) :
      q.val (s H l r p) = s H (q.val l) (q.val r) (q.val p) := acts h q l r p
  rw [relative,g w,g v]
  rfl

theorem faithful (u : OrderFree x w) (t : OrderFree x v) (k : OrderFree x z) :
    (∀ b, OrderFree x b → onTests h w v b = onTests h w z b) ↔ v = z := by
  constructor
  · intro eq
    have p : OrderFree (turn h w x) (turn h w z) := (permute_iso (acts h w) x z).mpr k
    rw [(turn_fixed h w x).mpr (.inr ((PortChoice.reverse _ _).mp u))] at p
    have e := eq _ p
    unfold onTests at e
    rw [turn_twice h w z] at e
    rw [(turn_fixed h z z).mpr (.inl rfl)] at e
    exact (only h m k t).mp e
  rintro rfl _ _
  rfl
end
end Ratio
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Ratio.no_edge
#print axioms Ratio.at_pin
#print axioms Ratio.edge
#print axioms Ratio.select
#print axioms Ratio.intrinsic
#print axioms Ratio.pin_eq
#print axioms Ratio.returns
#print axioms Ratio.only
#print axioms Ratio.one_port
#print axioms Ratio.compose
#print axioms Ratio.compose_tests
#print axioms Ratio.frame
#print axioms Ratio.faithful
