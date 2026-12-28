import Obelisk
import Perspective
set_option autoImplicit false
noncomputable section
namespace Reciprocal
open Interior ObeliskSearch

-- Any finite autonomous injective map must revisit its initial state.
-- The forward window contains every step after zero up to and including H.
def window {X : Type} (f : X → X) (p : X → Bool) (x : X) (H : Nat) :=
  p x = false ∧ ∀ n : Nat, 0 < n → n ≤ H → p (f^[n] x) = true

theorem distinctTimes {X : Type} (f : X → X) (rev : Function.Injective f)
    (p : X → Bool) (x : X) (H : Nat) (h : window f p x H) :
    Function.Injective (fun n : Fin (H+1) => f^[n.val] x) := by
  have sep : ∀ a b : Nat, a < b → b ≤ H → f^[a] x ≠ f^[b] x := by
    intro a b ab bound e
    have k : f^[a] x = f^[a] (f^[b-a] x) := by
      rw [← Function.iterate_add_apply, Nat.add_sub_of_le ab.le,e]
    have j := (rev.iterate a) k
    exact Bool.false_ne_true (h.1.symm.trans ((congrArg p j).trans (h.2 _ (by omega) (by omega))))
  intro a b e
  rcases lt_trichotomy a.val b.val with lt|eq|gt
  · exact (sep _ _ lt (by omega) e).elim
  · exact Fin.ext eq
  · exact (sep _ _ gt (by omega) e.symm).elim

theorem capacity {X : Type} [Fintype X] (f : X → X) (rev : Function.Injective f)
    (p : X → Bool) (x : X) (H : Nat) (h : window f p x H) : H+1 ≤ Fintype.card X := by
  simpa only [Fintype.card_fin] using Fintype.card_le_of_injective _ (distinctTimes f rev p x H h)

theorem finiteNo {X : Type} [Fintype X] (f : X → X) (rev : Function.Injective f)
    (p : X → Bool) (x : X) (off : p x = false)
    (on : ∀ n : Nat, 0 < n → p (f^[n] x) = true) : False := by
  have k := capacity f rev p x (Fintype.card X) ⟨off,fun n h _ => on n h⟩
  omega

-- No time orientation is present in either the law, the state or the reading.
theorem timeEven {X : Type} (f b j : X → X) (x : X) (p : X → Bool)
    (law : ∀ u, j (f u) = b (j u)) (init : j x = x) (even : ∀ u, p (j u) = p u)
    (n : Nat) : p (f^[n] x) = p (b^[n] x) := by
  have k : j (f^[n] x) = b^[n] x := by
    induction n with
    | zero => exact init
    | succ n ih => rw [Function.iterate_succ_apply',law,ih,Function.iterate_succ_apply']
  exact (even _).symm.trans (congrArg p k)

theorem noAbsolute {X : Type} (f s : X → X) (x : X) (fixed : s x = x)
    (law : ∀ u, s (f u) = f (s u)) (n : Nat) (pick : X → Bool)
    (equiv : ∀ u, pick (s u) = !(pick u)) : False := by
  have h : s (f^[n] x) = f^[n] x := by
    induction n with
    | zero => exact fixed
    | succ n ih => rw [Function.iterate_succ_apply',law,ih]
  exact Interior.Perspective.no_absolute s _ h pick equiv

-- The only independent data are two contacts per site. e is derived.
structure Field where
  p : Int → Bool
  d : Int → Bool
def e (s : Field) (i : Int) := s.d i ^^ s.p i ^^ s.p (i+1)
def Fwd (s : Field) : Field :=
  ⟨fun i => s.p (i+1) ^^ s.d (i-1) ^^ s.d i, fun i => s.d (i-1)⟩
def Back (s : Field) : Field :=
  ⟨fun i => s.p (i-1) ^^ s.d (i-1) ^^ s.d i, fun i => s.d (i+1)⟩
def revT (s : Field) : Field := ⟨s.p,e s⟩

theorem fields {x y : Field} (p : ∀ i, x.p i = y.p i) (d : ∀ i, x.d i = y.d i) : x=y := by
  cases x; cases y; exact congrArg₂ Field.mk (funext p) (funext d)

theorem inverse (s : Field) : Back (Fwd s) = s ∧ Fwd (Back s) = s := by
  constructor
  · apply fields
    · intro i
      simp only [Back,Fwd,sub_add_cancel]
      exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ c ^^ b ^^ c) = a) _ _ _
    · intro i; simp [Back,Fwd]
  · apply fields
    · intro i
      simp only [Fwd,Back,show i+1-1=i by omega,sub_add_cancel]
      exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ c ^^ b ^^ c) = a) _ _ _
    · intro i; simp [Back,Fwd]

theorem reverseTwice (s : Field) : revT (revT s) = s := by
  refine fields ?_ ?_
  · intro i; rfl
  intro i
  exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ c ^^ b ^^ c) = a) _ _ _

theorem shift (s : Field) (i : Int) : e (Fwd s) i = e s (i+1) := by
  simp only [e,Fwd,show i+1-1=i by omega]
  exact (by decide +kernel : ∀ a b c d k : Bool,
      (a ^^ (b ^^ a ^^ c) ^^ (d ^^ c ^^ k)) = (k ^^ b ^^ d)) _ _ _ _ _

theorem reversal (s : Field) : revT (Fwd s) = Back (revT s) := by
  apply fields
  · intro i
    simp only [revT,Back,Fwd,e,sub_add_cancel]
    exact (by decide +kernel : ∀ a b c d k : Bool,
      (a ^^ b ^^ c) = (d ^^ (b ^^ d ^^ k) ^^ (c ^^ k ^^ a))) _ _ _ _ _
  · exact shift s

theorem balanced (s : Field) (i : Int) :
    (Fwd s).p i = (s.p i ^^ s.d (i-1) ^^ e s i) := by
  exact (by decide +kernel : ∀ a b c d : Bool,
      (a ^^ b ^^ c) = (d ^^ b ^^ (c ^^ d ^^ a))) _ _ _ _

-- Two translating sequences are algebraic coordinates, not additional inputs.
def pack (a b : Int → Bool) : Field :=
  ⟨fun i => a i ^^ b i, fun i => a i ^^ a (i+1)⟩

theorem propagate (a b : Int → Bool) (n : Nat) :
    Fwd^[n] (pack a b) = pack (fun i => a (i-n)) (fun i => b (i+n)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih]
    apply fields
    · intro i
      simp only [pack,Fwd]
      rw [show i-1+1-(n:Int) = i-n by omega,show i-(↑(n+1) : Int) = i-1-n by omega,
          show i+(↑(n+1) : Int) = i+1+n by omega]
      exact (by decide +kernel : ∀ a b c d : Bool,
        (a ^^ b ^^ (c ^^ d) ^^ (d ^^ a)) = (c ^^ b)) _ _ _ _
    · intro i
      simp only [Fwd,pack]
      rw [show i-(↑(n+1) : Int) = i-1-n by omega,
          show i+1-(↑(n+1) : Int) = i-1+1-n by omega]

def profile : List Int → Int → Bool
  | [], _ => false
  | k::ks, i => decide (k < i) ^^ profile ks i
def seed (ks : List Int) := pack (profile ks) (profile ks)
def inside (i : Int) (n : Nat) (k : Int) := decide (i-n ≤ k ∧ k < i+n)
def parity : List Int → Bool
  | [] => false
  | _::ks => !(parity ks)

theorem blank (ks : List Int) (i : Int) : (seed ks).p i = false := by simp [seed,pack]
theorem symmetric (ks : List Int) : revT (seed ks) = seed ks := by
  refine fields ?_ ?_
  · intro i; rfl
  intro i
  simp only [revT,e,blank,Bool.xor_false]

theorem paired (ks : List Int) (n : Nat) (i : Int) :
    (Fwd^[n] (seed ks)).p i = (Back^[n] (seed ks)).p i :=
  timeEven Fwd Back revT _ (fun s => s.p i) reversal (symmetric ks) (fun _ => rfl) n

theorem crossing (i : Int) (n : Nat) (k : Int) :
    (decide (k < i-n) ^^ decide (k < i+n)) = inside i n k := by
  unfold inside
  by_cases l : k < i-n
  · simp [l,show k < i+n by omega,show ¬i-n ≤ k by omega]
  · simp [l,show i-n ≤ k by omega]

theorem cone (ks : List Int) (n : Nat) (i : Int) :
    (Fwd^[n] (seed ks)).p i = parity (ks.filter (inside i n)) := by
  rw [seed,propagate]
  simp only [pack]
  induction ks with
  | nil => rfl
  | cons k l ih =>
    rw [profile,profile,List.filter_cons]
    rw [(by decide +kernel : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) =
      ((a ^^ c) ^^ (b ^^ d))) _ _ _ _,crossing,ih]
    cases inside i n k <;> simp [parity]

theorem initialBond (ks : List Int) (i : Int) :
    (seed ks).d i = parity (ks.filter (fun k => decide (k=i))) := by
  change (profile ks i ^^ profile ks (i+1)) = _
  induction ks with
  | nil => rfl
  | cons k l ih =>
    rw [profile,profile,List.filter_cons]
    have h : (decide (k < i) ^^ decide (k < i+1)) = decide (k=i) := by
      rcases lt_trichotomy k i with lt|eq|gt
      · simp [lt,show k < i+1 by omega,show k≠i by omega]
      · simp [eq]
      · simp [show ¬k < i by omega,show ¬k < i+1 by omega,show k≠i by omega]
    rw [(by decide +kernel : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) =
      ((a ^^ c) ^^ (b ^^ d))) _ _ _ _,h,ih]
    cases eq : decide (k=i) <;> simp [parity]


theorem settle (ks : List Int) (i : Int) :
    ∃ t : Nat, ∀ n ≥ t, (Fwd^[n] (seed ks)).p i = parity ks := by
  have h : ∃ t : Nat, ∀ n ≥ t, ks.filter (inside i n) = ks := by
    induction ks with
    | nil => exact ⟨0,fun _ _ => rfl⟩
    | cons k l ih =>
      obtain ⟨m,hm⟩ := ih
      refine ⟨m+i.natAbs+k.natAbs+1,?_⟩
      intro n hn
      have g : inside i n k = true := by unfold inside; simp only [decide_eq_true_eq]; omega
      rw [List.filter_cons,g,ite_eq_left rfl,hm n (by omega)]
  obtain ⟨t,ht⟩ := h
  exact ⟨t,fun n hn => by rw [cone,ht n hn]⟩

theorem oddIff (ks : List Int) (i : Int) :
    (∃ t : Nat, ∀ n ≥ t, (Fwd^[n] (seed ks)).p i = true ∧
      (Back^[n] (seed ks)).p i = true) ↔ parity ks = true := by
  obtain ⟨m,hm⟩ := settle ks i
  constructor
  · rintro ⟨t,ht⟩
    exact (hm (m+t) (by omega)).symm.trans (ht _ (by omega : t ≤ m+t)).1
  · intro e0
    exact ⟨m,fun n hn => by rw [← paired,hm _ hn,e0]; exact ⟨rfl,rfl⟩⟩

theorem single (i : Int) (n : Nat) :
    (Fwd^[n] (seed [0])).p i = true ↔ 1-(n:Int) ≤ i ∧ i ≤ n := by
  rw [cone,List.filter_cons]
  by_cases h : inside i n 0 = true
  · rw [ite_eq_left h]
    simp only [inside,decide_eq_true_eq] at h
    exact iff_of_true rfl (by omega)
  · rw [ite_eq_right h]
    simp only [inside,decide_eq_true_eq] at h
    exact iff_of_false Bool.false_ne_true (by omega)

-- A spatial mirror about bond zero exchanges the two travelling contacts.
def mirror (s : Field) : Field := ⟨fun i => s.p (1-i), fun i => s.d (-i)⟩
def reflect (s : Field) := revT (mirror s)
theorem spatial (s : Field) : reflect (Fwd s) = Fwd (reflect s) := by
  have k : mirror (Fwd s) = Back (mirror s) := by
    apply fields
    · intro i
      simp only [mirror,Fwd,Back]
      rw [show 1-(i-1)=1-i+1 by omega,show -(i-1)=1-i by omega,
        show 1-i-1 = -i by omega]
      exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ c) = (a ^^ c ^^ b)) _ _ _
    · intro i
      change s.d (-i-1) = s.d (-(i+1))
      rw [show -(i+1) = -i-1 by omega]
  unfold reflect
  rw [k]
  have e0 := congrArg Fwd (reversal (Back (mirror s)))
  rw [(inverse _).2,(inverse _).2] at e0
  exact e0.symm

theorem mirrorSeed : reflect (seed [0]) = seed [0] := by
  have m : mirror (seed [0]) = seed [0] := by
    apply fields
    · intro i; simp only [mirror,blank]
    · intro i; simp [mirror,initialBond,List.filter_cons,eq_comm]
  rw [reflect,m,symmetric]


-- Local input and output. 'side' indicates which participant is observing.
def response (p side probe : Bool) : Bool := if p then side ^^ probe else true
def facts (p side : Bool) (b : Bool) := response p side b = true
def tests (p side : Bool) := fun u => Success pairs (Join (select (facts p side)) u)

theorem guarded (p q side : Bool) : tests p side = tests q side ↔ p=q := by
  have irr : Irredundant (pairs (I := Bool)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have hit : ∀ (f : Bool → Prop) i, Hit (pairs i) (select f) ↔ f i := by
    intro f i
    constructor
    · rintro ⟨⟨j,_⟩,(rfl : j = i),h,_⟩
      exact h
    · intro h
      exact ⟨(i,true),rfl,h,rfl⟩
  unfold tests
  rw [funext_iff]
  simp only [eq_iff_iff]
  change SameFuture _ _ _ ↔ _
  rw [memory_iff irr]
  simp only [hit, facts]
  exact (by decide +kernel : ∀ a b c : Bool,
    (∀ j, response a c j = true ↔ response b c j = true) ↔ a=b) p q side

theorem reciprocal : ∀ p s b, response p (!s) (!b) = response p s b := by decide +kernel
theorem roleRepair {M : Type} (tag : Bool → M) (s : Bool) :
    (Recovers (fun b => (response false s b,tag b)) id ↔ tag false ≠ tag true) ∧
    Recovers (response true s) id ∧ (∀ b, (s ^^ response true s b) = b) := by
  constructor
  · rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · intro h e
      exact Bool.false_ne_true (h false true (Prod.ext rfl e))
    · intro h x y eq
      have k : tag x = tag y := congrArg Prod.snd eq
      cases x <;> cases y <;> first | rfl | exact (h k).elim | exact (h k.symm).elim
  · constructor
    · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      exact (by decide +kernel : ∀ i x y, response true i x = response true i y → x=y) s
    · exact (by decide +kernel : ∀ i b, (i ^^ response true i b) = b) s

-- A whole bounded window of the two contacts. This is more than one side sees.
def cell (s : Field) (i : Int) := (s.p i,s.d i)
def here (r : Nat) (s : Field) := fun i : {i : Int // i.natAbs ≤ r} => cell s i.val
def trace (r t : Nat) (ks : List Int) :=
  fun n : Fin (t+1) => here r (Fwd^[n.val] (seed ks))

theorem localFormula (ks : List Int) (i : Int) (n : Nat) :
    cell (Fwd^[n] (seed ks)) i =
      (profile ks (i-n) ^^ profile ks (i+n),profile ks (i-n) ^^ profile ks (i+1-n)) := by
  rw [seed,propagate]
  rfl

def far (r t : Nat) : Int := (r:Int)+t+2
theorem indistinguishable (r t : Nat) :
    trace r t [0] = trace r t [far r t,0] := by
  funext n i
  have hn := n.isLt
  have hi := i.property
  have k : ∀ z : Int, z < far r t → profile [far r t,0] z = profile [0] z := by
    intro z lt
    rw [profile]
    simp [show ¬far r t < z by omega]
  unfold trace here
  rw [localFormula,localFormula,k _ (by unfold far; omega),k _ (by unfold far; omega),
    k _ (by unfold far; omega)]

theorem fateRepair {M : Type} (tag : List Int → M) (r t : Nat) (s : Bool) :
    (Recovers (fun ks => (trace r t ks,tag ks)) (fun ks => tests (parity ks) s) →
      tag [0] ≠ tag [far r t,0]) ∧
    Recovers (fun ks => (trace r t ks,parity ks)) (fun ks => tests (parity ks) s) := by
  constructor
  · intro h e
    have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h [0] [far r t,0]
      (Prod.ext (indistinguishable r t) e)
    exact (Ne.symm Bool.false_ne_true) ((guarded _ _ s).mp k)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    exact (guarded _ _ _).mpr (congrArg Prod.snd h)

-- A single front pair. Every finite patch has an identical entire forward
-- record once both fronts have passed, while a past-facing query separates ages.
def age (r m : Nat) := r+m+2
def forwardView (r m : Nat) := fun k : Nat => here r (Fwd^[age r m+k] (seed [0]))
def rewindView (r m : Nat) := fun k : Nat =>
    (Back^[k] (Fwd^[age r m] (seed [0]))).p 0

theorem plateau (r m : Nat) : forwardView r m = fun _ _ => (true,false) := by
  funext k i
  have hi := i.property
  simp only [forwardView,here,localFormula,profile,age]
  simp
  omega

theorem rewind (a b : Nat) (ab : a ≤ b) (s : Field) :
    Back^[a] (Fwd^[b] s) = Fwd^[b-a] s := by
  have k : Function.LeftInverse Back Fwd := fun t => (inverse t).1
  calc
    _ = Back^[a] (Fwd^[a+(b-a)] s) := by rw [Nat.add_sub_of_le ab]
    _ = _ := by rw [Function.iterate_add_apply]; exact (k.iterate a) _

theorem ageSeparated (r : Nat) : Function.Injective (rewindView r) := by
  have sep : ∀ a b : Nat, a < b → rewindView r a ≠ rewindView r b := by
    intro a b lt eq
    have h := congrFun eq (age r a)
    unfold rewindView at h
    rw [rewind _ _ (by omega),rewind _ _ (by unfold age;omega),Nat.sub_self,
        Function.iterate_zero_apply,blank] at h
    exact Bool.false_ne_true (h.trans ((single _ _).mpr (by unfold age;omega)))
  intro a b eq
  rcases lt_trichotomy a b with lt|e0|gt
  · exact (sep a b lt eq).elim
  · exact e0
  · exact (sep b a gt eq.symm).elim

theorem ageRepair {M : Type} (r : Nat) (tag : Nat → M) :
    Recovers (fun m => (forwardView r m,tag m)) (rewindView r) ↔ Function.Injective tag := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a b e0
    exact ageSeparated r (h a b (Prod.ext ((plateau r a).trans (plateau r b).symm) e0))
  · intro h a b e0
    exact congrArg _ (h (congrArg Prod.snd e0))

theorem boundedAge {M : Type} [Fintype M] (r n : Nat) (tag : Fin n → M) :
    (Recovers (fun m : Fin n => (forwardView r m.val,tag m))
      (fun m => rewindView r m.val) → n ≤ Fintype.card M) ∧
    Recovers (fun m : Fin n => (forwardView r m.val,m)) (fun m => rewindView r m.val) := by
  constructor
  · intro h
    have inj : Function.Injective tag := by
      intro a b e0
      exact Fin.ext (ageSeparated r ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h a b
        (Prod.ext ((plateau _ _).trans (plateau _ _).symm) e0)))
    simpa only [Fintype.card_fin] using Fintype.card_le_of_injective _ inj
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e0
    exact congrArg (fun m : Fin n => rewindView r m.val) (congrArg Prod.snd e0)


-- One defect repeated every N sites. The auxiliary profile is anti-periodic.
def band (N : Nat) (i : Int) := decide (((i-1) / (N:Int)) % 2 = 0)
def ringSeed (N : Nat) := pack (band N) (band N)

theorem opposite (N : Nat) (pos : 0 < N) (i : Int) :
    band N (i+N) = !(band N i) := by
  unfold band
  rw [show i+N-1 = i-1+N by omega, Int.add_ediv_of_dvd_right (by exact dvd_refl (N:Int)),
    Int.ediv_self (by omega : (N:Int) ≠ 0)]
  rw [Bool.eq_iff_iff]
  simp
  omega

theorem ringReturn (N : Nat) (pos : 0 < N) : Fwd^[N] (ringSeed N) = ringSeed N := by
  have low : ∀ i : Int, band N (i-N) = !(band N i) := by
    intro i
    have q := opposite N pos (i-N)
    rw [sub_add_cancel] at q
    rw [q,Bool.not_not]
  rw [ringSeed,propagate]
  apply fields
  · intro i
    simp only [pack,low,opposite N pos,Bool.xor_self]
  · intro i
    simp only [pack,low]
    exact (by decide +kernel : ∀ a b : Bool, ((!a) ^^ (!b)) = (a ^^ b)) _ _

theorem ringWindow (N : Nat) (pos : 0 < N) : window Fwd (fun s => s.p 0) (ringSeed N) (N-1) := by
  constructor
  · simp [ringSeed,pack]
  · intro n hn lt
    rw [ringSeed,propagate]
    simp only [pack,zero_sub,zero_add]
    have lo : band N (-(n:Int)) = false := by
      have e0 : -(n:Int)-1 = ((N:Int)-n-1) + (-1)*(N:Int) := by omega
      unfold band
      rw [e0,Int.add_mul_ediv_right _ _ (by omega : (N:Int) ≠ 0),
          Int.ediv_eq_zero_of_lt (by omega) (by omega)]
      decide +kernel
    have hi : band N n = true := by
      unfold band
      rw [Int.ediv_eq_zero_of_lt (by omega) (by omega)]
      rfl
    rw [lo,hi]
    rfl

theorem ringSharp (N : Nat) (pos : 0 < N) :
    Function.Injective (fun n : Fin N => Fwd^[n.val] (ringSeed N)) := by
  have h := distinctTimes Fwd (show Function.LeftInverse Back Fwd from
    fun s => (inverse s).1).injective _ _ _ (ringWindow N pos)
  rw [Nat.sub_add_cancel pos] at h
  exact h


theorem finiteEvenEventually {X : Type} [Fintype X] (f : X → X) (inj : Function.Injective f)
    (p : X → Bool) (x : X) (off : p x = false)
    (t : Nat) (on : ∀ n ≥ t, p (f^[n] x) = true) : False := by
  apply finiteNo (f^[t]) (inj.iterate t) p x off
  intro n hn
  rw [← Function.iterate_mul]
  exact on _ (Nat.le_mul_of_pos_right _ hn)

theorem cannotSeal {X : Type} (f g : X → X) (undo : Function.LeftInverse g f)
    (P : X → Prop) (closed : ∀ x, P x → P (g x)) (x : X) (n : Nat) :
    P (f^[n] x) → P x := by
  induction n with
  | zero => exact fun k => k
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    intro h
    apply ih; simpa only [undo _] using closed _ h

-- Every site simultaneous. A charge with identity u sees both centres
-- the same way before the crossing and sees its own differently afterwards.
section Charge
open Interior.Mutual Interior.Revision Interior.Witness
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
def mark (x u : V) (b : Bool) := if b then x+u else x
theorem unmark (x u : V) (b : Bool) : mark (mark x u b) u b = x := by
  cases b <;> simp [mark,add_assoc,twice]

theorem wings (a b y : V) (d : Bool) :
    mark a y d + mark b y d = a+b := by
  cases d
  · rfl
  · change (a+y)+(b+y) = _
    rw [add_add_add_comm,twice,add_zero]

include alt in
theorem localCharge (a x y u v : V) (ax : B a x = 1) (ay : B a y = 1)
    (au : B a u = 1) (av : B a v = 0) (yx : B y x = 1)
    (yu : B y u = 0) (yv : B y v = 0) (p d : Bool) :
    B (mark a y d) (mark x u (p ^^ d)) = (if p then 0 else 1) ∧
    B (mark a y d) (mark y v (p ^^ d)) = 1 := by
  cases p <;> cases d <;>
    simp only [mark,Bool.false_xor,Bool.true_xor,Bool.not_true,Bool.not_false,
      Bool.false_eq_true,ite_true,ite_false,map_add,LinearMap.add_apply,
      ax,ay,au,av,yx,yu,yv,alt,twice,add_zero,zero_add,and_self]

theorem crossCharge (a c x y : V) (ac : B a c = 0) (ax : B a x = 1)
    (yc : B y c = 1) (yx : B y x = 1) (d : Bool) :
    B (mark a y d) (mark c x d) = if d then 1 else 0 := by
  cases d
  · exact ac
  · change B (a+y) (c+x) = 1
    rw [map_add B,LinearMap.add_apply,map_add,map_add,ac,ax,yc,yx,twice,zero_add,add_zero]

include alt in
theorem turnWing (a y : V) (ay : B a y = 1) (d h : Bool) :
    (if h then turn B y (mark a y d) else mark a y d) = mark a y (d ^^ h) := by
  cases d <;> cases h <;>
    simp [mark,turn,ay,alt,add_assoc,twice]

-- The two turns on a centre commute, since the controls y and y+u are orthogonal.
include alt in
theorem turnCentre (x u y : V) (xy : B x y = 1) (xu : B x u = 0)
    (uy : B u y = 0) (l : Bool) :
    turn B (y+u) (turn B y (mark x u l)) = mark x u (!l) ∧
    turn B y (turn B (y+u) (mark x u l)) = mark x u (!l) := by
  have hy := (sym B alt y u).trans uy
  have wy : B (mark x u l) y = 1 := by cases l <;> simp [mark,xy,uy]
  have wu : B (mark x u l) u = 0 := by cases l <;> simp [mark,xu,alt]
  have yz : B y (y+u) = 0 := by rw [map_add,alt,hy,zero_add]
  have zy := (sym B alt _ _).trans yz
  have wz : B (mark x u l) (y+u) = 1 := by rw [map_add,wy,wu,add_zero]
  have j : B (turn B y (mark x u l)) (y+u) = 1 := by rw [Interior.Revision.response,wz,yz,mul_zero,add_zero]
  have k : B (turn B (y+u) (mark x u l)) y = 1 := by rw [Interior.Revision.response,wy,zy,mul_zero,add_zero]
  have end0 : mark x u l + u = mark x u (!l) := by cases l <;> simp [mark,add_assoc,twice]
  constructor
  · rw [turn,j,one_smul,turn,wy,one_smul,add_assoc,← add_assoc y y,twice,zero_add,end0]
  · rw [turn,k,one_smul,turn,wz,one_smul,add_assoc,add_right_comm y u,twice,zero_add,end0]
end Charge


theorem spatialPeriod (N : Nat) (pos : 0 < N) (i : Int) :
    cell (ringSeed N) (i+N) = cell (ringSeed N) i := by
  simp only [cell,ringSeed,pack,Bool.xor_self,show i+N+1 = i+1+N by omega,opposite N pos]
  exact congrArg (Prod.mk false) ((by decide +kernel : ∀ a b : Bool,
    ((!a) ^^ (!b)) = (a ^^ b)) _ _)

theorem firstBond (N : Nat) (pos : 0 < N) (i : Int) (lo : 0 ≤ i) (hi : i < N) :
    cell (ringSeed N) i = (false,decide (i=0)) := by
  have h : ∀ j : Int, 1 ≤ j → j ≤ N → band N j = true := by
    intro j j1 jn
    unfold band
    rw [Int.ediv_eq_zero_of_lt (by omega) (by omega)]
    rfl
  simp only [cell,ringSeed,pack,Bool.xor_self,h (i+1) (by omega) (by omega)]
  by_cases g : i=0
  · have k := opposite N pos 0
    rw [zero_add,h _ (by omega) (by omega)] at k
    have b : band N 0 = false := by cases z : band N 0 <;> simp [z] at k ⊢
    rw [g,b]; rfl
  · rw [h i (by omega) hi.le]; simp [g]

-- Two transported bond channels constrain the local reading up to a constant.
def sameBonds (a b : Field) := ∀ i, a.d i = b.d i ∧ e a i = e b i
theorem pinned {a b : Field} (h : sameBonds a b) (k : Int) (pin : a.p k = b.p k) : a=b := by
  have link : ∀ i : Int, a.p i = b.p i ↔ a.p (i+1) = b.p (i+1) := by
    intro i
    obtain ⟨d,u⟩ := h i
    unfold e at u
    rw [d] at u
    exact (by decide +kernel : ∀ x y z v w : Bool, (x ^^ y ^^ z) = (x ^^ v ^^ w) →
      (y=v ↔ z=w)) _ _ _ _ _ u
  have step : ∀ n : Nat, a.p (k+n) = b.p (k+n) ∧ a.p (k-n) = b.p (k-n) := by
    intro n
    induction n with
    | zero => simp [pin]
    | succ n ih =>
      constructor
      · rw [show k+(↑(n+1) : Int) = k+n+1 by omega]
        exact (link _).mp ih.1
      · apply (link _).mpr
        rw [show k-(↑(n+1) : Int)+1 = k-n by omega]
        exact ih.2
  apply fields
  · intro i
    by_cases pos : k ≤ i
    · have t := (step (i-k).natAbs).1
      rwa [show k+↑(i-k).natAbs = i by omega] at t
    · have t := (step (k-i).natAbs).2
      rwa [show k-↑(k-i).natAbs = i by omega] at t
  · intro i; exact (h i).1

def bonds (a : Field) := fun i => (a.d i,e a i)
def uniform (b : Bool) : Field := ⟨fun _ => b,fun _ => false⟩
theorem pinMinimum {M : Type} (tag : Field → M) (k : Int) :
    (Recovers (fun a => (bonds a,tag a)) id → tag (uniform false) ≠ tag (uniform true)) ∧
    Recovers (fun a => (bonds a,a.p k)) id := by
  constructor
  · intro h eq
    have z : bonds (uniform false) = bonds (uniform true) := by funext i; rfl
    have p0 := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext z eq)
    exact Bool.false_ne_true (congrArg (fun a => a.p k) p0)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b eq
    apply pinned _ k (congrArg Prod.snd eq)
    intro i
    have z : bonds a i = bonds b i := congrFun (congrArg Prod.fst eq) i
    exact ⟨congrArg Prod.fst z,congrArg Prod.snd z⟩

-- The pin is unnecessary for a bounded-range law that leaves blank space blank.
def localRule (r : Nat) (G : Field → Field) :=
  ∀ (a b : Field) (i : Int), (∀ j : Int, (j-i).natAbs ≤ r → cell a j = cell b j) →
    (G a).p i = (G b).p i

theorem forced (G : Field → Field) (r : Nat) (loc : localRule r G)
    (quiet : G (uniform false) = uniform false)
    (right : ∀ s i, (G s).d i = s.d (i-1))
    (left : ∀ s i, e (G s) i = e s (i+1)) : G = Fwd := by
  have transport : ∀ a, sameBonds (G a) (Fwd a) :=
    fun a i => ⟨right a i,(left a i).trans (shift _ _).symm⟩
  funext a
  apply fields
  · intro i
    let b : Field := ⟨fun j => if j ≤ i+r+1 then a.p j else false,
                       fun j => if j ≤ i+r+1 then a.d j else false⟩
    let k := i+2*r+3
    have near : (G a).p i = (G b).p i := by
      apply loc
      intro j hj
      simp [cell,b,show j ≤ i+(r:Int)+1 by omega]
    have far0 : (G b).p k = (G (uniform false)).p k := by
      apply loc
      intro j hj
      simp [cell,b,uniform,show ¬j ≤ i+(r:Int)+1 by unfold k at hj; omega]
    rw [quiet] at far0
    have agree : G b = Fwd b := by
      apply pinned (transport b) k
      rw [far0]
      simp only [uniform,Fwd,b,ite_eq_right (show ¬k+1 ≤ i+(r:Int)+1 by unfold k;omega),
        ite_eq_right (show ¬k ≤ i+(r:Int)+1 by unfold k;omega),ite_eq_right (show ¬k-1 ≤ i+(r:Int)+1 by unfold k;omega)]
      rfl
    rw [near,agree]
    simp only [Fwd,b,ite_eq_left (show i+1 ≤ i+(r:Int)+1 by omega),ite_eq_left (show i ≤ i+(r:Int)+1 by omega),
      ite_eq_left (show i-1 ≤ i+(r:Int)+1 by omega)]
  · exact right a


theorem realized : localRule 1 Fwd ∧ Fwd (uniform false) = uniform false ∧
    (∀ s i, (Fwd s).d i = s.d (i-1)) ∧ (∀ s i, e (Fwd s) i = e s (i+1)) := by
  refine ⟨?_,rfl,fun _ _ => rfl,shift⟩
  intro a b i eq
  have p : a.p (i+1) = b.p (i+1) := congrArg Prod.fst (eq (i+1) (by omega))
  have d : a.d (i-1) = b.d (i-1) := congrArg Prod.snd (eq (i-1) (by omega))
  have c : a.d i = b.d i := congrArg Prod.snd (eq i (by omega))
  simp only [Fwd,p,d,c]

-- If ambiguity is gone forever on each ray, it still existed at the centre.
theorem witness (n : Nat) (pos : 0 < n) (j : Int) (hit : j=0 ∨ j=1) :
    (seed [0]).p j = false ∧
    (Fwd^[n] (seed [0])).p j = true ∧ (Back^[n] (seed [0])).p j = true ∧
    Back^[n] (Fwd^[n] (seed [0])) = seed [0] := by
  have h := (single j n).mpr (by omega)
  exact ⟨blank _ _,h,(paired _ _ _).symm.trans h,by rw [rewind _ _ le_rfl,Nat.sub_self]; rfl⟩

-- Local spacetime equation. Read any three corners of a diamond.
abbrev Law := Bool → Bool → Bool → Bool
def wave (a b c : Bool) := a ^^ b ^^ c
def rival (a b c : Bool) := a ^^ (b && c)
def reversibleTime (g : Law) := ∀ l r, g false l r ≠ g true l r
def symmetricSpace (g : Law) := ∀ a l r, g a l r = g a r l
def steady (g : Law) := ∀ a, g a a a = a
def interacts (g : Law) := ∃ a l r, g a l r ≠ a
def solveSpace (g : Law) := (∀ a r, g a false r ≠ g a true r) ∧
                            (∀ a l, g a l false ≠ g a l true)

theorem form (g : Law) (rev : reversibleTime g) (a l r : Bool) :
    g a l r = (a ^^ g false l r) := by
  cases a
  · simp
  · exact (by decide +kernel : ∀ u v : Bool, u ≠ v → v = (true ^^ u)) _ _ (rev l r)

theorem weakRigidity (g : Law) (rev : reversibleTime g) (space : symmetricSpace g)
    (flat : steady g) (live : interacts g) : g = wave := by
  have lo := flat false
  have hi : g false true true = false :=
    (by decide +kernel : ∀ u v : Bool, u ≠ v → v = true → u=false) _ _
      (rev true true) (flat true)
  have mix : g false false true = true := by
    by_contra h
    have m := (by decide +kernel : ∀ u : Bool, u ≠ true → u=false) _ h
    obtain ⟨a,l,r,ne⟩ := live
    have z : g false l r = false := by
      cases l <;> cases r
      · exact lo
      · exact m
      · exact (space _ _ _).trans m
      · exact hi
    exact ne (by rw [form g rev a l r,z,Bool.xor_false])
  funext a l r
  rw [form g rev a l r]
  have z : g false l r = (l ^^ r) := by
    cases l <;> cases r
    · exact lo
    · exact mix
    · exact (space _ _ _).trans mix
    · exact hi
  rw [z, wave, Bool.xor_assoc]

theorem anyCorner (g : Law) (rev : reversibleTime g) (space : solveSpace g)
    (blank0 : g false false false = false) : g = wave := by
  have a : g false true false = true := by
    have k := space.1 false false
    rw [blank0] at k
    cases h : g false true false <;> simp [h] at k ⊢
  have b : g false false true = true := by
    have k := space.2 false false
    rw [blank0] at k
    cases h : g false false true <;> simp [h] at k ⊢
  have c : g false true true = false := by
    have k := space.1 false true
    rw [b] at k
    cases h : g false true true <;> simp [h] at k ⊢
  funext u l r
  rw [form g rev u l r]
  cases l <;> cases r <;> simp [a,b,c,blank0,wave]

theorem corners : reversibleTime wave ∧ solveSpace wave ∧
    symmetricSpace wave ∧ steady wave ∧ interacts wave ∧
    (∀ a b c, wave (wave a b c) b c = a ∧ wave a (wave a b c) c = b ∧
      wave a b (wave a b c) = c) := by
  unfold reversibleTime solveSpace symmetricSpace steady interacts
  decide +kernel

theorem diamond (s : Field) (i : Int) :
    (Fwd s).p i = wave ((Back s).p i) (s.p (i-1)) (s.p (i+1)) := by
  exact (by decide +kernel : ∀ a b c d : Bool, (a ^^ b ^^ c) = wave (d ^^ b ^^ c) d a) _ _ _ _

theorem competitor : reversibleTime rival ∧ symmetricSpace rival ∧
    rival false false false = false ∧ interacts rival ∧ ¬ steady rival ∧ ¬ solveSpace rival ∧
    (∀ a b c, rival (rival a b c) b c = a) := by
  unfold reversibleTime symmetricSpace interacts steady solveSpace
  decide +kernel

def pulse (i : Int) := decide (i=0 ∨ i=1)
def flicker (n : Nat) (i : Int) := if n%2=0 then false else pulse i
theorem flickers (n : Nat) (i : Int) :
    flicker (n+2) i = rival (flicker n i) (flicker (n+1) (i-1)) (flicker (n+1) (i+1)) := by
  have h : (pulse (i-1) && pulse (i+1)) = false := by
    simp [pulse]; omega
  have k : (n+2)%2=n%2 := by omega
  unfold flicker rival
  rw [k]
  by_cases t : (n+1)%2=0
  · simp [t]
  · simp [t,h]

theorem sameStart (i : Int) : flicker 0 i = (seed [0]).p i ∧
    flicker 1 i = (Fwd (seed [0])).p i := by
  constructor
  · rw [blank]; rfl
  · change pulse i = (Fwd^[1] (seed [0])).p i
    rw [Bool.eq_iff_iff,single]
    simp [pulse]; omega

-- AXIOMS
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms distinctTimes
#print axioms capacity
#print axioms finiteNo
#print axioms timeEven
#print axioms noAbsolute
#print axioms fields
#print axioms inverse
#print axioms reverseTwice
#print axioms shift
#print axioms reversal
#print axioms balanced
#print axioms propagate
#print axioms blank
#print axioms symmetric
#print axioms paired
#print axioms crossing
#print axioms cone
#print axioms initialBond
#print axioms settle
#print axioms oddIff
#print axioms single
#print axioms spatial
#print axioms mirrorSeed
#print axioms guarded
#print axioms reciprocal
#print axioms roleRepair
#print axioms localFormula
#print axioms indistinguishable
#print axioms fateRepair
#print axioms plateau
#print axioms rewind
#print axioms ageSeparated
#print axioms ageRepair
#print axioms boundedAge
#print axioms opposite
#print axioms ringReturn
#print axioms ringWindow
#print axioms ringSharp
#print axioms finiteEvenEventually
#print axioms cannotSeal
#print axioms unmark
#print axioms wings
#print axioms localCharge
#print axioms crossCharge
#print axioms turnWing
#print axioms turnCentre
#print axioms spatialPeriod
#print axioms firstBond
#print axioms pinned
#print axioms pinMinimum
#print axioms forced
#print axioms realized
#print axioms witness
#print axioms form
#print axioms weakRigidity
#print axioms anyCorner
#print axioms corners
#print axioms diamond
#print axioms competitor
#print axioms flickers
#print axioms sameStart
end Reciprocal
