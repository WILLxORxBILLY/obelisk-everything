import Obelisk
namespace GammaOrder
open ObeliskV6.Bridges.FourStates
abbrev Triple := Nat × Nat × Nat
def X (t : Triple) := B12 (B12 t)
def Y (t : Triple) := B23 (B23 t)
def all4 := L4.flatMap fun i => L4.flatMap fun j => L4.map fun k => (i,j,k)
theorem raw : (all4.all fun t => Y (X t) == X (Y t)) = true := by decide +kernel

def seed : Triple := (0,0,1)
def out (b : Bool) := if b then X (Y seed) else Y (X seed)
def occurred (b : Bool) := if b then Y seed else seed
def event (b : Bool) := (occurred b).1 != (occurred b).2.1

theorem erased (f : Triple → α) : f (out true) = f (out false) := by rfl
theorem impossible :
    ¬ (∃ d : {r : Triple // ∃ x : Bool, out x = r} → Bool,
      ∀ x, d ⟨out x,x,rfl⟩ = x) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres out id).mp h true false rfl
  exact Bool.noConfusion e
theorem recover_event (b : Bool) : event b = b := by cases b <;> decide +kernel

-- A sequence of responses with the reflection law. No chosen dimension or signs.
variable {A : Type} (s : A → A → A) (r : Int → A)
def Rule := ∀ i j : Int, s (r i) (r j) = r (2*i-j)
theorem translate (h : Rule s r) (i j k : Int) (eq : r i = r j) :
    r (i+2*k) = r (j+2*k) := by
  have e := congrArg (fun x => s (r k) (s (r 0) x)) eq
  simp only [Rule] at h
  simp only [h] at e
  exact (congrArg r (by omega)).trans (e.trans (congrArg r (by omega)))
theorem global (h : Rule s r) (i j k : Int) (eq : r i = r j) :
    r (k+2*(i-j)) = r k := by
  have e := congrArg (fun x => s x (r (2*j-k))) eq
  simp only [Rule] at h
  simp only [h] at e
  exact (congrArg r (by omega)).trans (e.trans (congrArg r (by omega)))
theorem scaled (h : Rule s r) (i j : Int) (eq : r i = r j) :
    r (5*i+4) = r (5*j+4) := by
  have e := translate s r h i j (2*i+2) eq
  have f := global s r h i j (5*j+4) eq
  have g := global s r h i j (5*j+4+2*(i-j)) eq
  have k : r (5*i+4) = r (5*j+4+2*(i-j)+2*(i-j)) := by
    exact (congrArg r (by omega)).trans (e.trans (congrArg r (by omega)))
  exact k.trans (g.trans f)
theorem back (h : Rule s r) (i j : Int) (eq : r i = r j) :
    r (-3*i-4) = r (-3*j-4) := by
  have e := translate s r h i j (-2*i-2) eq
  have f := global s r h j i (-3*j-4) eq.symm
  have g := global s r h j i (-3*j-4+2*(j-i)) eq.symm
  have k : r (-3*i-4) = r (-3*j-4+2*(j-i)+2*(j-i)) := by
    exact (congrArg r (by omega)).trans (e.trans (congrArg r (by omega)))
  exact k.trans (g.trans f)

theorem power16 (h : Rule s r) (base : r 8 = r 0) (k n : Int) :
    r (k+16*n) = r k := by
  have step (t : Int) : r (t+16) = r t := global s r h 8 0 t base
  suffices hp : ∀ m : Nat, ∀ t : Int, r (t + 16*(m:Int)) = r t by
    by_cases e : 0 ≤ n
    · have u := hp n.toNat k
      rw [Int.toNat_of_nonneg e] at u
      exact u
    · have u := hp (-n).toNat (k+16*n)
      rw [Int.toNat_of_nonneg (by omega),show k+16*n+16*(-n)=k by omega] at u
      exact u.symm
  intro m
  induction m with
  | zero => intro t; simp
  | succ m ih =>
    intro t
    rw [show t+16*((m+1:Nat):Int)=t+16*(m:Int)+16 by omega,step,ih]

theorem twist (h : Rule s r) (base : r 8 = r 0) (i j : Int) :
    r (5*i+4) = r (5*j+4) ↔ r i = r j := by
  refine ⟨fun eq => ?_,scaled s r h i j⟩
  have e := back s r h _ _ eq
  have b (a : Int) : r (-3*(5*a+4)-4) = r a := by
    rw [show -3*(5*a+4)-4 = a+16*(-a-1) by omega]
    exact power16 s r h base _ _
  rwa [b,b] at e

inductive Term where
| a | b | c
| combine : Term → Term → Term
def run (x y z : A) : Term → A
| .a => x
| .b => y
| .c => z
| .combine u v => s (run x y z u) (run x y z v)
def num : Term → Int
| .a => 0
| .b => -2
| .c => -1
| .combine u v => 2*num u-num v
def left (w : Term) := run s (r 0) (r (-2)) (r (-1)) w
def right (w : Term) := run s (r 4) (r 2) (r (-1)) w

theorem evalL (h : Rule s r) (w : Term) : left s r w = r (num w) := by
  unfold left
  induction w with
  | combine u v ih jh => rw [run,ih,jh,h,num]
  | _ => rfl

theorem evalR (h : Rule s r) (base : r 8 = r 0) (w : Term) :
    right s r w = r (5*num w+4) := by
  unfold right
  induction w with
  | a => rfl
  | b => exact translate s r h 8 0 (-3) base
  | c => rfl
  | combine u v ih jh =>
    rw [run,ih,jh,h,num]
    congr 1
    omega

theorem criterion (h : Rule s r) :
    (∀ u v, left s r u = left s r v ↔ right s r u = right s r v) ↔ r 8 = r 0 := by
  constructor
  · intro same
    have e := same .a (.combine .c .b)
    simp only [left,right,run] at e
    rw [h,h] at e
    have d : r 4 = r (-4) := e.mp rfl
    exact translate s r h 4 (-4) 2 d
  · intro base u v
    rw [evalL s r h,evalL s r h,evalR s r h base,evalR s r h base]
    exact (twist s r h base _ _).symm


def L (w : A × A × A) := (s w.1 w.2.1,w.1,w.2.2)
def R (w : A × A × A) := (w.1,s w.2.1 w.2.2,w.2.1)
def start := (r 0,r 0,r 1)
def xy := R s (R s (L s (L s (start r))))
def yx := L s (L s (R s (R s (start r))))
def read (v : A × A × A) := v.1 = s v.2.2 v.2.1

theorem paths (h : Rule s r) :
    xy s r = (r 0,r (-2),r (-1)) ∧ yx s r = (r 4,r 2,r (-1)) := by
  unfold Rule at h
  simp only [xy,yx,R,L,start,h]
  exact ⟨rfl,rfl⟩

theorem readout (h : Rule s r) :
    read s (xy s r) ∧ (read s (yx s r) ↔ r 8 = r 0) := by
  rw [(paths s r h).1,(paths s r h).2]
  change (r 0 = s (r (-1)) (r (-2))) ∧ (r 4 = s (r (-1)) (r 2) ↔ _)
  rw [h,h]
  rw [show (2:Int)*(-1)-2 = -4 by decide]
  refine ⟨rfl,fun e => translate s r h 4 (-4) 2 e,fun e => ?_⟩
  have u := translate s r h 8 0 (-2) e
  rw [show (8:Int)+2*(-2)=4 by decide,show (0:Int)+2*(-2) = -4 by decide] at u
  exact u

def iter (w : A × A × A) : Nat → A × A × A
| 0 => w
| k+1 => R s (iter w k)

theorem returns (h : Rule s r) (k : Nat) :
    iter s (start r) k = (r 0,r (-(k:Int)),r (1-(k:Int))) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [iter,ih]
    simp only [R]
    rw [h]
    rw [show 2 * -(k:Int) - (1 - (k:Int)) = -((k+1:Nat):Int) by omega,
        show 1 - ((k+1:Nat):Int) = -(k:Int) by omega]

theorem eight (h : Rule s r) :
    ((iter s (start r) 8).1 = (iter s (start r) 8).2.1) ↔
    (∀ u v, left s r u = left s r v ↔ right s r u = right s r v) := by
  rw [returns s r h,criterion s r h]
  change r 0 = r (-8) ↔ r 8 = r 0
  refine ⟨fun eq => translate s r h 0 (-8) 4 eq,fun eq => ?_⟩
  have u := translate s r h 8 0 (-4) eq
  rw [show (8:Int)+2*(-4)=0 by decide,show (0:Int)+2*(-4) = -8 by decide] at u
  exact u

theorem no_fourth (h : Rule s r) (close : iter s (start r) 4 = start r) :
    ∀ u v, left s r u = left s r v ↔ right s r u = right s r v := by
  rw [returns s r h] at close
  have e : r (-4) = r 0 := congrArg (fun p : A × A × A => p.2.1) close
  exact (criterion s r h).mpr (global s r h 0 (-4) 0 e.symm)

-- A centrality check using the integer entries of L Z L^-1 Z^-1.
theorem central_bound (m : Int) (off : m ∣ 64) (diag : m ∣ 144) : m ∣ 16 := by
  obtain ⟨a,ha⟩ := off
  obtain ⟨b,hb⟩ := diag
  exact ⟨b-2*a,by grind⟩

-- Checks
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms raw
#print axioms erased
#print axioms impossible
#print axioms recover_event
#print axioms translate
#print axioms global
#print axioms scaled
#print axioms back
#print axioms power16
#print axioms twist
#print axioms evalL
#print axioms evalR
#print axioms criterion
#print axioms paths
#print axioms readout
#print axioms returns
#print axioms eight
#print axioms no_fourth
#print axioms central_bound
end GammaOrder
