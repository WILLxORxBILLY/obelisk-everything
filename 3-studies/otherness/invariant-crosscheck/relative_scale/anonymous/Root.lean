import Obelisk
import Counting
import Depth
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a b c : P} {x y z : Act H}
abbrev tally (h : Axiom H) := count (turn h)

theorem turned (h : Axiom H) (m : Room P) (t : Act H) (n : ℕ) :
    turn h t (tally h x y n) = tally h (turn h t x) (turn h t y) n := by
  obtain ⟨_,_,e,_⟩ := x.property
  have k := count_sym (base h m e) t x y n
  rwa [base_spin] at k

theorem through (h : Axiom H) (m : Room P) (t : Act H) :
    one (turn h t x) (turn h t y) ↔ one x y := by
  obtain ⟨_,_,e,_⟩ := x.property
  have k := congrFun (congrFun (cert (base h m e) t).2.2 x) y
  rw [base_spin] at k
  exact iff_of_eq k

theorem chain_count (h : Axiom H) (m : Room P) (r : Rail H a) (i n : ℕ) :
    tally h (r.ray 0) (r.ray i) n = r.ray (i*n) := by
  induction n using Nat.twoStepInduction with
  | zero => simp only [tally,count,Nat.mul_zero]
  | one => simp only [tally,count,Nat.mul_one]
  | more n hn hs =>
    change turn h (tally h _ _ (n+1)) (tally h _ _ n) = _
    rw [hs,hn]
    unfold Rail.ray
    rw [turn_pair]
    apply Subtype.ext
    change s H (s H a (r.u (i*(n+1))) a) (s H a (r.u (i*(n+1))) (r.u (i*n))) =
      s H a (r.u (i*(n+2)))
    rw [((axiom_iff H).mp h).anchor m _ _ (r.out _)]
    simp only [Nat.mul_succ]
    rw [r.step]

theorem chart (h : Axiom H) (t : one x y) (m : Room P) (q : ℕ) (pq : 0 < q) :
    ∃ a, ∃ r : Rail H a, x = r.ray 0 ∧ y = r.ray q := by
  obtain ⟨a,xa,ya,ne⟩ := stationary h _ _ t
  obtain ⟨b,ab,rfl⟩ := rebase h m _ xa
  obtain ⟨c,ac,rfl⟩ := rebase h m _ ya
  have bc : b ≠ c := by rintro rfl; exact ne rfl
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc q pq
  exact ⟨a,⟨u,inj,out,step,mul⟩,Subtype.ext (congrArg (s H a) e0.symm),
    Subtype.ext (congrArg (s H a) ec.symm)⟩

theorem step_hit (h : Axiom H) (m : Room P) (r : Rail H a) {i : ℕ} (pi : 0 < i) :
    one (r.ray 0) (r.ray i) :=
  corner h m (r.out 0) (r.out i) (r.inj.ne pi.ne)

theorem at_end (h : Axiom H) (m : Room P) (r : Rail H a) (i : ℕ)
    (p : P) (f : (r.ray 0).val p = p) (g : (r.ray i).val p = p) (pi : 0 < i) :
    p = a := by
  rcases (fixed h m (r.out 0) p).mp f with t|t
  · exact t
  rcases (fixed h m (r.out i) p).mp g with u|u
  · exact u
  exact (pi.ne (r.inj (t.symm.trans u))).elim

theorem same_root (r l : Rail H a) (e : r.u 0 = l.u 0)
    {q : ℕ} (pq : 0 < q) (eq : r.u q = l.u q) : r.u 1 = l.u 1 := by
  have sq := r.same_steps l e eq q
  have get (v : Rail H a) :
      s H (v.u q) (s H a (v.u 0) (v.u q)) (v.u (q*q)) = v.u 1 := by
    have k := v.mul 0 (q*q) 1 q (by positivity) (by decide) pq (by rw [Nat.one_mul])
    simpa only [Nat.zero_add] using k
  rw [← get r,← get l,e,eq,sq]

theorem root_unique (h : Axiom H) (m : Room P) {q : ℕ} (pq : 0 < q)
    (xy : one x y) (xz : one x z) (eq : tally h x y q = tally h x z q) : y = z := by
  obtain ⟨a,r,rfl,rfl⟩ := chart h xy m 1 (by decide)
  obtain ⟨b,l,x0,rfl⟩ := chart h xz m 1 (by decide)
  have f := chain_count h m l 1 q
  rw [← x0] at f
  rw [chain_count h m r,f,Nat.one_mul] at eq
  have ba : b = a := at_end h m r q b
    (by rw [x0]; exact (fixed h m _ _).mpr (.inl rfl))
    (by rw [eq]; exact (fixed h m _ _).mpr (.inl rfl)) pq
  subst b
  have name (i : ℕ) (k : r.ray i = l.ray i) : r.u i = l.u i := by
    have g : (r.ray i).val (r.u i) = r.u i := (fixed h m _ _).mpr (.inr rfl)
    rw [k] at g
    exact ((fixed h m (l.out i) _).mp g).resolve_left (r.out i).symm
  exact Subtype.ext (congrArg (s H a) (same_root r l (name 0 x0) pq (name q eq)))

theorem division (h : Axiom H) (m : Room P) (xy : one x y) {p q : ℕ}
    (pp : 0 < p) (pq : 0 < q) :
    ∃! z, one x z ∧ tally h x y p = tally h x z q := by
  obtain ⟨a,r,rfl,rfl⟩ := chart h xy m q pq
  have f : tally h (r.ray 0) (r.ray q) p = tally h (r.ray 0) (r.ray p) q := by
    rw [chain_count h m,chain_count h m,Nat.mul_comm]
  exact ⟨_,⟨step_hit h m r pp,f⟩,fun _ g =>
    root_unique h m pq g.1 (step_hit h m r pp) (g.2.symm.trans f)⟩
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.turned
#print axioms AnonymousScale.through
#print axioms AnonymousScale.chain_count
#print axioms AnonymousScale.chart
#print axioms AnonymousScale.step_hit
#print axioms AnonymousScale.at_end
#print axioms AnonymousScale.same_root
#print axioms AnonymousScale.root_unique
#print axioms AnonymousScale.division
