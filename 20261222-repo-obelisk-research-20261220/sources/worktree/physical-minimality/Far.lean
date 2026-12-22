import Relation

/-! A perfect matching among the positive levels puts every partner
of a short preparation beyond the chosen horizon. All states are
reachable and all updates are involutions. -/
namespace Physical.Far
open ChangeQuestion Return
set_option autoImplicit false

abbrev Level (n : Nat) := Fin (2*n+3)
abbrev Space (n : Nat) := P × Level n
variable {n : Nat}

def edge (x y : Level n) := decide (x.val + y.val = 2*n+3)

theorem silent (x : Level n) : edge x 0 = false := by
  change decide (x.val + 0 = 2*n+3) = false; rw [decide_eq_false_iff_not]; omega

theorem other (n : Nat) : Other (@edge n) := by
  constructor
  · intro x y; simp [edge,Nat.add_comm]
  · intro x; simp [edge]; omega

theorem partner {x y : Level n} (eq : ∀ t, edge x t = edge y t) (e : x.val ≠ 0) : x = y := by
  have h := eq ⟨2*n+3-x.val,by omega⟩
  simp [edge] at h
  apply Fin.ext; omega

theorem distinct (n : Nat) : separates (@edge n) := by
  intro x y h
  by_cases a : x.val = 0
  · by_cases b : y.val = 0
    · exact Fin.ext (a.trans b.symm)
    exact (partner (fun t => (h t).symm) b).symm
  exact partner h a

/-- Each colour swaps disjoint neighbouring pairs. -/
def shift (i : Q) (x : Level n) : Level n :=
  if x.val % 2 = i.val then
    if e : x.val+1 < 2*n+3 then ⟨x.val+1,e⟩ else x
  else if x.val > 0 ∧ (x.val-1) % 2 = i.val then ⟨x.val-1,by omega⟩ else x

theorem undo (i : Q) (x : Level n) : shift i (shift i x) = x := by
  apply Fin.ext
  unfold shift
  split <;> split <;> simp only <;> split <;> split <;> simp only <;> omega

theorem bound (i : Q) (x : Level n) : (shift i x).val ≤ x.val+1 := by
  unfold shift; split <;> split <;> first | omega | simp only; omega

def machine (n : Nat) : Machine Q (Space n) where
  answer i p := N.answer i p.1
  step i p := (N.step i p.1, if N.answer i p.1 then shift i p.2 else p.2)

def zero (n : Nat) : Space n := (none,0)
theorem self_inverse (n : Nat) : invol (machine n) := by
  have rep : ∀ i p, N.answer i (N.step i p) = N.answer i p := by
    simp only [Option.forall]; decide +kernel
  rintro i ⟨p,x⟩
  simp only [machine,back,rep]
  split <;> simp [undo]

theorem path (t : Space n) (u : Word) : (go (machine n) t u).1 = go N t.1 u ∧
    (go (machine n) t u).2.val ≤ t.2.val + u.length := by
  induction u generalizing t with
  | nil => exact ⟨rfl,Nat.le_refl _⟩
  | cons i w ih =>
    obtain ⟨p,h⟩ := ih ((machine n).step i t)
    refine ⟨p,?_⟩
    have b : ((machine n).step i t).2.val ≤ t.2.val + 1 := by
      simp only [machine]; split
      · exact bound _ _
      · omega
    rw [go,List.length_cons]; omega

theorem raw (n : Nat) : Exact (machine n) (zero n) :=
  fun u i => congrArg (N.answer i) (path (zero n) u).1

theorem read (n : Nat) : sourced (machine n) (zero n) (combine edge) := by
  intro i p
  change N.answer i p.1 = xor (N.answer i p.1) (edge p.2 0)
  rw [silent,Bool.xor_false]

theorem short (u v : Word) (a : u.length ≤ n) (b : v.length ≤ n) :
    paired (machine n) (zero n) (combine edge) u v = B (state u) (state v) := by
  obtain ⟨p,h⟩ := path (zero n) u
  obtain ⟨q,g⟩ := path (zero n) v
  have f : (zero n).2.val = 0 := rfl
  have e : edge (go (machine n) (zero n) u).2 (go (machine n) (zero n) v).2 = false := by
    simp only [edge,decide_eq_false_iff_not]; omega
  unfold paired combine
  rw [e,p,q,Bool.xor_false]; rfl

theorem climb (x : Level n) : ∃ w, go (machine n) (zero n) w = (none,x) := by
  have aux (k : Nat) (hk : k < 2*n+3) :
      ∃ w, go (machine n) (zero n) w = (none,⟨k,hk⟩) := by
    induction k with
    | zero => exact ⟨[],rfl⟩
    | succ k ih =>
      obtain ⟨w,e⟩ := ih (by omega)
      rcases (show k%2 = 0 ∨ k%2 = 1 by omega) with f|f
      · refine ⟨w ++ [1,0,2],?_⟩
        rw [Return.append,e]
        change (none,shift 0 (⟨k,_⟩ : Level n)) = _
        simp [shift,f,hk]
      · refine ⟨w ++ [0,1,2],?_⟩
        rw [Return.append,e]
        change (none,shift 1 (⟨k,_⟩ : Level n)) = _
        simp [shift,f,hk]
  exact aux x.val x.isLt

theorem reach (n : Nat) : live (machine n) (zero n) := by
  rintro ⟨p,x⟩
  obtain ⟨w,e⟩ := climb x
  exact ⟨w ++ rep p,by rw [Return.append,e]; cases p <;> rfl⟩

theorem extra (n : Nat) : ¬ small (machine n) (zero n) := by
  intro h
  obtain ⟨w,e⟩ := climb (1 : Level n)
  obtain ⟨p,f⟩ := h w
  rw [e] at f
  have g : (Layer.start (machine n) (zero n) p).2.val = 0 := by cases p <;> rfl
  rw [← f] at g
  have ne : (1 : Level n).val = 1 := by change 1 % (2*n+3) = 1; exact Nat.mod_eq_of_lt (by omega)
  exact Nat.one_ne_zero (ne.symm.trans g)

theorem finite_barrier (n : Nat) :
    let M := machine n
    let s := zero n
    let R := combine (@edge n)
    Other R ∧ separates R ∧ sourced M s R ∧ Exact M s ∧ live M s ∧ invol M ∧
      ¬ small M s ∧ ∀ u v, u.length ≤ n → v.length ≤ n →
        paired M s R u v = B (state u) (state v) :=
  ⟨both (other n),detects (distinct n) 0 silent,read n,raw n,reach n,self_inverse n,
    extra n,short⟩

end Physical.Far
#print axioms Physical.Far.other
#print axioms Physical.Far.distinct
#print axioms Physical.Far.undo
#print axioms Physical.Far.self_inverse
#print axioms Physical.Far.path
#print axioms Physical.Far.raw
#print axioms Physical.Far.read
#print axioms Physical.Far.short
#print axioms Physical.Far.climb
#print axioms Physical.Far.reach
#print axioms Physical.Far.extra
#print axioms Physical.Far.finite_barrier
