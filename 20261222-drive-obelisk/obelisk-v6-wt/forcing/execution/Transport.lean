import Copy
import Threshold

/-!
Transport a fixed reference to the first varying anchor, so that
one retained live control suffices to act with two varying anchors.
Scratch is shared between the two transports and then restored.
-/
namespace Obelisk.Execution.Transport
open Obelisk.One Obelisk.Duplication Obelisk.Duplication.Machine Function

noncomputable section
variable {P I : Type} [DecidableEq I] {H : Op P} {A : P → Prop} {i o e : P}

/-- The four preliminary updates from the earlier copier. -/
def prepare (H : Op P) (i o : P) (r c b d : I) : (I → P) → (I → P) :=
  gate H o r d ∘ gate H o b d ∘ gate H i c b ∘ gate H o r c

def restore (H : Op P) (i o : P) (r c b d : I) : (I → P) → (I → P) :=
  gate H o r c ∘ gate H i c b ∘ gate H o b d ∘ gate H o r d

/-- The pair of scratch readings c,d determines the change of frame. -/
def R (H : Op P) (i e c d : P) (z : P) := s H i c (s H e d z)
def backR (H : Op P) (i e c d : P) (z : P) := s H e d (s H i c z)

theorem conjugate (h : Axiom H) (i o e c d y z : P) :
    R H i e c d (s H o (backR H i e c d y) (backR H i e c d z)) =
      s H (R H i e c d o) y z := by
  have k := (axiom_iff H).mp h
  unfold R backR
  rw [k.carry e d,k.twice e d,k.twice e d,k.carry i c,k.twice i c,k.twice i c]

theorem pivot (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (r c b d : I) (rc : r ≠ c) (rb : r ≠ b) (rd : r ≠ d)
    (cb : c ≠ b) (cd : c ≠ d) (bd : b ≠ d)
    (v : I → P) (vc : v c = i) (vb : v b = o) (vd : v d = e) :
    R H i e (prepare H i o r c b d v c) (prepare H i o r c b d v d) o = v r := by
  have hit := congrArg (fun p : Registers P => p.2.1) (copy h io ie oe (v r))
  simp only [prepare,comp_apply,gate,↓reduceIte,ite_eq_right cd,ite_eq_right cb,ite_eq_right bd.symm,
    ite_eq_right cd.symm,ite_eq_right cb.symm,ite_eq_right rc,ite_eq_right rb,ite_eq_right rd,vc,vb,vd]
  exact hit

theorem gate_commute (a : P) (r u t : I) (rt : r ≠ t) (ut : u ≠ t)
    (v : I → P) (p : P) :
    gate H a r u (update v t p) = update (gate H a r u v) t p := by
  funext j
  by_cases jt : j = t
  · subst j
    simp [gate,ut.symm]
  · simp [gate,jt,rt,ut]

/-- Undoing the four updates leaves changes made to a separate target intact. -/
theorem cleanup (h : Axiom H) (i o : P) (r t c b d : I)
    (rt : r ≠ t) (rc : r ≠ c) (rd : r ≠ d) (tc : t ≠ c)
    (tb : t ≠ b) (td : t ≠ d) (cb : c ≠ b) (bd : b ≠ d)
    (v : I → P) (p : P) :
    restore H i o r c b d (update (prepare H i o r c b d v) t p) = update v t p := by
  unfold restore prepare
  simp only [comp_apply]
  rw [gate_commute _ _ _ _ rt td.symm, gate_commute _ _ _ _ tb.symm td.symm,
    gate_commute _ _ _ _ tc.symm tb.symm,gate_commute _ _ _ _ rt tc.symm,
    gate_twice h _ rd,gate_twice h _ bd,gate_twice h _ cb,gate_twice h _ rc]

def forward (H : Op P) (i e : P) (c d t : I) : (I → P) → (I → P) :=
  gate H i c t ∘ gate H e d t

def backward (H : Op P) (i e : P) (c d t : I) : (I → P) → (I → P) :=
  gate H e d t ∘ gate H i c t

theorem forward_at (i e : P) (c d t : I) (tc : t ≠ c) (v : I → P) (j : I) :
    forward H i e c d t v j = if j = t then R H i e (v c) (v d) (v t) else v j := by
  by_cases jt : j = t <;> simp [forward,gate,R,jt,tc.symm]

theorem backward_at (i e : P) (c d t : I) (td : t ≠ d) (v : I → P) (j : I) :
    backward H i e c d t v j =
      if j = t then backR H i e (v c) (v d) (v t) else v j := by
  by_cases jt : j = t <;> simp [backward,gate,backR,jt,td.symm]

def middle (H : Op P) (i o e : P) (u t c d : I) : (I → P) → (I → P) :=
  forward H i e c d u ∘ forward H i e c d t ∘ gate H o u t ∘
    backward H i e c d t ∘ backward H i e c d u

theorem middle_eq (h : Axiom H) (i o e : P) (u t c d : I)
    (ut : u ≠ t) (uc : u ≠ c) (ud : u ≠ d) (tc : t ≠ c) (td : t ≠ d)
    (v : I → P) :
    middle H i o e u t c d v = update v t (s H (R H i e (v c) (v d) o) (v u) (v t)) := by
  have k := (axiom_iff H).mp h
  funext j
  unfold middle
  simp only [comp_apply]
  by_cases jt : j = t
  · subst j
    simp only [forward_at i e c d u uc,forward_at i e c d t tc,gate,
      backward_at i e c d u ud,backward_at i e c d t td,ite_eq_right ut,ite_eq_right ut.symm,
      ite_eq_right uc.symm,ite_eq_right ud.symm,ite_eq_right tc.symm,ite_eq_right td.symm,↓reduceIte,update_self]
    exact conjugate h _ _ _ _ _ _ _
  · by_cases ju : j = u
    · subst j
      simp only [forward_at i e c d u uc,forward_at i e c d t tc,gate,
        backward_at i e c d u ud,backward_at i e c d t td,ite_eq_right ut,ite_eq_right ut.symm,
        ite_eq_right uc.symm,ite_eq_right ud.symm,ite_eq_right tc.symm,ite_eq_right td.symm,↓reduceIte,
        update_of_ne ut,R,backR,k.twice]
    · simp only [forward_at i e c d u uc,forward_at i e c d t tc,gate,
        backward_at i e c d u ud,backward_at i e c d t td,ite_eq_right jt,ite_eq_right ju,update_of_ne jt]

/-- The program uses four gates to prepare the scratch values, nine for the
conjugation including returning the second anchor, and four to restore scratch.
All gates have one constant anchor and a separate live anchor. -/
def controlled (H : Op P) (i o e : P) (r u t c b d : I) : (I → P) → (I → P) :=
  restore H i o r c b d ∘ middle H i o e u t c d ∘ prepare H i o r c b d

theorem build (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (yes : ∃ a, A a) (r u t c b d : I)
    (_ru : r ≠ u) (rt : r ≠ t) (rc : r ≠ c) (rb : r ≠ b) (rd : r ≠ d)
    (ut : u ≠ t) (uc : u ≠ c) (ub : u ≠ b) (ud : u ≠ d)
    (tc : t ≠ c) (tb : t ≠ b) (td : t ≠ d) (cb : c ≠ b) (cd : c ≠ d) (bd : b ≠ d) :
    ∃ f, Built H A f ∧ ∀ v : I → P, v c = i → v b = o → v d = e →
      f v = update v t (s H (v r) (v u) (v t)) := by
  refine ⟨controlled H i o e r u t c b d,?_,?_⟩
  · have use := all_controls (I:=I) h io ie oe yes
    unfold controlled restore middle prepare forward backward
    repeat' first | apply Built.seq | apply use; solve | assumption | exact uc.symm | exact ud.symm | exact tc.symm | exact td.symm
  · intro v vc vb vd
    have second : prepare H i o r c b d v u = v u := by simp [prepare,gate,uc,ub,ud]
    have target : prepare H i o r c b d v t = v t := by simp [prepare,gate,tc,tb,td]
    unfold controlled
    simp only [comp_apply]
    rw [middle_eq h i o e u t c d ut uc ud tc td,
      pivot h io ie oe r c b d rc rb rd cb cd bd v vc vb vd,second,target]
    exact cleanup h i o r t c b d rt rc rd tc tb td cb bd v _

/-- Ten gates write a copy into a blank target on any register array. -/
def writer (H : Op P) (i o e : P) (r t c b d : I) : (I → P) → (I → P) :=
  restore H i o r c b d ∘ forward H i e c d t ∘ prepare H i o r c b d

theorem write (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (yes : ∃ a, A a) (r t c b d : I)
    (rt : r ≠ t) (rc : r ≠ c) (rb : r ≠ b) (rd : r ≠ d)
    (tc : t ≠ c) (tb : t ≠ b) (td : t ≠ d) (cb : c ≠ b) (cd : c ≠ d) (bd : b ≠ d) :
    ∃ f, Built H A f ∧ ∀ v : I → P, v c = i → v b = o → v d = e → v t = o →
      f v = update v t (v r) := by
  refine ⟨writer H i o e r t c b d,?_,?_⟩
  · have use := all_controls (I:=I) h io ie oe yes
    unfold writer restore forward prepare
    repeat' first | apply Built.seq | apply use; solve | assumption | exact tc.symm | exact td.symm
  · intro v vc vb vd vt
    have target : prepare H i o r c b d v t = o := by simp [prepare,gate,tc,tb,td,vt]
    have put : forward H i e c d t (prepare H i o r c b d v) =
        update (prepare H i o r c b d v) t (v r) := by
      funext j
      rw [forward_at i e c d t tc,target,pivot h io ie oe r c b d rc rb rd cb cd bd v vc vb vd]
      by_cases jt : j = t <;> simp [jt]
    unfold writer
    simp only [comp_apply]
    rw [put]
    exact cleanup h i o r t c b d rt rc rd tc tb td cb bd v _

end
end Obelisk.Execution.Transport
#print axioms Obelisk.Execution.Transport.conjugate
#print axioms Obelisk.Execution.Transport.pivot
#print axioms Obelisk.Execution.Transport.build
#print axioms Obelisk.Execution.Transport.write
