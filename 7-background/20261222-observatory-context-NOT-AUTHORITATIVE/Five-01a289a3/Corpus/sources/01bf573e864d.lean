import Transport
set_option autoImplicit false
noncomputable section
namespace MuModels
open Otherness.Return Twisted Residual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : V →ₗ[F] V →ₗ[F] F)
variable {n : ℕ}

abbrev Pt (V : Type) [Zero V] (n : ℕ) := {x : V // x ≠ 0} × ZMod n

def Tri (a b c : Pt V n) :=
  B a.1 b.1 = 1 ∧ a.1.val+b.1.val = c.1.val ∧ a.2+b.2+c.2 = 0

def see (a : Pt V n) (b : Pt V n) := ∃ c, Tri B a b c
def Mate (a b : Pt V n) := see B a = see B b ∧ a ≠ b

theorem source (x y z : {x : V // x ≠ 0}) :
    Tri B (x,(0 : ZMod n)) (y,0) (z,0) ↔ B x y = 1 ∧ x.val+y.val = z.val := by
  simp [Tri]

theorem swap (sym : ∀ a b, B a b = B b a) {a b c : Pt V n} (p : Tri B a b c) :
    Tri B b a c := by
  obtain ⟨h,e,k⟩ := p
  exact ⟨(sym _ _).trans h,(add_comm _ _).trans e,by rw [add_comm b.2 a.2,k]⟩

theorem swapLast (alt : ∀ a, B a a = 0) {a b c : Pt V n} (p : Tri B a b c) :
    Tri B a c b := by
  obtain ⟨h,e,k⟩ := p
  refine ⟨?_,?_,?_⟩
  · rw [← e,map_add,alt,zero_add,h]
  · rw [← e,← add_assoc,double,zero_add]
  · rw [add_right_comm,k]

theorem exactThird (alt : ∀ a, B a a = 0) (a b : Pt V n) (p : B a.1 b.1 = 1) :
    ∃! c, Tri B a b c := by
  have nz : a.1.val+b.1.val ≠ 0 := by
    intro h
    rw [sum_zero.mp h,alt] at p
    exact zero_ne_one p
  refine ⟨(⟨_,nz⟩,-(a.2+b.2)),⟨p,rfl,add_neg_cancel _⟩,?_⟩
  intro c k
  exact Prod.ext (Subtype.ext k.2.1.symm) (eq_neg_of_add_eq_zero_right k.2.2)

theorem visible (alt : ∀ a, B a a = 0) (a b : Pt V n) :
    see B a b ↔ B a.1 b.1 = 1 :=
  ⟨fun ⟨_,h⟩ => h.1,fun p => (exactThird B alt a b p).exists⟩

variable (alt : ∀ a, B a a = 0) (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
include alt nd in
theorem rows (a b : Pt V n) : see B a = see B b ↔ a.1 = b.1 := by
  constructor
  · intro e
    apply Subtype.ext
    apply sum_zero.mp
    apply nd
    intro y
    by_cases z : y = 0
    · rw [z,map_zero]
    let c : Pt V n := (⟨y,z⟩,0)
    have k : B a.1 y = 1 ↔ B b.1 y = 1 :=
      (visible B alt a c).symm.trans ((iff_of_eq (congrFun e c)).trans (visible B alt b c))
    rw [map_add,LinearMap.add_apply]
    rcases binary (B a.1 y) with h|h
    · have f := (binary (B b.1 y)).resolve_right (fun u => zero_ne_one (h.symm.trans (k.mpr u)))
      rw [h,f,double]
    rw [h,k.mp h,double]
  intro h
  funext c
  exact propext ((visible B alt a c).trans (by rw [h]; exact (visible B alt b c).symm))

include alt nd in
theorem mateIff (a b : Pt V n) :
    Mate B a b ↔ a.1 = b.1 ∧ a.2 ≠ b.2 := by
  rw [Mate,rows B alt nd]
  exact ⟨fun h => ⟨h.1,fun e => h.2 (Prod.ext h.1 e)⟩,
    fun h => ⟨h.1,fun e => h.2 (congrArg Prod.snd e)⟩⟩

include alt nd in
theorem fibreCard [NeZero n] (a : Pt V n) :
    Fintype.card (ZMod n) = n ∧ Nonempty ({b : Pt V n // see B b = see B a} ≃ ZMod n) := by
  refine ⟨ZMod.card n,⟨⟨fun b => b.val.2,fun i => ⟨(a.1,i),(rows B alt nd _ _).mpr rfl⟩,?_,?_⟩⟩⟩
  · intro b
    exact Subtype.ext (Prod.ext ((rows B alt nd _ _).mp b.property).symm rfl)
  intro i
  rfl

theorem twoMate : ∀ i : ZMod 2, i ≠ i+1 ∧ ∀ j, i ≠ j → j = i+1 := by decide +kernel

include alt nd in
theorem exactlyOne [NeZero n] (a : Pt V n) : (∃! b, Mate B a b) ↔ n = 2 := by
  constructor
  · rintro ⟨b,h,u⟩
    obtain ⟨e,k⟩ := (mateIff B alt nd a b).mp h
    let f : Bool → ZMod n := fun i => if i then b.2 else a.2
    have inj : Function.Injective f := by
      intro i j
      cases i <;> cases j <;> simp [f,k,Ne.symm k]
    have sur : Function.Surjective f := by
      intro t
      by_cases z : a.2 = t
      · exact ⟨false,z⟩
      have eq := u (a.1,t) ((mateIff B alt nd _ _).mpr ⟨rfl,z⟩)
      exact ⟨true,congrArg Prod.snd eq.symm⟩
    have sz := Fintype.card_congr (Equiv.ofBijective f ⟨inj,sur⟩)
    rw [ZMod.card,Fintype.card_bool] at sz
    exact sz.symm
  intro h
  subst n
  have k := twoMate a.2
  refine ⟨(a.1,a.2+1),(mateIff B alt nd _ _).mpr ⟨rfl,k.1⟩,?_⟩
  intro b p
  obtain ⟨e,f⟩ := (mateIff B alt nd _ _).mp p
  exact Prod.ext e.symm (k.2 _ f)

def rev (a : Pt V n) : Pt V n := (a.1,-a.2)

omit [Module F V] in
theorem reverseInvolution : Function.Involutive (rev (V := V) (n := n)) := by
  intro a
  simp [rev]

theorem reverseTri (a b c : Pt V n) : Tri B (rev a) (rev b) (rev c) ↔ Tri B a b c := by
  simp only [Tri,rev,← neg_add,neg_eq_zero]

include alt nd in
theorem noNatural (x : {x : V // x ≠ 0}) (g : Pt V 3 → Pt V 3)
    (equiv : ∀ a, g (rev a) = rev (g a)) : ¬ Mate B (x,0) (g (x,0)) := by
  intro p
  have k := equiv (x,0)
  rw [show rev (x,(0 : ZMod 3)) = (x,0) by simp [rev]] at k
  have t : (g (x,0)).2 = -(g (x,0)).2 := congrArg Prod.snd k
  have z := (by decide +kernel : ∀ i : ZMod 3, i = -i → i = 0) _ t
  exact ((mateIff B alt nd _ _).mp p).2 z.symm

include alt nd in
theorem decoder {R : Type} (read : Pt V n → R) :
    Rec (fun a => (see B a, read a)) id ↔
      ∀ x : {x : V // x ≠ 0}, Function.Injective (fun i : ZMod n => read (x,i)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x i j e
    exact congrArg Prod.snd (h (x,i) (x,j) (Prod.ext ((rows B alt nd _ _).mpr rfl) e))
  rintro h ⟨x,i⟩ ⟨y,j⟩ e
  have p : x = y := (rows B alt nd _ _).mp (congrArg Prod.fst e)
  subst y
  exact Prod.ext rfl (h x (congrArg Prod.snd e))

/-- Preservation of positive triples by the point rule is an extra law. -/
def Acts (a : Pt V n) (g : Pt V n → Pt V n) :=
  (∀ b, B a.1 b.1 = 0 → g b = b) ∧
  (∀ b, B a.1 b.1 = 1 → Tri B a b (g b)) ∧
  ∀ b c d, Tri B b c d → Tri B (g b) (g c) (g d)

theorem exponent (ax : ∀ a, B a a = 0) (x y : {x : V // x ≠ 0}) (p : B x y = 1)
    (t : ZMod n) (g : Pt V n → Pt V n) (h : Acts B (x,t) g) : t+t = 0 := by
  let a : Pt V n := (x,0)
  let b : Pt V n := (y,0)
  obtain ⟨c,q,_⟩ := exactThird B ax a b p
  have e : c.2 = 0 := by
    have z : (0:ZMod n)+0+c.2 = 0 := q.2.2
    simpa using z
  have r : B x c.1 = 1 := (swapLast B ax q).1
  have u : t+0+(g b).2 = 0 := (h.2.1 b p).2.2
  have v : t+c.2+(g c).2 = 0 := (h.2.1 c r).2.2
  rw [add_zero] at u
  rw [e,add_zero] at v
  have d := (h.2.2 a b c q).2.2
  rw [h.1 a (ax x),eq_neg_of_add_eq_zero_right u,eq_neg_of_add_eq_zero_right v] at d
  change 0 + -t + -t = 0 at d
  rwa [zero_add,← neg_add,neg_eq_zero] at d


variable {H : Type} [AddCommGroup H] [Module F H]
def BinTri (a b c : V × H) := B a.1 b.1 = 1 ∧ a+b = c

theorem productTurn (ax : ∀ v, B v v = 0) (a : V × H) :
    ∃ f : Aut (V × H), Function.Involutive f ∧
      (∀ u, f u = u + B u.1 a.1 • a) ∧
      (∀ u v z, BinTri B (f u) (f v) (f z) ↔ BinTri B u v z) ∧
      (∀ u, u.1 ≠ 0 → (f u).1 ≠ 0) := by
  let M : Form (V × H) := B.compl₁₂ (LinearMap.fst F V H) (LinearMap.fst F V H)
  have h : M.IsAlt := fun v => ax v.1
  refine ⟨T h a,fun u => congrArg (fun g : Aut (V × H) => g u) (T_sq h a),
    fun _ => rfl,?_,?_⟩
  · intro u v z
    have iso : B (T h a u).1 (T h a v).1 = B u.1 v.1 := T_iso h a u v
    rw [BinTri,BinTri,iso,← map_add,(T h a).injective.eq_iff]
  intro u n
  have q : (T h a u).1 = u.1 + B u.1 a.1 • a.1 := rfl
  rw [q]
  rcases binary (B u.1 a.1) with k|k
  · rwa [k,zero_smul,add_zero]
  rw [k,one_smul]
  intro z
  rw [sum_zero.mp z,ax] at k
  exact zero_ne_one k

def cycleFour (a : V × (F × F)) := (a.1,(a.2.2,a.2.1+a.2.2))

theorem cycleLaw (u v z : V × (F × F)) :
    BinTri B (cycleFour u) (cycleFour v) (cycleFour z) ↔ BinTri B u v z := by
  have inv (a : V × (F × F)) : cycleFour (cycleFour (cycleFour a)) = a := by
    simp only [cycleFour,add_left_comm a.2.2 a.2.1,double,add_zero]
    rw [add_assoc,add_left_comm a.2.1 a.2.2,double,add_zero]
  have inj : Function.Injective (cycleFour (V := V)) :=
    Function.LeftInverse.injective (g := fun t => cycleFour (cycleFour t)) inv
  have add : cycleFour (u+v) = cycleFour u + cycleFour v := by
    simp [cycleFour,add_add_add_comm]
  rw [BinTri,BinTri,← add,inj.eq_iff]
  rfl

omit [AddCommGroup V] [Module F V] in
theorem cycleFixed (a : V × (F × F)) : cycleFour a = a ↔ a.2 = 0 := by
  rcases a with ⟨x,i,j⟩
  change (x,(j,i+j)) = (x,(i,j)) ↔ (i,j) = 0
  simp only [Prod.mk.injEq,true_and]
  exact (by decide +kernel : ∀ s t : F, (t = s ∧ s+t = t) ↔ (s,t) = 0) i j

end MuModels
end
#print axioms MuModels.source
#print axioms MuModels.swap
#print axioms MuModels.swapLast
#print axioms MuModels.exactThird
#print axioms MuModels.visible
#print axioms MuModels.rows
#print axioms MuModels.mateIff
#print axioms MuModels.fibreCard
#print axioms MuModels.twoMate
#print axioms MuModels.exactlyOne
#print axioms MuModels.reverseInvolution
#print axioms MuModels.reverseTri
#print axioms MuModels.noNatural
#print axioms MuModels.decoder
#print axioms MuModels.exponent
#print axioms MuModels.productTurn
#print axioms MuModels.cycleLaw
#print axioms MuModels.cycleFixed
#print axioms Obelisk.recovery_iff_constant_on_fibres
