import OneWait
namespace OneWait.Flow
open Cutoff

-- The rows here are necessary consequences of the compiled linear system.
-- Destinations need only dominate incoming edges. Ordinary steps must carry
-- both register coordinates and the elapsed x. No successor is needed at halt.
structure Table where
  atPC : Nat → Nat → Rat
  reg : Nat → Nat → Triple
  time : Nat → Rat
  cap : ∀ t l, atPC t l ≤ 1
  regUnit : ∀ t r, (reg t r).t = 1

def gate (w v : Rat) : Prop := -5*(1-w) ≤ v ∧ v ≤ 5*(1-w)

theorem gate_exact {w v : Rat} (h : gate w v) (hw : w = 1) : v = 0 := by
  unfold gate at h
  grind

inductive Action
| keep
| inc
| dec

def change (a : Action) (w : Rat) (x y : Triple) : Prop :=
  match a with
  | .keep => gate w (y.x-x.x) ∧ gate w (y.y-x.y)
  | .inc => gate w (2*y.x-x.x) ∧ gate w (4*y.y-x.y)
  | .dec => gate w (y.x-2*x.x) ∧ gate w (y.y-4*x.y)

def adjust (a : Action) (n : Nat) : Nat :=
  match a with
  | .keep => n
  | .inc => n+1
  | .dec => n-1

private theorem triple_ext (x y : Triple) (h₁ : x.t=y.t) (h₂ : x.x=y.x) (h₃ : x.y=y.y) : x=y := by
  cases x; cases y; simp_all

theorem reg_step (a : Action) (n : Nat) (y : Triple) (ht : y.t=1)
    (h : change a 1 (code n) y) (valid : a = .dec → 0 < n) :
    y = code (adjust a n) := by
  cases a <;> simp only [adjust,change] at *
  · have t := code_t n
    have u := gate_exact h.1 rfl
    have v := gate_exact h.2 rfl
    apply triple_ext <;> grind
  · have u := gate_exact h.1 rfl
    have v := gate_exact h.2 rfl
    rw [code]
    apply triple_ext <;> grind
  · cases n with
    | zero => simp at valid
    | succ n =>
      rw [code] at h
      have t := code_t n
      have u := gate_exact h.1 rfl
      have v := gate_exact h.2 rfl
      simp only [Nat.add_sub_cancel]
      apply triple_ext <;> grind

def Edge (D : Table) (i d : Nat) (w : Rat) (op : Nat → Action) : Prop :=
  w ≤ D.atPC (i+1) d ∧ gate w (2*D.time (i+1)-D.time i) ∧
    ∀ k, change (op k) w (D.reg i k) (D.reg (i+1) k)

def matchRow (D : Table) (i : Nat) (c : Conf) : Prop :=
  D.atPC i c.pc = 1 ∧ D.time i = (code c.age).x ∧ ∀ k, D.reg i k = code (c.reg k)

theorem edge_step (D : Table) (i : Nat) (c : Conf) (d : Nat) (w : Rat)
    (op : Nat → Action) (here : matchRow D i c) (edge : Edge D i d w op)
    (hw : w=1) (valid : ∀ k, op k = .dec → 0 < c.reg k) :
    matchRow D (i+1) ⟨d, fun k => adjust (op k) (c.reg k), c.age+1⟩ := by
  obtain ⟨incoming,age,regs⟩ := edge
  refine ⟨?_,?_,?_⟩
  · have := D.cap (i+1) d
    simp only
    grind
  · have := gate_exact age hw
    have := here.2.1
    simp only [code]
    grind
  · intro k
    have h := regs k
    rw [here.2.2 k,hw] at h
    exact reg_step _ _ _ (D.regUnit _ _) h (valid k)

def plain : Nat → Action := fun _ => .keep
def atOne (r : Nat) (a : Action) : Nat → Action := fun k => if k=r then a else .keep

-- Pure-source version of outgoing sums: a unique outgoing edge carries 1.
-- At a test the two edge masses still need to be proved integral.
def Local (D : Table) (i : Nat) : Instr → Prop
| .inc r d => Edge D i d 1 (atOne r .inc)
| .jump d => Edge D i d 1 plain
| .test r e d => ∃ z b, Nonempty (Tested (D.reg i r) z b) ∧
                    Edge D i e z plain ∧ Edge D i d b (atOne r .dec)
| .halt => True

theorem advance (D : Table) (i : Nat) (c : Conf) (I : Instr)
    (here : matchRow D i c) (rows : Local D i I) (no : I ≠ .halt) :
    matchRow D (i+1) (next I c) := by
  cases I with
  | halt => exact False.elim (no rfl)
  | jump d =>
    exact edge_step D i c d 1 plain here rows rfl (by simp [plain])
  | inc r d =>
    have eq : (fun k => adjust (atOne r .inc k) (c.reg k)) =
        (fun k => if k=r then c.reg r+1 else c.reg k) := by
      funext k
      by_cases e : k=r <;> simp [atOne,e,adjust]
    have h := edge_step D i c d 1 (atOne r .inc) here rows rfl
      (by intro k; by_cases e : k=r <;> simp [atOne,e])
    rw [eq] at h
    exact h
  | test r e d =>
    obtain ⟨z,b,⟨D0⟩,ez,eb⟩ := rows
    have h0 : Tested (code (c.reg r)) z b := here.2.2 r ▸ D0
    simp only [next]
    rcases branch _ z b h0 with ⟨zero,hz,_⟩ | ⟨pos,_,hb⟩
    · rw [ite_eq_left zero]
      exact edge_step D i c e z plain here ez hz (by simp [plain])
    · rw [ite_eq_right (by omega)]
      have eq : (fun k => adjust (atOne r .dec k) (c.reg k)) =
          (fun k => if k=r then c.reg r-1 else c.reg k) := by
        funext k
        by_cases y : k=r <;> simp [atOne,y,adjust]
      have h := edge_step D i c d b (atOne r .dec) here eb hb
        (by intro k; by_cases y : k=r <;> simp [atOne,y,pos])
      rw [eq] at h
      exact h

def execute (p : Nat → Instr) (init : Nat → Nat) : Nat → Conf
| 0 => ⟨0,init,0⟩
| i+1 => next (p (execute p init i).pc) (execute p init i)

theorem forced_halt (D : Table) (p : Nat → Instr) (init : Nat → Nat)
    (entry : matchRow D 0 ⟨0,init,0⟩)
    (rules : ∀ i l, D.atPC i l = 1 → Local D i (p l))
    (P : Nat) (pos : 0 < P) (back : D.time P = D.time 0) :
    ∃ j, j < P ∧ p (execute p init j).pc = Instr.halt := by
  apply Classical.byContradiction
  intro no
  have claim : ∀ j, j ≤ P →
      matchRow D j (execute p init j) ∧ (execute p init j).age = j := by
    intro j
    induction j with
    | zero => intro; exact ⟨entry,rfl⟩
    | succ j ih =>
      intro hj
      obtain ⟨h,age⟩ := ih (by omega)
      have safe : p (execute p init j).pc ≠ .halt := fun a => no ⟨j,by omega,a⟩
      rw [execute]
      refine ⟨advance D j _ _ h (rules j _ h.1) safe,?_⟩
      cases val : p (execute p init j).pc with
      | halt => contradiction
      | test r e d => simp only [next]; split <;> simp [go,put,age]
      | _ => simp [next,go,put,age]
  obtain ⟨h,age⟩ := claim P (by omega)
  have e := h.2.1
  rw [age,back,entry.2.1] at e
  have k := first_mass P
  rw [← e] at k
  cases P with
  | zero => omega
  | succ n =>
    rw [scale] at k
    have := scale_ge n
    simp only [code] at k
    grind

#print axioms gate_exact
#print axioms reg_step
#print axioms edge_step
#print axioms advance
#print axioms forced_halt
end OneWait.Flow
