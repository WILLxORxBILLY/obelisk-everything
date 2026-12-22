import SixReturns

/-! For any five blocks, of any lengths, a legal zero-bulk assignment
avoids all five splits. The bit stores exactly the transport sign. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Return Joint
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X}

theorem store_sign (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) :
    ∃ d, Resolved m x c (feed m x d false) ∧
      ∀ y w, splitAt m d y w = sign (sq t (away t s w)) := by
  obtain ⟨r,h⟩ := read_home ok x
  let visAt := fun y =>
    readV (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2)) (spell (r y))
  let d : Update := fun i y b => b ^^ sign (s i) ^^ carry t (Two.vis (s i)) (visAt y)
  have reads (w) : feed m x d false w = sign (away t s w) := by
    induction w with
    | nil => rw [feed,away]; decide
    | cons i w ih =>
      rw [feed,ih,away,sign_law,visible_word t s w]
      simp only [d,visAt,h]
  have res : Resolved m x c (feed m x d false) :=
    (rigidity p a bad ok _).mpr ⟨fun _ => false,fun w => by simp [reads]⟩
  refine ⟨d,res,fun y w => ?_⟩
  obtain ⟨g,rfl⟩ := m.onto ok x y
  have e := reads (twice w ++ spell g)
  rw [feed_append,Joint.run m ok,reach,repeat_bit m (must_read p a bad ok d false res).2.1,
      reads,twice,(Joint.append _ _ _ _).2,(Joint.append _ _ w w).2] at e
  have key : ∀ t u v k, (sign v ^^ k) = sign (prod t (prod t u u) v) →
      k = sign (sq t u) := by decide +kernel
  exact key _ _ _ _ e

abbrev Label := Fin 8
def label (g : G) : Label := ⟨g.val%4 + 4*(g.val/8),by omega⟩
def testSquare (s : Send) (g : G) := sign (sq false (away false s (spell g)))

theorem square_word (s : Send) (w : Path) :
    sign (sq false (away false s w)) = testSquare s (home w) := by
  apply congrArg sign
  apply (by decide : ∀ i j, Two.vis i = Two.vis j → sq false i = sq false j)
  rw [visible_word,visible_word false s (spell _),reach]

-- All 21 unordered pairs of distinct nonzero labels can be the
-- support of the square sign. Only unsigned letters are needed.
def simple (j : Fin 4) : E := if j = 0 then 0 else if j = 1 then 1 else if j = 2 then 4 else 5
theorem pairs : ∀ i j : Label, i ≠ 0 → j ≠ 0 → i ≠ j →
    ∃ a b c : Fin 4, let s := triple (simple a) (simple b) (simple c)
      (∃ k l : Key, away false s [k,l] ≠ away false s [l,k]) ∧
      ∀ g, testSquare s g = true ↔ label g = i ∨ label g = j := by decide +kernel

theorem omitted (xs : List Label) (h : xs.length ≤ 5) :
    ∃ i j : Label, i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j ∧ i ∉ xs ∧ j ∉ xs := by
  classical
  have miss (ys : List Label) (h : ys.length < 8) : ∃ i, i ∉ ys := by
    apply Classical.byContradiction; intro no
    have sub : List.finRange 8 ⊆ ys := fun i _ => Classical.byContradiction fun r => no ⟨i,r⟩
    have z := (by decide : (List.finRange 8).Nodup).length_le_of_subset sub
    rw [List.length_finRange] at z; omega
  obtain ⟨j,r⟩ := miss (0::xs) (by simp; omega)
  obtain ⟨i,q⟩ := miss (j::0::xs) (by simp; omega)
  simp only [List.mem_cons,not_or] at q r
  exact ⟨i,j,q.2.1,r.1,q.1,q.2.2,r.2⟩

theorem five_fail (ok : m.Test) (x : X) (ws : List Path) (len : ws.length ≤ 5) :
    ∃ A c d, Decorates zero tt 0 0 A ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      Resolved m x c (feed m x d false) ∧ ∀ w ∈ ws, ∀ y, splitAt m d y w = false := by
  obtain ⟨i,j,hi,hj,n,l,r⟩ := omitted (ws.map fun w => label (home w)) (by simpa)
  obtain ⟨u,v,w,⟨k,o,ne⟩,hitOnly⟩ := pairs i j hi hj n
  let s := triple (simple u) (simple v) (simple w)
  obtain ⟨_,A,dec,flat,_⟩ := Two.independent
  obtain ⟨c,legal,p⟩ := (realizations (t := false) flat).2 s
  have a := (sensitive p).mpr (show Active false s from ⟨[k],[o],ne⟩)
  have bad : ¬ SameLaw c := fun e => Bool.false_ne_true (((Joint.exact p ok x a).2.2.2 e).1)
  obtain ⟨d,res,eq⟩ := store_sign p a bad ok x
  refine ⟨A,c,d,dec,legal,a,bad,res,fun q h y => ?_⟩
  rw [eq,square_word]
  apply Bool.eq_false_iff.mpr
  intro z
  rcases (hitOnly _).mp z with e|e
  · exact l (List.mem_map.mpr ⟨q,h,e⟩)
  · exact r (List.mem_map.mpr ⟨q,h,e⟩)

#print axioms store_sign
#print axioms square_word
#print axioms pairs
#print axioms omitted
#print axioms five_fail
end TwistStudy.Memory.Auxiliary
