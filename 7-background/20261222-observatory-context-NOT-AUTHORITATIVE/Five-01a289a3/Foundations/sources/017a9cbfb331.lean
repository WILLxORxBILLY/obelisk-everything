import Obelisk
import Enactment
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Universal.Exchange.fixed

namespace Efficacy
variable {P I : Type} [DecidableEq P]

def Recovers {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {v // ∃ x, f x = v} → Z, ∀ x, d ⟨f x,x,rfl⟩ = g x

def T (a b z : P) : P := if z = a then b else if z = b then a else z
theorem left (a b : P) : T a b a = b := by simp [T]
theorem right (a b : P) : T a b b = a := by
  by_cases e : b = a <;> simp [T,e]
theorem still {a b z : P} (h : z ≠ a) (k : z ≠ b) : T a b z = z := by simp [T,h,k]
theorem same (a z : P) : T a a z = z := by
  by_cases e : z = a <;> simp [T,e]
theorem twice (a b z : P) : T a b (T a b z) = z := by
  by_cases h : z = a
  · rw [h,left,right]
  by_cases k : z = b
  · rw [k,right,left]
  rw [still h k,still h k]
theorem injectT (a b : P) : Function.Injective (T a b) := by
  intro u v e
  exact (twice a b u).symm.trans ((congrArg (T a b) e).trans (twice a b v))

abbrev Law (P : Type) := P → P → P → P
def Neutral (f : Law P) : Prop :=
  ∀ u v a b z, T u v (f a b z) = f (T u v a) (T u v b) (T u v z)
def Closed (f : Law P) := ∀ a b z, f a b z = a ∨ f a b z = b ∨ f a b z = z
def Undoable (f : Law P) := ∀ a b, Function.Injective (f a b)
def Room (P : Type) := ∀ a b c d : P, ∃ e, e ≠ a ∧ e ≠ b ∧ e ≠ c ∧ e ≠ d

theorem neutral : Neutral (T (P:=P)) := by
  intro u v a b z
  by_cases h : z = a
  · rw [h,left,left]
  by_cases k : z = b
  · rw [k,right,right]
  rw [still h k, still (mt (@injectT P _ u v z a) h) (mt (@injectT P _ u v z b) k)]
theorem noCreation {f : Law P} (n : Neutral f) (r : Room P) : Closed f := by
  intro a b z
  by_cases h : f a b z = a
  · exact .inl h
  by_cases k : f a b z = b
  · exact .inr (.inl k)
  refine .inr (.inr (Classical.byContradiction fun l => ?_))
  obtain ⟨e,ea,eb,ez,en⟩ := r a b z (f a b z)
  have t := n (f a b z) e a b z
  rw [left, still (Ne.symm h) ea.symm, still (Ne.symm k) eb.symm, still (Ne.symm l) ez.symm] at t
  exact en t

omit [DecidableEq P] in
theorem freeOutside {f : Law P} (c : Closed f) (u : Undoable f) (a b z : P)
    (ha : z ≠ a) (hb : z ≠ b) : f a b z = z := by
  have A : f a b a = a ∨ f a b a = b := by
    rcases c a b a with e|e|e <;> first | exact .inl e | exact .inr e
  have B : f a b b = a ∨ f a b b = b := by
    rcases c a b b with e|e|e <;> first | exact .inl e | exact .inr e
  rcases c a b z with h|h|h
  · rcases A with x|x
    · exact (ha (u a b (h.trans x.symm))).elim
    rcases B with y|y
    · exact (hb (u a b (h.trans y.symm))).elim
    have e := u a b (x.trans y.symm)
    subst b
    exact (ha (u a a (h.trans x.symm))).elim
  · rcases B with y|y
    · rcases A with x|x
      · have e := u a b (x.trans y.symm)
        subst b
        exact (ha (u a a (h.trans x.symm))).elim
      exact (ha (u a b (h.trans x.symm))).elim
    exact (hb (u a b (h.trans y.symm))).elim
  · exact h

theorem transfer {f : Law P} (n : Neutral f) {a b : P} (ab : a ≠ b)
    (h : f a b a = b) (c d : P) (cd : c ≠ d) : f c d c = d := by
  have l := n a c a b a
  rw [h,left] at l
  have k : c ≠ T a c b := by
    intro bad
    exact ab (injectT a c ((left a c).trans bad))
  have t := n (T a c b) d c (T a c b) c
  rw [← l,left,still k cd] at t
  exact t.symm

theorem rigidity {f : Law P} (n : Neutral f) (c : Closed f) (u : Undoable f) :
    f = (fun _ _ z => z) ∨ f = T := by
  have B (a b : P) : f a b b = T a b (f a b a) := by
    -- Equivariance alone interchanges argument order. Injectivity fixes the second image.
    by_cases h : a = b
    · subst b
      rw [same]
    rcases c a b a with i|i|i <;> rcases c a b b with j|j|j <;>
      first | exact (h (u a b (i.trans j.symm))).elim | rw [i,j,left] | rw [i,j,right]
  by_cases e : ∃ a b : P, a ≠ b ∧ f a b a = b
  · right
    obtain ⟨a,b,ab,h⟩ := e
    have t (i j : P) : f i j i = j := by
      by_cases k : i = j
      · subst j
        rcases c i i i with q|q|q <;> exact q
      exact transfer n ab h i j k
    funext i j z
    by_cases s : z = i
    · rw [s,t,left]
    by_cases w : z = j
    · rw [w,B,t,right]
    rw [freeOutside c u i j z s w,still s w]
  · left
    funext i j z
    have t : f i j i = i := by
      rcases c i j i with q|q|q
      · exact q
      · by_cases k : i = j
        · exact q.trans k.symm
        exact (e ⟨i,j,k,q⟩).elim
      · exact q
    by_cases s : z = i
    · exact s.symm ▸ t
    by_cases w : z = j
    · rw [w,B,t,left]
    exact freeOutside c u i j z s w

theorem portBoundary (L : Universal.Exchange P) {a b : P} (h : a ≠ b) :
    L.s a b a ≠ T a b a := by
  rw [(L.fixed _ _ h _).mpr (.inl rfl),left]
  exact h
end Efficacy


namespace Efficacy
variable {P I : Type} [DecidableEq P]
theorem exactLaws (r : Room P) (f : Law P) :
    Neutral f ∧ Undoable f ↔ f = (fun _ _ z => z) ∨ f = T := by
  constructor
  · exact fun h => rigidity h.1 (noCreation h.1 r) h.2
  · rintro (rfl|rfl)
    · exact ⟨fun _ _ _ _ _ => rfl,fun _ _ _ _ e => e⟩
    exact ⟨neutral,injectT⟩
theorem five : Room (Fin 5) := by unfold Room; decide +kernel
theorem oneSender (f : P → P → P) (r : Room P)
    (n : ∀ u v a z, T u v (f a z) = f (T u v a) (T u v z))
    (h : ∀ a, Function.Injective (f a)) : ∀ a z, f a z = z := by
  have q := (exactLaws r (fun a _ z => f a z)).mp ⟨fun i j a _ z => n i j a z,fun a _ => h a⟩
  intro a z
  have k : f a z = (fun i (_ : P) t => f i t) a a z := rfl
  rcases q with e|e
  · rw [e] at k; exact k
  rw [e,same] at k
  exact k

structure Trial (I P : Type) where
  x : I → P
  z : P

def experiment (w : Trial I P) (q : List (I × I)) : P :=
  q.foldl (fun v t => T (w.x t.1) (w.x t.2) v) w.z
def responds (w : Trial I P) (q : List (I × I)) : Prop := experiment w q ≠ w.z
def pulse (w : Trial I P) (i j k : I) := responds w [(i,k),(j,k)]
def target (w : Trial I P) (i j : I) := w.x i ≠ w.x j
def shares (w : Trial I P) := ∃ k, w.z = w.x k
def quiet (w : Trial I P) := ∀ q, ¬responds w q
def live (w : Trial I P) := ∃ q, responds w q
theorem outside {w : Trial I P} (o : ¬shares w) (q : List (I × I)) :
    experiment w q = w.z := by
  have h (i) : w.z ≠ w.x i := fun e => o ⟨i,e⟩
  unfold experiment
  induction q with
  | nil => rfl
  | cons p q ih =>
    simp only [List.foldl_cons,still (h p.1) (h p.2)]
    exact ih
theorem two (x y a : P) :
    T y a (T x a a) = a ↔ x = y := by
  rw [right]
  exact ⟨fun e => injectT y a (e.trans (left y a).symm),fun e => e ▸ left y a⟩
theorem exposed (w : Trial I P) (s : shares w) (i j : I) :
    target w i j ↔ ∃ k, pulse w i j k := by
  constructor
  · obtain ⟨k,e⟩ := s
    intro ne
    refine ⟨k,?_⟩
    change T (w.x j) (w.x k) (T (w.x i) (w.x k) w.z) ≠ w.z
    rw [e]
    exact fun f => ne ((two _ _ _).mp f)
  · rintro ⟨k,h⟩ e
    apply h
    change T (w.x j) (w.x k) (T (w.x i) (w.x k) w.z) = w.z
    rw [e,twice]
theorem activation (w : Trial I P) :
    live w ↔ shares w ∧ ∃ i j, target w i j := by
  constructor
  · rintro ⟨q,h⟩
    refine ⟨Classical.byContradiction (fun ns => h (outside ns q)),?_⟩
    apply Classical.byContradiction; intro none
    have e (i j) : w.x i = w.x j :=
      Classical.byContradiction fun ne => none ⟨i,j,ne⟩
    apply h
    unfold experiment
    clear h; induction q with
    | nil => rfl
    | cons p q ih =>
      simp only [List.foldl_cons,e p.1 p.2,same]
      exact ih
  · rintro ⟨s,i,j,h⟩
    obtain ⟨k,t⟩ := (exposed w s i j).mp h
    exact ⟨_,t⟩
theorem copyAnswer (a : P) (x : I → P) (i j : I) :
    T (x j) a (T (x i) a a) ≠ a ↔ x i ≠ x j := not_congr (two _ _ _)

theorem quietEqual (w v : Trial I P) (h : quiet w) (k : quiet v) :
    responds w = responds v := by
  funext q
  exact propext ⟨fun e => (h q e).elim,fun e => (k q e).elim⟩

theorem sharedAgreement {w v : Trial I P} (h : shares w) (k : shares v)
    (e : responds w = responds v) : target w = target v := by
  funext i j
  apply propext
  rw [exposed w h,exposed v k]
  simp only [pulse,e]

theorem silentPrice {Y : Type} (aux : Trial I P → Y) :
    Recovers (fun w => (responds w,aux w)) target ↔
    ∀ w v, quiet w → quiet v → aux w = aux v → target w = target v := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h w v a b e => h w v (Prod.ext (quietEqual w v a b) e)
  · intro k w v e
    have eq : responds w = responds v := (Prod.mk.inj e).1
    by_cases h : live w
    · have j : live v := by unfold live; rw [← eq]; exact h
      exact sharedAgreement ((activation w).mp h).1 ((activation v).mp j).1 eq
    · exact k w v (fun q p => h ⟨q,p⟩) (fun q p => h ⟨q,eq.symm ▸ p⟩) (Prod.mk.inj e).2

def silentLabel (w : Trial I P) := target w
theorem minimum {Y : Type} :
    (∃ aux : Trial I P → Y, Recovers (fun w => (responds w,aux w)) target) ↔
    ∃ enc : {t // ∃ w : Trial I P, quiet w ∧ target w = t} → Y, Function.Injective enc
       ∧ (Nonempty (Trial I P) → Nonempty Y) := by
  constructor
  · rintro ⟨aux,a⟩
    let pick := fun t : {t // ∃ w : Trial I P, quiet w ∧ target w = t} =>
      Classical.choose t.property
    refine ⟨fun t => aux (pick t),?_,fun ⟨w⟩ => ⟨aux w⟩⟩
    intro t u e
    have h : quiet (pick t) ∧ target (pick t) = t.val := Classical.choose_spec t.property
    have k : quiet (pick u) ∧ target (pick u) = u.val := Classical.choose_spec u.property
    exact Subtype.ext (h.2.symm.trans (((silentPrice aux).mp a _ _ h.1 k.1 e).trans k.2))
  · classical
    rintro ⟨enc,inj,b⟩
    let aux := fun w : Trial I P => if h : quiet w then enc ⟨target w,w,h,rfl⟩ else
      Classical.choice (b ⟨w⟩)
    refine ⟨aux,(silentPrice aux).mpr ?_⟩
    intro w v h k e
    simp only [aux,h,k] at e
    exact congrArg Subtype.val (inj e)

def hidden (b : Bool) : Trial Bool (Fin 5) := ⟨fun i => if i && b then 2 else 1,0⟩
theorem hiddenQuiet (b : Bool) : quiet (hidden b) := by
  have no : ¬shares (hidden b) := by unfold shares; cases b <;> decide +kernel
  exact fun q f => f (outside no q)
theorem hiddenRepair {Y : Type} (e : Bool → Y) :
    Recovers (fun b => (responds (hidden b),e b)) (fun b => target (hidden b) false true) ↔
    e false ≠ e true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k
    have t := h false true (Prod.ext (quietEqual _ _ (hiddenQuiet _) (hiddenQuiet _)) k)
    have yes : target (hidden true) false true := by unfold target; decide
    have no : ¬target (hidden false) false true := by unfold target; decide
    exact no (Eq.mpr t yes)
  · intro h b c e'
    have t := (Prod.mk.inj e').2
    cases b <;> cases c
    · rfl
    · exact (h t).elim
    · exact (h t.symm).elim
    · rfl
end Efficacy

namespace Efficacy
open Internal.Four Enact.Eight

def picture (b : Bool) : S := (0,b)
def full (x : S) (q : {p // Real p}) (y : S) := (q.val (x,y)).2

theorem twin (x : S) : full x = full (Z x) := by
  funext q y
  have h := congrArg Prod.snd (routedComm (realToRouted q.property) (x,y))
  exact h

theorem onlyColumn (x t : S) : full x = full t ↔ x.1 = t.1 := by
  constructor
  · intro e
    let q := (⟨exchangeCols,(oneInteraction _).mp exchangeBuilt⟩ : {p // Real p})
    have h := congrArg Prod.fst (congrFun (congrFun e q) base)
    exact h
  · rcases x with ⟨i,h⟩
    rcases t with ⟨j,b⟩
    intro e
    change i = j at e
    subst j
    cases h <;> cases b
    · rfl
    · exact twin (i,false)
    · exact (twin (i,false)).symm
    · rfl

theorem liveCounterexample :
    full (picture false) = full (picture true) ∧ D (picture false) base ≠ D (picture true) base ∧
    Real exchangeCols ∧ (exchangeCols ((0,false),base)).2 ≠ (exchangeCols ((1,false),base)).2 ∧
    (exchangeCols (base,(0,false))).1 ≠ (exchangeCols (base,(1,false))).1 := by
  exact ⟨(onlyColumn _ _).mpr rfl,by decide,(oneInteraction _).mp exchangeBuilt,by decide,by decide⟩

theorem floorCost {Y : Type} (aux : S → Y) :
    Recovers (fun x => (full x,aux x)) id ↔ ∀ i, aux (i,false) ≠ aux (i,true) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i e
    have k := h (i,false) (i,true) (Prod.ext ((onlyColumn _ _).mpr rfl) e)
    exact Bool.false_ne_true (congrArg Prod.snd k)
  · rintro h ⟨i,b⟩ ⟨j,c⟩ e
    have eq : i = j := (onlyColumn _ _).mp (Prod.mk.inj e).1
    subst j
    have k := (Prod.mk.inj e).2
    cases b <;> cases c
    · rfl
    · exact (h _ k).elim
    · exact (h _ k.symm).elim
    · rfl

theorem sharpBit : ¬Recovers full id ∧ Recovers (fun x => (full x,x.2)) id := by
  refine ⟨?_,(floorCost _).mpr (fun _ => Bool.false_ne_true)⟩
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (congrArg Prod.snd (h (picture false) (picture true) liveCounterexample.1))

variable {P : Type} [DecidableEq P]

def six (a b x y : P) := T x a (T y b (T y a (T x a (T y b (T x a a)))))
theorem sixLaw (a b x y : P) (ab : a ≠ b) :
    six a b x y = if x = y then a else b := by
  by_cases e : x = y
  · subst y
    unfold six
    rw [twice,twice,twice,ite_eq_left rfl]
  rw [ite_eq_right e]
  have ba := Ne.symm ab
  have d := Ne.symm e
  by_cases xa : x = a
  · subst x
    by_cases yb : y = b
    · subst y
      simp [six,T,ab,ba]
    simp [six,T,ab,ba,e]
  by_cases xb : x = b
  · subst x
    by_cases ya : y = a
    · subst y
      simp [six,T,ab,ba]
    simp [six,T,ab,e,d,ya,Ne.symm ya]
  by_cases ya : y = a
  · subst y
    simp [six,T,ba,xa,xb,Ne.symm xa,Ne.symm xb]
  by_cases yb : y = b
  · subst y
    simp [six,T,ab,ba,xb,Ne.symm xa,Ne.symm xb]
  simp [six,T,ba,e,xb,Ne.symm xa,Ne.symm xb,Ne.symm ya]

def bit (a b : P) (v : Bool) := if v then b else a
def gate (a b c x y : P) := T b c (T a x (T a c (T a y (T a c (T a x a)))))
theorem conjunction (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (u v : Bool) :
    gate a b c (bit a b u) (bit a b v) = bit a b (u && v) := by
  cases u <;> cases v <;> simp [gate,bit,T,ab,ac,bc,Ne.symm ab,Ne.symm ac,Ne.symm bc]

def linear (f : Bool → Bool → Bool) :=
  f true true = T (f true false) (f false true) (f false false)
inductive Generated : (Bool → Bool → Bool) → Prop where
  | const (b : Bool) : Generated (fun _ _ => b)
  | x : Generated (fun x _ => x)
  | y : Generated (fun _ y => y)
  | join {f g h} : Generated f → Generated g → Generated h →
      Generated (fun i j => T (f i j) (g i j) (h i j))

theorem linearity {f} (h : Generated f) : linear f := by
  induction h with
  | const b => exact (same b b).symm
  | x => rfl
  | y => rfl
  | join _ _ _ a b c =>
    unfold linear at *
    simp only [a,b,c]
    have e : ∀ i j k l m n p q r : Bool,
        T (T i j k) (T l m n) (T p q r) = T (T i l p) (T j m q) (T k n r) := by decide +kernel
    exact e _ _ _ _ _ _ _ _ _
theorem binaryLimit : ¬Generated (fun u v => u && v) := by
  intro h
  exact Bool.false_ne_true (linearity h).symm
end Efficacy


namespace Efficacy
variable {X U O : Type}

def future (step : U → X → X) (answer : X → O) (x : X) (q : List U) :=
  answer (q.foldl (fun y u => step u y) x)
def Stable (step : U → X → X) (R : X → X → Prop) :=
  ∀ u x y, R x y → R (step u x) (step u y)
def Unsplit (step : U → X → X) :=
  ∀ R : X → X → Prop, Equivalence R → Stable step R →
    (∀ x y, R x y) ∨ (∀ x y, R x y → x = y)

theorem futureStable (step : U → X → X) (answer : X → O) :
    Stable step (fun x y => future step answer x = future step answer y) := by
  intro u x y h
  funext q
  exact congrFun h (u::q)
theorem largest {step : U → X → X} {answer : X → O} {R : X → X → Prop}
    (s : Stable step R) (h : ∀ x y, R x y → answer x = answer y) :
    ∀ x y, R x y → future step answer x = future step answer y := by
  intro x y e
  funext q
  induction q generalizing x y with
  | nil => exact h x y e
  | cons u q ih => exact ih _ _ (s u _ _ e)

def advance (u : U) (f : List U → O) (q : List U) := f (u :: q)
theorem realization (step : U → X → X) (answer : X → O) (u : U) (x : X) :
    future step answer x [] = answer x ∧
    advance u (future step answer x) = future step answer (step u x) := ⟨rfl,rfl⟩

theorem profileMinimum (step : U → X → X) (answer : X → O) {V : Type} (read : X → V) :
    Recovers read (future step answer) ↔
      ∀ x y, (∃ q, future step answer x q ≠ future step answer y q) → read x ≠ read y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro h x y ⟨q,k⟩ e
    exact k (congrFun (h x y e) q)
  · intro h x y e
    funext q
    exact Classical.byContradiction fun k => h x y ⟨q,k⟩ e

theorem fundamental (step : U → X → X) :
    Unsplit step ↔ ∀ a : X → Bool, (∃ x y, a x ≠ a y) →
      Recovers (future step a) id := by
  constructor
  · rintro k a ⟨x,y,neq⟩
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    rcases k (fun x y => future step a x = future step a y) ⟨fun _ => rfl,fun h => h.symm,fun a b => a.trans b⟩ (futureStable step a) with full|sep
    · exact (neq (congrFun (full x y) [])).elim
    exact sep
  · classical
    intro k R e h
    by_cases t : ∀ x y, R x y
    · exact .inl t
    obtain ⟨p,z⟩ := Classical.not_forall.mp t
    obtain ⟨q,v⟩ := Classical.not_forall.mp z
    let a := fun x => decide (R p x)
    have neq : a p ≠ a q := by simp [a,e.refl p,v]
    have r := k a ⟨p,q,neq⟩
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at r
    right
    intro x y xy
    apply r
    refine largest h ?_ _ _ xy
    intro i j ij
    have same : R p i ↔ R p j := ⟨fun f => e.trans f ij,fun f => e.trans f (e.symm ij)⟩
    simp [a,same]

theorem unsplitExample : Unsplit (fun (_ : Unit) (x : Bool) => x) := by
  intro R e _
  by_cases h : R false true
  · left; intro x y; cases x <;> cases y <;> first | exact e.refl _ | exact h | exact e.symm h
  · right; intro x y k
    cases x <;> cases y <;> first | rfl | exact (h k).elim | exact (h (e.symm k)).elim
end Efficacy

namespace Efficacy
variable {P I : Type} [DecidableEq P]

/-- Only different charge positions participate. Equality of carried values is permitted. -/
def fired (x : I → P) (i j k : I) :=
  i ≠ j ∧ i ≠ k ∧ j ≠ k ∧ T (x j) (x k) (x i) ≠ x i
def diverse (x : I → P) := ∃ i j, x i ≠ x j
def relation (x : I → P) (i j : I) := x i = x j

theorem doubleWitness (x : I → P) (d : diverse x) (i j : I) :
    x i = x j ↔ i = j ∨ ∃ k, fired x i j k ∧ fired x j i k := by
  constructor
  · intro e
    by_cases ij : i = j
    · exact .inl ij
    have other : ∃ k, x i ≠ x k := by
      obtain ⟨r,s,h⟩ := d
      by_cases a : x i = x r
      · exact ⟨s,fun b => h (a.symm.trans b)⟩
      exact ⟨r,a⟩
    obtain ⟨k,t⟩ := other
    have ik : i ≠ k := fun u => t (congrArg x u)
    have jk : j ≠ k := fun u => t (e.trans (congrArg x u))
    right
    refine ⟨k,⟨ij,ik,jk,?_⟩,⟨Ne.symm ij,jk,ik,?_⟩⟩ <;> rw [← e,left] <;> exact t.symm
  · rintro (rfl|⟨k,a,b⟩)
    · rfl
    apply Classical.byContradiction
    intro h
    have s : x i = x k := Classical.byContradiction fun n => a.2.2.2 (still h n)
    have t : x j = x k := Classical.byContradiction fun n => b.2.2.2 (still (Ne.symm h) n)
    exact h (s.trans t.symm)

theorem allRoles :
    Recovers (fun x : {x : I → P // diverse x} => fired x.val) (fun x => relation x.val) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  funext i j
  apply propext
  unfold relation
  rw [doubleWitness _ x.property,doubleWitness _ y.property,e]

theorem allSilent (x : I → P) :
    (∀ i j k, ¬fired x i j k) ↔ (∀ i j, x i = x j) ∨ Function.Injective x := by
  constructor
  · intro h
    by_cases d : diverse x
    · right
      intro i j e
      rcases (doubleWitness x d i j).mp e with r|⟨k,r,_⟩
      · exact r
      exact (h i j k r).elim
    exact .inl fun i j => Classical.byContradiction fun e => d ⟨i,j,e⟩
  · rintro (c|f) i j k h
    · exact h.2.2.2 (by rw [c j k,same])
    exact h.2.2.2 (still (mt (@f i j) h.1) (mt (@f i k) h.2.1))

theorem allCost {Y : Type} (extra : (I → P) → Y) :
    Recovers (fun x => (fired x,extra x)) relation ↔
    ∀ x y, (∀ i j, x i = x j) → Function.Injective y → extra x = extra y →
      relation x = relation y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y c f e
    have eq : fired x = fired y := by
      funext i j k
      exact propext ⟨fun r => ((allSilent x).mpr (.inl c) i j k r).elim,
        fun r => ((allSilent y).mpr (.inr f) i j k r).elim⟩
    exact h _ _ (Prod.ext eq e)
  · intro h x y e
    have eq : fired x = fired y := (Prod.mk.inj e).1
    have s := (Prod.mk.inj e).2
    have cv (w : I → P) (n : ¬diverse w) : ∀ i j, w i = w j :=
      fun i j => Classical.byContradiction fun k => n ⟨i,j,k⟩
    have mixed (u v : I → P) (a : ¬diverse u) (b : diverse v)
        (r : fired u = fired v) (g : extra u = extra v) : relation u = relation v := by
      have q := (allSilent u).mpr (.inl (cv _ a))
      rw [r] at q
      rcases (allSilent v).mp q with c|f
      · obtain ⟨i,j,k⟩ := b
        exact (k (c i j)).elim
      exact h _ _ (cv _ a) f g
    by_cases a : diverse x
    · by_cases b : diverse y
      · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp
          (allRoles (I:=I) (P:=P)) ⟨x,a⟩ ⟨y,b⟩ eq
      exact (mixed y x b a eq.symm s.symm).symm
    by_cases b : diverse y
    · exact mixed x y a b eq s
    funext i j
    exact propext ⟨fun _ => cv _ b i j,fun _ => cv _ a i j⟩

theorem oneExtra :
    Recovers (fun x : I → P => (fired x,diverse x)) relation := by
  apply (allCost _).mpr
  intro x y c _ e
  have n : ¬diverse y := by
    rw [← e]
    rintro ⟨i,j,h⟩
    exact h (c i j)
  funext i j
  exact propext ⟨fun _ => Classical.byContradiction fun h => n ⟨i,j,h⟩,fun _ => c i j⟩

theorem necessary :
    ¬Recovers (fun x : Fin 5 → Fin 5 => fired x) relation := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e : fired (fun _ : Fin 5 => (0 : Fin 5)) = fired id := by
    funext i j k
    exact propext ⟨fun a => ((allSilent _).mpr (.inl (fun _ _ => rfl)) i j k a).elim,
      fun b => ((allSilent id).mpr (.inr (fun _ _ t => t)) i j k b).elim⟩
  have q := congrFun (congrFun (h _ _ e) 0) 1
  exact (by decide : (0 : Fin 5) ≠ 1) (Eq.mp q rfl)
end Efficacy


namespace Efficacy
def three (b : Bool) : Trial (Fin 3) (Fin 5) :=
  ⟨fun i => if i = 0 then 0 else if i = 1 then 1 else if b then 2 else 1,0⟩
def single (b : Bool) (i j : Fin 3) := responds (three b) [(i,j)]
theorem oneFails :
    (∀ b, shares (three b) ∧ live (three b)) ∧ single false = single true ∧
    (∀ b, pulse (three b) 1 2 0 ↔ b = true) := by
  refine ⟨fun b => ⟨⟨0,rfl⟩,⟨[(0,1)],?_⟩⟩,?_,?_⟩
  · cases b <;> unfold responds experiment <;> decide +kernel
  · funext i j
    apply propext
    revert i j
    unfold single responds experiment
    decide +kernel
  · unfold pulse responds experiment
    decide +kernel

theorem depthPrice {Y : Type} (aux : Bool → Y) :
    Recovers (fun b => (single b,aux b)) id ↔ aux false ≠ aux true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true (Prod.ext oneFails.2.1 e))
  · intro h i j e
    have k := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact (h k).elim
    · exact (h k.symm).elim
    · rfl
theorem depthRepair : Recovers (fun b => (single b,pulse (three b) 1 2 0)) id := by
  apply (depthPrice _).mpr
  intro e
  exact Bool.false_ne_true ((oneFails.2.2 false).mp (Eq.mpr e ((oneFails.2.2 true).mpr rfl)))
end Efficacy

-- Reports
#print axioms Efficacy.left
#print axioms Efficacy.right
#print axioms Efficacy.still
#print axioms Efficacy.same
#print axioms Efficacy.twice
#print axioms Efficacy.injectT
#print axioms Efficacy.neutral
#print axioms Efficacy.noCreation
#print axioms Efficacy.freeOutside
#print axioms Efficacy.transfer
#print axioms Efficacy.rigidity
#print axioms Efficacy.portBoundary
#print axioms Efficacy.exactLaws
#print axioms Efficacy.five
#print axioms Efficacy.oneSender
#print axioms Efficacy.outside
#print axioms Efficacy.two
#print axioms Efficacy.exposed
#print axioms Efficacy.activation
#print axioms Efficacy.copyAnswer
#print axioms Efficacy.quietEqual
#print axioms Efficacy.sharedAgreement
#print axioms Efficacy.silentPrice
#print axioms Efficacy.minimum
#print axioms Efficacy.hiddenQuiet
#print axioms Efficacy.hiddenRepair
#print axioms Efficacy.twin
#print axioms Efficacy.onlyColumn
#print axioms Efficacy.liveCounterexample
#print axioms Efficacy.floorCost
#print axioms Efficacy.sharpBit
#print axioms Efficacy.sixLaw
#print axioms Efficacy.conjunction
#print axioms Efficacy.linearity
#print axioms Efficacy.binaryLimit
#print axioms Efficacy.futureStable
#print axioms Efficacy.largest
#print axioms Efficacy.realization
#print axioms Efficacy.profileMinimum
#print axioms Efficacy.fundamental
#print axioms Efficacy.unsplitExample
#print axioms Efficacy.doubleWitness
#print axioms Efficacy.allRoles
#print axioms Efficacy.allSilent
#print axioms Efficacy.allCost
#print axioms Efficacy.oneExtra
#print axioms Efficacy.necessary
#print axioms Efficacy.oneFails
#print axioms Efficacy.depthPrice
#print axioms Efficacy.depthRepair
