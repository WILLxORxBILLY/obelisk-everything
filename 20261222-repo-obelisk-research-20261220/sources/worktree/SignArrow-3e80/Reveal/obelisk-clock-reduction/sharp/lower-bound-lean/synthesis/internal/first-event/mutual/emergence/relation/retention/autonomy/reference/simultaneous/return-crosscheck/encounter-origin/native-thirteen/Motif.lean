import Reach
namespace Internal
open BoundaryFoundation Receiver Native Relational
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4000

theorem liveBound (r : Rule) (h : Square r) (n : Nat) :
    (turn4 r (live r n) → r=first) ∧ (abb r (live r n) → tie r → r=first) := by
  have k := chart r.e r.o r.s r.E r.O r.S (tested r h)
  have a (m : Nat) : member (fence r) (live r m)=true := by
    induction m with
    | zero => exact k.1
    | succ m ih => exact (k.2 _ _ ih).1
  exact (k.2 _ _ (a n)).2
theorem anonymity (r : Rule) (h : Square r) : longer r ↔ r=first := by
  constructor
  · rintro ⟨n,e⟩
    exact (liveBound r h n).1 e
  · rintro rfl
    exact ⟨2,by unfold turn4; decide +kernel⟩
theorem generated (r : Rule) (h : Square r) (a : tie r) : hit r ↔ r=first := by
  constructor
  · rintro ⟨n,e⟩
    exact (liveBound r h n).2 e a
  · rintro rfl
    exact ⟨3,by unfold abb; decide +kernel⟩
theorem positions (n : Nat) : live first n=node (age n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change advance first (live first n)=_
    rw [ih,advance,link]
    rfl
theorem uniqueOccurrence (n : Nat) :
    (turn4 first (live first n) ↔ n=2) ∧ (abb first (live first n) ↔ n=3) := by
  have bound (k : Nat) : 5≤(age (5+k)).val := by
    induction k with
    | zero => decide +kernel
    | succ k ih =>
      exact (by decide +kernel : ∀ i : N, 5≤i.val → 5≤(tick13 i).val) _ ih
  have a : (turn4 first (node (age n)) ↔ age n=2) ∧ (abb first (node (age n)) ↔ age n=3) :=
    (by unfold turn4 abb; decide +kernel :
      ∀ i : N, (turn4 first (node i) ↔ i=2) ∧ (abb first (node i) ↔ i=3)) (age n)
  have d := (by decide +kernel : ∀ i : N, (i=2 ↔ i.val=2) ∧ (i=3 ↔ i.val=3)) (age n)
  rw [positions,a.1,a.2,d.1,d.2]
  by_cases h : n<5
  · have x := ages (⟨n,by omega⟩ : N)
    change age n=_ at x
    rw [x]
    exact ⟨Iff.rfl,Iff.rfl⟩
  · have x := bound (n-5)
    rw [show 5+(n-5)=n by omega] at x
    omega

def tied (r : Rule) (u : W) := atWord r (u++aa)=atWord r (u++abab)
theorem reverseTest : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    tests r=true → tied r [] → tied r [false] → tied r [true] →
    atWord r abab ≠ atWord r baba → Class r := by
  unfold tied Class
  decide +kernel
theorem exactBreak (r : Rule) (h : Doubles (atWord r)) :
    (Break (atWord r) ↔ Active r) ∧ (Break (atWord r) ↔ Class r) := by
  have sq : Square r := fun w => BoundaryFoundation.now ((h w).1)
  have k : Break (atWord r) ↔ Class r := by
    refine ⟨fun g => ?_,breaks⟩
    have a (u) : tied r u := BoundaryFoundation.now ((h u).2)
    exact reverseTest r.e r.o r.s r.E r.O r.S (tested r sq) (a []) (a [false]) (a [true])
      (fun t => g ((predicts _ _ _).mpr t))
  exact ⟨k.trans ⟨active,fun ac => (characterize r).mp ⟨sq,ac⟩⟩,k⟩

def blocks : Rule := ⟨0,3,0,3,0,3⟩
def constantB : Rule := ⟨2,2,2,1,1,1⟩
theorem flat (r : Rule) (h : ∀ q : Q, ∀ b : Bool,
    aa.foldl (move r) (q,b)=bb.foldl (move r) (q,b)) : Square r := by
  intro w
  simp only [atWord,List.foldl_append]
  exact h _ _
theorem rivals :
    (Square blocks ∧ ¬Break (atWord blocks) ∧ hit blocks ∧ ¬tie blocks) ∧
    (Doubles (atWord constantB) ∧ ¬Break (atWord constantB)) := by
  refine ⟨⟨flat _ (by decide +kernel),fun x => x ((predicts _ _ _).mpr (by decide +kernel)),
    ⟨2,by unfold abb; decide +kernel⟩,by unfold tie; decide +kernel⟩,
    ?_,fun x => x ((predicts _ _ _).mpr (by decide +kernel))⟩
  intro w
  constructor
  · exact (predicts _ _ _).mpr (flat constantB (by decide +kernel) w)
  · rw [predicts]
    simp only [atWord,List.foldl_append]
    exact (by decide +kernel : ∀ q : Q, ∀ b : Bool, aa.foldl (move constantB) (q,b)=
      abab.foldl (move constantB) (q,b)) _ _
theorem shorter (n : Nat) :
    (∃ r, Square r ∧ ¬Break (atWord r) ∧ ∃ k, tri first (live first n)=tri r (live r k)) ∧
    (∃ r, Doubles (atWord r) ∧ ¬Break (atWord r) ∧ ∃ k,
      (Native.next (live first n),Native.next (advance first (live first n)))=
      (Native.next (live r k),Native.next (advance r (live r k)))) := by
  have j : ∀ i : N, ∃ k : Fin 5, (tri first (node i)=tri plain (live plain k.val) ∨
      tri first (node i)=tri blocks (live blocks k.val)) := by decide +kernel
  let p := fun (r : Rule) (z : Point) => (Native.next z,Native.next (advance r z))
  have v : ∀ i : N, ∃ k : Fin 2, (p first (node i)=p plain (live plain k.val) ∨
      p first (node i)=p constantB (live constantB k.val)) := by
    unfold p
    decide +kernel
  rw [positions]
  constructor
  · obtain ⟨k,z|z⟩ := j (age n)
    · exact ⟨plain,fun u => BoundaryFoundation.now ((stripped.1.1 u).1),stripped.1.2,k.val,z⟩
    · exact ⟨blocks,rivals.1.1,rivals.1.2.1,k.val,z⟩
  · obtain ⟨k,z|z⟩ := v (age n)
    · exact ⟨plain,stripped.1.1,stripped.1.2,k.val,z⟩
    · exact ⟨constantB,rivals.2.1,rivals.2.2,k.val,z⟩
end Internal
