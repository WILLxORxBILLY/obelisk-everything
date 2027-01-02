import SelfComparison

/-! Let sixteenths act by a rational linear representation. Even the
sign response is derived from nontrivial action of the half turn.
The passive representation is a control on the same scalar equations. -/
namespace Halfway
open Junction Cross

abbrev Signal (A : Type) := A → Rat
structure Phase (A : Type) where
  op : Int → Signal A → Signal A
  unit : ∀ v, op 0 v = v
  comp : ∀ i j v, op j (op i v) = op (i+j) v
  period : ∀ i v, op i v = op (i%16) v
  sub : ∀ i v w x, op i (fun a => v a - w a) x = op i v x - op i w x
  scale : ∀ i (r : Rat) v x, op i (fun a => r * v a) x = r * op i v x

variable {A : Type} (P : Phase A)
def activePhase := ∃ v, P.op 8 v ≠ v
def anti (v : Signal A) := ∀ x, P.op 8 v x = -v x
def passive (A : Type) : Phase A :=
  ⟨fun _ v => v,fun _ => rfl,fun _ _ _ => rfl,fun _ _ => rfl,
   fun _ _ _ _ => rfl,fun _ _ _ _ => rfl⟩

def advance (k : Int) (x : Fin 16) : Fin 16 :=
  ⟨((x.val + k : Int)%16).toNat,by omega⟩
def regular : Phase (Fin 16) where
  op i v x := v (advance i x)
  unit v := by funext x; apply congrArg v; apply Fin.ext; simp only [advance]; omega
  comp i j v := by funext x; apply congrArg v; apply Fin.ext; simp only [advance]; omega
  period i v := by funext x; apply congrArg v; apply Fin.ext; simp only [advance]; omega
  sub _ _ _ _ := rfl
  scale _ _ _ _ := rfl

theorem controls : activePhase regular ∧ ¬ activePhase (passive A) := by
  constructor
  · refine ⟨fun i => if i = 0 then 1 else 0,fun h => ?_⟩
    exact (by decide : (0 : Rat) ≠ 1) (congrFun h 0)
  · exact fun ⟨_,h⟩ => h rfl

theorem signSector : activePhase P ↔ ∃ v, anti P v ∧ ∃ x, v x ≠ 0 := by
  constructor
  · rintro ⟨w,h⟩
    refine ⟨fun x => w x - P.op 8 w x,?_,?_⟩
    · intro x
      have a : P.op 8 (P.op 8 w) = w := by
        rw [P.comp,P.period]
        exact P.unit w
      simp only [P.sub,a]
      grind
    · apply Classical.byContradiction
      intro z
      apply h
      funext x
      have d : ¬ w x - P.op 8 w x ≠ 0 := fun e => z ⟨x,e⟩
      grind
  · rintro ⟨v,e,x,u⟩
    refine ⟨v,fun h => ?_⟩
    have z := e x
    rw [h] at z
    grind

def send (p : Arrow) (x y : I) (v : Signal A) :=
  P.op (p (turn x) (turn y)) (P.op (p x y) v)
def senses (p : Arrow) := ∃ x v, send P p x (halfTurn x) v ≠ send P p x x v
variable {t : Fin 2} (B : Box t) (s r : Bool) {p : Arrow}

theorem response (e : Exchanges (route B s r) p) (x y : I) (l : linked x y)
    (v : Signal A) :
    send P p x y v = P.op (if x = y then 0 else 8*(t.val : Int)) v := by
  have a := equalSites (repeated B s r e).1 x y l
  have b : Cross.measure (closedLine p p) = 8*(t.val : Int) := (square B s r).2 p e
  rw [b] at a
  unfold send
  rw [P.comp,P.period]
  exact congrArg (fun d => P.op d v) a

theorem precise (e : Exchanges (route B s r) p) :
    senses P p ↔ t = 1 ∧ activePhase P := by
  have z (x : I) (v : Signal A) : send P p x x v = v := by
    simp only [response P B s r e x x rfl,ite_true,P.unit]
  have q (x : I) (v : Signal A) :
      send P p x (halfTurn x) v = P.op (8*(t.val : Int)) v := by
    rw [response P B s r e x _ ((alternatives _ _).mpr (.inr rfl))]
    simp [Ne.symm (changes x).1]
  constructor
  · rintro ⟨x,v,h⟩
    rw [q,z] at h
    have u : t = 1 := by
      by_cases a : t = 0
      · subst t
        exact (h (P.unit v)).elim
      omega
    subst t
    exact ⟨rfl,v,h⟩
  · rintro ⟨rfl,v,h⟩
    refine ⟨0,v,?_⟩
    rw [q,z]
    exact h

def couple (p : Arrow) (w : PairVec) (v : Signal A) (x y : I) : Signal A :=
  if parity x = parity y then send P p x y (fun i => w x y * v i) else fun _ => 0

theorem recovered (e : Exchanges (route B s r) p) (w : PairVec)
    {v : Signal A} (a : anti P v) (x y : I) (i : A) :
    couple P p w v x y i = fringe (closedLine p p) w x y * v i := by
  by_cases l : parity x = parity y
  · simp only [couple,fringe,l,ite_true]
    have h := (repeated B s r e).1
    have u := equalSites h x y l
    have b : Cross.measure (closedLine p p) = 8*(t.val : Int) := (square B s r).2 p e
    rw [b] at u
    rw [response P B s r e _ _ l,u]
    have c : 8 * (t.val : Int) = 0 ∨ 8 * (t.val : Int) = 8 := by omega
    by_cases d : x = y
    · simp [d,P.unit]
    · rcases c with f|f <;> simp [d,f,P.unit,P.scale,a i] <;> grind
  · simp [couple,fringe,l] <;> grind
end Halfway
#print axioms Halfway.controls
#print axioms Halfway.signSector
#print axioms Halfway.response
#print axioms Halfway.precise
#print axioms Halfway.recovered
