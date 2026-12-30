import Joint
/- Static certificate for joint closure. Joint is the checked Report 12 file.
   Parity is only arithmetic on comparisons. There is no operation on X. -/
namespace Criterion
open Joint
variable {X : Type} (M : World X)

def kernelRow : List X → X → Bool
  | [], _ => false
  | h::L, t => xor (M.D h t) (kernelRow L t)

def Thin (x : X) := ∀ L : List X,
  (∀ t, M.D x t = false → kernelRow M L t = false) →
  ∀ a b, M.D x a = true → M.D x b = true → kernelRow M L a = kernelRow M L b

def Duplicate (x : X) := ∀ y, M.D x y = true → ∃ z,
  (∀ t, M.D x t = false → M.D y t = M.D z t) ∧ (∃ t, M.D y t ≠ M.D z t)

def Active (x : X) := ∃ t, M.D x t = true
def Below (z x : X) := ∀ t, M.D z t = true → M.D x t = true
def Lower (x y z : X) := Active M z ∧ Below M z x ∧ Below M z y

def Greatest (x : X) := ∀ y, M.D x y = true → ∃ z,
  Lower M x y z ∧ ∀ v, Lower M x y v → Below M v z

def Refine (x : X) := ∀ y, M.D x y = true → ∀ t, M.D x t = true →
  M.D y t = true → ∃ v, Lower M x y v ∧ M.D v t = true

variable {M} {x y z : X}
theorem exchange (s : Joint.Sum M x y z) (L : List X) :
    kernelRow M L z = xor (kernelRow M L x) (kernelRow M L y) := by
  induction L with
  | nil => rfl
  | cons h L ih =>
    simp only [kernelRow,ih]
    rw [M.sym h z,s,M.sym x h,M.sym y h]
    exact (show ∀ a b c d : Bool, xor (xor a b) (xor c d) =
      xor (xor a c) (xor b d) by decide) _ _ _ _

theorem trianglePath (all : Closed M) (light : ¬ Dark M x)
    (a b : X) (ha : M.D x a = true) (hb : M.D x b = true) :
    M.D a b = true ∨ ∃ c, M.D x c = true ∧ M.D a c = true ∧ M.D c b = true := by
  cases h : M.D a b with
  | true => exact Or.inl rfl
  | false =>
    obtain ⟨c,s⟩ := sumAt all light ha
    right
    refine ⟨c,?_,?_,?_⟩
    · rw [M.sym,s,M.alt,M.sym a x,ha]; rfl
    · rw [M.sym,s,ha,M.alt]; rfl
    · rw [s,hb,h]; rfl

theorem noSecondDirection (all : Closed M) (light : ¬ Dark M x) : Thin M x := by
  intro L vanish a b ha hb
  have step (u v : X) (hu : M.D x u = true) (hv : M.D x v = true)
      (h : M.D u v = true) : kernelRow M L u = kernelRow M L v := by
    have lu : ¬ Dark M u := fun d => light (spread all d ((M.sym u x).trans hu)).2
    obtain ⟨z,s⟩ := sumAt all lu h
    have k := vanish z (by rw [M.sym,s,M.sym u x,hu,M.sym v x,hv]; rfl)
    rw [exchange s] at k
    exact (show ∀ a b : Bool, xor a b = false → a = b by decide) _ _ k
  rcases trianglePath all light a b ha hb with h|⟨c,hc,l,r⟩
  · exact step a b ha hb h
  · exact (step a c ha hc l).trans (step c b hc hb r)

theorem duplicateOfLight (all : Closed M) (light : ¬ Dark M x) : Duplicate M x := by
  intro y h
  obtain ⟨z,s⟩ := sumAt all light h
  refine ⟨z,?_,y,?_⟩
  · intro t e; rw [s,e]; simp
  · rw [s,h,M.alt]; decide

theorem makeSum (one : Thin M x) (dup : Duplicate M x) (h : M.D x y = true) :
    ∃ z, Joint.Sum M x y z := by
  obtain ⟨z,agree,t,diff⟩ := dup y h
  have ht : M.D x t = true := by
    cases k : M.D x t with
    | true => rfl
    | false => exact False.elim (diff (agree t k))
  have van : ∀ i, M.D x i = false → kernelRow M [y,z] i = false := by
    intro i k
    simp [kernelRow,agree i k]
  refine ⟨z,?_⟩
  intro i
  cases k : M.D x i with
  | false => simp [agree i k]
  | true =>
    have e := one [y,z] van t i ht k
    simp only [kernelRow] at e
    exact (show ∀ a b c d : Bool, a ≠ b → xor a (xor b false) = xor c (xor d false) →
      d = xor true c by decide) _ _ _ _ diff e

theorem orderOfDark (all : Closed M) (dark : Dark M x) : Greatest M x ∧ Refine M x := by
  have data (y : X) (h : M.D x y = true) : ∃ z, Lower M x y z ∧ Meet M x y z := by
    obtain ⟨z,m⟩ := (spread all dark h).1
    obtain ⟨t,a,b⟩ := common all h
    exact ⟨z,⟨⟨t,by rw [m,a,b]; rfl⟩, fun i k => ((Bool.and_eq_true _ _).mp
      ((m i).symm.trans k)).1,fun i k => ((Bool.and_eq_true _ _).mp ((m i).symm.trans k)).2⟩,m⟩
  constructor
  · intro y h
    obtain ⟨z,l,m⟩ := data y h
    refine ⟨z,l,?_⟩
    intro v p t k
    rw [m,p.2.1 t k,p.2.2 t k]; rfl
  · intro y h t a b
    obtain ⟨z,l,m⟩ := data y h
    exact ⟨z,l,by rw [m,a,b]; rfl⟩

theorem makeMeet (great : Greatest M x) (refineAt : Refine M x) (h : M.D x y = true) :
    ∃ z, Active M z ∧ Meet M x y z := by
  obtain ⟨z,l,g⟩ := great y h
  refine ⟨z,l.1,fun t => Bool.eq_iff_iff.mpr ?_⟩
  rw [Bool.and_eq_true]
  constructor
  · exact fun a => ⟨l.2.1 t a,l.2.2 t a⟩
  · rintro ⟨a,b⟩
    obtain ⟨v,q,k⟩ := refineAt y h t a b
    exact g v q t k

theorem internalMeet (h : M.D x y = true) (act : Active M z) (m : Meet M x y z) :
    Jointly M x y z := by
  obtain ⟨t,a⟩ := act
  have b := (Bool.and_eq_true _ _).mp ((m t).symm.trans a)
  constructor
  · intro i j p q; rw [m,m,p,q]
  · refine ⟨y,t,h.trans b.1.symm,?_⟩
    rw [a,m,M.alt]; simp
  · refine ⟨x,t,((M.sym y x).trans h).trans b.2.symm,?_⟩
    rw [a,m,M.alt]; simp

theorem criterion (W : World X) : Closed W ↔
    ∀ x, (Thin W x ∧ Duplicate W x) ∨ (Greatest W x ∧ Refine W x) := by
  constructor
  · intro all x
    by_cases d : Dark W x
    · exact Or.inr (orderOfDark all d)
    · exact Or.inl ⟨noSecondDirection all d,duplicateOfLight all d⟩
  · intro q x y h
    rcases q x with ⟨a,b⟩|⟨a,b⟩
    · obtain ⟨z,s⟩ := makeSum a b h
      exact ⟨z,internal W h s⟩
    · obtain ⟨z,l,m⟩ := makeMeet a b h
      exact ⟨z,internalMeet h l m⟩
end Criterion

#print axioms Criterion.exchange
#print axioms Criterion.trianglePath
#print axioms Criterion.noSecondDirection
#print axioms Criterion.duplicateOfLight
#print axioms Criterion.makeSum
#print axioms Criterion.orderOfDark
#print axioms Criterion.makeMeet
#print axioms Criterion.internalMeet
#print axioms Criterion.criterion
