import Drain
namespace Simulation
open Cutoff OneWait OneWait.Flow Drain

-- A normal label l is 2*l, its private verification loop is 2*l+1.
-- These are the local consequences of the linear rows at pure labels.
structure System (D : Table) (p : Nat → Instr) where
  track : Nat → Track
  bounds : ∀ l i, (track l).u i ≤ (track l).j i ∧ 0 ≤ (track l).v i
  main : ∀ l i, D.atPC i (2*l) = 1 →
    match p l with
    | .jump d => Edge D i (2*d) 1 plain
    | .inc r d => Edge D i (2*d) 1 (atOne r .inc)
    | .halt => True
    | .test r e _d =>
       let H := track l
       H.a i = D.reg i r ∧ H.z i ≤ 1 ∧
       Edge D i (2*e) (H.z i) plain ∧
       Edge D i (2*l+1) (1-H.z i) (atOne r .dec)
  wait : ∀ l r e d, p l = .test r e d → ∀ i, D.atPC i (2*l+1) = 1 →
    let H := track l
    H.z i ≤ 1 ∧ Edge D i (2*d) (H.z i) plain ∧ Edge D i (2*l+1) (1-H.z i) plain

def here (D : Table) (P i l : Nat) (R : Nat → Nat) :=
  i < P ∧ matchRow D i ⟨l,R,i⟩

theorem one {D : Table} {P i l d : Nat} {R : Nat → Nat} {op : Nat → Action}
    (back : D.time P = 1) (h : here D P i l R)
    (step : Edge D i d 1 op) (safe : ∀ k, op k = .dec → 0 < R k) :
    here D P (i+1) d (fun k => adjust (op k) (R k)) := by
  have u := edge_step D i ⟨l,R,i⟩ d 1 op h.2 step rfl safe
  refine ⟨?_,u⟩
  have e : D.time (i+1) = (code (i+1)).x := u.2.1
  have v := first_mass (i+1)
  rw [← e, scale] at v
  have := scale_ge i
  have neq : i+1 ≠ P := by
    intro bad; rw [bad,back] at v; grind
  have := h.1
  omega

theorem finish {D : Table} {p : Nat → Instr} (S : System D p)
    {P l r e d : Nat} (back : D.time P = 1) (inst : p l = .test r e d)
    (R : Nat → Nat) (n i : Nat) (h : here D P i (2*l+1) R)
    (a : (S.track l).a i = code n) :
    ∃ j, i < j ∧ here D P j (2*d) R := by
  induction n generalizing i with
  | zero =>
    obtain ⟨cap,edge,_⟩ := S.wait l r e d inst i h.2.1
    rw [empty _ _ a cap] at edge
    exact ⟨i+1,by omega,one back h edge (by simp [plain])⟩
  | succ n ih =>
    obtain ⟨_,_,edge⟩ := S.wait l r e d inst i h.2.1
    rw [early _ _ _ a, show (1:Rat)-0 = 1 by grind] at edge
    have u : here D P (i+1) (2*l+1) R := one back h edge (by simp [plain])
    obtain ⟨v,w⟩ := S.bounds l i
    obtain ⟨j,lt,b⟩ := ih (i+1) u (descend _ _ _ a v w)
    exact ⟨j,by omega,b⟩

theorem simulate {D : Table} {p : Nat → Instr} (S : System D p)
    {P i : Nat} (back : D.time P = 1) (c : Conf)
    (h : here D P i (2*c.pc) c.reg) (goOn : p c.pc ≠ .halt) :
    ∃ j, i < j ∧ here D P j (2*(next (p c.pc) c).pc) (next (p c.pc) c).reg := by
  have b := S.main c.pc i h.2.1
  cases inst : p c.pc with
  | halt => contradiction
  | jump d =>
    rw [inst] at b
    exact ⟨i+1,by omega,one back h b (by simp [plain])⟩
  | inc r d =>
    rw [inst] at b
    have up := one back h b (by intro k; by_cases e : k=r <;> simp [atOne,e])
    have eq : (fun k => adjust (atOne r .inc k) (c.reg k)) =
        (fun k => if k=r then c.reg r+1 else c.reg k) := by
      funext k; by_cases e : k=r <;> simp [atOne,e,adjust]
    rw [eq] at up
    exact ⟨i+1,by omega,up⟩
  | test r e d =>
    rw [inst] at b
    obtain ⟨a,cap,out,more⟩ := b
    have m : (S.track c.pc).a i = code (c.reg r) := a.trans (h.2.2.2 r)
    simp only [next]
    cases v : c.reg r with
    | zero =>
      rw [v] at m
      rw [empty _ _ m cap] at out
      simp only [ite_true]
      exact ⟨i+1,by omega,one back h out (by simp [plain])⟩
    | succ n =>
      rw [v] at m
      rw [early _ _ _ m, show (1:Rat)-0 = 1 by grind] at more
      have u := one back h more (by intro k; by_cases he : k=r <;> simp [atOne,he,v])
      have eq : (fun k => adjust (atOne r .dec k) (c.reg k)) =
          (fun k => if k=r then n else c.reg k) := by
        funext k; by_cases he : k=r <;> simp [atOne,he,adjust,v]
      rw [eq] at u
      obtain ⟨x,y⟩ := S.bounds c.pc i
      obtain ⟨j,lt,s⟩ := finish S back inst _ n (i+1) u (descend _ _ _ m x y)
      simp only [Nat.succ_ne_zero,ite_false]
      exact ⟨j,by omega,s⟩

theorem forced {D : Table} {p : Nat → Instr} (S : System D p)
    (init : Nat → Nat) (entry : matchRow D 0 ⟨0,init,0⟩)
    (P : Nat) (pos : 0 < P) (returnTime : D.time P = D.time 0) :
    ∃ j, j < P ∧ p (execute p init j).pc = Instr.halt := by
  apply Classical.byContradiction
  intro no
  have back : D.time P = 1 := returnTime.trans entry.2.1
  have reach : ∀ n, n ≤ P → ∃ i, n ≤ i ∧
      here D P i (2*(execute p init n).pc) (execute p init n).reg := by
    intro n
    induction n with
    | zero => exact fun _ => ⟨0,by omega,pos,entry⟩
    | succ n ih =>
      intro hn
      obtain ⟨i,le,u⟩ := ih (by omega)
      obtain ⟨j,lt,v⟩ := simulate S back (execute p init n) u (fun h => no ⟨n,by omega,h⟩)
      exact ⟨j,by omega,v⟩
  obtain ⟨i,le,lt,_⟩ := reach P (by omega)
  omega

#print axioms one
#print axioms finish
#print axioms simulate
#print axioms forced
end Simulation
