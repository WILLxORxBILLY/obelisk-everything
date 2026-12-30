import Uniform

/- New proof for the G00557 promise on concrete ordered CNFs.  k+1 is the
   positive prefix length, l the number of additional Boolean variables. -/
namespace Passage.Promise
set_option autoImplicit false

abbrev Word (n : Nat) := Fin n → Bool
abbrev Var (k l : Nat) := Sum (Fin (k+1)) (Fin l)
abbrev Clause (k l : Nat) := List (Var k l × Bool)
abbrev CNF (k l : Nat) := List (Clause k l)

variable {k l w m : Nat}

def Sat (F : CNF k l) (y : Word (k+1)) (z : Word l) : Prop :=
  ∀ c ∈ F, ∃ a ∈ c, Sum.elim y z a.1 = a.2

def Extends (F : CNF k l) (y : Word (k+1)) := ∃ z, Sat F y z

def Promised (F : CNF k l) := ∃! y, Extends F y

abbrev Input (k l : Nat) := {F : CNF k l // Promised F}

noncomputable def answer (x : Input k l) : Word (k+1) :=
  Classical.choose x.property.exists

theorem answer_eq (x : Input k l) {y : Word (k+1)} (h : Extends x.val y) :
    answer x = y :=
  x.property.unique (Classical.choose_spec x.property.exists) h

/-- Store a bit in the order of two complementary literals. -/
def tag (b : Bool) : Clause k l := [(.inl 0,b),(.inl 0,!b)]

def block (r : Word w) : CNF k l := List.ofFn (fun i => tag (r i))

def units (y : Word (k+1)) : CNF k l :=
  List.ofFn (fun i => [(.inl i, y i)])

def code (r : Word w) (i : Word m) (y : Word (k+1)) : CNF k l :=
  block r ++ (block i ++ units y)

theorem sat_block (r : Word w) (F : CNF k l) (y : Word (k+1)) (z : Word l) :
    Sat (block r ++ F) y z ↔ Sat F y z := by
  constructor
  · exact fun p c h => p c (List.mem_append_right _ h)
  intro p c h
  rcases List.mem_append.mp h with a|a
  · obtain ⟨i,rfl⟩ := List.mem_ofFn.mp a
    by_cases e : y 0 = r i
    · exact ⟨(.inl 0,r i),by simp [tag],e⟩
    · exact ⟨(.inl 0,!(r i)),by simp [tag],by simpa using (Bool.eq_not_of_ne e)⟩
  · exact p c a

/-- The whole solution set is the specified word times the free suffix cube. -/
theorem sat_code (r : Word w) (i : Word m) (y y' : Word (k+1)) (z : Word l) :
    Sat (code r i y) y' z ↔ y' = y := by
  rw [code,sat_block,sat_block]
  constructor
  · intro p
    funext j
    obtain ⟨a,h,e⟩ := p [(.inl j,y j)] (List.mem_ofFn.mpr ⟨j,rfl⟩)
    obtain rfl := List.mem_singleton.mp h
    exact e
  · rintro rfl c h
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp h
    exact ⟨(.inl j,y' j),by simp,rfl⟩

def sample (r : Word w) (i : Word m) (y : Word (k+1)) : Input k l :=
  ⟨code r i y, y, ⟨fun _ => false,(sat_code ..).mpr rfl⟩, by
    rintro t ⟨z,h⟩
    exact (sat_code ..).mp h⟩

theorem sample_answer (r : Word w) (i : Word m) (y : Word (k+1)) :
    answer (sample (l:=l) r i y) = y :=
  answer_eq _ ⟨fun _ => false,(sat_code ..).mpr rfl⟩

theorem size (r : Word w) (i : Word m) (y : Word (k+1)) :
    (code (l:=l) r i y).length = w + (m + (k+1)) := by
  simp [code,block,units]

def panel (w : Nat) (F : CNF k l) : Word w := fun j =>
  match F[j.val]? with
  | some ((_,b)::_) => b
  | _ => false

theorem read_block (r : Word w) (F : CNF k l) :
    panel w (block r ++ F) = r := by
  funext j
  have h : j.val < (block (k:=k) (l:=l) r).length := by simp [block]
  unfold panel
  rw [List.getElem?_append_left h]
  simp [block,tag]

theorem read_index (r : Word w) (i : Word m) (y : Word (k+1)) :
    panel m ((code (l:=l) r i y).drop w) = i := by
  have len : (block (k:=k) (l:=l) r).length = w := by simp [block]
  have e := List.drop_left (l₁:=block r) (l₂:=block i ++ units (l:=l) y)
  rw [len] at e
  rw [code,e,read_block]

/-- Arbitrary finite tables, including repeated rows. All clauses use the
    same variable order and the same number of literal slots in each row. -/
theorem table {I : Type} [Fintype I] (Q : I → Word w) (Y : I → Word (k+1)) :
    ∃ F : I → Input k l, Function.Injective F ∧
      ∀ i, (F i).val.length = w + (Fintype.card I + (k+1)) ∧
        panel w (F i).val = Q i ∧ answer (F i) = Y i ∧
        ∀ y z, Sat (F i).val y z ↔ y = Y i := by
  let t := Fintype.equivFin I
  let label := fun i j => decide (j = t i)
  refine ⟨fun i => sample (Q i) (label i) (Y i),?_,?_⟩
  · intro i j h
    have u := congrArg (fun x : Input k l => panel (Fintype.card I) (x.val.drop w)) h
    change panel _ ((code (l:=l) (Q i) (label i) (Y i)).drop w) =
      panel _ ((code (l:=l) (Q j) (label j) (Y j)).drop w) at u
    rw [read_index, read_index] at u
    exact t.injective (by simpa [label] using congrFun u (t i))
  · intro i
    exact ⟨size ..,read_block ..,sample_answer ..,fun _ _ => sat_code ..⟩

/-- A Boolean question on the syntax of any formula. The table is fixed
    in advance. Evaluating it requires only equality comparisons. -/
def test (T : Finset (CNF k l)) (F : CNF k l) := decide (F ∈ T)

theorem extension (W : Finset (Input k l)) (Q : Input k l → Bool) :
    ∃ T : Finset (CNF k l), (∀ x ∈ W, test T x.val = Q x) ∧
      (∀ x, x ∉ W → test T x.val = false) := by
  let T := (W.filter fun x => Q x = true).image Subtype.val
  have spec (x : Input k l) : test T x.val = true ↔ x ∈ W ∧ Q x = true := by
    rw [test,decide_eq_true_eq,Finset.mem_image]
    constructor
    · rintro ⟨t,mem,e⟩
      have eq : t = x := Subtype.ext e
      exact eq ▸ Finset.mem_filter.mp mem
    · intro m
      exact ⟨x, Finset.mem_filter.mpr m, rfl⟩
  refine ⟨T,fun x h => ?_, fun x h => ?_⟩
  · exact Bool.eq_iff_iff.mpr (by simpa [h] using spec x)
  · exact Bool.eq_false_iff.mpr (fun e => h ((spec x).mp e).1)

/-- Every finite list of Boolean lookup tables admits all answer words
    behind the same all-zero record at every sufficiently large size. -/
theorem beyond (T : Fin w → Finset (CNF k l)) :
    ∃ N, ∀ n ≥ N, ∀ y : Word (k+1), ∃ x : Input k l,
      x.val.length = n ∧ answer x = y ∧ (∀ z, Sat x.val y z) ∧
        ∀ j, test (T j) x.val = false := by
  let b := Finset.univ.sup (fun j => (T j).sup List.length)
  refine ⟨b+k+1,?_⟩
  intro n hn y
  let x := sample (l:=l) (w:=0) (m:=n-(k+1)) (fun _ => false) (fun _ => false) y
  have len : x.val.length = n := by
    dsimp only [x,sample]
    rw [size]
    omega
  refine ⟨x,len,sample_answer ..,fun z => (sat_code ..).mpr rfl,?_⟩
  intro j
  rw [test,decide_eq_false_iff_not]
  intro mem
  have le : x.val.length ≤ b := (Finset.le_sup (f:=List.length) mem).trans
    (Finset.le_sup (f:=fun i => (T i).sup List.length) (Finset.mem_univ j))
  omega

/-- Any prescribed finite window can be blocked by a single syntactic
    lookup bit. Every sufficiently long slice still has a common record. -/
theorem window (W : Finset (Input k l)) :
    ∃ T : Finset (CNF k l),
      (¬ Full (fun x : {x // x ∈ W} => test T x.val.val) (fun x => answer x.val)) ∧
      ∃ N, ∀ n ≥ N, ∀ y, ∃ x : Input k l,
        x.val.length = n ∧ answer x = y ∧ test T x.val = false := by
  obtain ⟨T,h,_⟩ := extension W (fun x => answer x 0)
  refine ⟨T,?_,?_⟩
  · rintro ⟨r,p⟩
    obtain ⟨⟨x,hx⟩,same,word⟩ := p (fun _ => !r)
    have e : r = !r := same.symm.trans ((h x hx).trans (congrFun word 0))
    cases r <;> contradiction
  · obtain ⟨N,all⟩ := beyond (w:=1) (fun _ => T)
    refine ⟨N,fun n hn y => ?_⟩
    obtain ⟨x,p,q,_,r⟩ := all n hn y
    exact ⟨x,p,q,r 0⟩

#print axioms sat_code
#print axioms sample_answer
#print axioms size
#print axioms table
#print axioms extension
#print axioms beyond
#print axioms window
end Passage.Promise
