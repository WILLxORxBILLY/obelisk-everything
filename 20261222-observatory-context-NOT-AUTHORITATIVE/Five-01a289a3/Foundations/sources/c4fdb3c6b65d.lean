import Whisker

/-! A local three-input process deposits a bit when changing brackets.
Compare the two actual paths. A sign correction must restore every
initial record, including records that were already occupied. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Context
set_option maxHeartbeats 10000000
abbrev Triple := G → G → G → Bool
abbrev Four := G → G → G → G → Bool
def Closed (T : Triple) := ∀ a b c d,
  (T b c d ^^ T (gmul a b) c d ^^ T a (gmul b c) d ^^ T a b (gmul c d) ^^ T a b c) = false

def deposit (T : Triple) (p q r : G) : Rec := (T p q r,false)
def long (L R : Side) (T : Triple) (a b c d : G) :=
  plusR (plusR (R.act d (deposit T a b c)) (deposit T a (gmul b c) d))
    (L.act a (deposit T b c d))
def short (T : Triple) (a b c d : G) :=
  plusR (deposit T (gmul a b) c d) (deposit T a b (gmul c d))

-- The correction is unknown. Only agreement at the common endpoint is requested.
def Restores (L R : Side) (T : Triple) (k : Four) :=
  ∀ a b c d w, plusR w (long L R T a b c d) =
    plusR (plusR w (short T a b c d)) (false,k a b c d)

def gap (L R : Side) (T : Triple) : Four := fun a b c d =>
  ((code L a && T b c d) ^^ (T a b c && code R d))

theorem completion (L R : Side) (T : Triple) (k : Four) :
    Restores L R T k ↔ Closed T ∧ k = gap L R T := by
  have h : ∀ x y z u v l r m : Bool,
      (plusR (plusR (shear r (x,false)) (y,false)) (shear l (z,false)) =
        plusR (plusR (u,false) (v,false)) (false,m)) ↔
      (z ^^ u ^^ y ^^ v ^^ x) = false ∧ m = ((l && z) ^^ (x && r)) := by decide
  constructor
  · intro e
    have e' (a b c d : G) := e a b c d (false,false)
    have neutral : ∀ w, plusR (false,false) w = w := by
      rintro ⟨x,y⟩; simp [plusR]
    simp only [neutral, long, short, deposit, normal, h] at e'
    exact ⟨fun a b c d => (e' a b c d).1, funext fun a => funext fun b =>
      funext fun c => funext fun d => (e' a b c d).2⟩
  · rintro ⟨hc,rfl⟩ a b c d w
    have ass : ∀ x y z, plusR (plusR x y) z = plusR x (plusR y z) := by
      intros; simp only [plusR,Bool.xor_assoc]
    rw [ass]
    apply congrArg (plusR w)
    simp only [long,short,deposit,normal,h]
    exact ⟨hc a b c d,rfl⟩

def halves (k : Four) : Bulk := half4 (fun a b c d => (k a b c d).toNat)
def delta (E : Triple) : Four := fun a b c d =>
  E b c d ^^ E (gmul a b) c d ^^ E a (gmul b c) d ^^ E a b (gmul c d) ^^ E a b c

theorem lift (k : Four) (A : G → Bool) (E : Triple)
    (h : ∀ a b c d, A a = true → A b = true → A c = true → A d = true →
      k a b c d = delta E a b c d) : TrivialOn gmul A (halves k) := by
  refine ⟨fun a b c => ((E a b c).toNat : Rat)/2, fun a b c d ha hb hc hd => ?_⟩
  unfold halves half4 cob3
  simp only [h a b c d ha hb hc hd]
  apply lift_half
  exact (by decide : ∀ u v w s t : Bool,
    ((u ^^ v ^^ w ^^ s ^^ t).toNat + u.toNat + v.toNat + w.toNat + s.toNat + t.toNat)%2 = 0)
    _ _ _ _ _

theorem lift_sum (f g : Four) (E : Triple)
    (h : ∀ a b c d, (f a b c d ^^ g a b c d) = delta E a b c d) :
    Matches (halves f) (halves g) := by
  obtain ⟨j,hj⟩ := lift (fun a b c d => f a b c d ^^ g a b c d) univ E
    (fun a b c d _ _ _ _ => h a b c d)
  refine ⟨j, fun a b c d _ _ _ _ => ?_⟩
  obtain ⟨n,hn⟩ := hj a b c d rfl rfl rfl rfl
  have add : ∀ x y : Bool, ((x ^^ y).toNat : Rat)/2 =
      (x.toNat : Rat)/2 - (y.toNat : Rat)/2 + (( (!x && y).toNat : Nat) : Rat) := by decide +kernel
  simp only [halves,half4,add] at hn ⊢
  exact ⟨n - ((!f a b c d && g a b c d).toNat : Nat), by push_cast; grind⟩

theorem gap_closed (L R : Side) (T : Triple) (ht : Closed T) :
    CocycleQZ gmul (halves (gap L R T)) := by
  apply QuaternionResolution.cocycleQZ_half
  intro a b c d e
  have h : ∀ l m u v w s t : Bool, (u ^^ v ^^ w ^^ s ^^ t) = false →
      ((m && u) ^^ ((l ^^ m) && u) ^^ (l && v) ^^ (l && w) ^^ (l && s) ^^ (l && t)) = false :=
    by decide
  have k : ∀ l m u v w s t : Bool, (u ^^ v ^^ w ^^ s ^^ t) = false →
      ((u && m) ^^ (v && m) ^^ (w && m) ^^ (s && m) ^^ (t && (l ^^ m)) ^^ (t && l)) = false :=
    by decide
  have left := h (code L a) (code L b) _ _ _ _ _ (ht b c d e)
  have right := k (code R d) (code R e) _ _ _ _ _ (ht a b c d)
  have parity : ∀ u v w x y z : Bool, (u ^^ v ^^ w ^^ x ^^ y ^^ z) = false →
      (u.toNat+v.toNat+w.toNat+x.toNat+y.toNat+z.toNat)%2 = 0 := by decide
  apply parity
  simp only [gap, character]
  have combine : ∀ a b c d e f g h i j k l : Bool,
      ((a ^^ g) ^^ (b ^^ h) ^^ (c ^^ i) ^^ (d ^^ j) ^^ (e ^^ k) ^^ (f ^^ l)) =
      ((a ^^ b ^^ c ^^ d ^^ e ^^ f) ^^ (g ^^ h ^^ i ^^ j ^^ k ^^ l)) := by
    decide +kernel
  rw [combine,left,right]
  rfl

#print axioms completion
#print axioms lift
#print axioms lift_sum
#print axioms gap_closed
end TwistStudy.Context
