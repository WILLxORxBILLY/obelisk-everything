import Synchronization
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms RationalPorts.sentence
#print axioms Witness.repair
#print axioms Landmarks.noTwo

namespace Axis
open RefFrame Tandem Obelisk.One
noncomputable section
variable {P Y : Type} {H : Op P} {l : Aut H}
def sheet (l e : Aut H) : Set (Aut H) := {e,join l e}
def commute (l g : Aut H) := join l g = join g l
def gate (g e : Aut H) (x : P) := e.val (g.val (e.val.symm x))
def post (l g e : Aut H) := sheet l (join g e)
theorem turn (i : invol l) (e : Aut H) : sheet l (join l e)=sheet l e := by
  unfold sheet
  rw [undo i,Set.pair_comm]
theorem eq (i : invol l) (e f : Aut H) : sheet l e=sheet l f ↔ f=e ∨ f=join l e := by
  constructor
  · intro k
    have d : f ∈ sheet l f := Or.inl rfl
    rw [← k] at d
    exact d
  · rintro (rfl|rfl)
    · rfl
    · exact (turn i _).symm
theorem descent (i : invol l) (target : Aut H → Y) :
    Return.solve (sheet l) target ↔ ∀ e, target (join l e)=target e := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun k e => k _ _ (turn i e)
  · intro k e f d
    rcases (eq i e f).mp d with rfl|rfl
    · rfl
    · exact (k e).symm
theorem phasePrice (i : invol l) (d : l ≠ identity H) (tag : Aut H → Y) :
    Return.solve (fun e => (sheet l e,tag e)) id ↔ ∀ e, tag (join l e) ≠ tag e := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k e h
    have w : join l e=join (identity H) e :=
      (k _ _ (Prod.ext (turn i e) h)).trans (RefFrame.ext fun _ => rfl)
    exact d ((cancel e).mp w)
  · intro k e f t
    rcases (eq i _ _).mp (Prod.mk.inj t).1 with rfl|rfl
    · rfl
    · exact (k _ (Prod.mk.inj t).2.symm).elim

theorem gateEq (l g e : Aut H) : gate g (join l e)=gate g e ↔ commute l g := by
  constructor
  · intro u
    apply RefFrame.ext;intro x
    have t := congrFun u (e.val (l.val x))
    simp only [gate,join,Equiv.trans_apply,Equiv.symm_trans_apply,
      Equiv.symm_apply_apply] at t
    exact e.val.injective t.symm
  · intro d
    funext x
    have t := congrArg (fun f : Aut H => f.val (l.val.symm (e.val.symm x))) d
    change g.val (l.val (l.val.symm _)) = l.val (g.val _) at t
    rw [Equiv.apply_symm_apply] at t
    exact congrArg e.val t.symm

theorem postEq (i : invol l) (g e : Aut H) :
    post l g (join l e)=post l g e ↔ commute l g := by
  rw [post,post,eq i]
  constructor
  · rintro (d|d)
    · have t : identity H = l := by
        apply RefFrame.ext;intro x
        obtain ⟨y,rfl⟩ := g.val.surjective x
        exact e.val.injective (congrArg (fun f : Aut H => f.val y) d)
      rw [← t]
      exact RefFrame.ext fun _ => rfl
    · apply RefFrame.ext;intro x
      have k : g.val x=l.val (g.val (l.val x)) :=
        e.val.injective (congrArg (fun f : Aut H => f.val x) d)
      have r := congrArg l.val k
      rw [i _] at r
      exact r.symm
  · intro d
    right
    apply RefFrame.ext;intro x
    have k := congrArg (fun f : Aut H => f.val x) d
    change g.val (l.val x)=l.val (g.val x) at k
    change e.val (g.val x)=e.val (l.val (g.val (l.val x)))
    rw [k,i _]

theorem criterion (i : invol l) (g : Aut H) :
    (Return.solve (sheet l) (gate g) ↔ commute l g) ∧
    (Return.solve (sheet l) (post l g) ↔ commute l g) := by
  rw [descent i,descent i]
  exact ⟨⟨fun k => (gateEq l g _).mp (k (identity H)),
      fun k e => (gateEq l g e).mpr k⟩,
    ⟨fun k => (postEq i g _).mp (k (identity H)),
      fun k e => (postEq i g e).mpr k⟩⟩
theorem exposure (i : invol l) (g : Aut H) (d : ¬commute l g) :
    Return.solve (fun e => (sheet l e,gate g e)) id ∧
    Return.solve (fun e => (sheet l e,post l g e)) id := by
  have n : l ≠ identity H := by
    intro h;apply d;rw [h];exact RefFrame.ext fun _ => rfl
  exact ⟨(phasePrice i n _).mpr (fun e k => d ((gateEq l g e).mp k)),
    (phasePrice i n _).mpr (fun e k => d ((postEq i g e).mp k))⟩

theorem atPair (q : Axiom H) (e : Aut H) (a b x : P) :
    gate (exchange q a b) e x=s H (e.val a) (e.val b) x := by
  change e.val (s H a b (e.val.symm x))=_
  rw [e.property,Equiv.apply_symm_apply]
theorem anchors (q : Axiom H) (m : Room P) (g : Aut H) {a b : P} (d : a ≠ b) :
    commute g (exchange q a b) ↔
      (g.val a=a ∧ g.val b=b) ∨ (g.val a=b ∧ g.val b=a) := by
  rw [← gateEq _ _ (identity H),← rigidPair q m (g.val.injective.ne d) d]
  have w : join g (identity H)=g := RefFrame.ext fun _ => rfl
  rw [w]
  constructor
  · intro u
    apply RefFrame.ext;intro x
    exact (atPair q g a b x).symm.trans (congrFun u x)
  · intro u;funext x;rw [atPair]
    exact congrArg (fun f : Aut H => f.val x) u

theorem easy (q : Axiom H) {a b : P} (ab : a ≠ b) (m : Room P)
    (z : P) :
    Return.solve (sheet (exchange q a b)) (fun e => e.val z) ↔ z=a ∨ z=b := by
  rw [descent (swap q _ _)]
  have f := ((axiom_iff H).mp q).fixed m a b ab z
  exact ⟨fun d => f.mp (d (identity H)),fun d e => congrArg e.val (f.mpr d)⟩

def trace (l : Aut H) (e : Aut H) : List (Aut H) → List (Set (Aut H))
  | [] => [sheet l e]
  | g::gs => sheet l e :: trace l (join g e) gs
theorem allWords (i : invol l) (gs : List (Aut H)) (ok : ∀ g ∈ gs, commute l g) :
    Return.solve (sheet l) (fun e => trace l e gs) := by
  induction gs with
  | nil =>
    rw [descent i];intro e;exact congrArg (fun x => [x]) (turn i e)
  | cons g gs ih =>
    have k := (criterion i g).2.mpr (ok g (by simp))
    have u := ih (fun f h => ok f (List.mem_cons_of_mem _ h))
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u k ⊢
    intro e f t
    rw [trace,trace,t,u _ _ (k _ _ t)]
end
end Axis
