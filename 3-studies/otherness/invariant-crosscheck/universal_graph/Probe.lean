import Obelisk
import BaseChoice
import Mathlib.Combinatorics.HalesJewett

/- An infinite family of independent tests at each vertex. The only numbers
   here count iterates or colours. No port carries arithmetic. -/
namespace Blind
open Obelisk.One PortPairs PortChoice Forcing.Progression Universal Classical
noncomputable section
variable {P : Type} {H : Op P} {a b : P}

theorem progression {A : Type} [Zero A] (L : Exchange (Option A)) (x : A) (i k : ℕ) :
    L.R (N L.T (i+k) x) (N L.T i x) = N L.T (i+k+k) x := by
  have carry (b c : A) : L.T x (L.R b c) = L.R (L.T x b) (L.T x c) := by
    unfold Exchange.T
    rw [L.rc 0 b c,L.rc (L.mid x) (L.R 0 b) (L.R 0 c)]
  induction i with
  | zero =>
    rw [zero_add]
    have q : L.T (L.R (N L.T k x) 0) 0 = N L.T (k+k) x := by
      have e := shift L.generated x k k
      have e2 : L.T (N L.T k x) (N L.T k x) = L.R (N L.T k x) 0 := by
        let m := L.mid (N L.T k x)
        have r := L.rc m 0 (L.R m 0)
        rw [L.rr] at r
        unfold m at r
        rw [L.mid_spec] at r
        exact r
      rw [L.t0,← e2,e]
    rw [L.t0] at q
    exact q
  | succ i ih =>
    rw [Nat.succ_add,Nat.succ_add,← Forcing.Progression.succ,← Forcing.Progression.succ,
        ← Forcing.Progression.succ,← carry,ih]

theorem line (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    ∃ u : ℕ → P, Function.Injective u ∧ (∀ i, u i ≠ a ∧ u i ≠ b) ∧
      ∀ i k, 0 < k → s H (u i) (u (i+k+k)) (u (i+k)) = a := by
  obtain ⟨e,ae,be⟩ := m a b ab
  let A := {x : P // x ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let x : A := ⟨e,ae.symm⟩
  have xn : x ≠ 0 := fun u => be (congrArg Subtype.val u.symm)
  let f := name a
  let law := transfer_law f ((axiom_iff H).mp h)
  let L := law.exchange (room xn)
  let v (n : ℕ) := some (N L.T (n+1) x)
  have inj : Function.Injective v := fun _ _ e =>
    Nat.succ.inj (index_injective L.generated x (law.free x xn) (Option.some.inj e))
  have va (i) : v i ≠ none := by simp [v]
  have vb (i) : v i ≠ some 0 := fun e =>
    law.free x xn (i+1) (Nat.succ_pos _) (Option.some.inj e)
  refine ⟨fun i => f (v i),f.injective.comp inj,fun i =>
    ⟨f.injective.ne (va i),f.injective.ne (vb i)⟩,?_⟩
  intro i k pos
  have step : L.s none (v (i+k)) (v i) = v (i+k+k) := by
    unfold v
    rw [L.point,show i+k+1=i+1+k by omega,show i+k+k+1=i+1+k+k by omega,
      progression]
  have r := L.reciprocal (va _).symm (inj.ne (show i ≠ i+k+k by omega)) step
  exact (transfer_s f H (v i) (v (i+k+k)) (v (i+k))).symm.trans 
    (congrArg f (show L.s (v i) (v (i+k+k)) (v (i+k)) = none by rw [← r,L.twice]))

theorem agree_closed (h : Axiom H) (x y : Act H) {p q r : P}
    (hp : x.val p = y.val p) (hq : x.val q = y.val q) (hr : x.val r = y.val r) :
    x.val (s H p q r) = y.val (s H p q r) := by
  have go (z : Act H) : z.val (s H p q r) = s H (z.val p) (z.val q) (z.val r) := by
    obtain ⟨a,b,_,f⟩ := z.property
    rw [f]
    exact ((axiom_iff H).mp h).carry a b p q r
  rw [go,go,hp,hq,hr]

theorem no_finite_cover (h : Axiom H) (m : Room P) (ab : a ≠ b)
    (F : Finset (Act H)) (avoid : pair H ab ∉ F) :
    ∃ p, p ≠ a ∧ p ≠ b ∧ ∀ w ∈ F, w.val p ≠ (pair H ab).val p ∧ w.val p ≠ p := by
  obtain ⟨u,inj,out,middle⟩ := line h m ab
  by_contra nope
  have color (i : ℕ) : ∃ c : F × Bool, if c.2 then
      c.1.val.val (u i) = (pair H ab).val (u i) else c.1.val.val (u i) = u i := by
    by_contra bad
    exact nope ⟨u i,(out i).1,(out i).2,fun w fw =>
      ⟨fun e => bad ⟨(⟨w,fw⟩,true),e⟩,fun e => bad ⟨(⟨w,fw⟩,false),e⟩⟩⟩
  choose f hf using color
  obtain ⟨k,kn,i,⟨w,bit⟩,same⟩ := Combinatorics.exists_mono_homothetic_copy
    ({0,1,2} : Finset ℕ) f
  have c0 : f i = (w,bit) := by simpa using same 0 (by simp)
  have c1 : f (i+k) = (w,bit) := by simpa [add_comm] using same 1 (by simp)
  have c2 : f (i+k+k) = (w,bit) := by
    have r := same 2 (by simp)
    simp only [smul_eq_mul] at r
    rwa [show k*2+i=i+k+k by omega] at r
  have a0 := hf i
  have a1 := hf (i+k)
  have a2 := hf (i+k+k)
  rw [c0] at a0
  rw [c1] at a1
  rw [c2] at a2
  cases bit
  · simp only [Bool.false_eq_true,ite_false] at a0 a1 a2
    obtain ⟨c,d,cd,r⟩ := w.val.property
    have eq : w.val = pair H cd := Subtype.ext r
    rw [eq,fixed h m cd] at a0 a1 a2
    have f1 := inj.ne (show i ≠ i+k by omega)
    have f2 := inj.ne (show i ≠ i+k+k by omega)
    have f3 := inj.ne (show i+k ≠ i+k+k by omega)
    grind
  simp only [ite_true] at a0 a1 a2
  have hit := agree_closed h w.val (pair H ab) a0 a2 a1
  rw [middle i k kn,((fixes_both h m (pair H ab) ab).mpr rfl).1] at hit
  have neq : w.val ≠ pair H ab := fun eq => avoid (eq ▸ w.property)
  have uni := (shared h m w.val (pair H ab)).mpr
    ⟨⟨a,hit,((fixes_both h m (pair H ab) ab).mpr rfl).1⟩,neq⟩
  obtain ⟨_,_,un⟩ := of_decide_eq_true uni
  exact (inj.ne (show i ≠ i+k by omega)) ((un _ a0).trans (un _ a1).symm)

abbrev Graph (V : Type) := V → V → Prop
def cell {V : Type} (G : Graph V) (x y : V) := x = y ∨ G x y

theorem escape (h : Axiom H) (m : Room P) (x : Act H) (F : Finset (Act H)) (n : x ∉ F) :
    ∃ z, OrderFree x z ∧ ∀ w ∈ F, ¬ cell OrderFree z w := by
  obtain ⟨a,b,ab,e⟩ := x.property
  have ex : x = pair H ab := Subtype.ext e
  subst x
  obtain ⟨p,pa,pb,diff⟩ := no_finite_cover h m ab F n
  let y := pair H ab
  have move : p ≠ y.val p := fun eq => ((fixed h m ab p).mp eq.symm).elim pa pb
  refine ⟨pair H move,(switch h m y move).mpr rfl,?_⟩
  intro w fw edge
  rcases edge with eq|adj
  · exact (diff w fw).2 (by rw [← eq]; exact (fixed h m move p).mpr (.inl rfl))
  · exact (diff w fw).1 ((switch h m w move).mp ((PortChoice.reverse _ _).mp adj))
end
end Blind
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
-- AUDIT
#print axioms Blind.progression
#print axioms Blind.line
#print axioms Blind.agree_closed
#print axioms Blind.no_finite_cover
#print axioms Blind.escape
