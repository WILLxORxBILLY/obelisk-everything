import RecoverH

/-! Relating the five tests to the exchanges and to the proposed
distinction between a comparison and its transpose. -/
namespace Obelisk.Grouping.Bags
open Obelisk.Grouping.Replies

theorem realized : Conditions B 0 a ∧ Three B 0 a := by
  have cond : Conditions B 0 a := by
    refine ⟨fun p => by simp [B],fun p => by simp [B,Orbit.H],
      fun p => by have h := skewB p p; omega,?_,?_,by decide,by decide,by decide,
      by decide,by decide⟩
    · exact fun n => ⟨![0,0,n,0],by simp [B,Orbit.H,a]⟩
    · exact fun x h => example_conditions.detects x (fun y => (signs _ _).1.mpr (h y))
  refine ⟨cond,(exact_criterion cond).mpr ⟨id,⟨fun _ => Iff.rfl,fun _ _ => rfl⟩,?_⟩⟩
  intro f eq
  funext d
  obtain ⟨x,rfl⟩ := cond.full d
  exact eq.2 x a

variable {D : Type*} {Q : Bag → Bag → D} {z : D} {r : Bag}

structure ExchangeTests (Q : Bag → Bag → D) (z : D) (r : Bag) : Prop where
  emptyL : ∀ p, Q 0 p = z
  emptyR : ∀ p, Q p 0 = z
  self : ∀ p, Q p p = z
  full : Function.Surjective (fun x => Q x r)
  detects : ∀ x, (∀ y, Q x y = z) → x = 0
  X : ∀ x y, Q (swap x) (swap y) = Q x y
  Z : ∀ x y, Q (second x) (second y) = Q x y
  undirected : ∀ x y, Q x y = Q y x → Q x y = z

theorem from_exchanges (h : ExchangeTests Q z r) (tri : Three Q z r) :
    Conditions Q z r := by
  have onto : Function.Surjective (fun x => wrap Q x (up r)) := by
    intro d
    obtain ⟨x,hx⟩ := h.full d
    exact ⟨up x,hx⟩
  obtain ⟨ref,f,⟨l,o,G,mul,one⟩,_⟩ :=
    (threshold (K := wrap Q) (z := z) (r := up r) (fun p => h.emptyL p.toAdd)
      (fun p => h.emptyR p.toAdd) (fun p => h.self p.toAdd) onto).mp tri
  let _ := G
  let F := fun x y => encode (wrap Q) z (up r) (Q x y)
  have left (x y p : Bag) : F (x+y) p = F x p * F y p := by
    have e := l (up x) (up y) (up p)
    rw [← mul] at e
    exact e
  have right (x y p : Bag) : F x (y+p) = F x y * F x p := by
    have e := o (up y) (up p) (up x)
    rw [← mul] at e
    exact e
  have zero (x y) : F x y = 1 ↔ Q x y = z := by
    change F x y = G.one ↔ _
    rw [one]
    exact ref _
  have ab : Q b a = Q a b := by
    simpa [a,b,swap] using h.X a b
  have st : Q t s = Q s t := h.Z s t
  have ta : F t a = F s a := congrArg (encode _ _ _) (show Q t a = Q s a from h.Z s a)
  have sb : F s b = F s a := congrArg (encode _ _ _) (show Q s b = Q s a from h.X s a)
  have tb : F t (-b) = F s b := by
    apply congrArg (encode (wrap Q) z (up r))
    have eq : second b = -b := by funext i; fin_cases i <;> decide
    rw [← eq]
    exact h.Z s b
  refine ⟨h.emptyL,h.emptyR,h.self,h.full,h.detects,h.undirected _ _ ab.symm,
    h.undirected _ _ st.symm,(zero _ _).mp ?_,(zero _ _).mp ?_,(zero _ _).mp ?_⟩
  · apply mul_right_cancel (b := F t a)
    rw [← left,sub_add_cancel,one_mul,ta]
  · apply mul_right_cancel (b := F s b)
    rw [← right,sub_add_cancel,one_mul,sb]
  · rw [right,ta,← sb,← tb,← right,neg_add_cancel]
    exact (zero _ _).mpr (h.emptyR t)

theorem exchange_criterion (h : ExchangeTests Q z r) :
    Three Q z r ↔ ∃! e : D → ℤ, (∀ d, e d = 0 ↔ d = z) ∧ ∀ x y, e (Q x y) = B x y := by
  constructor
  · exact fun tri => decode (from_exchanges h tri) tri
  · rintro ⟨e,⟨ref,reads⟩,uniq⟩
    have silent {x y : Bag} (eq : B x y = 0) : Q x y = z := (ref _).mp ((reads x y).trans eq)
    have cond : Conditions Q z r :=
      ⟨h.emptyL,h.emptyR,h.self,h.full,h.detects,silent (by decide),silent (by decide),
       silent (by decide),silent (by decide),silent (by decide)⟩
    exact (exact_criterion cond).mpr ⟨e,⟨ref,reads⟩,uniq⟩

theorem counter_exchange : ExchangeTests K 0 a ∧ ¬Three K 0 a := by
  exact ⟨⟨example_conditions.emptyL,example_conditions.emptyR,self,surjects,
    example_conditions.detects,fun x y => (symmetries x y).1,fun x y => (symmetries x y).2,
    fun x y h => by have e := skew x y; omega⟩,example_fails⟩

end Obelisk.Grouping.Bags
#print axioms Obelisk.Grouping.Bags.realized
#print axioms Obelisk.Grouping.Bags.from_exchanges
#print axioms Obelisk.Grouping.Bags.exchange_criterion
#print axioms Obelisk.Grouping.Bags.counter_exchange
