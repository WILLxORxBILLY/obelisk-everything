import Rival
namespace Anonymous
open Obelisk.One PortPairs PortPairs.Line PortChoice
noncomputable section

/- Presentations are possible hidden worlds. Only the adjacency relation
   read below is passed to a decoder. The enumeration may be any bijection. -/
variable {V P : Type}
structure World (P V : Type) where
  op : Op P
  law : Axiom op
  room : Room P
  many : Nontrivial P
  index : V ≃ Act op

def read (w : World P V) : Graph V := fun a b => OrderFree (w.index a) (w.index b)
def single (w : World P V) : Graph V := fun a b => agrees w.op (w.index a) (w.index b)
def rationalShape (G : Graph V) :=
  ∃ e : V ≃ Act table, ∀ x y, OrderFree (e x) (e y) ↔ G x y
abbrev Admissible (P V : Type) := {w : World P V // rationalShape (read w)}

theorem only_edges (w : World P V) (shape : rationalShape (read w)) :
    touch (read w) = single w := by
  let _ := w.many
  obtain ⟨e,g⟩ := shape
  let u := w.index.symm.trans e
  have iso : Iso u := by
    intro x y
    simpa [u,read] using g (w.index.symm x) (w.index.symm y)
  have p := (no_rival w.law w.room u iso).1
  funext x y
  apply propext
  rw [← invariant e g,anonymous_line.1]
  simpa only [u,Equiv.trans_apply,Equiv.symm_apply_apply,single] using p (w.index x) (w.index y)

theorem zero_extra_information :
    ∃ decode : {G : Graph V // ∃ w : Admissible P V, read w.val = G} → Graph V,
      ∀ w : Admissible P V, decode ⟨read w.val,w,rfl⟩ = single w.val := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w : Admissible P V => read w.val)
    (fun w => single w.val)]
  intro w z eq
  exact (only_edges w.val w.property).symm.trans
    ((congrArg touch eq).trans (only_edges z.val z.property))

theorem exact_repair {T : Type} (tag : World P V → T) :
    (∃ decode : {r // ∃ w : World P V, (read w,tag w) = r} → Graph V,
      ∀ w, decode ⟨(read w,tag w),w,rfl⟩ = single w) ↔
    (∀ w z, read w = read z → tag w = tag z →
      ∃! i : P ≃ P, (∀ v p, (z.index v).val (i p) = i ((w.index v).val p)) ∧
        ∀ a b c, s z.op (i a) (i b) (i c) = i (s w.op a b c)) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w : World P V => (read w,tag w)) single]
  have bridge (w z : World P V) (eq : read w = read z) :
      single w = single z ↔
      ∃! i : P ≃ P, (∀ v p, (z.index v).val (i p) = i ((w.index v).val p)) ∧
        ∀ a b c, s z.op (i a) (i b) (i c) = i (s w.op a b c) := by
    let _ := w.many
    let e := w.index.symm.trans z.index
    have iso : Iso e := by
      intro a b
      obtain ⟨x,rfl⟩ := w.index.surjective a
      obtain ⟨y,rfl⟩ := w.index.surjective b
      simpa only [read,e,Equiv.trans_apply,Equiv.symm_apply_apply] using
        Iff.of_eq (congrFun (congrFun eq.symm x) y)
    have same : single w = single z ↔ Preserves e := by
      constructor
      · intro u a b
        obtain ⟨x,rfl⟩ := w.index.surjective a
        obtain ⟨y,rfl⟩ := w.index.surjective b
        simpa only [single,e,Equiv.trans_apply,Equiv.symm_apply_apply] using
          Iff.of_eq (congrFun (congrFun u.symm x) y)
      · intro u
        funext x y
        apply propext
        simpa only [single,e,Equiv.trans_apply,Equiv.symm_apply_apply] using
          (u (w.index x) (w.index y)).symm
    rw [same,comparison_lift w.law w.room z.law z.room e iso]
    apply existsUnique_congr
    intro i
    rw [w.index.surjective.forall]
    simp only [e,Equiv.trans_apply,Equiv.symm_apply_apply]
  exact ⟨fun d w z g t => (bridge w z g).mp (d w z (Prod.ext g t)),
    fun k w z e => (bridge w z (congrArg Prod.fst e)).mpr
      (k w z (congrArg Prod.fst e) (congrArg Prod.snd e))⟩
end
end Anonymous
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Anonymous.only_edges
#print axioms Anonymous.zero_extra_information
#print axioms Anonymous.exact_repair
