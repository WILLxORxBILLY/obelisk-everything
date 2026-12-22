import Obelisk
import PriorEfficacy
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Universal.Exchange.fixed

namespace Convergence
open Efficacy
abbrev Rule := Nat → Nat → Prop
def Legal (p q : Nat) := 2 ≤ p ∧ 1 ≤ q
def Enabled (R : Rule) := ∀ p q, R p q → Legal p q
def Live (R : Rule) := ∀ p q, 2 ≤ p → 2 ≤ q → R p q ∨ R q p
def Safe (R : Rule) := ∀ p q, R p q → ¬R (q+1) (p-1)
def Persistent (R : Rule) := ∀ p q i j, R p q → p ≤ i → q ≤ j → R i j
def grow (p q : Nat) := 2 ≤ p ∧ p ≤ q
theorem returnLaw {P : Type} [DecidableEq P] (a b : P) (h : a ≠ b) :
    T a b a = b ∧ T b a (T a b a) = a ∧ T a b a ≠ a := by
  rw [Efficacy.left,Efficacy.left]
  exact ⟨rfl,rfl,h.symm⟩
theorem differentPort {P : Type} [DecidableEq P] (L : Universal.Exchange P)
    (a b : P) (h : a ≠ b) : L.s a b a = a ∧ T a b a = b :=
  ⟨(L.fixed a b h a).mpr (.inl rfl),Efficacy.left a b⟩

theorem spectator {R : Rule} (w : Persistent R) {p q : Nat} (f : R p q) :
    ∃ m, 2 ≤ m ∧ R (m+1) m ∧ R (m+1) ((m+1)-1) := by
  let m := p+q+2
  refine ⟨m,by unfold m; omega,w p q _ _ f ?_ ?_,w p q _ _ f ?_ ?_⟩ <;> unfold m <;> omega

theorem obstructed {R : Rule} (w : Persistent R) (n : Safe R) :
    ∀ p q, ¬R p q := by
  intro p q t
  obtain ⟨m,_,a,b⟩ := spectator w t
  exact n _ _ a b

theorem forced {R : Rule} (e : Enabled R) (l : Live R) (s : Safe R) :
    ∀ p q, R p q → p ≤ q := by
  intro p
  induction p with
  | zero =>
    intro q _
    omega
  | succ p ih =>
    intro q a
    obtain ⟨hp,hq⟩ := e _ _ a
    by_cases u : p+1 ≤ q
    · exact u
    have v := s _ _ a
    by_cases b : p = q
    · subst q; exact (v a).elim
    have g := (l p (q+1) (by omega) (by omega)).resolve_right v
    have z := ih (q+1) g
    have k : p = q+1 := by omega
    subst p
    exact (v g).elim

theorem orientation (R : Rule) :
    Enabled R ∧ Live R ∧ Safe R ↔ R = grow := by
  constructor
  · rintro ⟨e,l,s⟩
    have h := forced e l s
    funext p q
    apply propext
    constructor
    · exact fun k => ⟨(e _ _ k).1,h _ _ k⟩
    · rintro ⟨p2,pq⟩
      rcases l p q p2 (by omega) with a|a
      · exact a
      have eq : p = q := Nat.le_antisymm pq (h q p a)
      subst q
      exact a
  · rintro rfl
    unfold Enabled Live Safe grow Legal
    exact ⟨by intros; omega,by intros; omega,by intros; omega⟩

theorem obstructionAtThree : grow 2 2 ∧ ¬grow 3 2 ∧ ¬Persistent grow := by
  refine ⟨by unfold grow; omega,?_,?_⟩
  · unfold grow; omega
  · intro w
    have a := w 2 2 3 2 ⟨by decide,by decide⟩ (by decide) (by decide)
    unfold grow at a
    omega

theorem potential (p q : Nat) (h : grow p q) :
    p*p+q*q+2 ≤ (p-1)*(p-1)+(q+1)*(q+1) := by
  cases p with
  | zero => exact (Nat.not_succ_le_zero _ h.1).elim
  | succ p =>
    have k := h.2
    simp only [Nat.add_sub_cancel,Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
    omega

def Case (m : Nat) := {x : Nat × Nat // Legal x.1 x.2 ∧ x.1+x.2 = m}
def read {m : Nat} (r : Nat) (x : Case m) := (min r x.val.1,min r x.val.2)
def action {m : Nat} (x : Case m) := decide (x.val.1 ≤ x.val.2)
theorem minimumCap (m r : Nat) (hm : 4 ≤ m) :
    Recovers (read (m:=m) r) action ↔ m ≤ 2*r := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_cases t : m ≤ 2*r
    · exact t
    let p := m/2
    let x : Case m := ⟨(p,m-p),by unfold Legal; dsimp [p]; omega⟩
    let y : Case m := ⟨(p+1,m-(p+1)),by unfold Legal; dsimp [p]; omega⟩
    have k : read r x = read r y := by
      apply Prod.ext <;> dsimp [read,x,y,p] <;> omega
    have e := h x y k
    have a : action x = true := by apply decide_eq_true; dsimp [x,p]; omega
    have b : action y = false := by apply decide_eq_false; dsimp [y,p]; omega
    exact (Bool.false_ne_true (b.symm.trans (e.symm.trans a))).elim
  · rintro t ⟨⟨p,q⟩,_,hp⟩ ⟨⟨i,j⟩,_,hi⟩ e
    have a := (Prod.mk.inj e).1
    have b := (Prod.mk.inj e).2
    dsimp at hp hi
    change min r p = min r i at a
    change min r q = min r j at b
    change decide (p ≤ q) = decide (i ≤ j)
    have eq : (p ≤ q) = (i ≤ j) := propext (by omega)
    simp [eq]

theorem decode {m r : Nat} (k : m ≤ 2*r) (x : Case m) :
    decide ((read r x).1 ≤ (read r x).2) = action x := by
  obtain ⟨⟨p,q⟩,_,h⟩ := x
  dsimp at h
  change decide (min r p ≤ min r q) = decide (p ≤ q)
  have eq : (min r p ≤ min r q) = (p ≤ q) := propext (by omega)
  simp [eq]

theorem supplement {m r : Nat} {Y : Type} (e : Case m → Y) :
    Recovers (fun x => (read r x,e x)) action ↔
    ∀ x y, read r x = read r y → action x ≠ action y → e x ≠ e y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y k t u => t (h x y (Prod.ext k u))
  · intro h x y u
    exact Classical.byContradiction fun k => h x y (Prod.mk.inj u).1 k (Prod.mk.inj u).2

theorem oneAnswer (m r : Nat) (h : 4 ≤ m) (k : 2*r < m) :
    ¬ Recovers (read (m:=m) r) action ∧
    Recovers (fun x : Case m => (read r x,action x)) action := by
  refine ⟨fun e => (by have z := (minimumCap m r h).mp e; omega),?_⟩
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ eq => (Prod.mk.inj eq).2
end Convergence


namespace Convergence

/-- Two positions currently carrying the same value cannot be split by an update
    that respects all exchanges of position names. -/
def relabel {I X : Type} (s : I → I) (x : I → X) := x ∘ s
def anonymous {I X : Type} [DecidableEq I] (f : (I → X) → I → X) :=
  ∀ i j x, f (relabel (Efficacy.T i j) x) = relabel (Efficacy.T i j) (f x)
theorem noSplit {I X : Type} [DecidableEq I] {f : (I → X) → I → X}
    (h : anonymous f) (x : I → X) (i j : I) (e : x i = x j) : f x i = f x j := by
  have same : relabel (Efficacy.T i j) x = x := by
    funext k
    change x (Efficacy.T i j k) = x k
    by_cases a : k = i
    · rw [a,Efficacy.left,e]
    by_cases b : k = j
    · rw [b,Efficacy.right,e]
    rw [Efficacy.still a b]
  have t := h i j x
  rw [same] at t
  have k := congrFun t i
  change f x i = f x (Efficacy.T i j i) at k
  rw [Efficacy.left] at k
  exact k

theorem noSelector {I X : Type} [DecidableEq I] [DecidableEq X]
    {f : (I → X) → I → X} (h : anonymous f) (x : I → X) (i j k : I)
    (e : x i = x j) (g : f x j = x j) (a : f x i = Efficacy.T (x j) (x k) (x i)) :
    x k = x i := by
  have u := (noSplit h x i j e).trans (g.trans e.symm)
  rw [a,e,Efficacy.left] at u
  exact u.trans e.symm

theorem noOrder {R : Rule} (l : Live R) (s : Safe R) :
    R 2 2 ∧ ¬R 3 2 ∧ ¬Persistent R := by
  have h : R 2 2 := (l 2 2 (by decide) (by decide)).elim id id
  have k : ¬R 3 2 := fun f => s 3 2 f f
  exact ⟨h,k,fun w => k (w 2 2 3 2 h (by decide) (by decide))⟩

theorem historyFree {R : Rule} (e : Enabled R) (l : Live R) (s : Safe R)
    (p q : Nat) (a : R p q) : p*p + q*q + 2 ≤ (p-1)*(p-1)+(q+1)*(q+1) := by
  rw [(orientation R).mp ⟨e,l,s⟩] at a
  exact potential p q a

def tied (p q : Nat) := 2 ≤ p ∧ p = q
theorem livenessAlone : Enabled Legal ∧ Live Legal ∧ ¬Safe Legal := by
  refine ⟨fun _ _ h => h, fun p q a b => Or.inl ⟨a,by omega⟩,?_⟩
  exact fun f => f 3 2 ⟨by decide,by decide⟩ ⟨by decide,by decide⟩
theorem preventionAlone : Enabled tied ∧ Safe tied ∧ ¬Live tied := by
  unfold Enabled Legal tied Safe Live
  refine ⟨by intros; omega,by intros; omega,?_⟩
  intro t
  have h := t 2 3 (by decide) (by decide)
  omega
end Convergence

-- Reports
#print axioms Convergence.returnLaw
#print axioms Convergence.differentPort
#print axioms Convergence.spectator
#print axioms Convergence.obstructed
#print axioms Convergence.forced
#print axioms Convergence.orientation
#print axioms Convergence.obstructionAtThree
#print axioms Convergence.potential
#print axioms Convergence.minimumCap
#print axioms Convergence.decode
#print axioms Convergence.supplement
#print axioms Convergence.oneAnswer
#print axioms Convergence.noSplit
#print axioms Convergence.noSelector
#print axioms Convergence.noOrder
#print axioms Convergence.historyFree
#print axioms Convergence.livenessAlone
#print axioms Convergence.preventionAlone
