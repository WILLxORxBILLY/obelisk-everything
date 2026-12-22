import Sphere

namespace Second
open Obelisk.One PortPairs PortChoice Anonymous Blind Classical Universal Forcing.Progression
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

/-- One indexed chain furnishes both rational subdivisions and a path of length three. -/
theorem grid (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : ℕ) (pos : 0 < n) :
    ∃ u : ℕ → P, Function.Injective u ∧ u 0 = b ∧ u n = c ∧ (∀ i, a ≠ u i) ∧
      (∀ i j, s H a (u (i+j)) (u i) = u (i+j+j)) ∧
      ∀ o i j t : ℕ, 0 < i → 0 < j → 0 < t → j*i = t*t →
        s H (u (o+t)) (s H a (u o) (u (o+t))) (u (o+i)) = u (o+j) := by
  let A := {p : P // p ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let x : A := ⟨c,ac.symm⟩
  have xn : x ≠ 0 := fun k => bc (congrArg Subtype.val k.symm)
  let f := name a
  let law := transfer_law f ((axiom_iff H).mp h)
  let L := law.exchange (room xn)
  obtain ⟨z,root,_⟩ := L.individual_roots x n (law.free x xn) pos
  have free : Free L.T z := free_of_multiple L.generated (n := n)
    (root.symm ▸ (show Free L.T x from law.free x xn))
  let v (i : ℕ) := some (N L.T i z)
  have inj : Function.Injective v := fun _ _ p =>
    index_injective L.generated z free (Option.some.inj p)
  refine ⟨fun i => f (v i),f.injective.comp inj,rfl,?_,fun i => f.injective.ne (show none ≠ v i by simp [v]),?_,?_⟩
  · change f (some (N L.T n z)) = c
    rw [root]
    rfl
  · intro i j
    have eq : s (Obelisk.One.transfer f H) none (v (i+j)) (v i) = v (i+j+j) := by
      change L.s none (v (i+j)) (v i) = _
      unfold v
      rw [L.point,progression]
    exact (transfer_s f H none _ _).symm.trans (congrArg f eq)
  · intro o i j t pi pj pt prod
    have t0 := free t pt
    have d := scale L.generated (N L.T t z) z t t0 free pt
    rw [L.vf t0,nest L.generated] at d
    have k := scale L.generated (N L.T t z) z i t0 free pi
    rw [← d] at k
    have eq : L.V (N L.T t z) (N L.T i z) = N L.T j z :=
      (L.individual_roots _ i (free_multiple L.generated free (Nat.mul_pos pt pt)) pi).unique
        k (by rw [nest L.generated,prod])
    have s' : L.s (v t) (L.s none (some 0) (v t)) (v i) = v j := by
      unfold v
      rw [L.point]
      change L.D (N L.T t z) (some (N L.T i z)) = _
      rw [L.dp t0 (free i pi),eq]
    let g := L.U (N L.T o z)
    have gu (i : ℕ) : g (v i) = v (o+i) := by
      unfold g v
      rw [L.up,shift L.generated]
    have gn : g none = none := by
      unfold g Exchange.U
      rw [Function.comp_apply,L.inf,L.inf]
    have gz : g (some 0) = v o := gu 0
    have lift (p q r) : g (L.s p q r) = L.s (g p) (g q) (g r) := L.uc _ _ _ _
    have e := congrArg g s'
    rw [lift,lift,gu,gu,gu,gn,gz] at e
    have k := congrArg f e
    change f (s (Obelisk.One.transfer f H) (v (o+t))
      (s (Obelisk.One.transfer f H) none (v o) (v (o+t))) (v (o+i))) = _ at k
    rw [transfer_s,transfer_s] at k
    exact k

variable {V : Type}
def uniquePath (G : Blind.Graph V) (x p : V) :=
  ¬ cell G x p ∧ ∃! w, G x w ∧ G w p

def fork (G : Blind.Graph V) (x y p q : V) :=
  uniquePath G x p ∧ uniquePath G x q ∧ p ≠ q ∧ G y p ∧ G y q ∧ ∀ w, G w p → G w q → w = y

theorem two_tests (h : Axiom H) (m : Room P) (x y : Act H) (xy : Blind.one x y) :
    ∃ p q, fork OrderFree x y p q := by
  obtain ⟨a,xa,ya,ne⟩ := stationary h x y xy
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact ne rfl
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc 400 (by decide)
  have calcH (l r i j o t : ℕ) (left : l+t=o) (right : o+t=r) (hi : o < i) (hj : o < j)
      (ht : 0 < t) (prod : (j-o)*(i-o)=t*t) : s H (u l) (u r) (u i) = u j := by
    have z := mul o (i-o) (j-o) t (by omega) (by omega) ht prod
    have z' := step l t
    rw [left,right] at z'
    rw [Nat.add_sub_of_le hi.le,Nat.add_sub_of_le hj.le,right] at z
    have w : s H a (u o) (u r) = u l := by
      rw [← z',((axiom_iff H).mp h).twice]
    rw [w,((axiom_iff H).mp h).sym (u r) (u l)] at z
    exact z
  let p := pair H (inj.ne (show 80 ≠ 720 by decide))
  let q := pair H (inj.ne (show 160 ≠ 640 by decide))
  have spoke (i j t : ℕ) (ij : i ≠ j) (hi : 0 < i) (low : i < 400)
      (sum : i+j=800) (pt : 0 < t) (prod : j*i=t*t) (atT : i+i=t ∨ i+i+i=t) :
      uniquePath OrderFree (pair H ab) (pair H (inj.ne ij)) ∧
      OrderFree (pair H ac) (pair H (inj.ne ij)) := by
    have bt : b ≠ u t := e0 ▸ inj.ne (show 0 ≠ t by omega)
    have v : u t ≠ s H a b (u t) := Ne.symm (h.fourth a b _ ab (out _) bt).2.2.1
    have hit : (pair H ac).val (u i) = u j := by
      have z := step i (400-i)
      rw [show i+(400-i)=400 by omega,show 400+(400-i)=j by omega,ec] at z
      exact z
    have edge := (switch h m _ (inj.ne ij)).mpr hit
    have close := mul 0 i j t hi (by omega) pt prod
    simp only [zero_add,e0] at close
    let z := pair H v
    have adj : OrderFree z (pair H (inj.ne ij)) := (switch h m _ (inj.ne ij)).mpr close
    refine ⟨⟨?_,z,⟨(switch h m _ v).mpr rfl,adj⟩,?_⟩,edge⟩
    · intro link
      exact disjoint_cell h m _ _ (show cell OrderFree (pair H (inj.ne ij)) (pair H ab) from
        link.imp Eq.symm (PortChoice.reverse _ _).mp) _ (.inr ((PortChoice.reverse _ _).mp edge)) xy
    rintro w ⟨wx,wp⟩
    have all (l r : P) (lr : l ≠ r) (ll : OrderFree w (pair H lr))
        (rr : OrderFree z (pair H lr)) : w.val l = z.val l ∧ w.val r = z.val r := by
      have d := (switch h m _ lr).mp ll
      have e := (switch h m _ lr).mp rr
      exact ⟨d.trans e.symm,by rw [← d,d.trans e.symm,twice h,← d.trans e.symm,twice h]⟩
    have zz : OrderFree (pair H ab) z := (switch h m _ v).mpr rfl
    obtain ⟨ha,hb⟩ := all a b ab ((PortChoice.reverse _ _).mp wx) ((PortChoice.reverse _ _).mp zz)
    have h1 := (all _ _ (inj.ne ij) wp adj).1
    have h2 := agree_closed h w z ha h1 hb
    have e := step 0 i
    rw [zero_add,e0] at e
    rw [e] at h2
    have h3 := agree_closed h w z ha h2 h1
    rw [step i i] at h3
    have ht : w.val (u t) = z.val (u t) := by rcases atT with rfl|rfl; exact h2; exact h3
    by_contra d
    have zt := (fixed h m v _).mpr (.inl rfl)
    have yes := (shared h m w z).mpr ⟨⟨u t,ht.trans zt,zt⟩,d⟩
    exact out t ((of_decide_eq_true yes).unique ha ht)
  obtain ⟨sp,yp⟩ := spoke 80 720 240 (by decide) (by decide) (by decide) rfl (by decide) rfl (.inr rfl)
  obtain ⟨sq,yq⟩ := spoke 160 640 320 (by decide) (by decide) (by decide) rfl (by decide) rfl (.inl rfl)
  refine ⟨p,q,sp,sq,?_,yp,yq,?_⟩
  · intro eq
    have t : p.val (u 80) = u 80 := (fixed h m _ _).mpr (.inl rfl)
    rw [eq] at t
    rcases (fixed h m (inj.ne (show 160 ≠ 640 by decide)) _).mp t with e|e
    · exact (by decide : 80 ≠ 160) (inj e)
    exact (by decide : 80 ≠ 640) (inj e)
  intro w wp wq
  let y := pair H ac
  let A (i : ℕ) := w.val (u i) = y.val (u i)
  have agree (l r i j : ℕ) (al : A l) (ar : A r) (ai : A i)
      (e : s H (u l) (u r) (u i) = u j) : A j := by
    have k := agree_closed h w y al ar ai
    rwa [e] at k
  have first (i j : ℕ) (ij : i ≠ j) (u1 : OrderFree w (pair H (inj.ne ij)))
      (u2 : OrderFree y (pair H (inj.ne ij))) : A i ∧ A j := by
    have r := (switch h m _ (inj.ne ij)).mp u1
    have t := (switch h m _ (inj.ne ij)).mp u2
    have rev (z : Act H) (e : z.val (u i) = u j) : z.val (u j) = u i :=
      (congrArg z.val e.symm).trans (twice h z _)
    exact ⟨r.trans t.symm,(rev w r).trans (rev y t).symm⟩
  obtain ⟨_,h9⟩ := first 80 720 (by decide) wp yp
  obtain ⟨h2,h8⟩ := first 160 640 (by decide) wq yq
  have hd := agree 160 720 640 832 h2 h9 h8
    (calcH _ _ _ _ 440 280 rfl rfl (by decide) (by decide) (by decide) rfl)
  have he := agree 160 640 720 580 h2 h8 h9
    (calcH _ _ _ _ 400 240 rfl rfl (by decide) (by decide) (by decide) rfl)
  have hf := agree 160 580 720 496 h2 he h9
    (calcH _ _ _ _ 370 210 rfl rfl (by decide) (by decide) (by decide) rfl)
  let L := ((axiom_iff H).mp h).exchange m
  have mid : s H (u 160) (u 832) (u 496) = a := by
    have e : L.s a (u 496) (u 160) = u 832 := step 160 336
    have f := L.reciprocal (out 496) (inj.ne (show 160 ≠ 832 by decide)) e
    exact (congrArg (L.s (u 160) (u 832)) f.symm).trans (L.twice _ _ _)
  have hit := agree_closed h w y h2 hd hf
  change y.val a = a at ya
  rw [mid,ya] at hit
  by_contra zn
  have yes := (shared h m w y).mpr ⟨⟨a,hit,ya⟩,zn⟩
  exact (inj.ne (show 160 ≠ 640 by decide)) ((of_decide_eq_true yes).unique h2 h8)
end
end Second
-- AUDIT
#print axioms Second.grid
#print axioms Second.two_tests
