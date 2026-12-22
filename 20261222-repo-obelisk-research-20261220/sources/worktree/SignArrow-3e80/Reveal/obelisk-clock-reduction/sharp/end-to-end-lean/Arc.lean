import Raw
import Split
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device.Pair
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
set_option maxHeartbeats 1400000
lemma confined {z w : Phase} {p q : Prop} {X : Space (M.pitch b D)} {Y : Space (M.pitch b S)}
    (h : Link M b S D (f.feed g z) p X Y)
    (k : Link M b D S (g.feed f.flip w) q Y X)
    {c : V} (a : c = i ∨ p) (t : c = step i b ∨ q) (e : c = i ∨ c = step i b)
    {x} (v : x ∈ X) (n j : ℕ) :
    (M.cycleOp (!b)^j) (x:H) ∈ M.safe (arc c) n ∧
    M.T (!b) ((M.cycleOp (!b)^j) (x:H)) ∈ M.safe (arc c) n := by
  induction n generalizing i S D X Y z w p q x j with
  | zero =>
    have l := f.loc _ (f.repeated g j x)
    have r : arc c i := by
      rcases e with rfl|rfl
      · exact Or.inl rfl
      · have geo : ∀ i b, arc (step i b) i := by decide +kernel
        exact geo _ _
    refine ⟨M.inside (s := arc c) l r,?_⟩
    rcases a with rfl|u
    · exact M.inside (s := arc _) (M.loc l (!b)) (by
        have geo : ∀ i b, arc i (step i b) := by decide +kernel
        exact geo _ _)
    · have y := f.ban g h v u
      cases j with
      | zero => rw [pow_zero,one_apply_eq_self,y];exact zero_mem _
      | succ j =>
        have z' : M.cycleOp (!b) (x:H) = 0 := by
          rw [cycleOp,mul_apply_eq_comp,y,map_zero]
        rw [pow_succ,mul_apply_eq_comp,z',map_zero,map_zero];exact zero_mem _
  | succ n ih =>
    have old := ih f g h k a t e v j
    have next := ih f g h k a t e v (j+1)
    have back' : M.Pair (step (step i b) b) b S D := f.flip
    have cross := ih g back' k h t (by rw [back];exact a) (by rw [back];exact e.elim Or.inr Or.inl)
      (f.physical g h v j) 0
    rw [pow_zero,one_apply_eq_self] at cross
    refine ⟨M.succ.mpr ⟨M.sub _ _ old.1,?_⟩,M.succ.mpr ⟨M.sub _ _ old.2,?_⟩⟩
    · intro r
      by_cases u : r = b
      · rw [u];exact cross.1
      have m : r = !b := by revert u; cases r <;> cases b <;> decide
      rw [m];exact old.2
    · intro r
      by_cases u : r = b
      · rw [u,f.stop _ (f.repeated g j x)];exact zero_mem _
      have m : r = !b := by revert u; cases r <;> cases b <;> decide
      rw [m]
      rw [pow_succ',mul_apply_eq_comp] at next
      exact next.1

include f g in
lemma discharge {x : M.pitch b D} (h : (x:H) ∈ M.ready b (2*finrank ℂ (M.pitch b D))) :
    (x:H) ∈ M.trap (step i b) ⊔ M.trap i := by
  obtain ⟨z,w,u,v,eq,hu,hv⟩ := f.divide g h
  obtain ⟨X,Y,m,j,k⟩ := f.links g (z := z) (w := w) (p := True) (q := False) (x := u)
    (by intro l a;exact hu l (a.resolve_right (fun e => e.1)).2)
  obtain ⟨P,Q,r,s,t⟩ := f.links g (z := z) (w := w) (p := False) (q := True) (x := v)
    (by intro l a;exact hv l (a.resolve_left (fun e => e.1)).2)
  have a := (f.confined g j k (c := step i b) (.inr trivial) (.inl rfl) (.inr rfl) m (3*d) 0).1
  have c := (f.confined g s t (c := i) (.inl rfl) (.inr trivial) (.inl rfl) r (3*d) 0).1
  rw [pow_zero,one_apply_eq_self] at a c
  exact Submodule.mem_sup.mpr ⟨_,a,_,c,congrArg Subtype.val eq.symm⟩
#print axioms confined
#print axioms discharge
