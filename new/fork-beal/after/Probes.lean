import Promise

/- An unconditional necessary condition on every panel without a full
   cube, derived on ordered binary clauses. -/
namespace Passage.Promise.Probes
set_option autoImplicit false
variable {k l b : Nat} {R : Type}

abbrev Layout (k b : Nat) := Fin b → Option (Word (k+1))

def entry (d : Option (Word (k+1))) (i : Fin (k+1)) : Clause k l :=
  match d with
  | none => [(.inl i,false),(.inl i,true)]
  | some y => [(.inl i,y i),(.inl i,y i)]

def text (d : Layout k b) : CNF k l :=
  List.ofFn (fun a : Fin (b*(k+1)) => entry (d a.divNat) a.modNat)

def single (j : Fin b) (y : Word (k+1)) : Layout k b :=
  fun u => if u = j then some y else none

theorem equal_length (d : Layout k b) : (text (l:=l) d).length = b*(k+1) := by
  simp [text]

def pos (j : Fin b) (i : Fin (k+1)) : Fin (b*(k+1)) :=
  ⟨(k+1)*j.val+i.val,by
    have bound := Nat.mul_le_mul_left (k+1) j.isLt
    rw [Nat.mul_succ, Nat.mul_comm (k+1) b] at bound
    omega⟩

theorem div_pos (j : Fin b) (i : Fin (k+1)) : (pos j i).divNat = j := by
  apply Fin.ext
  change ((k+1)*j.val+i.val)/(k+1) = j.val
  rw [Nat.mul_add_div (Nat.succ_pos k),Nat.div_eq_of_lt i.isLt,Nat.add_zero]

theorem mod_pos (j : Fin b) (i : Fin (k+1)) : (pos j i).modNat = i := by
  apply Fin.ext
  change ((k+1)*j.val+i.val)%(k+1) = i.val
  rw [Nat.mul_add_mod_self_left,Nat.mod_eq_of_lt i.isLt]

theorem sat_single (j : Fin b) (y u : Word (k+1)) (z : Word l) :
    Sat (text (single j y)) u z ↔ u = y := by
  constructor
  · intro h
    funext i
    have mem : entry (l:=l) (some y) i ∈ text (single j y) := by
      apply List.mem_ofFn.mpr
      exact ⟨pos j i,by simp [div_pos,mod_pos,single]⟩
    obtain ⟨a,m,e⟩ := h _ mem
    have eq : a = (.inl i, y i) := by simpa [entry] using m
    rw [eq] at e
    exact e
  · rintro rfl c m
    obtain ⟨a,rfl⟩ := List.mem_ofFn.mp m
    by_cases t : a.divNat = j
    · exact ⟨(.inl a.modNat,u a.modNat),by simp [single,t,entry],rfl⟩
    · exact ⟨(.inl a.modNat,u a.modNat),by
        cases e : u a.modNat <;> simp [single,t,entry],rfl⟩

def instanceOf (j : Fin b) (y : Word (k+1)) : Input k l :=
  ⟨text (single j y), y, ⟨fun _ => false,(sat_single ..).mpr rfl⟩,by
    rintro u ⟨z,h⟩
    exact (sat_single ..).mp h⟩

theorem instance_answer (j : Fin b) (y : Word (k+1)) :
    answer (instanceOf (l:=l) j y) = y :=
  answer_eq _ ⟨fun _ => false,(sat_single ..).mpr rfl⟩

def blank (k b : Nat) : Layout k b := fun _ => none

/-- A single word witnesses sensitivity simultaneously on all blocks.
    The panel is total on raw syntax, including the unpromised baseline. -/
theorem all_blocks (Q : CNF k l → R) (b : Nat)
    (miss : ¬ Full (fun x : Input k l => Q x.val) answer) :
    ∃ y, ∀ j : Fin b, Q (text (single j y)) ≠ Q (text (blank k b)) := by
  by_contra! h
  refine miss ⟨Q (text (blank k b)), fun y => ?_⟩
  obtain ⟨j,e⟩ := h y
  exact ⟨instanceOf j y,e,instance_answer ..⟩

/-- The block set on a single baseline path can be captured by a
    certificate. This includes paths chosen adaptively. -/
def Cert (Q : CNF k l → R) (S : Finset (Fin b)) : Prop :=
  ∀ d : Layout k b, (∀ j ∈ S, d j = none) →
    Q (text d) = Q (text (blank k b))

theorem probe_lower (Q : CNF k l → R)
    (miss : ¬ Full (fun x : Input k l => Q x.val) answer)
    {S : Finset (Fin b)} (h : Cert Q S) : S.card = b := by
  obtain ⟨y,w⟩ := all_blocks Q b miss
  have u : S = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro j
    by_contra e
    apply w j
    apply h
    intro i m
    have n : i ≠ j := fun eq => e (eq ▸ m)
    simp [single,n]
  simp [u]

/-- An arbitrary adaptive observer of whole blocks. This representation
    is needed only for the probe corollary. -/
inductive Tree (k b : Nat) (R : Type) where
  | done (r : R)
  | read (j : Fin b) (next : Option (Word (k+1)) → Tree k b R)

def eval : Tree k b R → Layout k b → R
  | .done r, _ => r
  | .read j next, d => eval (next (d j)) d

def path : Tree k b R → List (Fin b)
  | .done _ => []
  | .read j next => j :: path (next none)

theorem path_sound (t : Tree k b R) (d : Layout k b)
    (f : ∀ j ∈ path t, d j = none) : eval t d = eval t (blank k b) := by
  induction t with
  | done => rfl
  | read j next ih =>
    have e : d j = none := f j (by simp [path])
    rw [eval,e,eval,show blank k b j = none from rfl]
    exact ih none (fun i h => f i (by simp [path,h]))

theorem adaptive (Q : CNF k l → R) (t : Tree k b R)
    (correct : ∀ d, Q (text d) = eval t d)
    (miss : ¬ Full (fun x : Input k l => Q x.val) answer) :
    b ≤ (path t).length := by
  have c : Cert Q (path t).toFinset := by
    intro d f
    rw [correct,correct]
    exact path_sound t d (fun j h => f j (List.mem_toFinset.mpr h))
  exact (probe_lower Q miss c).symm.le.trans (List.toFinset_card_le _)

/-- The complementary upper example on the selected one-active-block
    family. Read one sign per block and XOR them. -/
def parity (b : Nat) (F : CNF k l) : K :=
  ∑ j : Fin b, if panel (b*(k+1)) F (pos j 0) then 1 else 0

theorem sign_read (d : Layout k b) (j : Fin b) :
    panel (b*(k+1)) (text (l:=l) d) (pos j (0 : Fin (k+1))) =
      match d j with
      | none => false
      | some y => y 0 := by
  unfold panel text
  rw [List.getElem?_ofFn,dite_eq_left (pos j 0).isLt]
  change (match some (entry (l:=l) (d (pos j (0 : Fin (k+1))).divNat)
    (pos j (0 : Fin (k+1))).modNat) with
    | some ((_,e)::_) => e
    | _ => false) = _
  rw [div_pos,mod_pos]
  cases d j <;> rfl

theorem parity_exact (j : Fin b) (y : Word (k+1)) :
    parity b (text (l:=l) (single j y)) = if y 0 then 1 else 0 := by
  unfold parity
  rw [Finset.sum_eq_single j]
  · simp [sign_read,single]
  · intro i _ ne
    simp [sign_read,single,ne]
  · simp

theorem separated (k l b : Nat) :
    ¬ Full (fun p : Fin b × Word (k+1) => parity b (text (l:=l) (single p.1 p.2)))
      Prod.snd := by
  rintro ⟨r,h⟩
  obtain ⟨⟨i,y⟩,e,m⟩ := h (fun _ => false)
  obtain ⟨⟨j,z⟩,u,v⟩ := h (fun _ => true)
  have eq := e.trans u.symm
  change parity b (text (l:=l) (single i y)) = parity b (text (l:=l) (single j z)) at eq
  change y = _ at m
  change z = _ at v
  simp [parity_exact,m,v] at eq

theorem inst_inj (y : Word (k+1)) :
    Function.Injective (fun j : Fin b => instanceOf (l:=l) j y) := by
  intro i j h
  have e := congrArg Subtype.val h
  have u := List.ofFn_inj.mp e
  have v := congrFun u (pos i (0 : Fin (k+1)))
  by_contra ne
  cases a : y 0 <;> simp [div_pos,mod_pos,single,ne,a,entry] at v

/-- Every unvisited block contributes a distinct promised formula per
    word, behind one and the same attained record if a block is unvisited. -/
theorem hidden {Q : CNF k l → R} {S : Finset (Fin b)}
    (h : Cert Q S) (y : Word (k+1)) :
    ∃ f : {j : Fin b // j ∉ S} → Input k l, Function.Injective f ∧
      ∀ i, (f i).val.length = b*(k+1) ∧
        Q (f i).val = Q (text (blank k b)) ∧ answer (f i) = y := by
  refine ⟨fun j => instanceOf j.val y,fun _ _ e => Subtype.ext (inst_inj y e),?_⟩
  intro i
  refine ⟨equal_length _,h _ ?_,instance_answer ..⟩
  intro j hj
  have n : j ≠ i.val := fun e => i.property (e ▸ hj)
  simp [single,n]


/-- If the baseline has a proper certificate for unbounded block counts,
    one fixed record realizes arbitrarily long inputs for each word. -/
theorem recurring [Fintype R] (Q : CNF k l → R)
    (often : ∀ n, ∃ b ≥ n, ∃ S : Finset (Fin b), Cert Q S ∧ S ≠ Finset.univ) :
    ∃ r, ∀ n y, ∃ x : Input k l, n ≤ x.val.length ∧ Q x.val = r ∧ answer x = y := by
  refine cofinal (fun x : Input k l => Q x.val) answer (fun x => x.val.length) ?_
  intro n
  obtain ⟨b,nb,S,h,ne⟩ := often n
  have miss : ∃ j : Fin b, j ∉ S := by
    by_contra! all
    exact ne (Finset.eq_univ_of_forall all)
  obtain ⟨j,hj⟩ := miss
  refine ⟨Q (text (blank k b)),fun y => ?_⟩
  obtain ⟨f,_,rows⟩ := hidden h y
  obtain ⟨len,eq,w⟩ := rows ⟨j,hj⟩
  exact ⟨_,le_trans nb (by rw [len,Nat.mul_succ];omega),eq,w⟩

#print axioms recurring
#print axioms inst_inj
#print axioms hidden
#print axioms equal_length
#print axioms sat_single
#print axioms instance_answer
#print axioms all_blocks
#print axioms probe_lower
#print axioms path_sound
#print axioms adaptive
#print axioms parity_exact
#print axioms separated
end Passage.Promise.Probes
