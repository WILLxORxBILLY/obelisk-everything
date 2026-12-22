import Obelisk
import Inner

open Reconstruction LocalReturn Inheritance Inner
namespace Selection

variable {V : Type} [DecidableEq V] {G H K : Graph V}

-- Fixed roles, no veto. The same ordered contact can perform the inverse.
theorem back (e : Move G) (eq : H.edge = turn G.edge e) :
    ∃ f : Move H, f.src = e.src ∧ f.dst = e.dst ∧ G.edge = turn H.edge f := by
  have ok : H.edge e.src e.dst = true := by simp [eq,turn,distinct e,G.loop,e.ok]
  refine ⟨⟨_,_,ok⟩,rfl,rfl,?_⟩
  change G.edge = turn H.edge e
  rw [eq,Implicit.twostep G.edge G.loop]

theorem append (a : Later G H) (b : Later H K) : Later G K := by
  induction b with
  | now => exact a
  | next _ e eq ih => exact .next ih e eq

theorem reverse (h : Later G H) : Later H G := by
  induction h with
  | now => exact .now _
  | next _ e eq ih =>
    obtain ⟨f,_,_,r⟩ := back e eq
    exact append (.next (.now _) f r) ih

def available (g : Graph V) (test : Graph V → Prop) :=
  ∃ k, Later g k ∧ test k

theorem reappears (h : Later G H) (test : Graph V → Prop) :
    available G test ↔ available H test := by
  constructor
  · rintro ⟨k,hk,w⟩
    exact ⟨k,append (reverse h) hk,w⟩
  · rintro ⟨k,hk,w⟩
    exact ⟨k,append h hk,w⟩

-- Any changing send with a quiet caller both destroys that response and
-- generates another available move. The underlying rank answer survives.
theorem exposed (e : Move G) (eq : H.edge = turn G.edge e)
    (changed : H.edge ≠ G.edge) {u : V} (caller : Quiet G.edge u e.src) :
    ¬ Quiet H.edge u e.src ∧ (Full H.edge ↔ Full G.edge) ∧
    ∃ f : Move H, G.edge = turn H.edge f ∧ turn H.edge f ≠ H.edge := by
  obtain ⟨f,_,_,r⟩ := back e eq
  refine ⟨?_,stable e eq,f,r,by rw [← r]; exact Ne.symm changed⟩
  rw [eq] at changed ⊢
  intro h
  exact ((LocalReturn.return_iff e changed h).mpr rfl) ⟨_,caller⟩

-- A specific collision at the level of completed role graphs.
def source : Graph N :=
  ⟨table [16,40,48,50,45,30],by decide +kernel,by decide +kernel⟩
def attempt (x : Bool) : Move source :=
  ⟨if x then 4 else 1,5,by cases x <;> decide +kernel⟩
def after (x : Bool) := turn source.edge (attempt x)
def swap (i : N) : N := if i = 0 then 2 else if i = 2 then 0 else i
def align (x : Bool) (i : N) := if x then swap i else i
def record (x : Bool) (i j : N) := after x (align x i) (align x j)
def retained (x : Bool) := Quiet (after x) 0 4
def probe (x : Bool) := source.edge (attempt x).src 0

theorem replacement :
    (∀ i, swap (swap i) = i) ∧ (∀ i j, record false i j = record true i j) ∧
    (∀ u v, Quiet source.edge u v ↔ u = 0 ∧ v = 4) ∧
    (∀ x u v, Quiet (after x) u v ↔ u = (if x then 2 else 0) ∧ v = 4) := by
  unfold Quiet
  decide +kernel

theorem same (x y : Bool) : record x = record y := by
  have eq : record false = record true := funext fun i => funext (replacement.2.1 i)
  cases x <;> cases y <;> simp [eq]

theorem decode (x : Bool) : retained x ↔ probe x = false := by
  unfold retained Quiet
  revert x
  decide +kernel

theorem repair {T : Type} (f : Bool → T) :
    Reads (fun x => (record x,f x)) retained ↔ f false ≠ f true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have h1 := h false true (Prod.ext (same _ _) eq)
    have yes : retained false := (decode false).mpr rfl
    rw [h1] at yes
    exact Bool.noConfusion ((decode true).mp yes)
  · intro ne x y h
    have e : f x = f y := (Prod.mk.inj h).2
    cases x <;> cases y <;> simp_all

theorem minimum :
    (¬ Reads record retained) ∧ Reads (fun x => (record x,probe x)) retained := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have yes : retained false := (decode false).mpr rfl
    rw [h false true (same _ _)] at yes
    exact Bool.noConfusion ((decode true).mp yes)
  · intro x y eq
    apply propext
    rw [decode,decode,(Prod.mk.inj eq).2]

-- A guarded panel of arbitrary one-bit questions about the two encounters.
def separates (_ : Unit) (test : Bool → Bool) := test false ≠ test true
theorem panel (s t : (Bool → Bool) → Prop) :
    ObeliskSearch.SameFuture separates s t ↔
    (ObeliskSearch.Hit (separates ()) s ↔ ObeliskSearch.Hit (separates ()) t) := by
  have h : ObeliskSearch.Irredundant separates :=
    fun _ _ neq => False.elim (neq (Subsingleton.elim _ _))
  rw [ObeliskSearch.memory_iff h]
  exact ⟨fun f => f (),fun f _ => f⟩
theorem actual : separates () probe := by unfold separates; decide +kernel


-- A local event can be intermittent. Every sighting in the reachable
-- component must be sound, and at least one must be possible.
def Signals (g : Graph V) (signal : Graph V → Bool → Prop) (b : Bool) :=
  available g (fun k => signal k b)

theorem witness (h : Later G H) (signal : Graph V → Bool → Prop)
    (truth : Bool) (start : Signals G signal truth)
    (sound : ∀ k, Later G k → ∀ b, signal k b → b = truth) (b : Bool) :
    Signals H signal b ↔ b = truth := by
  unfold Signals
  rw [← reappears h]
  constructor
  · rintro ⟨k,p,w⟩
    exact sound k p b w
  · rintro rfl
    exact start

-- Multiplicity is represented by repeating indices in a row.
variable {I : Type}
def total (v : I → Nat) (r : List I) := (r.map v).sum
def paths (M : I → List I) : Nat → I → Nat
  | 0, _ => 1
  | t+1, i => total (paths M t) (M i)

theorem transport {a b : Nat} {u v : I → Nat}
    (h : ∀ i, a * u i ≤ b * v i) (r : List I) :
    a * total u r ≤ b * total v r := by
  induction r with
  | nil => simp [total]
  | cons i r ih =>
    simp only [total,List.map_cons,List.sum_cons,Nat.mul_add] at *
    exact Nat.add_le_add (h i) ih

theorem growth (M : I → List I) (k a b : Nat)
    (h : ∀ i, a * paths M k i ≤ b * paths M (k+1) i) (t : Nat) (i : I) :
    a * paths M (k+t) i ≤ b * paths M (k+t+1) i := by
  induction t generalizing i with
  | zero => exact h i
  | succ _ ih => exact transport ih (M i)

theorem ceiling (M : I → List I) (k a b : Nat)
    (h : ∀ i, b * paths M (k+1) i ≤ a * paths M k i) (t : Nat) (i : I) :
    b * paths M (k+t+1) i ≤ a * paths M (k+t) i := by
  induction t generalizing i with
  | zero => exact h i
  | succ _ ih => exact transport ih (M i)

theorem lead {J : Type} (M : I → List I) (L : J → List J)
    (k a b : Nat) (ha : 0 < a)
    (lo : ∀ i, a * paths M k i ≤ b * paths M (k+1) i)
    (hi : ∀ j, b * paths L (k+1) j ≤ a * paths L k j)
    (i : I) (j : J) (win : paths L k j < paths M k i) (t : Nat) :
    paths L (k+t) j < paths M (k+t) i := by
  induction t with
  | zero => exact win
  | succ t ih =>
    have strict := Nat.mul_lt_mul_of_pos_left ih ha
    have z := Nat.lt_of_le_of_lt (ceiling L k a b hi t j)
      (Nat.lt_of_lt_of_le strict (growth M k a b lo t i))
    exact Nat.lt_of_mul_lt_mul_left z

end Selection

namespace Selection
def stage (b : Bool) (t : Fin 8) : Graph N :=
  ⟨table ((if b then [[38, 25, 9, 6, 2, 1], [38, 29, 43, 6, 2, 5], [58, 29, 42, 7, 3, 5], [58, 61, 42, 39, 35, 31], [26, 29, 10, 39, 35, 24], [18, 29, 2, 50, 43, 24], [16, 52, 2, 48, 43, 26], [16, 36, 2, 32, 33, 26]] else [[6, 57, 9, 6, 2, 2], [62, 57, 9, 7, 3, 3], [62, 61, 51, 3, 7, 7], [62, 45, 35, 19, 41, 23], [54, 45, 43, 54, 41, 31], [52, 4, 43, 52, 41, 29], [40, 4, 42, 53, 40, 29], [32, 4, 34, 32, 32, 29]])[t.val]!),
  by revert b t; decide +kernel, by revert b t; decide +kernel⟩
def actor (b : Bool) (t : Fin 7) : N :=
  ((if b then [0, 1, 0, 3, 1, 4, 5] else [1, 0, 0, 1, 2, 5, 5])[t.val]!)
def partner (b : Bool) (t : Fin 7) : N :=
  ((if b then [2, 0, 5, 5, 3, 1, 4] else [0, 2, 4, 3, 1, 0, 3])[t.val]!)
def action (b : Bool) (t : Fin 7) : Move (stage b t.castSucc) :=
  ⟨actor b t,partner b t,by revert b t; decide +kernel⟩

def neighbors (g : Graph N) (a : N) := (List.finRange 6).filter (g.edge a)
def dormant (g : Graph N) (a b : N) :=
  let l := (neighbors g a).erase b
  let r := (neighbors g b).erase a
  l.length != 1 && (l.length != 2 ||
    (!(r.length == 1 && r.all (fun i => l.contains i)) &&
      (l ++ r.filter (fun i => !l.contains i)).length < 4))

theorem seven :
    ∀ b (t : Fin 7), dormant (stage b t.castSucc) (actor b t) (partner b t) = true ∧
    ∀ i j, (stage b t.succ).edge i j =
      turn (stage b t.castSucc).edge (action b t) i j := by
  decide +kernel

theorem arrival (b : Bool) : Later (final b) (stage b 7) := by
  have base : final b = stage b 0 := by cases b <;> rfl
  have step (t : Fin 7) (h : Later (final b) (stage b t.castSucc)) :
      Later (final b) (stage b t.succ) :=
    .next h (action b t) (funext fun i => funext ((seven b t).2 i))
  have h : Later (final b) (stage b 0) := by rw [base]; exact .now _
  exact step 6 (step 5 (step 4 (step 3 (step 2 (step 1 (step 0 h))))))

def callers (g : Graph N) (v : N) :=
  (neighbors g v).filter (fun u => (neighbors g u).length == 1)
def yesAt (g : Graph N) (v : N) :=
  !(callers g v).isEmpty &&
    decide (2 ≤ ((neighbors g v).filter (fun u => !(callers g u).isEmpty)).length)
def noAt (g : Graph N) (v : N) := 2 ≤ (callers g v).length

theorem renewal :
    ∀ b, (∀ i j, ¬ Quiet (stage b 2).edge i j) ∧
    (∀ i j, (final b).edge i j = true → (stage b 7).edge i j = false) ∧
    (yesAt (stage b 7) 5 = true ↔ b = true) ∧
    (2 ≤ (callers (stage b 7) 5).length ↔ b = false) := by
  unfold Quiet
  decide +kernel

def fresh (b : Bool) (g : Graph N) :=
  (∀ i j, (final b).edge i j = true → g.edge i j = false) ∧
  (yesAt g 5 = true ↔ b = true) ∧ (noAt g 5 ↔ b = false)

theorem alwaysPossible (b : Bool) {g : Graph N} (h : Later (final b) g) :
    available g (fresh b) := by
  exact (reappears h _).mp ⟨_,arrival b,(renewal b).2⟩

theorem answerAtEnd (b : Bool) :
    yesAt (stage b 7) 5 = true ↔ lost b := by
  rw [(renewal b).2.2.1,cause]

end Selection

namespace Selection
def CanChange (g : Graph N) :=
  ∃ (k : Graph N) (e : Move g), k.edge = turn g.edge e ∧ k.edge ≠ g.edge
def Lengths (g : Graph N) : Nat → Prop
  | 0 => True
  | n+1 => ∃ (k : Graph N) (e : Move g), k.edge = turn g.edge e ∧ k.edge ≠ g.edge ∧ Lengths k n

theorem long (n : Nat) (g : Graph N) (h : CanChange g) : Lengths g n := by
  induction n generalizing g with
  | zero => trivial
  | succ _ ih =>
    obtain ⟨k,e,eq,ne⟩ := h
    obtain ⟨f,_,_,r⟩ := back e eq
    exact ⟨k,e,eq,ne,ih k ⟨g,f,r,Ne.symm ne⟩⟩

theorem live {g k : Graph N} (p : Later g k) (h : CanChange g) : CanChange k := by
  induction p with
  | now => exact h
  | @next m k _ e eq ih =>
    by_cases same : k.edge = m.edge
    · have z : k = m := by cases k; cases m; simp_all
      exact z.symm ▸ ih
    · obtain ⟨f,_,_,r⟩ := back e eq
      exact ⟨m,f,r,Ne.symm same⟩

def capacity (r : Run) := Lengths r.present
theorem unlimited (r : Run) (n : Nat) : capacity r n := by
  apply long
  apply live r.legal
  have base : final r.choice = stage r.choice 0 := by cases r.choice <;> rfl
  rw [base]
  refine ⟨stage r.choice 1,action r.choice 0,funext fun i => funext ((seven _ 0).2 i),?_⟩
  have test : ∀ b, ∃ i j, (stage b 1).edge i j ≠ (stage b 0).edge i j := by decide +kernel
  obtain ⟨i,j,t⟩ := test r.choice
  exact fun eq => t (congrFun (congrFun eq i) j)

def siblings (k : Graph N) :=
  ∃ p q a, p ≠ q ∧ Quiet k.edge p a ∧ Quiet k.edge q a
def possiblePair (r : Run) := available r.present siblings

theorem pairLaw (r : Run) : possiblePair r ↔ r.choice = false := by
  unfold possiblePair
  rw [← reappears r.legal]
  cases r.choice with
  | true =>
    constructor
    · rintro ⟨k,p,u,v,a,d,x,y⟩
      exact False.elim (d (noSiblings ((allLater p).mpr positive) x y))
    · intro h; contradiction
  | false =>
    have leaf : Quiet (stage false 7).edge 0 5 ∧ Quiet (stage false 7).edge 3 5 := by
      unfold Quiet
      decide +kernel
    exact ⟨fun _ => rfl, fun _ => ⟨_,arrival false,0,3,5,by decide,leaf⟩⟩

theorem capacityMinimum :
    (¬ Reads capacity goal) ∧ Reads (fun r => (capacity r,possiblePair r)) goal := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d
    have same : capacity (start true) = capacity (start false) :=
      funext fun n => propext ⟨fun _ => unlimited _ n,fun _ => unlimited _ n⟩
    have yes : goal (start true) := (cause true).mpr rfl
    rw [d _ _ same] at yes
    exact Bool.noConfusion ((cause false).mp yes)
  · intro x y eq
    have h := iff_of_eq (Prod.mk.inj eq).2
    rw [pairLaw,pairLaw] at h
    apply propext
    unfold goal
    rw [cause,cause]
    revert h; cases x.choice <;> cases y.choice <;> simp

end Selection

namespace Selection
-- A criterion independent of the contact model. Outgoing events may have
-- heterogeneous consequences. The continuation test is supplied separately.
variable {E : Type}
def Filters (keeps viable : E → Prop) :=
  (∃ e, viable e) ∧ ∀ e, viable e → keeps e

theorem criterion (keeps viable : E → Prop) :
    Filters keeps viable ↔
      (∃ e, keeps e ∧ viable e) ∧ ∀ e, ¬ keeps e → ¬ viable e := by
  constructor
  · rintro ⟨⟨e,v⟩,f⟩
    exact ⟨⟨e,f e v,v⟩,fun x n a => n (f x a)⟩
  · rintro ⟨⟨e,_,v⟩,f⟩
    exact ⟨⟨e,v⟩,fun x a => Classical.byContradiction (fun n => f x n a)⟩

structure Outcome (g : Graph N) where
  event : Move g
  result : Graph N
  rule : result.edge = turn g.edge event
  changed : result.edge ≠ g.edge

def viable {g : Graph N} (o : Outcome g) := ∀ n, Lengths o.result n

theorem allSurvive {g : Graph N} (o : Outcome g) : viable o := by
  obtain ⟨f,_,_,r⟩ := back o.event o.rule
  exact fun n => long n _ ⟨g,f,r,Ne.symm o.changed⟩

theorem fails {g : Graph N} (o : Outcome g) (hub : Hub g o.event.src) :
    ¬ Filters (fun x : Outcome g => Retains x.event) viable := by
  intro h
  have keep := h.2 o (allSurvive o)
  rcases (Inner.gate _).mp keep with r|n
  · exact o.changed (o.rule.trans r)
  · exact n hub

end Selection
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Selection.back
#print axioms Selection.append
#print axioms Selection.reverse
#print axioms Selection.reappears
#print axioms Selection.exposed
#print axioms Selection.replacement
#print axioms Selection.same
#print axioms Selection.decode
#print axioms Selection.repair
#print axioms Selection.minimum
#print axioms Selection.panel
#print axioms Selection.actual
#print axioms Selection.witness
#print axioms Selection.transport
#print axioms Selection.growth
#print axioms Selection.ceiling
#print axioms Selection.lead
#print axioms Selection.seven
#print axioms Selection.arrival
#print axioms Selection.renewal
#print axioms Selection.alwaysPossible
#print axioms Selection.answerAtEnd
#print axioms Selection.long
#print axioms Selection.live
#print axioms Selection.unlimited
#print axioms Selection.pairLaw
#print axioms Selection.capacityMinimum
#print axioms Selection.criterion
#print axioms Selection.allSurvive
#print axioms Selection.fails
