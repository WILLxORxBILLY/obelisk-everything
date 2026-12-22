import Obelisk
import Panel
namespace PortGap.Rail
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P}
variable (r : Rail H a) (h : Axiom H) (m : Room P)

theorem forward {i j k : ℕ} (small : i ≤ j) (sum : j+j=i+k) :
    s H a (r.u j) (r.u i) = r.u k := by
  have e := r.step i (j-i)
  rwa [Nat.add_sub_of_le small,show j+(j-i)=k by omega] at e

include h m
theorem cross (d j : ℕ) :
    s H a (r.u d) (r.u (d+d+j)) = (r.ray 0).val (r.u j) := by
  have L := (axiom_iff H).mp h
  let t := d+d+j
  apply Function.LeftInverse.injective (show Function.LeftInverse
    (s H a (r.u t)) (s H a (r.u t)) from L.twice _ _)
  change s H a (r.u t) (s H a (r.u d) (r.u t)) =
    s H a (r.u t) (s H a (r.u 0) (r.u j))
  rw [L.carry,L.carry a (r.u t) a (r.u 0), L.anchor m _ _ (r.out t)]
  have g (i : ℕ) (le : i ≤ t) := r.forward le (show t+t=i+(t+t-i) by omega)
  rw [g d (by unfold t;omega),g t (by omega),g 0 (by omega),g j (by unfold t;omega),
    r.forward (show t+t-t ≤ t+t-d by unfold t;omega)
      (show (t+t-d)+(t+t-d)=t+t-t+(t+t+j) by unfold t;omega),
    r.forward (show t+t-j ≤ t+t-0 by omega)
      (show (t+t-0)+(t+t-0)=t+t-j+(t+t+j) by unfold t;omega)]

omit h m in
theorem times {g : P → P} (ga : g a = a) (gz : g (r.u 0) = r.u 0)
    (carry : ∀ u v w, g (s H u v w) = s H (g u) (g v) (g w))
    {i j : ℕ} (e : g (r.u i) = r.u j) (n : ℕ) :
    g (r.u (i*n)) = r.u (j*n) := by
  induction n using Nat.twoStepInduction with
  | zero => simpa only [Nat.mul_zero] using gz
  | one => simpa only [Nat.mul_one] using e
  | more n hn hs =>
    have q (t : ℕ) : s H a (r.u (t*(n+1))) (r.u (t*n)) = r.u (t*(n+2)) := by
      simp only [Nat.mul_succ]
      exact r.step _ _
    rw [← q i,carry,ga,hn,hs,q]

theorem transport (p : Act H) (xp : OrderFree (r.ray 0) p)
    {i j n : ℕ} (pi : 0 < i) (pn : 0 < n)
    (e : p.val (r.u (i*n)) = (r.ray 0).val (r.u j)) :
    p.val (r.u i) = (r.ray 0).val (r.u (j*n)) := by
  let l := r.w h (i*n) (Nat.mul_pos pi pn)
  let x := r.ray 0
  have lx : OrderFree x l := r.pin h m _
  let g := x.val ∘ p.val ∘ l.val
  have ax (q : Act H) (d : OrderFree x q) : q.val a = r.u 0 :=
    (switch h m q (r.out 0)).mp ((PortChoice.reverse _ _).mp d)
  have bx (q : Act H) (d : OrderFree x q) : q.val (r.u 0) = a :=
    (congrArg q.val (ax q d).symm).trans (twice h _ _)
  have ga : g a = a := by
    simp only [g,Function.comp_apply,ax l lx,bx p xp]
    exact (fixed h m _ _).mpr (.inl rfl)
  have gz : g (r.u 0) = r.u 0 := by
    simp only [g,Function.comp_apply,bx l lx,ax p xp]
    exact (fixed h m _ _).mpr (.inr rfl)
  have cv (q : Act H) (u v w : P) :
      q.val (s H u v w) = s H (q.val u) (q.val v) (q.val w) := by
    obtain ⟨i',j',_,eq⟩ := q.property
    rw [eq,((axiom_iff H).mp h).carry]
  have cf (u v w) : g (s H u v w) = s H (g u) (g v) (g w) := by
    simp only [g,Function.comp_apply,cv]
  have eq : g (r.u (i*n)) = r.u j := by
    have fix : l.val (r.u (i*n)) = r.u (i*n) := (fixed h m _ _).mpr (.inl rfl)
    simp only [g,Function.comp_apply,fix,e,x,twice h]
  have t := r.times ga gz cf eq n
  have d : l.val (r.u (i*n*n)) = r.u i := by
    have b := r.mul 0 (i*n*n) i (i*n) (Nat.mul_pos (Nat.mul_pos pi pn) pn) pi
      (Nat.mul_pos pi pn) (by ac_rfl)
    simp only [zero_add] at b
    exact b
  change x.val (p.val (l.val (r.u (i*n*n)))) = _ at t
  rw [d] at t
  exact (twice h x _).symm.trans (congrArg x.val t)

omit m in
theorem inverse_swap (p : Act H) (xp : OrderFree (r.ray 0) p)
    {i j : ℕ} (e : p.val (r.u i) = (r.ray 0).val (r.u j)) :
    p.val (r.u j) = (r.ray 0).val (r.u i) := by
  have d := twice h p (r.u i)
  rw [e,← xp.2] at d
  exact (twice h (r.ray 0) _).symm.trans (congrArg _ d)
end
end PortGap.Rail
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.forward
#print axioms PortGap.Rail.cross
#print axioms PortGap.Rail.times
#print axioms PortGap.Rail.transport
#print axioms PortGap.Rail.inverse_swap
