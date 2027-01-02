import NearNet
import Speed
/-! # Is the act that cuts a link the act that settles its lengths? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 79.
NearNet (run 77) has the net, and law = the sum over the links at a place of length x gap, to first order. It is the same net for the old and the new, so it serves for the old one here. Speed (run 15) has the makings and their acts. -/
open Finset
namespace Settle
open NearRule
/-- an old net: the changes of the squares of some links, all others 0 -/
def val (l : List ((Pl × Pl) × ℤ)) (f : Pl × Pl) : ℤ := (l.lookup f).getD 0
def lawZ (l : List ((Pl × Pl) × ℤ)) (p : Pl) : ℤ := ((star (odd p)).map fun t => t.1 * val l (p + t.2.1, p + t.2.2)).sum
/-- six times length x gap of the link from (0,0,0) to d: the sum over the cells that hold both -/
def bend (l : List ((Pl × Pl) × ℤ)) (d : Pl) : ℤ :=
  ((corners.map fun c => NearRule.sub (0,0,0) c).flatMap fun o => ((cells false o).filter fun c => c.2.contains (0,0,0) && c.2.contains d).map fun c =>
    let i := c.2.findIdx (· == (0,0,0)); let j := c.2.findIdx (· == d); let row := (table c.1).getD (ix i j) []
    ((List.range 6).map fun f => let q := pairs.getD f (0,0); row.getD f 0 * val l (link (c.2.getD q.1 0) (c.2.getD q.2 0))).sum).sum
/-- four old links round the edge from (0,0,0) to (1,0,0) -/
def edge : List ((Pl × Pl) × ℤ) := [(((1,(-1),0),(1,0,(-1))),(-2)), (((1,0,(-1)),(2,0,0)),2), (((1,(-1),0),(2,(-1),(-1))),2), (((2,(-1),(-1)),(2,0,0)),(-2))]
/-- thirteen old links near the link across a face from (0,0,0) to (1,1,0) -/
def face : List ((Pl × Pl) × ℤ) := [(((0,1,(-1)),(0,1,0)),(-1)), ((((-1),1,0),(0,1,0)),1), (((0,1,0),(0,2,0)),1), ((((-1),1,0),(0,1,(-1))),2), ((((-1),1,0),(0,1,1)),2), (((0,1,(-1)),(0,2,0)),2), (((0,1,1),(0,2,0)),2), ((((-1),1,0),(0,2,0)),(-4)), ((((-1),2,(-1)),(0,1,(-1))),(-2)), ((((-1),2,1),(0,1,1)),(-2)), ((((-1),1,0),((-1),2,0)),(-1)), ((((-1),2,0),(0,2,0)),(-1)), ((((-1),2,(-1)),((-1),2,0)),1)]
def box : List Pl := (List.range 9).flatMap fun (i : ℕ) => (List.range 9).flatMap fun (j : ℕ) => (List.range 7).map fun (k : ℕ) => ((i : ℤ) - 4, (j : ℤ) - 4, (k : ℤ) - 3)
/-- the same list with a number for each link, for the kernel to count fast (as in run 77) -/
def coded (l : List ((Pl × Pl) × ℤ)) : List (ℕ × ℤ) := l.map fun t => (codeL t.1 + 34636833, t.2)
theorem find_val (l : List ((Pl × Pl) × ℤ)) (hl : ∀ t ∈ l, small t.1.1 ∧ small t.1.2) {f : Pl × Pl} (h : small f.1 ∧ small f.2) : find (codeL f + 34636833) (coded l) = val l f := by
  unfold val coded
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ha := hl a (List.mem_cons_self _ _)
    have ht := ih fun x hx => hl x (List.mem_cons_of_mem _ hx)
    obtain ⟨a1, a2⟩ := a
    rw [List.map_cons, List.lookup_cons, find_cons, ht]
    by_cases e : f = a1
    · subst e; simp
    · have e' : codeL f + 34636833 ≠ codeL a1 + 34636833 := fun c => e (codeL_inj h ha (by omega))
      have e2 : Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) = false := by
        cases hb : Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) with
        | false => rfl
        | true => exact absurd (Nat.eq_of_beq_eq_true hb) e'
      rw [e2, beq_eq_false_iff_ne.2 e]; rfl
def edgeC : List (ℕ × ℤ) := [(621333040,(-2)), (622349873,2), (621334032,2), (654855729,(-2))]
def faceC : List (ℕ × ℤ) := [(589842001,(-1)), (556320337,1), (589874801,1), (556320336,2), (556320338,2), (589842033,2), (589907569,2), (556320369,(-4)), (557336144,(-2)), (557401682,(-2)), (556319345,(-1)), (557368945,(-1)), (557335153,1)]
theorem edgeC_is : edgeC = coded edge := by decide +kernel
theorem faceC_is : faceC = coded face := by decide +kernel
theorem edge_count : box.all (fun p => count edgeC (codeL (p, p)) (starL (odd p)) == 0) = true := by decide +kernel
theorem face_count : box.all (fun p => count faceC (codeL (p, p)) (starL (odd p)) == 0) = true := by decide +kernel
theorem star_near : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.1.1 ∧ t.2.1.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.1 ∧ t.2.1.2.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.2 ∧ t.2.1.2.2 ≤ 1) := by decide +kernel
def inner (q : Pl) : Prop := (-3 ≤ q.1 ∧ q.1 ≤ 3) ∧ (-3 ≤ q.2.1 ∧ q.2.1 ≤ 3) ∧ (-2 ≤ q.2.2 ∧ q.2.2 ≤ 2)
instance (q : Pl) : Decidable (inner q) := by unfold inner; infer_instance
theorem val_mem {l : List ((Pl × Pl) × ℤ)} {f : Pl × Pl} (h : val l f ≠ 0) : ∃ v, (f, v) ∈ l := by
  cases hl : l.lookup f with
  | none => unfold val at h; rw [hl] at h; exact absurd rfl h
  | some v =>
    refine ⟨v, ?_⟩
    clear h
    induction l with
    | nil => simp at hl
    | cons a t ih =>
      obtain ⟨a1, a2⟩ := a
      rw [List.lookup_cons] at hl
      by_cases e : f = a1
      · subst e; simp at hl; subst hl; simp
      · have : (f == a1) = false := by simpa using e
        rw [this] at hl; exact List.mem_cons_of_mem _ (ih hl)
theorem star_near2 : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.2.1 ∧ t.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.1 ∧ t.2.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.2 ∧ t.2.2.2.2 ≤ 1) := by decide +kernel
theorem box_in {p : Pl} (h : p ∈ box) : (-4 ≤ p.1 ∧ p.1 ≤ 4) ∧ (-4 ≤ p.2.1 ∧ p.2.1 ≤ 4) ∧ (-3 ≤ p.2.2 ∧ p.2.2 ≤ 3) := by
  unfold box at h
  obtain ⟨i, hi, h⟩ := List.mem_flatMap.1 h; obtain ⟨j, hj, h⟩ := List.mem_flatMap.1 h; obtain ⟨k, hk, rfl⟩ := List.mem_map.1 h
  have a := List.mem_range.1 hi; have b := List.mem_range.1 hj; have c := List.mem_range.1 hk
  simp only; omega
/-- the fast count is the law -/
theorem counted (l : List ((Pl × Pl) × ℤ)) (hl : ∀ t ∈ l, small t.1.1 ∧ small t.1.2) (c : box.all (fun p => count (coded l) (codeL (p, p)) (starL (odd p)) == 0) = true) : box.all (fun p => lawZ l p == 0) = true := by
  refine List.all_eq_true.2 fun p hp => ?_
  have h := beq_iff_eq.1 (List.all_eq_true.1 c p hp)
  refine beq_iff_eq.2 ?_
  rw [← h, count_is, starL_is]
  unfold lawZ starC
  rw [List.map_map]
  refine congrArg List.sum (List.map_congr_left fun t ht => ?_)
  have a := star_near _ t ht; have b := star_near2 _ t ht; have d := box_in hp
  have s : small (p + t.2.1) ∧ small (p + t.2.2) := by unfold small; simp only [Prod.fst_add, Prod.snd_add]; omega
  have e : codeL (p, p) + (stepC t.2.1 * 32768 + stepC t.2.2) = codeL (p + t.2.1, p + t.2.2) + 34636833 := by
    unfold codeL code stepC; simp only [Prod.fst_add, Prod.snd_add]; omega
  show t.1 * val l (p + t.2.1, p + t.2.2) = t.1 * find (codeL (p, p) + (stepC t.2.1 * 32768 + stepC t.2.2)) (coded l)
  rw [e, find_val l hl s]
theorem edge_box : box.all (fun p => lawZ edge p == 0) = true := counted edge (by decide +kernel) (by rw [← edgeC_is]; exact edge_count)
theorem face_box : box.all (fun p => lawZ face p == 0) = true := counted face (by decide +kernel) (by rw [← faceC_is]; exact face_count)
/-- what is 0 in the box is 0 everywhere, for a net that changes only links well inside -/
theorem everywhere (l : List ((Pl × Pl) × ℤ)) (small : ∀ t ∈ l, inner t.1.1) (b : box.all (fun p => lawZ l p == 0) = true) (p : Pl) : lawZ l p = 0 := by
  by_cases hp : p ∈ box
  · exact beq_iff_eq.1 (List.all_eq_true.1 b p hp)
  · apply List.sum_eq_zero
    intro x hx
    obtain ⟨t, ht, rfl⟩ := List.mem_map.1 hx
    by_contra hne
    have hv : val l (p + t.2.1, p + t.2.2) ≠ 0 := fun h => hne (by rw [h, mul_zero])
    obtain ⟨v, hm⟩ := val_mem hv
    have a := small _ hm; have n := star_near _ t ht
    apply hp
    unfold inner at a; simp only [Prod.fst_add, Prod.snd_add] at a
    unfold box
    refine List.mem_flatMap.2 ⟨(p.1 + 4).toNat, List.mem_range.2 (by omega), List.mem_flatMap.2 ⟨(p.2.1 + 4).toNat, List.mem_range.2 (by omega), List.mem_map.2 ⟨(p.2.2 + 3).toNat, List.mem_range.2 (by omega), ?_⟩⟩⟩
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> omega
/-- **1. The two ends do not know of the bend: a link along an edge.** An old net that meets the old law at every place, in which no link at either end is changed, and yet the link between them has a bend. -/
theorem ends_blind_edge : (∀ p, lawZ edge p = 0) ∧ (∀ f, (f.1 = (0,0,0) ∨ f.2 = (0,0,0) ∨ f.1 = (1,0,0) ∨ f.2 = (1,0,0)) → val edge f = 0) ∧ bend edge (1,0,0) = 6 := by
  refine ⟨everywhere edge (by decide +kernel) edge_box, ?_, by decide +kernel⟩
  intro f hf; by_contra h; obtain ⟨v, hm⟩ := val_mem h
  have k : ∀ t ∈ edge, ¬ (t.1.1 = (0,0,0) ∨ t.1.2 = (0,0,0) ∨ t.1.1 = (1,0,0) ∨ t.1.2 = (1,0,0)) := by decide +kernel
  exact k _ hm hf
/-- **2. And a link across a face.** -/
theorem ends_blind_face : (∀ p, lawZ face p = 0) ∧ (∀ f, (f.1 = (0,0,0) ∨ f.2 = (0,0,0) ∨ f.1 = (1,1,0) ∨ f.2 = (1,1,0)) → val face f = 0) ∧ bend face (1,1,0) = 6 := by
  refine ⟨everywhere face (by decide +kernel) face_box, ?_, by decide +kernel⟩
  intro f hf; by_contra h; obtain ⟨v, hm⟩ := val_mem h
  have k : ∀ t ∈ face, ¬ (t.1.1 = (0,0,0) ∨ t.1.2 = (0,0,0) ∨ t.1.1 = (1,1,0) ∨ t.1.2 = (1,1,0)) := by decide +kernel
  exact k _ hm hf
/-- **3. So those who see only the ends can not settle the lengths round a new place.** told = the new lengths as the flat old cells tell them; change = what the settling adds. Say that at the place p the change of each link near by goes only by what is seen. If two old nets look the same, and the law holds at p in both, then the told lengths miss the law at p by the same in both. (But they miss it by the bend of the link.) -/
theorem seen_alike_missed_alike {Old E : Type*} (see : Old → E) (told change : Old → Net) (p : Pl) (by_see : ∀ a b, see a = see b → ∀ t ∈ star (odd p), change a (p + t.2.1, p + t.2.2) = change b (p + t.2.1, p + t.2.2))
    (y z : Old) (alike : see y = see z) (hy : law (told y + change y) p = 0) (hz : law (told z + change z) p = 0) : law (told y) p = law (told z) p := by
  have same : law (change y) p = law (change z) p := by
    unfold law
    exact congrArg List.sum (List.map_congr_left fun t ht => by rw [by_see y z alike t ht])
  rw [law_add] at hy hz; rw [same] at hy; linarith
section acts
open Speed
variable {S : Type*} [DecidableEq S]
/-- the start things that a making is made from -/
def things : D S → Finset S | .item s => {s} | .fire u v => things u ∪ things v
theorem things_from (w : D S) (s : S) : s ∈ things w ↔ From s w := by
  induction w with
  | item t => simp [things, From]
  | fire u v iu iv => simp [things, From, iu, iv]
theorem smaller : ∀ w a : D S, a ∈ acts w → a = w ∨ sizeOf a < sizeOf w := by
  intro w; induction w with
  | item s => intro a h; simp [acts] at h
  | fire u v iu iv =>
    intro a h
    simp only [acts, mem_insert, mem_union] at h
    rcases h with rfl | h | h
    · exact Or.inl rfl
    · right; rcases iu a h with rfl | k <;> simp only [D.fire.sizeOf_spec] <;> omega
    · right; rcases iv a h with rfl | k <;> simp only [D.fire.sizeOf_spec] <;> omega
theorem many : ∀ n : ℕ, ∀ T : Finset (D S), (T.biUnion acts).card = n → (T.biUnion things).card ≤ n + T.card := by
  classical
  intro n; induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro T hT
    by_cases h : ∃ w ∈ T, ∃ u v, w = .fire u v
    · obtain ⟨w0, hw0, u0, v0, e0⟩ := h
      obtain ⟨w, hw, big⟩ := (T.filter fun w => ∃ u v, w = .fire u v).exists_max_image sizeOf ⟨w0, mem_filter.2 ⟨hw0, u0, v0, e0⟩⟩
      obtain ⟨hwT, u, v, rfl⟩ := mem_filter.1 hw
      let T' := (T.erase (.fire u v)) ∪ {u, v}
      have gone : D.fire u v ∉ T'.biUnion acts := by
        intro k; obtain ⟨x, hx, hk⟩ := mem_biUnion.1 k
        rcases mem_union.1 hx with hx | hx
        · obtain ⟨ne, hxT⟩ := mem_erase.1 hx
          rcases smaller x _ hk with e | l
          · exact ne e.symm
          · cases x with
            | item s => simp [acts] at hk
            | fire a b => have := big (.fire a b) (mem_filter.2 ⟨hxT, a, b, rfl⟩); omega
        · simp only [mem_insert, mem_singleton] at hx
          rcases hx with rfl | rfl <;> rcases smaller _ _ hk with e | l
          · have := congrArg sizeOf e; simp only [D.fire.sizeOf_spec] at this; omega
          · simp only [D.fire.sizeOf_spec] at l; omega
          · have := congrArg sizeOf e; simp only [D.fire.sizeOf_spec] at this; omega
          · simp only [D.fire.sizeOf_spec] at l; omega
      have sub1 : insert (D.fire u v) (T'.biUnion acts) ⊆ T.biUnion acts := by
        intro x hx
        rcases mem_insert.1 hx with rfl | hx
        · exact mem_biUnion.2 ⟨_, hwT, by simp [acts]⟩
        · obtain ⟨y, hy, hxy⟩ := mem_biUnion.1 hx
          rcases mem_union.1 hy with hy | hy
          · exact mem_biUnion.2 ⟨y, (mem_erase.1 hy).2, hxy⟩
          · simp only [mem_insert, mem_singleton] at hy
            refine mem_biUnion.2 ⟨_, hwT, ?_⟩
            rcases hy with rfl | rfl <;> simp [acts, hxy]
      have less : (T'.biUnion acts).card < n := by
        have := card_le_card sub1; rw [card_insert_of_not_mem gone, hT] at this; omega
      have all : T.biUnion things ⊆ T'.biUnion things := by
        intro s hs; obtain ⟨y, hy, hsy⟩ := mem_biUnion.1 hs
        by_cases e : y = .fire u v
        · subst e; rcases mem_union.1 (show s ∈ things u ∪ things v from hsy) with k | k
          · exact mem_biUnion.2 ⟨u, by simp [T'], k⟩
          · exact mem_biUnion.2 ⟨v, by simp [T'], k⟩
        · exact mem_biUnion.2 ⟨y, mem_union_left _ (mem_erase.2 ⟨e, hy⟩), hsy⟩
      have c : T'.card ≤ T.card + 1 := by
        show ((T.erase (.fire u v)) ∪ {u, v}).card ≤ T.card + 1
        have a := card_union_le (T.erase (.fire u v)) {u, v}
        have b := card_erase_of_mem hwT
        have d : ({u, v} : Finset (D S)).card ≤ 2 := card_le_two
        have e : 0 < T.card := card_pos.2 ⟨_, hwT⟩
        omega
      have k := ih _ less T' rfl
      have := card_le_card all
      omega
    · push_neg at h
      have k : (T.biUnion things).card ≤ ∑ w ∈ T, (things w).card := card_biUnion_le
      have o : ∑ w ∈ T, (things w).card ≤ ∑ _w ∈ T, 1 := sum_le_sum fun w hw => by
        cases w with
        | item s => simp [things]
        | fire u v => exact absurd rfl (h _ hw u v)
      simp only [sum_const, smul_eq_mul, mul_one] at o
      omega
/-- **4. How much k acts can read.** A thing that is made in k acts is made from at most k + 1 things. -/
theorem k_acts_read (w : D S) : (things w).card ≤ (acts w).card + 1 := by
  have := many _ {w} rfl
  simpa using this
end acts
end Settle
#print axioms Settle.ends_blind_edge
#print axioms Settle.ends_blind_face
#print axioms Settle.seen_alike_missed_alike
#print axioms Settle.k_acts_read
