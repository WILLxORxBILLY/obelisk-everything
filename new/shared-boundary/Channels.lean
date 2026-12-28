import Bank
open ObeliskUnified ObeliskDictionary ObeliskBridge Cert_Star SingleStar
namespace Channels

-- A fixed word exposes exactly the initial boundary bit and one bit per
-- distinct remote leaf visited. Repetition or ordering cannot increase this.
theorem what_crosses (w : List Leaf) (u v : V) :
    tape w u = tape w v ↔
      put u = put v ∧ ∀ i ∈ w, side i u = side i v := by
  constructor
  · intro h
    exact ⟨SingleStar.head w _ _ h,fun i k => visited w i k _ _ h⟩
  · induction w generalizing u v with
    | nil => exact fun h => by simp only [tape,h.1]
    | cons j w ih =>
      rintro ⟨e,k⟩
      rw [tape,tape,e]
      apply congrArg (List.cons (put v))
      apply ih
      constructor
      · rw [new_bit,new_bit,k j (by simp)]
      · intro i mem
        by_cases h : i = j
        · subst i; rw [swap_back,swap_back,e]
        · rw [untouched h,untouched h,k i (List.mem_cons_of_mem j mem)]

def record (v : V) := (put v, side 0 v, side 1 v, side 2 v)
theorem full_bank : (case_start.map record).Nodup ∧ (case_start.map record).length = 16 := by
  decide

theorem in_bank (v : V) : v ∈ case_start := by
  have e := Bank.complete.2 (v 0) (v 1) (v 2) (v 3)
  obtain ⟨u,h,k⟩ := List.mem_map.mp e
  have eq : u = v := by
    simp only [Bank.bits,List.cons.injEq] at k
    funext i
    rcases (by decide : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i with j|j|j|j <;>
      rw [j] <;> grind
  exact eq ▸ h

theorem separates : Covers record id := by
  intro u v h
  have go (l : List V) (d : (l.map record).Nodup) (a : u ∈ l) (b : v ∈ l) : u = v := by
    induction l with
    | nil => contradiction
    | cons i l ih =>
      rw [List.map_cons,List.nodup_cons] at d
      rcases List.mem_cons.mp a with e|e <;> rcases List.mem_cons.mp b with g|g
      · exact e.trans g.symm
      · exact False.elim (d.1 (List.mem_map.mpr ⟨v,g,h.symm.trans (congrArg record e)⟩))
      · exact False.elim (d.1 (List.mem_map.mpr ⟨u,e,h.trans (congrArg record g)⟩))
      · exact ih d.2 e g
  exact go _ full_bank.1 (in_bank u) (in_bank v)

-- No particular hidden target bit is chosen. Ask for sufficiency against
-- every future word of the same star. These futures already separate states.
theorem all_futures : Covers (fun v => fun w => tape w v) id := by
  intro u v e
  apply separates
  have k := (what_crosses [0,1,2] u v).mp (congrFun e [0,1,2])
  exact Prod.ext k.1 (Prod.ext (k.2 0 (by decide))
    (Prod.ext (k.2 1 (by decide)) (k.2 2 (by decide))))

def mask (i : Leaf) : V := [alg_ayz,alg_axz,alg_axy].getD i.val alg_o
theorem masks : ∀ i : Leaf, put (mask i) = false ∧
    pairD modelD (leaf i) (mask i) = true ∧
    ∀ j, j ≠ i → pairD modelD (leaf j) (mask i) = false := by decide

theorem entire_future (w : List Leaf) :
    Covers (tape w) (fun v => fun t => tape t v) ↔ ∀ i : Leaf, i ∈ w := by
  constructor
  · intro h i
    by_cases k : i ∈ w
    · exact k
    · obtain ⟨hp,hq,hs⟩ := masks i
      have e := invisible w (mask i) alg_o hp (fun j hj => hs j (fun g => k (g ▸ hj)))
      have bad : otherProfile alg_o (mask i) = alg_o := all_futures _ _ (h _ _ e)
      have d := congrArg (pairD modelD (leaf i)) bad
      rw [Routing.addR,hq] at d
      cases x : pairD modelD (leaf i) alg_o <;> simp [x] at d
  · intro all u v e
    obtain ⟨h,k⟩ := (what_crosses _ _ _).mp e
    have eq : u = v := separates _ _ (Prod.ext h
      (Prod.ext (k 0 (all 0)) (Prod.ext (k 1 (all 1)) (k 2 (all 2)))))
    rw [eq]

#print axioms what_crosses
#print axioms full_bank
#print axioms in_bank
#print axioms separates
#print axioms all_futures
#print axioms masks
#print axioms entire_future
end Channels
