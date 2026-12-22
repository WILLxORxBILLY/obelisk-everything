import Word

/-!
Read a column of the nine answers over all four starting traces. Because
each intermediate update permutes the states, a question has the same
number of positive answers at every occurrence. The two polarities seen
for each question constrain the unknown initial polarity of each trace.
-/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2 Reconstruction
set_option autoImplicit false

private def points : List G := [(false,false), (false,true), (true,false), (true,true)]
private def weight (b : Bit) := points.countP b

private theorem permutes {T : Move} (ht : Bijective T) :
    List.Perm (points.map T) points := by
  have all (p : G) : p ∈ points := by revert p; decide +kernel
  have nodup : points.Nodup := by decide +kernel
  have distinct : (points.map T).Nodup :=
    List.pairwise_map.mpr (nodup.imp (fun h e => h (ht.1 e)))
  apply (List.perm_ext_iff_of_nodup distinct nodup).mpr
  intro p
  obtain ⟨q,hq⟩ := ht.2 p
  exact iff_of_true (List.mem_map.mpr ⟨q,all q,hq⟩) (all p)

private theorem chain {S T : Move} (hs : Bijective S) (ht : Bijective T) :
    Bijective (fun p => S (T p)) :=
  ⟨hs.1.comp ht.1, hs.2.comp ht.2⟩

private theorem reindexed {T : Move} (ht : Bijective T) (b : Bit) :
    weight (fun p => b (T p)) = weight b := by
  have same := (permutes ht).countP_eq b
  rw [List.countP_map] at same
  exact same

private def balanced (d f : Bit) : Prop :=
  weight (fun p => xor (d p) (f p)) = weight (fun p => xor (!d p) (f p))

private theorem opposite {S T : Move} (hs : Bijective S) (ht : Bijective T)
    (b d f : Bit) (pos : ∀ p, b (S p) = xor (d p) (f p))
    (neg : ∀ p, b (T p) = xor (!d p) (f p)) : balanced d f := by
  unfold balanced
  rw [← funext pos, ← funext neg, reindexed hs, reindexed ht]

private def table (i j k l : Bool) : Bit
  | (false,false) => i
  | (false,true) => j
  | (true,false) => k
  | (true,true) => l

/-- Only the four unknown polarity bits remain. -/
private theorem sixteen (i j k l : Bool) :
    balanced x (table i j k l) → balanced z (table i j k l) →
    balanced y (table i j k l) → ∃ b : Bool, ∀ p, table i j k l p = b := by
  unfold balanced
  revert i j k l
  decide +kernel

theorem balance (X Z Y : Move) (a b c f : Bit)
    (px : Reconstruction.Bijective X) (pz : Reconstruction.Bijective Z)
    (py : Reconstruction.Bijective Y) (h : Raw X Z Y a b c f) :
    ∃ k : Bool, ∀ p, f p = k := by
  have p0 : Bijective (fun p : G => p) := ⟨fun _ _ e => e, fun p => ⟨p,rfl⟩⟩
  have p2 := chain pz px
  have p3 := chain py p2
  have p4 := chain pz p3
  have p7 := chain py (chain px (chain py p4))
  have bx := opposite p0 p7 a x f (fun p => (h p).1) (fun p => (h p).2.2.2.2.2.2.2.1)
  have bz := opposite p3 px b z f (fun p => (h p).2.2.2.1) (fun p => (h p).2.1)
  have by' := opposite p2 p4 c y f (fun p => (h p).2.2.1) (fun p => (h p).2.2.2.2.1)
  have expand : f = table (f (false,false)) (f (false,true)) (f (true,false)) (f (true,true)) := by
    funext p
    obtain ⟨i,j⟩ := p
    cases i <;> cases j <;> rfl
  rw [expand] at bx bz by' ⊢
  exact sixteen _ _ _ _ bx bz by'

end ChangeQuestion.Word

#print axioms ChangeQuestion.Word.balance
