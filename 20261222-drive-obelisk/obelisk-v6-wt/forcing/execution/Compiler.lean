import Transport
import Register

/-! Evaluate each expression by a finite circuit. The output register starts at o,
all inputs survive, and temporary storage returns to its starting state. -/
namespace Obelisk.Execution.Layout
open Obelisk.One Obelisk.Duplication.Machine Function
variable {I P X : Type} [DecidableEq I] {H : Op P} {A : P → Prop} {i o e : P}
variable {L : Layout I X} {M : Finset I} {r u z : I} {a b t : Term P X}
variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (yes : ∃ p, A p)
include h io ie oe yes

/-- First put the operand in z. Then compute the anchors r,u into blanks.
After the exchange invert the anchor computations. Their correctness holds
for any value on z, which makes the reversal valid on the changed state. -/
theorem combine (sr : L.Spare r) (su : L.Spare u) (sz : L.Spare z)
    (fr : r ∉ M) (fu : u ∉ M) (fz : z ∉ M)
    (ru : r ≠ u) (rz : r ≠ z) (uz : u ≠ z)
    (wa : L.Writes H A i o e M r a) (wb : L.Writes H A i o e M u b)
    (wt : L.Writes H A i o e M z t) :
    L.Writes H A i o e (insert r (insert u M)) z (.op a b t) := by
  obtain ⟨f,hf,runf⟩ := wa
  obtain ⟨g,hg,rung⟩ := wb
  obtain ⟨k,hk,runk⟩ := wt
  obtain ⟨undo,hu,left,_⟩ := reverse_built h (hf.seq hg)
  obtain ⟨mix,hm,runm⟩ := Transport.build h io ie oe yes r u z L.c L.b L.d
    ru rz sr.1 sr.2.1 sr.2.2.1 uz su.1 su.2.1 su.2.2.1 sz.1 sz.2.1 sz.2.2.1 L.cb L.cd L.bd
  refine ⟨_,.seq (.seq (.seq hk (hf.seq hg)) hm) hu,?_⟩
  intro v ready blank
  have clean : L.Ready i o e M v :=
    ⟨ready.atC,ready.atB,ready.atD,fun w hw => ready.blank w (by simp [hw])⟩
  let x := eval H a (v ∘ L.input)
  let y := eval H b (v ∘ L.input)
  let w := eval H t (v ∘ L.input)
  have aux (p : P) : (g ∘ f) (update v z p) =
      update (update (update v z p) r x) u y := by
    have q := clean.change sz fz p
    have vr : update v z p r = o := by rw [update_of_ne rz,ready.blank r (by simp)]
    rw [comp_apply,runf _ q vr,sz.read]
    have vu : update (update v z p) r x u = o := by
      rw [update_of_ne ru.symm,update_of_ne uz,ready.blank u (by simp)]
    rw [rung _ (q.change sr fr x) vu,sr.read,sz.read]
  have middle : mix ((g ∘ f) (update v z w)) = (g ∘ f) (update v z (s H x y w)) := by
    have q := ((clean.change sz fz w).change sr fr x).change su fu y
    rw [aux,runm _ q.atC q.atB q.atD,aux]
    rw [update_of_ne ru,update_self,update_self,update_of_ne uz.symm,
      update_of_ne rz.symm,update_self,update_comm uz,update_comm rz,update_idem]
  change undo (mix ((g ∘ f) (k v))) = update v z (s H x y w)
  rw [runk v clean blank,middle,left]

/-- Any sufficiently large supply of unused blank wires works. -/
theorem compile (L : Layout I X) (t : Term P X) (z : I) (M : Finset I)
    (sz : L.Spare z) (free : z ∉ M) (pool : ∀ w ∈ M, L.Spare w)
    (size : slots t ≤ M.card) : L.Writes H A i o e M z t := by
  induction t generalizing z M with
  | var x =>
    obtain ⟨rc,rb,rd⟩ := L.clean x
    obtain ⟨f,hf,run⟩ := Transport.write h io ie oe yes (L.input x) z L.c L.b L.d
      (sz.2.2.2 x) rc rb rd sz.1 sz.2.1 sz.2.2.1 L.cb L.cd L.bd
    exact ⟨f,hf,fun v q => run v q.atC q.atB q.atD⟩
  | fixed p =>
    obtain ⟨f,hf,run⟩ := write_fixed (A:=A) h (of_triple io ie oe) z o p
    exact ⟨f,hf,fun v _ => run v⟩
  | op a b t ha hb ht =>
    simp only [slots] at size
    obtain ⟨r,hr⟩ := Finset.card_pos.mp (show 0 < M.card by omega)
    have cr := Finset.card_erase_of_mem hr
    obtain ⟨u,hu⟩ := Finset.card_pos.mp (show 0 < (M.erase r).card by omega)
    have cu := Finset.card_erase_of_mem hu
    obtain ⟨ur,um⟩ := Finset.mem_erase.mp hu
    let N := (M.erase r).erase u
    have sub : N ⊆ M := (Finset.erase_subset _ _).trans (Finset.erase_subset _ _)
    have room : ∀ w ∈ N, L.Spare w := fun w hw => pool w (sub hw)
    have fr : r ∉ N := by simp [N]
    have fu : u ∉ N := by simp [N]
    have fz : z ∉ N := fun hz => free (sub hz)
    have eq : insert r (insert u N) = M := by
      unfold N
      rw [Finset.insert_erase hu,Finset.insert_erase hr]
    have cn : N.card = M.card - 1 - 1 := cu.trans (by rw [cr])
    rw [← eq]
    exact combine h io ie oe yes (pool r hr) (pool u um) sz fr fu fz ur.symm
      (fun eq => free (eq ▸ hr)) (fun eq => free (eq ▸ um))
      (ha r N (pool r hr) fr room (by omega)) (hb u N (pool u um) fu room (by omega))
      (ht z N sz fz room (by omega))

end Obelisk.Execution.Layout
#print axioms Obelisk.Execution.Layout.combine
#print axioms Obelisk.Execution.Layout.compile
