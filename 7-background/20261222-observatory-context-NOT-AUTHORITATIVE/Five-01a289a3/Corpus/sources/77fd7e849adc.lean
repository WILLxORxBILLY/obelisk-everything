import Selection
namespace LocalReturn
open Future
variable {I : Type} {side : I → Bool} {p : Plan side} {s t : I → Fin 4}
-- Choice slots see potential neighbors. Releases wait for actual users only.
def Near (p : Plan side) (a d : I) := Edge p a d ∨ Edge p d a
def Adj (p : Plan side) (s : I → Fin 4) :=
  ∀ a d, Near p a d → (s a).val ≤ (s d).val + 1
def Bound (s : I → Fin 4) (x : Choice I) := ∀ d, Seen x d ↔ s d ≠ 0
def Using (p : Plan side) (x : Choice I) (a d : I) :=
  Edge p a d ∧ x d = some true
def AllowedNow (p : Plan side) (s : I → Fin 4) (x : Choice I) (d : I) :=
  s d = 0 ∨
  (s d = 1 ∧ ∀ i, Near p d i → busy (s i)) ∨
  (s d = 2 ∧ (∀ i, Near p d i → s i ≠ 1) ∧
    (∀ i, Using p x d i → ¬busy (s i)))
def Advance (p : Plan side) (s t : I → Fin 4) (x : Choice I) :=
  ∀ d, t d = s d ∨ (AllowedNow p s x d ∧ (t d).val = (s d).val + 1)

theorem adjacent {x : Choice I} (a : Adj p s) (m : Advance p s t x) : Adj p t := by
  intro i d e
  have old := a _ _ e
  have mon : (s d).val ≤ (t d).val := by rcases m d with g|⟨_,g⟩ <;> omega
  rcases m i with g|⟨u,g⟩
  · omega
  rcases u with f|⟨f,r⟩|⟨f,r,_⟩
  · omega
  · have h := r d e;unfold busy at h;omega
  · have h := r d e;omega

theorem actualParents {x : Choice I} (a : Adj p s) (h : Bound s x) {d : I}
    (empty : s d = 0) :
    Takes p x d ↔ ∃ i j, p.src d = some (i,j) ∧ s i = 1 ∧ s j = 1 := by
  constructor
  · rintro ⟨i,j,e,u,v⟩
    have l := a i d (.inl ⟨i,j,e,.inl rfl⟩)
    have r := a j d (.inl ⟨i,j,e,.inr rfl⟩)
    have ai := (h i).mp u
    have aj := (h j).mp v
    exact ⟨i,j,e,by omega,by omega⟩
  · rintro ⟨i,j,e,u,v⟩
    exact ⟨i,j,e,(h i).mpr (by omega),(h j).mpr (by omega)⟩

def Guarded (p : Plan side) (s : I → Fin 4) (x : Choice I) :=
  ∀ a d, Using p x a d → s a = 3 → s d = 3

theorem preserveUser {x y : Choice I} (a : Adj p s) (h : Bound s x) (g : Guarded p s x)
    (m : Advance p s t x) (c : Commit p x y) : Guarded p t y := by
  intro i d e b
  have old : x d = some true := by
    rcases c d with w|⟨w,_⟩
    · exact w.symm.trans e.2
    · have z := a i d (.inl e.1)
      have v : ¬ Seen x d := fun q => q w
      have zero := mt (h d).mpr v
      rcases m i with u|⟨_,u⟩ <;> omega
  have used : Using p x i d := ⟨e.1,old⟩
  have prior : s d = 3 := by
    rcases m i with v|⟨u,v⟩
    · exact g i d used (v.symm.trans b)
    rcases u with r|⟨r,_⟩|⟨_,_,r⟩
    · omega
    · omega
    · have u := r d used
      have z := a i d (.inl e.1)
      unfold busy at u;omega
  rcases m d with v|⟨_,v⟩ <;> omega

-- Launch is available once per slot in an encounter. At a stall no slot
-- remains unformed or open. The remaining wait graph is the accepted plan.
theorem complete (small : Small I) {x : Choice I} (a : Adj p s) (h : Bound s x)
    (g : Guarded p s x) (built : Built p x)
    (stop : ∀ d, ¬AllowedNow p s x d) : ∀ i, s i = 3 := by
  classical
  have filled (i : I) : s i ≠ 0 := fun e => stop i (.inl e)
  have closed (i : I) : s i ≠ 1 := by
    intro u
    apply stop i;right;left;refine ⟨u,?_⟩
    intro d e
    have w := a d i (Or.symm e)
    have := filled d
    unfold busy;omega
  let b := fun i => (x i).getD false
  have eq (i : I) : x i = some (b i) := by
    have v := (h i).mpr (filled i)
    unfold Seen at v
    unfold b;cases e : x i <;> simp_all only [Option.getD_some,ne_eq,not_true_eq_false]
  have ac : Acyclic (restrictPlan p b) := fun i => born built
    (b := b) (fun j _ => eq j) i ((h i).mpr (filled i))
  have link (i d : I) (e : Edge (restrictPlan p b) i d) : Using p x i d := by
    obtain ⟨l,r,z,q⟩ := e
    cases f : b d with
    | false => simp [restrictPlan,f] at z
    | true => exact ⟨⟨l,r,by simpa [restrictPlan,f] using z,q⟩,by rw [eq d,f]⟩
  apply drained small ac
  · intro i d e
    have z := g i d (link i d e)
    have := closed d
    have := closed i
    have := filled d
    have := filled i
    simp only [fits,busy];omega
  · intro d u
    rcases u with v|⟨v,_⟩|⟨v,_,q⟩
    · exact filled d v.1
    · exact closed d v
    apply stop d;right;right;refine ⟨v,fun i _ => closed i,?_⟩
    rintro i ⟨⟨l,r,w,y⟩,f⟩
    have z : b i = true := Option.some.inj ((eq i).symm.trans f)
    exact q i ⟨l,r,by simp [restrictPlan,z,w],y⟩
