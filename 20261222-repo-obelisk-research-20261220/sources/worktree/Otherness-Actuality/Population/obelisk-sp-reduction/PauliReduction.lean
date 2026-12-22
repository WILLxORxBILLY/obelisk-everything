import SpReduction
set_option autoImplicit false
namespace PauliWord
open Obelisk.BinarySign Signed
variable {n : ℕ}

/-- Arbitrary Pauli postcorrection after the two chosen Clifford turns.
It acts on signed observables, so multiplying the operator by a scalar has no effect. -/
def act (a r d w : Word n) : Word n :=
  let y := cliff a (cliff r w)
  bump (phase (skew y d)) y

theorem postPauli (d w u : Word n) (inv : d.mul u = Iw n) :
    (d.mul w).mul u = bump (phase (skew w d)) w := by
  rw [commuteSign d w,bump_left,grouping,inv,unitR,skew_swap d w]

theorem cliffBump (x w : Word n) (p : Fin 4) :
    cliff x (bump p w) = bump p (cliff x w) := by
  unfold cliff
  rw [show skew (bump p w) x = skew w x from rfl,bump_left]
  split
  · rw [bump_bump,bump_bump,add_comm p]
  · rfl

theorem actBump (a r d w : Word n) (p : Fin 4) :
    act a r d (bump p w) = bump p (act a r d w) := by
  unfold act
  simp only [cliffBump]
  have h (t : Word n) : skew (bump p t) d = skew t d := rfl
  rw [h,bump_bump,bump_bump,add_comm p]

theorem squareTest (a r d w : Word n) (ha : axis a)
    (ar : skew r a = false) (wr : skew w r = false) (wa : skew w a = true) :
    act a r d (act a r d w) = w ↔ skew a d = true := by
  let k := phase (skew (cliff a (cliff r w)) d)
  change act a r d (bump k (cliff a (cliff r w))) = w ↔ _
  rw [actBump]
  unfold act k
  simp only [(involutionDefect a r w ha ar wr wa).1]
  rw [show skew (bump 2 w) d = skew w d from rfl,silent a r w wr,
    cliff_pair,wa,Bool.true_and,bump_bump,bump_bump]
  cases skew w d <;> cases skew a d <;>
    simp only [Bool.false_xor,Bool.true_xor,Bool.not_true,Bool.not_false,phase,
      Bool.false_eq_true,ite_false,ite_true]
  all_goals first | exact iff_of_false (phase_ne w) (by decide) | exact iff_of_true (bump_zero w) trivial

theorem commuteTest (a b r d f w : Word n) (wa : skew w a = false)
    (wr : skew w r = false) (wb : skew w b = true)
    (ba : skew b a = false) (br : skew b r = false) :
    act a r d (act b r f w) = act b r f (act a r d w) ↔ skew b d = false := by
  have quiet (v : Word n) (h : skew v a = false) (g : skew v r = false) :
      cliff a (cliff r v) = v := by rw [silent a r v g]; simp [cliff,h]
  have ea : skew (cliff b w) a = false := by rw [cliff_pair,ba,wa]; simp
  have er : skew (cliff b w) r = false := by rw [cliff_pair,br,wr]; simp
  have l : act b r f w = bump (phase (skew (cliff b w) f)) (cliff b w) := by
    simp only [act,silent b r w wr]
  have m : act a r d w = bump (phase (skew w d)) w := by
    simp only [act,quiet w wa wr]
  rw [l,m,actBump,actBump,l]
  simp only [act,quiet (cliff b w) ea er]
  have inj (x : Word n) (p q : Fin 4) : bump p x = bump q x ↔ p = q := by
    constructor
    · intro h
      exact add_left_cancel (show x.p + p = x.p + q from congrArg SignedWord.p h)
    exact fun h => congrArg (fun t => bump t x) h
  rw [bump_bump,bump_bump,cliff_pair b w d,wb,Bool.true_and,inj]
  cases skew w d <;> cases skew b d <;> cases skew (cliff b w) f <;> decide

def A := xword ![true,false,false,true]
def B := xword ![false,true,false,true]
def C := xword ![false,false,true,true]
def D := xword ![true,true,true,true]
def Z₁ := zword ![true,false,false,false]
def Z₂ := zword ![false,true,false,false]
def Z₃ := zword ![false,false,true,false]
def U (a d : Word 4) := act a radical d

theorem six (d : Word 4) :
    skew A d = (skew B d ^^ skew C d ^^ skew D d) := by
  have e : A = (B.mul C).mul D := by
    apply dataInj
    decide +kernel
  rw [e,skew_mul,skew_mul]

set_option maxRecDepth 10000 in
theorem impossible (p q s t : Word 4)
    (square : U A p (U A p Z₁) = Z₁)
    (ab : U A p (U B q Z₂) = U B q (U A p Z₂))
    (ac : U A p (U C s Z₃) = U C s (U A p Z₃))
    (ad : U A p (U D t Z₂) = U D t (U A p Z₂)) : False := by
  have aa : axis A := by unfold axis; apply dataInj; decide +kernel
  have one := (squareTest A radical p Z₁ aa (by decide) (by decide) (by decide)).mp square
  have hb := (commuteTest A B radical p q Z₂ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp ab
  have hc := (commuteTest A C radical p s Z₃ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp ac
  have hd := (commuteTest A D radical p t Z₂ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp ad
  rw [six,hb,hc,hd] at one
  contradiction

theorem noAssignment (d : Word 4 → Word 4) :
    ¬ ((Function.Involutive (U A (d A))) ∧
        Function.Commute (U A (d A)) (U B (d B)) ∧
        Function.Commute (U A (d A)) (U C (d C)) ∧
        Function.Commute (U A (d A)) (U D (d D))) := by
  rintro ⟨a,b,c,e⟩
  exact impossible _ _ _ _ (a Z₁) (b Z₂) (c Z₃) (e Z₂)
end PauliWord
set_option autoImplicit false
namespace PauliWord
open Obelisk.BinarySign Signed
variable {n : ℕ}
def gate (a r w : Word n) := cliff a (cliff r w)
def squareDelta (a r p w : Word n) : Bool :=
  (skew w a && !(skew a p)) ^^ (skew w r && !(skew r p))
def commDelta (a b r p q w : Word n) : Bool :=
  (skew w b && skew b p) ^^ (skew w a && skew a q) ^^
    (skew w r && (skew r p ^^ skew r q))

theorem bumpIff (u : Bool) (w : Word n) : bump (phase u) w = w ↔ u = false := by
  cases u
  · exact iff_of_true (bump_zero _) rfl
  exact iff_of_false (phase_ne _) (by decide)

theorem quietCliff (a b w : Word n) (h : skew a b = false) :
    cliff a (cliff b w) = cliff b (cliff a w) := by
  have ba : skew b a = false := (skew_swap _ _).trans h
  have e : a.mul b = b.mul a := by rw [commuteSign a b,h]; exact bump_zero _
  unfold cliff
  cases x : skew w a <;> cases y : skew w b <;>
    simp only [Bool.false_eq_true,ite_false,ite_true]
  · rw [x,y]; rfl
  · rw [show skew (bump 1 (w.mul b)) a = false from
      (skew_mul _ _ _).trans (by rw [x,ba]; rfl),y]; rfl
  · rw [show skew (bump 1 (w.mul a)) b = false from
      (skew_mul _ _ _).trans (by rw [y,h]; rfl),x]; rfl
  · rw [show skew (bump 1 (w.mul b)) a = true from
      (skew_mul _ _ _).trans (by rw [x,ba]; rfl),
      show skew (bump 1 (w.mul a)) b = true from
      (skew_mul _ _ _).trans (by rw [y,h]; rfl)]
    simp only [ite_true,bump_left,grouping,e]

theorem quietGate (a b r w : Word n)
    (ra : skew r a = false) (rb : skew r b = false) (ab : skew a b = false) :
    gate a r (gate b r w) = gate b r (gate a r w) := by
  unfold gate
  rw [quietCliff r b _ rb,quietCliff r a _ ra,quietCliff a b _ ab]

theorem gateSquare (a r w : Word n) (ha : axis a) (hr : axis r)
    (ra : skew r a = false) :
    gate a r (gate a r w) = bump (phase (skew w a ^^ skew w r)) w := by
  unfold gate
  rw [quietCliff r a _ ra,cliff_square _ _ hr,cliff_square _ _ ha]
  change bump (phase (skew w a)) (bump (phase (skew w r)) w) = _
  rw [bump_bump,phase_xor,add_comm]

theorem composition (a b r p q w : Word n) :
    act a r p (act b r q w) =
    bump (phase (skew (gate a r (gate b r w)) p ^^ skew (gate b r w) q))
      (gate a r (gate b r w)) := by
  change act a r p (bump (phase (skew (gate b r w) q)) (gate b r w)) = _
  rw [actBump,phase_xor]
  unfold act
  rw [bump_bump]
  rfl

theorem gatePair (a r w p : Word n) (ra : skew r a = false) :
    skew (gate a r w) p =
    ((skew w p ^^ (skew w a && skew a p)) ^^ (skew w r && skew r p)) := by
  unfold gate
  rw [exact_probe _ _ _ _ ra,cliff_pair]

theorem squareRule (a r p w : Word n) (ha : axis a) (hr : axis r)
    (ra : skew r a = false) :
    act a r p (act a r p w) = bump (phase (squareDelta a r p w)) w := by
  rw [composition,gateSquare a r w ha hr ra,gatePair a r w p ra]
  rw [show skew (bump (phase (skew w a ^^ skew w r)) w) p = skew w p from rfl,
    bump_bump,← phase_xor]
  congr 2
  exact (by decide +kernel : ∀ u v x y z : Bool,
    ((u ^^ v) ^^ (x ^^ ((x ^^ (u && y)) ^^ (v && z)))) = ((u && !y) ^^ (v && !z))) _ _ _ _ _

set_option maxHeartbeats 2000000 in
theorem commRule (a b r p q w : Word n)
    (ra : skew r a = false) (rb : skew r b = false) (ab : skew a b = false) :
    act a r p (act b r q w) = bump (phase (commDelta a b r p q w))
      (act b r q (act a r p w)) := by
  rw [composition,composition,quietGate a b r w ra rb ab,bump_bump,← phase_xor]
  have k (x : Word n) : skew (gate b r (gate a r w)) x =
      ((skew (gate b r w) x ^^ (skew w a && skew a x)) ^^ (skew w r && skew r x)) := by
    rw [← quietGate a b r w ra rb ab,gatePair a _ _ _ ra,gatePair b r w a rb,
      gatePair b r w r rb]
    simp [ra,skew_swap b a,ab,skew_swap b r,rb,skew_self]
  have l : skew (gate b r (gate a r w)) q =
      ((skew (gate a r w) q ^^ (skew w b && skew b q)) ^^ (skew w r && skew r q)) := by
    rw [gatePair b _ _ _ rb,gatePair a r w b ra,gatePair a r w r ra]
    simp [rb,ab,skew_swap a r,ra,skew_self]
  rw [k p,l,gatePair b r w p rb,gatePair a r w q ra,gatePair b r w q rb,gatePair a r w p ra]
  congr 2
  have diff : (skew w r && (skew r p ^^ skew r q)) =
      ((skew w r && skew r p) ^^ (skew w r && skew r q)) :=
    (by decide : ∀ a b c : Bool, (a && (b ^^ c)) = ((a && b) ^^ (a && c))) _ _ _
  unfold commDelta
  rw [diff]
  exact (by decide +kernel : ∀ x y i j g h k l : Bool,
    ((((x ^^ i ^^ k) ^^ g) ^^ k) ^^ (y ^^ h ^^ l)) =
    (((((y ^^ j ^^ l) ^^ h) ^^ l) ^^ (x ^^ g ^^ k)) ^^ (i ^^ j ^^ (k ^^ l)))) _ _ _ _ _ _ _ _

theorem squareIff (a r p : Word n) (ha : axis a) (hr : axis r)
    (ra : skew r a = false) :
    Function.Involutive (act a r p) ↔ ∀ w, squareDelta a r p w = false := by
  unfold Function.Involutive
  exact forall_congr' fun w => by rw [squareRule _ _ _ _ ha hr ra,bumpIff]

theorem commuteIff (a b r p q : Word n)
    (ra : skew r a = false) (rb : skew r b = false) (ab : skew a b = false) :
    Function.Commute (act a r p) (act b r q) ↔ ∀ w, commDelta a b r p q w = false := by
  change (∀ w, act a r p (act b r q w) = act b r q (act a r p w)) ↔ _
  exact forall_congr' fun w => by rw [commRule _ _ _ _ _ _ ra rb ab,bumpIff]

end PauliWord
set_option autoImplicit false
namespace PauliWord
open Obelisk.BinarySign Signed

def P₀ := zword ![false,false,false,false]
def P₉ := zword ![true,false,false,true]
def P₁₀ := zword ![false,true,false,true]
def P₁₁ := zword ![true,true,false,true]
def P₁₂ := zword ![false,false,true,true]
def P₁₄ := zword ![false,true,true,true]
def residual := xword ![true,true,false,false]
def Sq (x p : Word 4) := Function.Involutive (U x p)
def Cm (x y p q : Word 4) := Function.Commute (U x p) (U y q)

theorem sqPass (x p : Word 4)
    (h : data (x.mul x) = data (Iw 4) ∧ skew radical x = false ∧
      skew x p = true ∧ skew radical p = true) : Sq x p := by
  obtain ⟨a,b,c,d⟩ := h
  have r : axis radical := by unfold axis; apply dataInj; decide +kernel
  apply (squareIff x radical p (dataInj a) r b).mpr
  intro w
  simp [squareDelta,c,d]

theorem commutePass (x y p q : Word 4)
    (h : skew radical x = false ∧ skew radical y = false ∧ skew x y = false ∧
      skew y p = false ∧ skew x q = false ∧ skew radical p = skew radical q) :
    Cm x y p q := by
  obtain ⟨a,b,c,d,e,f⟩ := h
  apply (commuteIff x y radical p q a b c).mpr
  intro w
  simp [commDelta,d,e,f]

theorem deletion0 : Cm A B P₀ P₀ ∧ Cm A C P₀ P₀ ∧ Cm A D P₀ P₀ :=
  ⟨commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide),
   commutePass _ _ _ _ (by decide)⟩
theorem deletion1 : Sq A P₁₂ ∧ Cm A C P₁₂ P₉ ∧ Cm A D P₁₂ P₉ :=
  ⟨sqPass _ _ (by decide),commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide)⟩
theorem deletion2 : Sq A P₁₀ ∧ Cm A B P₁₀ P₉ ∧ Cm A D P₁₀ P₉ :=
  ⟨sqPass _ _ (by decide),commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide)⟩
theorem deletion3 : Sq A P₁₄ ∧ Cm A B P₁₄ P₉ ∧ Cm A C P₁₄ P₉ :=
  ⟨sqPass _ _ (by decide),commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide)⟩

def XXII (x y p : Word 4) := ∀ w, U x p (U y p w) =
  bump (phase (skew w residual)) (U y p (U x p w))

theorem defectTest (x y p : Word 4)
    (h : skew radical x = false ∧ skew radical y = false ∧ skew x y = false ∧
      skew y p = true ∧ skew x p = true ∧ data (y.mul x) = data residual) :
    XXII x y p ∧ ¬ Cm x y p p := by
  obtain ⟨a,b,c,d,e,f⟩ := h
  have law : XXII x y p := by
    intro w
    have k : skew w residual = (skew w y ^^ skew w x) := by
      rw [← dataInj f,skew_swap w,skew_mul,skew_swap y w,skew_swap x w]
    rw [show U x p (U y p w) = _ from commRule x y radical p p w a b c,k]
    simp [commDelta,d,e,U]
  refine ⟨law,?_⟩
  intro cm
  have t := (law Z₁).symm.trans (cm Z₁)
  exact phase_ne _ t

theorem optimalWords :
    Sq A P₁₂ ∧ Sq B P₁₂ ∧ Sq C P₁₁ ∧ Sq D P₁₁ ∧
    Cm A C P₁₂ P₁₁ ∧ Cm A D P₁₂ P₁₁ ∧ Cm B C P₁₂ P₁₁ ∧ Cm B D P₁₂ P₁₁ ∧
    (XXII A B P₁₂ ∧ ¬ Cm A B P₁₂ P₁₂) ∧ (XXII C D P₁₁ ∧ ¬ Cm C D P₁₁ P₁₁) :=
  ⟨sqPass _ _ (by decide),sqPass _ _ (by decide),sqPass _ _ (by decide),sqPass _ _ (by decide),
    commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide),
    commutePass _ _ _ _ (by decide),commutePass _ _ _ _ (by decide),
    defectTest _ _ _ (by decide),defectTest _ _ _ (by decide)⟩

end PauliWord
set_option autoImplicit false
noncomputable section
namespace PxCost
open PauliWord Obelisk.BinarySign Signed
abbrev W := Word 4
def fail (p : Prop) : ℕ := by classical exact if p then 0 else 1
theorem pos {p q s t : Prop} (h : p → q → s → t → False) :
    1 ≤ fail p + fail q + fail s + fail t := by
  classical
  unfold fail
  split_ifs <;> first | decide | solve_by_elim
theorem paid (p : Prop) : fail p ≥ 0 := Nat.zero_le _

theorem badB (p q s t : W)
    (b : Function.Involutive (U B q)) (ba : Function.Commute (U A p) (U B q))
    (bc : Function.Commute (U B q) (U C s)) (bd : Function.Commute (U B q) (U D t)) : False := by
  have bb : axis B := by unfold axis; apply dataInj; decide +kernel
  have h := (squareTest B radical q Z₂ bb (by decide) (by decide) (by decide)).mp (b _)
  have u := (commuteTest B A radical q p Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (ba _).symm
  have v := (commuteTest B C radical q s Z₃ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (bc _)
  have w := (commuteTest B D radical q t Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (bd _)
  have k := six q
  rw [h,u,v,w] at k
  contradiction

theorem badC (p q s t : W)
    (c : Function.Involutive (U C s)) (ca : Function.Commute (U A p) (U C s))
    (cb : Function.Commute (U B q) (U C s)) (cd : Function.Commute (U C s) (U D t)) : False := by
  have cc : axis C := by unfold axis; apply dataInj; decide +kernel
  have h := (squareTest C radical s Z₃ cc (by decide) (by decide) (by decide)).mp (c _)
  have u := (commuteTest C A radical s p Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (ca _).symm
  have v := (commuteTest C B radical s q Z₂ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (cb _).symm
  have w := (commuteTest C D radical s t Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (cd _)
  have k := six s
  rw [h,u,v,w] at k
  contradiction

def cost (p q s t : W) :=
  fail (Function.Involutive (U A p)) + fail (Function.Involutive (U B q)) +
  fail (Function.Involutive (U C s)) + fail (Function.Involutive (U D t)) +
  fail (Function.Commute (U A p) (U B q)) + fail (Function.Commute (U A p) (U C s)) +
  fail (Function.Commute (U A p) (U D t)) + fail (Function.Commute (U B q) (U C s)) +
  fail (Function.Commute (U B q) (U D t)) + fail (Function.Commute (U C s) (U D t))

theorem lower (p q s t : W) : 2 ≤ cost p q s t := by
  have b := pos (badB p q s t)
  have c := pos (badC p q s t)
  have a : 1 ≤ fail (Function.Involutive (U A p)) + fail (Function.Commute (U A p) (U B q)) +
      fail (Function.Commute (U A p) (U C s)) + fail (Function.Commute (U A p) (U D t)) :=
    pos fun aa ab ac ad => impossible p q s t (aa Z₁) (ab Z₂) (ac Z₃) (ad Z₂)
  unfold cost
  omega

def residual := xword ![true,true,false,false]
def read (b : Bool) (w : W) := if b then skew w residual else false

theorem collision :
    ¬ Signed.Rec (fun b => fun w : {w : W // skew w residual = false} => read b w.val) := by
  rw [Signed.Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : true ≠ false) (h true false (funext fun w => w.property))

theorem repair {Y : Type} (f : Bool → Y) : Signed.Rec f ↔ f true ≠ f false := by
  rw [Signed.Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => (by decide : true ≠ false) (h _ _ e)
  intro h i j e
  cases i <;> cases j <;> first | rfl | exact (h e).elim | exact (h e.symm).elim

theorem sufficient : Signed.Rec (fun b => read b Z₁) :=
  (repair _).mpr (by decide +kernel)
end PxCost
end
set_option autoImplicit false
noncomputable section
namespace PxCost
open PauliWord Obelisk.BinarySign Signed
theorem good {p : Prop} (h : p) : fail p = 0 := by simp [fail,h]
theorem bad {p : Prop} (h : ¬p) : fail p = 1 := by simp [fail,h]
theorem optimum : cost P₁₂ P₁₂ P₁₁ P₁₁ = 2 := by
  obtain ⟨a,b,c,d,ac,ad,bc,bd,⟨_,ab⟩,⟨_,cd⟩⟩ := optimalWords
  unfold Sq at a b c d
  unfold Cm at ac ad bc bd ab cd
  unfold cost
  rw [good a,good b,good c,good d,good ac,good ad,good bc,good bd,bad ab,bad cd]
theorem minimum :
    (∀ p q s t, 2 ≤ cost p q s t) ∧ ∃ p q s t, cost p q s t = 2 :=
  ⟨lower,_,_,_,_,optimum⟩
end PxCost
end
set_option autoImplicit false
noncomputable section
namespace Px
open Otherness.Return Twisted Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- In projective Pauli coordinates u stores the correction after the gate. -/
def sq (x : V) (u : E) :=
  (1+D.Ω u (D.sec x)) • D.sec x + (1+D.Ω u D.r) • D.r

def cm (x y : V) (u v : E) :=
  D.Ω u (D.sec y) • D.sec y + D.Ω v (D.sec x) • D.sec x +
    (D.Ω u D.r + D.Ω v D.r) • D.r

theorem lin (x : V) (u : E) :
    D.L x u = u + D.Ω u (D.sec x) • D.sec x + D.Ω u D.r • D.r := by
  unfold Model.L Model.raw Model.Z
  rw [mul_apply_eq_comp,T_apply,T_apply,map_add,LinearMap.add_apply,map_smul,
    LinearMap.smul_apply,symm D.altE D.r (D.sec x),D.sec_r,smul_zero,add_zero,add_right_comm]

theorem squareDefect (x : V) (u : E) :
    u + D.L x u + (D.sec x + D.r) = sq D x u := by
  rw [lin,← add_assoc u,← add_assoc u,double,zero_add]
  unfold sq
  rw [add_smul,add_smul,one_smul,one_smul]
  ac_rfl

theorem commDefect (x y : V) (u v : E) :
    u + D.L x v + (v + D.L y u) = cm D x y u v := by
  rw [lin,lin]
  unfold cm
  rw [add_smul]
  have h : u + (v + D.Ω v (D.sec x) • D.sec x + D.Ω v D.r • D.r) +
      (v + (u + D.Ω u (D.sec y) • D.sec y + D.Ω u D.r • D.r)) =
      (u+u)+(v+v)+(D.Ω u (D.sec y) • D.sec y + D.Ω v (D.sec x) • D.sec x +
      (D.Ω u D.r • D.r + D.Ω v D.r • D.r)) := by ac_rfl
  rw [h,double,double,zero_add,zero_add]

def central (z : E) := z = 0 ∨ z = D.r

theorem zeroRead (z : E) (h : central D z) (w : V) : D.Ω z (D.sec w) = 0 := by
  rcases h with rfl|rfl
  · simp
  exact (symm D.altE _ _).trans (D.sec_r w)

theorem sqRead (x : V) (nx : x ≠ 0) (u : E)
    (k : central D (sq D x u)) : D.Ω u (D.sec x) = 1 := by
  obtain ⟨w,p⟩ := D.partner x nx
  have a := zeroRead D _ k w
  rw [sq,map_add,LinearMap.add_apply,map_smul,map_smul,LinearMap.smul_apply,
    LinearMap.smul_apply,D.sec_pair,p,symm D.altE D.r,D.sec_r,smul_zero,add_zero,
    smul_eq_mul,mul_one] at a
  exact (sum_zero.mp a).symm

theorem cmRead (x y : V) (ny : y ≠ 0) (n : x+y ≠ 0) (u v : E)
    (k : central D (cm D x y u v)) : D.Ω u (D.sec y) = 0 := by
  have a (w : V) := zeroRead D _ k w
  simp only [cm,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,D.sec_pair,
    symm D.altE D.r (D.sec _),D.sec_r,mul_zero,add_zero,smul_eq_mul] at a
  rcases binary (D.Ω u (D.sec y)) with p|p
  · exact p
  exfalso
  rcases binary (D.Ω v (D.sec x)) with q|q
  · apply ny
    exact D.nd y (fun w => by simpa only [p,q,one_mul,zero_mul,add_zero] using a w)
  apply n
  apply D.nd
  intro w
  rw [map_add,LinearMap.add_apply,add_comm]
  simpa only [p,q,one_mul] using a w

theorem flatSum (x y z : V) (xy : D.B x y = 0) (xz : D.B x z = 0) (yz : D.B y z = 0) :
    D.sec (x+y+z) = D.sec x + D.sec y + D.sec z := by
  rw [D.sec_add,D.sec_add,map_add,LinearMap.add_apply,xy,xz,yz,zero_add,add_zero,one_smul]
  rw [add_right_comm _ D.r,add_assoc _ D.r,double,add_zero]

/-- Even quotienting by the binary central line cannot remove this obstruction. -/
theorem star (x y z : V) (xy : D.B x y = 0) (xz : D.B x z = 0) (yz : D.B y z = 0)
    (nx : x ≠ 0) (ny : y ≠ 0) (nz : z ≠ 0)
    (nxy : x+y ≠ 0) (nxz : x+z ≠ 0) (nyz : y+z ≠ 0) (nxyz : x+y+z ≠ 0)
    (u v w t : E) :
    ¬ (central D (sq D x u) ∧ central D (cm D x y u v) ∧
      central D (cm D x z u w) ∧ central D (cm D x (x+y+z) u t)) := by
  rintro ⟨a,b,c,d⟩
  have p : x+(x+y+z) ≠ 0 := by rwa [← add_assoc,← add_assoc,double,zero_add]
  have bad := cmRead D x _ nxyz p u t d
  rw [flatSum D x y z xy xz yz,map_add,map_add,sqRead D _ nx _ a,
    cmRead D _ _ ny nxy _ _ b,cmRead D _ _ nz nxz _ _ c,add_zero,add_zero] at bad
  exact one_ne_zero bad

theorem allSilent (x y z : V) (xy : D.B x y = 0) (xz : D.B x z = 0) :
    D.B x (x+y+z) = 0 := by rw [map_add,map_add,D.alt.self_eq_zero,xy,xz,zero_add,zero_add]

def localOK (d : V → E) (K : Submodule F E) : Prop :=
  (∀ x : V, x ≠ 0 → sq D x (d x) ∈ K) ∧
  ∀ x y : V, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → D.B x y = 0 → cm D x y (d x) (d y) ∈ K

theorem sqInside (x : V) (u : E) : D.Ω (sq D x u) D.r = 0 := by
  simp [sq,LinearMap.add_apply,LinearMap.smul_apply,D.sec_r,D.altE.self_eq_zero]

theorem cmInside (x y : V) (u v : E) : D.Ω (cm D x y u v) D.r = 0 := by
  simp [cm,LinearMap.add_apply,LinearMap.smul_apply,D.sec_r,D.altE.self_eq_zero]

variable [FiniteDimensional F V]
theorem escapeLine (dim : 6 ≤ finrank F V) (d : V → E) (K : Submodule F E)
    (h : localOK D d K) :
    ∃ w ∈ K, D.Ω w D.r = 0 ∧ w ≠ 0 ∧ w ≠ D.r := by
  obtain ⟨x,y,z,xy,xz,yz,nx,ny,nxy,nz,nxz,nyz,nt⟩ := SP.triple D.B D.alt dim
  by_contra bad
  have small (w : E) (k : w ∈ K) (s : D.Ω w D.r = 0) : central D w := by
    by_cases a : w = 0
    · exact .inl a
    exact .inr (Classical.byContradiction (fun b => bad ⟨w,k,s,a,b⟩))
  have ne : x+(x+y+z) ≠ 0 := by rwa [← add_assoc,← add_assoc,double,zero_add]
  exact star D x y z xy xz yz nx ny nz nxy nxz nyz nt _ _ _ _
    ⟨small _ (h.1 x nx) (sqInside D _ _),small _ (h.2 x y nx ny nxy xy) (cmInside D _ _ _ _),
    small _ (h.2 x z nx nz nxz xz) (cmInside D _ _ _ _),
    small _ (h.2 x _ nx nt ne (allSilent D x y z xy xz)) (cmInside D _ _ _ _)⟩
end Px
end
set_option autoImplicit false
noncomputable section
namespace PxKernel
open Twisted Otherness.Return Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

def perp := (D.Ω.flip D.r).ker

theorem decompose (z : E) (h : D.Ω z D.r = 0) :
    ∃ x : V, ∃ s : F, z = D.j x + s • D.r := by
  obtain ⟨x,s,t,rfl⟩ := D.span z
  simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
    D.jr,D.altE.self_eq_zero,D.er,mul_zero,mul_one,zero_add] at h
  subst t
  exact ⟨x,s,by rw [zero_smul,add_zero]⟩

theorem perp_dim [FiniteDimensional F V] :
    finrank F (perp D) = finrank F V + 1 := by
  let f : (V × F) →ₗ[F] E := D.j.coprod (LinearMap.toSpanSingleton F E D.r)
  have mg (p : V × F) : f p ∈ perp D := by
    change D.Ω (D.j p.1 + p.2 • D.r) D.r = 0
    simp [LinearMap.add_apply,LinearMap.smul_apply,D.jr,D.altE.self_eq_zero]
  let g := f.codRestrict (perp D) mg
  have inj : Function.Injective g := by
    apply LinearMap.ker_eq_bot.mp
    rw [eq_bot_iff]
    rintro ⟨x,s⟩ h
    have e : D.j x + s • D.r = 0 := congrArg Subtype.val (LinearMap.mem_ker.mp h)
    have k : x = 0 := by
      apply D.nd
      intro y
      have p := congrArg (fun z => D.Ω z (D.j y)) e
      simpa [LinearMap.add_apply,LinearMap.smul_apply,D.jj,symm D.altE D.r (D.j y),D.jr] using p
    subst x
    have v := congrArg (fun z => D.Ω z D.e) e
    simp [LinearMap.smul_apply,symm D.altE D.r D.e,D.er] at v
    subst s
    exact Submodule.zero_mem _
  have sur : Function.Surjective g := by
    rintro ⟨z,h⟩
    obtain ⟨x,s,eq⟩ := decompose D z h
    exact ⟨(x,s),Subtype.ext eq.symm⟩
  rw [← (LinearEquiv.ofBijective g ⟨inj,sur⟩).finrank_eq,finrank_prod,finrank_self]

theorem invariant [FiniteDimensional F V] (dim : 6 ≤ finrank F V) (K : Submodule F E)
    (stable : ∀ x : V, x ≠ 0 → ∀ w ∈ K, D.L x w ∈ K)
    (witness : ∃ z ∈ K, D.Ω z D.r = 0 ∧ z ≠ 0 ∧ z ≠ D.r) :
    ∀ w : E, D.Ω w D.r = 0 → w ∈ K := by
  obtain ⟨z,hz,h,nz,nr⟩ := witness
  obtain ⟨x,s,eq⟩ := decompose D z h
  have nx : x ≠ 0 := by
    intro ex
    rw [ex,map_zero,zero_add] at eq
    rcases binary s with u|u
    · exact nz (by rw [eq,u,zero_smul])
    · exact nr (by rw [eq,u,one_smul])
  obtain ⟨y,p⟩ := D.partner x nx
  have ny := (edge_nonzero D.alt p).2.1
  have pos : D.Ω z (D.sec y) = 1 := by
    rw [eq,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
      symm D.altE D.r (D.sec y),D.sec_r,smul_zero,add_zero]
    simp [Model.sec,D.jj,D.jr,p]
  have ky : D.sec y ∈ K := by
    have u := stable y ny z hz
    rw [Model.L,mul_apply_eq_comp,show D.Z z = z from miss h,
      show D.raw y z = z + D.sec y from hit pos] at u
    simpa only [add_sub_cancel_left] using K.sub_mem u hz
  apply D.spanPopulation dim K
  intro a na
  obtain ⟨g,rfl⟩ := D.transitive y a ny na
  refine SP.genSp D.B D.alt (symm D.alt) D.nd (fun t => D.sec (t y) ∈ K)
    ky ?_ g.val g.property
  intro f t v nv ht ih
  have et : t = D.base v := LinearEquiv.ext ht
  rw [et,mul_apply_eq_comp,← (D.LCover v).act]
  exact stable _ nv _ ih


def phase2 (b : F) : ZMod 4 := if b = 0 then 0 else 2

theorem upper [FiniteDimensional F E] (f : E → ZMod 4)
    (add : ∀ x y, f (x+y) = f x + f y) (fix : f D.r = 0) :
    ∃ z ∈ perp D, ∀ x, f x = phase2 (D.Ω z x) := by
  have zero : f 0 = 0 := by
    have t := add 0 0
    rw [zero_add] at t
    exact add_eq_left.mp t.symm
  have two (x : E) : f x + f x = 0 := by rw [← add,double,zero]
  let bit : ZMod 4 → F := fun a => if a = 0 then 0 else 1
  have eq (x : E) : f x = phase2 (bit (f x)) := by
    exact (by decide +kernel : ∀ a : ZMod 4, a+a = 0 →
      a = phase2 (if a = 0 then 0 else 1)) (f x) (two x)
  let l : E →ₗ[F] F :=
    { toFun := fun x => bit (f x)
      map_add' := by
        intro x y
        rw [add]
        exact (by decide +kernel : ∀ a b : ZMod 4, a+a = 0 → b+b = 0 →
          (if a+b = 0 then (0:F) else 1) = (if a = 0 then 0 else 1) +
            (if b = 0 then 0 else 1)) (f x) (f y) (two x) (two y)
      map_smul' := by
        intro c x
        rcases binary c with rfl|rfl <;> simp [zero,bit] }
  have nd : D.Ω.Nondegenerate :=
    ⟨D.ndE,fun x h => D.ndE x (fun y => (symm D.altE x y).trans (h y))⟩
  obtain ⟨z,hz⟩ := (D.Ω.toDual nd).surjective l
  have k (x : E) : D.Ω z x = bit (f x) := by
    change D.Ω.toDual nd z x = l x
    rw [hz]
  refine ⟨z,?_,fun x => by rw [k]; exact eq x⟩
  change D.Ω z D.r = 0
  rw [k,fix]
  simp [bit]

end PxKernel
end
set_option autoImplicit false
noncomputable section
namespace PxGroup
open Twisted Otherness.Return Px Module
variable {V E H : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E] [Group H]
variable (D : Model V E) (P : E → H) (U : V → H) (d : V → E)

/-- H already identifies scalar phases. These three laws of the uncorrected gates
and the Pauli product are the only ambient group hypotheses. -/
structure Laws : Prop where
  pauli : ∀ a b : E, P (a+b) = P a * P b
  norm : ∀ x : V, x ≠ 0 → ∀ a : E, U x * P a = P (D.L x a) * U x
  square : ∀ x : V, x ≠ 0 → U x * U x = P (D.sec x + D.r)
  silent : ∀ x y : V, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → D.B x y = 0 → U x * U y = U y * U x

def corrected (x : V) : H := P (d x) * U x

theorem product (h : Laws D P U) (x y : V) (nx : x ≠ 0) :
    corrected P U d x * corrected P U d y =
      P (d x + D.L x (d y)) * (U x * U y) := by
  unfold corrected
  rw [← mul_assoc, mul_assoc (P (d x)) (U x),h.norm _ nx,h.pauli]
  simp only [mul_assoc]

theorem square (h : Laws D P U) (x : V) (nx : x ≠ 0) :
    corrected P U d x * corrected P U d x = P (sq D x (d x)) := by
  rw [product D P U d h x x nx,h.square x nx,← h.pauli,squareDefect]

theorem commute (h : Laws D P U) (x y : V) (nx : x ≠ 0) (ny : y ≠ 0)
    (ne : x+y ≠ 0) (orth : D.B x y = 0) :
    corrected P U d x * corrected P U d y =
    P (cm D x y (d x) (d y)) * (corrected P U d y * corrected P U d x) := by
  rw [product D P U d h x y nx,product D P U d h y x ny,h.silent x y nx ny ne orth,
    ← mul_assoc (P (cm D x y (d x) (d y))),← h.pauli,← commDefect,
    add_assoc (d x + D.L x (d y)),double,add_zero]

def Satisfies : Prop :=
  (∀ x : V, x ≠ 0 → corrected P U d x * corrected P U d x = 1) ∧
  ∀ x y : V, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → D.B x y = 0 →
    corrected P U d x * corrected P U d y = corrected P U d y * corrected P U d x

theorem toLocal (h : Laws D P U) (K : Submodule F E) (ker : ∀ z, P z = 1 → z ∈ K)
    (a : Satisfies D P U d) : localOK D d K := by
  constructor
  · intro x nx
    exact ker _ ((square D P U d h x nx).symm.trans (a.1 x nx))
  intro x y nx ny ne orth
  have e := commute D P U d h x y nx ny ne orth
  rw [a.2 x y nx ny ne orth] at e
  exact ker _ (mul_right_cancel (e.symm.trans (one_mul _).symm))

theorem kernelZero (h : Laws D P U) : P 0 = 1 := by
  have e := h.pauli 0 0
  rw [zero_add] at e
  exact mul_right_cancel (e.symm.trans (one_mul _).symm)

def kernel (h : Laws D P U) : Submodule F E where
  carrier := {z | P z = 1}
  zero_mem' := kernelZero D P U h
  add_mem' := by
    intro a b ha hb
    exact (h.pauli a b).trans (by rw [show P a = 1 from ha,show P b = 1 from hb,one_mul])
  smul_mem' := by
    intro c a ha
    change P (c • a) = 1
    rcases binary c with e|e
    · rw [e,zero_smul,kernelZero D P U h]
    · rw [e,one_smul]; exact ha

theorem stable (h : Laws D P U) (x : V) (nx : x ≠ 0) (w : E) (hw : w ∈ kernel D P U h) :
    D.L x w ∈ kernel D P U h := by
  have e := h.norm x nx w
  rw [show P w = 1 from hw,mul_one] at e
  exact mul_right_cancel (e.symm.trans (one_mul _).symm)

theorem kernelIff (h : Laws D P U) :
    Satisfies D P U d ↔ localOK D d (kernel D P U h) := by
  refine ⟨toLocal D P U d h _ (fun _ e => e),?_⟩
  intro a
  constructor
  · intro x nx
    exact (square D P U d h x nx).trans (a.1 x nx)
  intro x y nx ny ne orth
  rw [commute D P U d h x y nx ny ne orth,show P (cm D x y (d x) (d y)) = 1 from
    a.2 x y nx ny ne orth,one_mul]

end PxGroup
end
set_option autoImplicit false
noncomputable section
namespace Px
open Otherness.Return Twisted Module PxKernel
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- K is a Pauli subspace accepted as undetectable under the relaxation.
It must remain undetectable after any generator. -/
def Stable (K : Submodule F E) := ∀ x : V, x ≠ 0 → ∀ z ∈ K, D.L x z ∈ K

theorem leastLocal [FiniteDimensional F V] (dim : 6 ≤ finrank F V)
    (d : V → E) (K : Submodule F E) (s : Stable D K) :
    localOK D d K ↔ perp D ≤ K := by
  constructor
  · intro h
    exact fun w p => invariant D dim K s (escapeLine D dim d K h) w p
  intro i
  exact ⟨fun x _ => i (show sq D x (d x) ∈ perp D from sqInside D x _),
    fun x y _ _ _ _ => i (show cm D x y (d x) (d y) ∈ perp D from cmInside D x y _ _)⟩

theorem stablePerp : Stable D (perp D) := by
  intro x _ w hw
  change D.Ω (D.L x w) D.r = 0
  rw [← (D.LCover x).fix,(D.LCover x).iso]
  exact hw

/-- k is a choice of ordered Weyl multiplication cocycle. -/
def Chart (k : Form E) := ∀ x y, k x y + k y x = D.Ω x y

theorem chartExists [FiniteDimensional F E] : ∃ k : Form E, Chart D k := by
  let b := finBasis F E
  let C : Form E := b.constr F fun i =>
    b.constr F fun j => if i < j then D.Ω (b i) (b j) else 0
  have pol : C + LinearMap.flip C = D.Ω := by
    apply b.ext
    intro i
    apply b.ext
    intro j
    simp only [C,LinearMap.add_apply,LinearMap.flip_apply,Basis.constr_basis]
    rcases lt_trichotomy i j with h|h|h
    · simp [h,not_lt_of_ge h.le]
    · subst j; simp [D.altE.self_eq_zero]
    · simp [h,not_lt_of_ge h.le,symm D.altE (b j) (b i)]
  exact ⟨C,fun x y => congrArg (fun k : Form E => k x y) pol⟩

abbrev P4 := ZMod 4
def phaseOf (p t s : F) : P4 :=
  if p = 0 then 0 else 1 + (if s = 0 then 0 else 1) + phase2 t

/-- Phase equation for an automorphism of the Weyl words
(x,p)(y,q) = (x+y, p+q+2 k(x,y)). -/
def Compatible (k : Form E) (G : Aut E) (f : E → P4) : Prop :=
  ∀ x y, f (x+y) = f x + f y + (phase2 (k (G x) (G y)) - phase2 (k x y))

def phaseTurn (k : Form E) (a y : E) := phaseOf (D.Ω y a) (k y a) (k a a)

theorem turnCompat (k : Form E) (h : Chart D k) (a : E) :
    Compatible k (T D.altE a) (phaseTurn D k a) := by
  intro x y
  simp only [phaseTurn,T_apply,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
    smul_eq_mul]
  have sw : k a y = D.Ω y a + k y a := by
    rw [← h,add_right_comm,double,zero_add]
  rw [sw]
  exact (by decide +kernel : ∀ p q t u s v : F,
    phaseOf (p+q) (t+u) s =
      phaseOf p t s + phaseOf q u s +
      (phase2 (v + p*(q+u) + q*(t+p*s)) - phase2 v))
      (D.Ω x a) (D.Ω y a) (k x a) (k y a) (k a a) (k x y)

theorem compatMul {k : Form E} {G H : Aut E} {f g : E → P4}
    (a : Compatible k G f) (b : Compatible k H g) :
    Compatible k (G*H) (fun x => f (H x) + g x) := by
  intro x y
  simp only [map_add,b x y,mul_apply_eq_comp]
  rw [a (H x) (H y),add_add_add_comm (f (H x) + f (H y)) _ (g x + g y),
    sub_add_sub_cancel,add_add_add_comm (f (H x)) (f (H y)) (g x)]

def basePhase (k : Form E) (x : V) (w : E) :=
  phaseTurn D k (D.sec x) (D.Z w) + phaseTurn D k D.r w

theorem baseCompatible (k : Form E) (h : Chart D k) (x : V) :
    Compatible k (D.L x) (basePhase D k x) :=
  compatMul (turnCompat D k h (D.sec x)) (turnCompat D k h D.r)

theorem fixesR (k : Form E) (x : V) : basePhase D k x D.r = 0 := by
  unfold basePhase
  rw [D.ZCover.fix]
  simp [phaseTurn,phaseOf,symm D.altE D.r (D.sec x),D.sec_r,D.altE.self_eq_zero]

def wordPhase (k : Form E) : List V → E → P4
  | [] => fun _ => 0
  | x::l => fun w => basePhase D k x ((l.map D.L).prod w) + wordPhase k l w

theorem wordCompat (k : Form E) (h : Chart D k) (l : List V) :
    Compatible k (l.map D.L).prod (wordPhase D k l) ∧ wordPhase D k l D.r = 0 ∧
      (l.map D.L).prod D.r = D.r := by
  induction l with
  | nil =>
    refine ⟨?_,rfl,rfl⟩
    intro x y
    change (0:P4) = 0 + 0 + (phase2 (k x y) - phase2 (k x y))
    simp
  | cons x l ih =>
    refine ⟨compatMul (baseCompatible D k h x) ih.1,?_,?_⟩
    · simp only [wordPhase,ih.2.2,fixesR,ih.2.1,add_zero]
    · rw [List.map_cons,List.prod_cons,mul_apply_eq_comp,ih.2.2,(D.LCover x).fix]

theorem underlying [FiniteDimensional F V] [FiniteDimensional F E] (l : List V) :
    (l.map D.L).prod = D.sectionHom (l.map D.τ).prod := by
  rw [map_list_prod,List.map_map,show D.sectionHom ∘ D.τ = D.L from funext D.onTurns]

/-- Two words with the same base action differ by conjugation with a Pauli
in r-perpendicular. This proves sufficiency for every relation at once. -/
theorem allRelations [FiniteDimensional F V] [FiniteDimensional F E]
    (k : Form E) (h : Chart D k) (l m : List V)
    (eq : (l.map D.τ).prod = (m.map D.τ).prod) :
    ∃ z ∈ perp D, ∀ x, wordPhase D k l x - wordPhase D k m x = phase2 (D.Ω z x) := by
  have e : (l.map D.L).prod = (m.map D.L).prod := by rw [underlying,underlying,eq]
  obtain ⟨a,b,_⟩ := wordCompat D k h l
  obtain ⟨c,d,_⟩ := wordCompat D k h m
  apply upper D (fun x => wordPhase D k l x - wordPhase D k m x)
  · intro x y
    rw [a,c,e,add_sub_add_right_eq_sub,add_sub_add_comm]
  · rw [b,d,sub_self]

end Px
end
set_option autoImplicit false
noncomputable section
namespace PxFinal
open Twisted Otherness.Return Px Module PxKernel PxGroup
variable {V E H : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E] [Group H]
variable (D : Model V E) [FiniteDimensional F V]
theorem exactKernel (dim : 6 ≤ finrank F V) (P : E → H) (U : V → H) (d : V → E)
    (h : Laws D P U) :
    Satisfies D P U d ↔ perp D ≤ kernel D P U h :=
  (kernelIff D P U d h).trans (leastLocal D dim d _ (PxGroup.stable D P U h))

theorem noSection (dim : 6 ≤ finrank F V) (P : E → H) (U : V → H) (d : V → E)
    (h : Laws D P U) (inj : Function.Injective P) : ¬ Satisfies D P U d := by
  intro good
  have hr : D.r ∈ perp D := D.altE.self_eq_zero _
  have p : P D.r = 1 := (exactKernel D dim P U d h).mp good hr
  have e := inj (p.trans (kernelZero D P U h).symm)
  have a := D.er
  rw [e,map_zero] at a
  exact zero_ne_one a

def Rec {Y : Type} (f : perp D → Y) :=
  ∃ g : {y // ∃ x, f x = y} → perp D, ∀ x, g ⟨f x,x,rfl⟩ = id x

omit [FiniteDimensional F V] in
theorem decoder {Y : Type} (f : perp D → Y) : Rec D f ↔ Function.Injective f := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ e,fun h _ _ e => h e⟩

theorem bits [FiniteDimensional F E] :
    (∃ f : perp D → Fin (finrank F V + 1) → F, Rec D f) ∧
    ∀ n : ℕ, ∀ f : perp D → Fin n → F, Rec D f → finrank F V + 1 ≤ n := by
  let e := (Module.finBasisOfFinrankEq F (perp D) (perp_dim D)).equivFun
  refine ⟨⟨e,(decoder D e).mpr e.injective⟩,?_⟩
  intro n f h
  have a := Fintype.card_le_of_injective (f ∘ e.symm) (((decoder D f).mp h).comp e.symm.injective)
  simp only [Fintype.card_fun,Fintype.card_fin,show Fintype.card F = 2 from ZMod.card 2] at a
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:ℕ))).mp a
end PxFinal
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PauliWord.postPauli
#print axioms PauliWord.cliffBump
#print axioms PauliWord.actBump
#print axioms PauliWord.squareTest
#print axioms PauliWord.commuteTest
#print axioms PauliWord.six
#print axioms PauliWord.impossible
#print axioms PauliWord.noAssignment
#print axioms PauliWord.bumpIff
#print axioms PauliWord.quietCliff
#print axioms PauliWord.quietGate
#print axioms PauliWord.gateSquare
#print axioms PauliWord.composition
#print axioms PauliWord.gatePair
#print axioms PauliWord.squareRule
#print axioms PauliWord.commRule
#print axioms PauliWord.squareIff
#print axioms PauliWord.commuteIff
#print axioms PauliWord.sqPass
#print axioms PauliWord.commutePass
#print axioms PauliWord.deletion0
#print axioms PauliWord.deletion1
#print axioms PauliWord.deletion2
#print axioms PauliWord.deletion3
#print axioms PauliWord.defectTest
#print axioms PauliWord.optimalWords
#print axioms PxCost.pos
#print axioms PxCost.paid
#print axioms PxCost.badB
#print axioms PxCost.badC
#print axioms PxCost.lower
#print axioms PxCost.collision
#print axioms PxCost.repair
#print axioms PxCost.sufficient
#print axioms PxCost.good
#print axioms PxCost.bad
#print axioms PxCost.optimum
#print axioms PxCost.minimum
#print axioms Px.lin
#print axioms Px.squareDefect
#print axioms Px.commDefect
#print axioms Px.zeroRead
#print axioms Px.sqRead
#print axioms Px.cmRead
#print axioms Px.flatSum
#print axioms Px.star
#print axioms Px.allSilent
#print axioms Px.sqInside
#print axioms Px.cmInside
#print axioms Px.escapeLine
#print axioms PxKernel.decompose
#print axioms PxKernel.perp_dim
#print axioms PxKernel.invariant
#print axioms PxKernel.upper
#print axioms PxGroup.product
#print axioms PxGroup.square
#print axioms PxGroup.commute
#print axioms PxGroup.toLocal
#print axioms PxGroup.kernelZero
#print axioms PxGroup.stable
#print axioms PxGroup.kernelIff
#print axioms Px.leastLocal
#print axioms Px.stablePerp
#print axioms Px.chartExists
#print axioms Px.turnCompat
#print axioms Px.compatMul
#print axioms Px.baseCompatible
#print axioms Px.fixesR
#print axioms Px.wordCompat
#print axioms Px.underlying
#print axioms Px.allRelations
#print axioms PxFinal.exactKernel
#print axioms PxFinal.noSection
#print axioms PxFinal.decoder
#print axioms PxFinal.bits
