/- The current observation is success. Future actions can add any probes.
   A conflict edge consists of all probes that distinguish one conflicting pair.
   After removing duplicate edges and supersets, the edge family is an antichain. -/
namespace ObeliskSearch
variable {P I : Type}

def Hit (e s : P → Prop) : Prop := ∃ p, e p ∧ s p

def Success (E : I → P → Prop) (s : P → Prop) : Prop := ∀ i, Hit (E i) s

def Join (s t : P → Prop) : P → Prop := fun p => s p ∨ t p

def Irredundant (E : I → P → Prop) : Prop :=
  ∀ i j, i ≠ j → ∃ p, E j p ∧ ¬ E i p

def SameFuture (E : I → P → Prop) (s t : P → Prop) : Prop :=
  ∀ u, Success E (Join s u) ↔ Success E (Join t u)

theorem hit_join (e s u : P → Prop) :
    Hit e (Join s u) ↔ Hit e s ∨ Hit e u := by
  constructor
  · rintro ⟨p, hp, hs | hu⟩
    · exact .inl ⟨p,hp,hs⟩
    · exact .inr ⟨p,hp,hu⟩
  · rintro (⟨p,hp,hs⟩ | ⟨p,hp,hu⟩)
    · exact ⟨p,hp,.inl hs⟩
    · exact ⟨p,hp,.inr hu⟩

theorem isolate {E : I → P → Prop} (h : Irredundant E) (s : P → Prop) (i : I) :
    Success E (Join s (fun p => ¬ E i p)) ↔ Hit (E i) s := by
  constructor
  · intro all
    rcases all i with ⟨p, hp, hs | hn⟩
    · exact ⟨p,hp,hs⟩
    · exact False.elim (hn hp)
  · intro yes j
    by_cases hij : i = j
    · subst j
      exact (hit_join _ _ _).mpr (.inl yes)
    · exact (hit_join _ _ _).mpr (.inr (h i j hij))

theorem memory_iff {E : I → P → Prop} (h : Irredundant E) (s t : P → Prop) :
    SameFuture E s t ↔ ∀ i, Hit (E i) s ↔ Hit (E i) t := by
  constructor
  · intro same i
    exact (isolate h s i).symm.trans ((same _).trans (isolate h t i))
  · intro same u
    unfold Success
    exact forall_congr' fun i => by rw [hit_join, hit_join, same i]

/-- With one mandatory pair of alternative probes per index, every subset of
    indices requires a distinct record, even when one ignores which alternative was used. -/
def pairs (i : I) (p : I × Bool) : Prop := p.1 = i

def select (s : I → Prop) (p : I × Bool) : Prop := s p.1 ∧ p.2 = true

theorem independent_lower_bound {R : Type} (record : (I × Bool → Prop) → R)
    (valid : ∀ s t, record s = record t → SameFuture pairs s t)
    (a b : I → Prop) (equal : record (select a) = record (select b)) :
    ∀ i, a i ↔ b i := by
  have irr : Irredundant (pairs (I := I)) := by
    intro i j ne
    exact ⟨(j,true), rfl, fun eq => ne (Eq.symm eq)⟩
  have hit (s : I → Prop) (i : I) : Hit (pairs i) (select s) ↔ s i := by
    constructor
    · rintro ⟨⟨j,_⟩, hji, hj, _⟩
      change j = i at hji
      exact hji ▸ hj
    · intro hi
      exact ⟨(i,true),rfl,hi,rfl⟩
  intro i
  exact (hit a i).symm.trans (((memory_iff irr _ _).mp (valid _ _ equal) i).trans (hit b i))

#print axioms memory_iff
#print axioms independent_lower_bound
end ObeliskSearch

namespace Cut
variable {V I : Type} (A : V → V → Prop) (before : V → Prop) (L R : I → V)

def Covers (s : V → Prop) : Prop := ∀ x y, A x y → s x ∨ s y

def past (b : I → Prop) (x : V) : Prop :=
  before x ∧ ∀ i, L i = x → b i

def test (j : I) (x : V) : Prop := ¬ before x ∧ x ≠ R j

/-- In a graph of two-probe conflicts, suppose the left endpoints of a crossing
    matching are independent, and there are no off-diagonal matching edges.
    Each suffix test can then read one arbitrary bit of the prefix. -/
theorem read_bit
    (sym : ∀ x y, A x y → A y x)
    (irr : ∀ x, ¬ A x x)
    (left : ∀ i, before (L i))
    (right : ∀ i, ¬ before (R i))
    (ind : ∀ i j, ¬ A (L i) (L j))
    (cross : ∀ i j, A (L i) (R j) ↔ i = j)
    (b : I → Prop) (j : I) :
    Covers A (fun x => past before L b x ∨ test before R j x) ↔ b j := by
  classical
  constructor
  · intro ok
    rcases ok (L j) (R j) ((cross j j).mpr rfl) with ((h|h)|(h|h))
    · exact h.2 j rfl
    · exact False.elim (h.1 (left j))
    · exact False.elim (right j h.1)
    · exact False.elim (h.2 rfl)
  · intro bj x y edge
    have miss (z : V) (hz : ¬ (past before L b z ∨ test before R j z)) :
        (∃ i, z = L i ∧ ¬ b i) ∨ z = R j := by
      by_cases early : before z
      · left
        apply Classical.byContradiction
        intro none
        exact hz (.inl ⟨early, fun i hi => Classical.byContradiction fun h =>
          none ⟨i,hi.symm,h⟩⟩)
      · exact .inr (Classical.byContradiction fun h => hz (.inr ⟨early,h⟩))
    by_cases hx : past before L b x ∨ test before R j x
    · exact .inl hx
    right
    apply Classical.byContradiction
    intro hy
    rcases miss x hx with ⟨i,rfl,ni⟩ | rfl <;> rcases miss y hy with ⟨k,rfl,nk⟩ | rfl
    · exact ind i k edge
    · exact ni (((cross i j).mp edge).symm ▸ bj)
    · exact nk (((cross k j).mp (sym _ _ edge)).symm ▸ bj)
    · exact irr _ edge
#print axioms read_bit
end Cut
