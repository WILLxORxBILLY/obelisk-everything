namespace Price
open RefFrame Obelisk.One RationalPorts Generators
noncomputable section

def cook (x y z : Pt) : Pt × Pt × Pt :=
  let p := s op x z y
  (p,s op p x z,s op p x y)

theorem recipe (e : Aut op) : cook (e.val (some 2)) (e.val (some 3)) (e.val (some 4)) =
    (e.val none,e.val (some 0),e.val (some 1)) := by
  have pole : s op (some 2) (some 4) (some 3) = none := by
    rw [harmonic (by norm_num)];norm_num [form,det]
  have k (a b t : Pt) : s op (e.val a) (e.val b) (e.val t) = e.val (s op a b t) := (e.property a b t).symm
  simp only [cook,k,pole,affine]
  norm_num

abbrev Lab := Aut op × Bool × Bool
abbrev Reading := (Pt × Pt × Pt) × Pt × Pt
def privateL (i : Bool) : Pt := if i then some (-2) else some (-3)
def privateR (i : Bool) : Pt := if i then some 6 else some 7
def left (x : Lab) : Reading :=
  ((x.1.val none,x.1.val (some 0),x.1.val (some 1)),x.1.val (some (-1)),x.1.val (privateL x.2.1))
def right (x : Lab) : Reading :=
  ((x.1.val (some 2),x.1.val (some 3),x.1.val (some 4)),x.1.val (some 5),x.1.val (privateR x.2.2))
def ports (r : Reading) : Set Pt := {r.1.1,r.1.2.1,r.1.2.2,r.2.1,r.2.2}
theorem apart (x : Lab) : Disjoint (ports (left x)) (ports (right x)) := by
  rw [Set.disjoint_left]
  rintro y a b
  rcases x with ⟨g,u,v⟩
  simp only [ports,left,right,Set.mem_insert_iff,Set.mem_singleton_iff] at a b
  rcases a with rfl|rfl|rfl|rfl|rfl <;> simp only [g.val.injective.eq_iff] at b
  all_goals cases u <;> cases v <;> norm_num [privateL,privateR] at b

theorem frameEq {x y : Lab} (e : (left x).1=(left y).1) : x.1=y.1 := by
  obtain ⟨a,b⟩ := Prod.mk.inj e
  obtain ⟨c,d⟩ := Prod.mk.inj b
  apply RefFrame.ext;intro z
  apply Generators.unique x.1.property y.1.property _ (rational z)
  intro i k;simp only [std,Set.mem_insert_iff,Set.mem_singleton_iff] at k
  rcases k with rfl|rfl|rfl
  · exact a
  · exact c
  · exact d
theorem equalLeft (x y : Lab) : left x = left y ↔ x.1=y.1 ∧ x.2.1=y.2.1 := by
  constructor
  · intro u
    have e := frameEq (x:=x) (y:=y) (congrArg Prod.fst u)
    have b : x.1.val (privateL x.2.1)=y.1.val (privateL y.2.1) := congrArg (fun z : Reading => z.2.2) u
    rw [e] at b;apply y.1.val.injective at b
    refine ⟨e,?_⟩
    revert b;cases x.2.1 <;> cases y.2.1 <;> norm_num [privateL]
  · rintro ⟨a,b⟩;unfold left;rw [a,b]
theorem equalRight (x y : Lab) : right x = right y ↔ x.1=y.1 ∧ x.2.2=y.2.2 := by
  constructor
  · intro u
    have v := congrArg (fun z : Reading => cook z.1.1 z.1.2.1 z.1.2.2) u
    simp only [right,recipe] at v
    have e := frameEq (x:=x) (y:=y) v
    have b : x.1.val (privateR x.2.2)=y.1.val (privateR y.2.2) := congrArg (fun z : Reading => z.2.2) u
    rw [e] at b;apply y.1.val.injective at b
    refine ⟨e,?_⟩
    revert b;cases x.2.2 <;> cases y.2.2 <;> norm_num [privateR]
  · rintro ⟨a,b⟩;unfold right;rw [a,b]
theorem intersection {Y : Type} (goal : Lab → Y) :
    Return.solve left goal ∧ Return.solve right goal ↔ Return.solve Prod.fst goal := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,equalLeft,equalRight]
  constructor
  · rintro ⟨p,q⟩ x y e
    exact (p x (x.1,x.2.1,y.2.2) ⟨rfl,rfl⟩).trans (q _ y ⟨e,rfl⟩)
  · intro h;exact ⟨fun x y k => h x y k.1,fun x y k => h x y k.1⟩

theorem privateFacts : ¬Return.solve left right ∧ ¬Return.solve right left := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,equalLeft,equalRight]
  constructor
  · intro k
    have p : false = true := (k (identity op,false,false) (identity op,false,true) ⟨rfl,rfl⟩).2
    contradiction
  · intro k
    have p : false = true := (k (identity op,false,false) (identity op,true,false) ⟨rfl,rfl⟩).2
    contradiction
theorem joint : Return.solve (fun x => (left x,right x)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have u := (equalLeft x y).mp (Prod.mk.inj e).1
  have v := (equalRight x y).mp (Prod.mk.inj e).2
  exact Prod.ext u.1 (Prod.ext u.2 v.2)
theorem coexist : (∀ x, Disjoint (ports (left x)) (ports (right x))) ∧
    (¬Return.solve left right ∧ ¬Return.solve right left) ∧
    (Return.solve left Prod.fst ∧ Return.solve right Prod.fst) ∧
    Return.solve (fun x => (left x,right x)) id := by
  refine ⟨apart,privateFacts,(intersection _).mpr ?_,joint⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => e
end
end Price
