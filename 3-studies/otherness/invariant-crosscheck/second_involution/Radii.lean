import Contact

namespace Second
open Obelisk.One PortPairs PortChoice Anonymous Blind Classical Universal Forcing.Progression
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

/-- One indexed chain furnishes both rational subdivisions and a path of length three. -/
theorem scales (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : ℕ) (pos : 0 < n) :
    ∃ u : ℕ → P, Function.Injective u ∧ u 0 = b ∧ u n = c ∧ (∀ i, a ≠ u i) ∧
      (∀ i j, s H a (u (i+j)) (u i) = u (i+j+j)) ∧
      ∀ i j t : ℕ, 0 < i → 0 < j → 0 < t → j*i = t*t →
        s H (u t) (s H a b (u t)) (u i) = u j := by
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
  · intro i j t pi pj pt prod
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
    have e := congrArg f s'
    change f (s (Obelisk.One.transfer f H) (v t) (s (Obelisk.One.transfer f H) none (some 0) (v t)) (v i)) = _ at e
    rw [transfer_s,transfer_s] at e
    exact e

variable {V : Type}
def second (G : Blind.Graph V) (x v : V) := ¬ cell G x v ∧ ∃ w, G x w ∧ G w v
def locks (G : Blind.Graph V) (x y : V) :=
  ∃ u v w, second G x u ∧ second G x v ∧ second G x w ∧
    G y u ∧ G y v ∧ G y w ∧ ∀ z, G z u → G z v → G z w → z = y

theorem locks_contact (h : Axiom H) (m : Room P) (x y : Act H) (xy : Blind.one x y) :
    locks OrderFree x y := by
  obtain ⟨a,xa,ya,ne⟩ := stationary h x y xy
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact ne rfl
  obtain ⟨u,inj,e0,e65,out,step,mul⟩ := scales h ab ac bc 65 (by decide)
  have spoke (i j t : ℕ) (lo : 0 < i) (hi : i < 65) (sum : i+j=130)
      (pt : 0 < t) (prod : j*i=t*t) :
      ∃ w, second OrderFree (pair H ab) w ∧ OrderFree (pair H ac) w ∧
        ∀ z, OrderFree z w → z.val (u i) = (pair H ac).val (u i) := by
    have ij := inj.ne (show i ≠ j by omega)
    have bt : b ≠ u t := e0 ▸ inj.ne (show 0 ≠ t by omega)
    have v : u t ≠ s H a b (u t) := Ne.symm (h.fourth a b _ ab (out _) bt).2.2.1
    have hit : (pair H ac).val (u i) = u j := by
      have q := step i (65-i)
      rw [show i+(65-i)=65 by omega,show 65+(65-i)=j by omega,e65] at q
      exact q
    have adj := (switch h m _ ij).mpr hit
    refine ⟨pair H ij,⟨?_,pair H v,(switch h m _ v).mpr rfl,
      (switch h m _ ij).mpr (mul i j t lo (by omega) pt prod)⟩,
      adj,fun z zw => ((switch h m _ ij).mp zw).trans hit.symm⟩
    intro link
    exact disjoint_cell h m _ _ (show cell OrderFree (pair H ij) (pair H ab) from
      link.imp Eq.symm (PortChoice.reverse _ _).mp) _ (.inr ((PortChoice.reverse _ _).mp adj)) xy
  obtain ⟨p,sp,yp,hp⟩ := spoke 5 125 25 (by decide) (by decide) rfl (by decide) rfl
  obtain ⟨q,sq,yq,hq⟩ := spoke 9 121 33 (by decide) (by decide) rfl (by decide) rfl
  obtain ⟨r,sr,yr,hr⟩ := spoke 13 117 39 (by decide) (by decide) rfl (by decide) rfl
  refine ⟨p,q,r,sp,sq,sr,yp,yq,yr,?_⟩
  intro z zp zq zr
  have d := inj.ne (show 5 ≠ 13 by decide)
  let L := ((axiom_iff H).mp h).exchange m
  have mid : s H (u 5) (u 13) (u 9) = a := by
    have e : L.s a (u 9) (u 5) = u 13 := step 5 4
    have f := L.reciprocal (out 9) d e
    exact (congrArg (L.s (u 5) (u 13)) f.symm).trans (L.twice _ _ _)
  have hit := agree_closed h z (pair H ac) (hp z zp) (hr z zr) (hq z zq)
  rw [mid,ya] at hit
  by_contra zn
  have yes := (shared h m z (pair H ac)).mpr ⟨⟨a,hit,ya⟩,zn⟩
  exact d ((of_decide_eq_true yes).unique (hp z zp) (hr z zr))
end
end Second
-- AUDIT
#print axioms Second.scales
#print axioms Second.locks_contact
