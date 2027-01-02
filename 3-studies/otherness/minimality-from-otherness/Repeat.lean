import Three

/-! The eleven-state lower bound. A raw state determines its three
answers and its future. The finite certificates count only labels that
have already been proved reachable. -/
namespace ChangeQuestion.Repeat
open Return Record Layer Three
set_option autoImplicit false
abbrev Answers := Bool × Bool × Bool
abbrev Label := Option Bool × Answers
def A (u : Answers) : Label := (none,u)
def B (u : Answers) : Label := (some false,u)
def C (u : Answers) : Label := (some true,u)
def X (a : Bool) : Answers := (a,!a,!a)
def Y (a : Bool) : Answers := (!a,a,!a)
def Z (a : Bool) : Answers := (!a,!a,a)
def K (a : Bool) : Answers := (a,a,a)

def uniformList (a b c : Bool) := [A (a,b,c),B (X a),B (Y b),B (Z c),
  C (X a),C (Y (!a)),C (Z (!a)),C (X (!b)),C (Y b),C (Z (!b)),
  C (X (!c)),C (Y (!c)),C (Z c),A (K a),A (K (!a))]
def pairedList (a b c : Bool) := [A (a,b,c),B (X a),B (Y b),B (Z (!a)),
  C (Z (!a)),C (Z a),C (Y (!a)),C (Y a),C (X (!a)),C (X a),A (K a),A (K (!a))]

def sample (L : List Label) := L.eraseDups.take 11

theorem unique (xs : List Label) : xs.eraseDups.Nodup := by
  induction n : xs.length using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    cases xs with
    | nil => simp
    | cons a xs =>
      rw [List.eraseDups_cons,List.nodup_cons]
      constructor
      · simp
      · apply ih _ _ _ rfl
        rw [← n,List.length_cons]
        exact Nat.lt_succ_of_le (List.length_filter_le _ _)

set_option maxHeartbeats 2000000 in
theorem count (a b c : Bool) :
    (sample (uniformList a b c)).length = 11 ∧ (sample (pairedList a b c)).length = 11 := by
  cases a <;> cases b <;> cases c <;> decide +kernel

variable {S : Type} {M : Machine Q S} {s b c : S} {x y z : Q}
def Repeats (M : Machine Q S) := ∀ i p, M.answer i (M.step i p) = M.answer i p
def Live (M : Machine Q S) (s p : S) := ∃ w, go M s w = p
def Eleven (M : Machine Q S) (s : S) := ∃ xs : List S, xs.length = 11 ∧ xs.Nodup ∧
    ∀ p ∈ xs, Live M s p
def row (M : Machine Q S) (x y z : Q) (p : S) : Answers :=
  (M.answer x p,M.answer y p,M.answer z p)

open scoped Classical
noncomputable def code (M : Machine Q S) (s b : S) (x y z : Q) (p : S) : Label :=
  let r := row M x y z p
  if r = K r.1 ∨ Same M p s then A r else if Same M p b then B r else C r

def Has (M : Machine Q S) (s b : S) (x y z : Q) (l : Label) :=
  ∃ p, Live M s p ∧ code M s b x y z p = l

theorem pack (L : List Label) (n : (sample L).length = 11)
    (h : ∀ l ∈ L, Has M s b x y z l) : Eleven M s := by
  let pick (l : Label) := if t : l ∈ L then Classical.choose (h l t) else s
  have spec (l : Label) (hl : l ∈ sample L) :
      Live M s (pick l) ∧ code M s b x y z (pick l) = l := by
    have t : l ∈ L := List.mem_eraseDups.mp (List.mem_of_mem_take hl)
    simpa only [pick,dite_eq_left t] using Classical.choose_spec (h l t)
  refine ⟨(sample L).map pick,by rw [List.length_map,n],?_,?_⟩
  · have u : (sample L).Nodup := (unique L).take
    apply List.pairwise_map.mpr
    refine List.Pairwise.imp_of_mem ?_ u
    intro a b ha hb ne eq
    exact ne ((spec a ha).2.symm.trans ((congrArg _ eq).trans (spec b hb).2))
  · intro p hp
    obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hp
    exact (spec l hl).1

theorem move {p : S} (e : Live M s p) (q : Q) : Live M s (M.step q p) := by
  obtain ⟨u,rfl⟩ := e
  exact ⟨u ++ [q],by rw [Return.append]; rfl⟩

theorem pull {p : S} {j k : Q} {t : Bool} (e : diff M p j k = t) :
    M.answer k (M.step j p) = xor (M.answer j p) t := by
  rw [← e,diff]
  simp

theorem constant {p : S} {a : Bool} (l : Live M s p) (e : row M x y z p = K a) :
    Has M s b x y z (A (K a)) := by
  refine ⟨p,l,?_⟩
  simp [code,e,K]

theorem mid {p : S} {u : Answers} (ab : ¬ Same M s b) (l : Live M s p)
    (e : row M x y z p = u) (m : Same M p b) (nc : u ≠ K u.1) :
    Has M s b x y z (B u) := by
  have ns : ¬ Same M p s := fun g => ab (same_trans M (same_symm M g) m)
  exact ⟨p,l,by simp [code,e,nc,ns,m]⟩

theorem late {p : S} {u : Answers} (ac : ¬ Same M s c) (bc : ¬ Same M b c) (l : Live M s p)
    (e : row M x y z p = u) (m : Same M p c) (nc : u ≠ K u.1) :
    Has M s b x y z (C u) := by
  have ns : ¬ Same M p s := fun g => ac (same_trans M (same_symm M g) m)
  have nb : ¬ Same M p b := fun g => bc (same_trans M (same_symm M g) m)
  exact ⟨p,l,by simp [code,e,nc,ns,nb]⟩

theorem ncX (a : Bool) : X a ≠ K (X a).1 := by cases a <;> decide
theorem ncY (a : Bool) : Y a ≠ K (Y a).1 := by cases a <;> decide
theorem ncZ (a : Bool) : Z a ≠ K (Z a).1 := by cases a <;> decide

theorem origin (M : Machine Q S) (s b : S) (x y z : Q) :
    Has M s b x y z (A (M.answer x s,M.answer y s,M.answer z s)) :=
  ⟨s,⟨[],rfl⟩,by simp [code,same_refl,row]⟩

theorem one_live (M : Machine Q S) (s : S) (i : Q) : Live M s (one M s i) := ⟨[i],rfl⟩

variable (d : Data M s) (rep : Repeats M)
include d
theorem one_x (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z) :
    row M x y z (one M s x) = X (M.answer x s) := by
  rw [row,self_answer d,(Layer.trace d xy yz xz).1,(Layer.trace d xz yz.symm xy).1]
  rfl

theorem one_y (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z) :
    row M x y z (one M s y) = Y (M.answer y s) := by
  rw [row,self_answer d,(Layer.trace d xy.symm xz yz).1,(Layer.trace d yz xz.symm xy.symm).1]
  rfl

theorem one_z (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z) :
    row M x y z (one M s z) = Z (M.answer z s) := by
  rw [row,self_answer d,(Layer.trace d xz.symm xy yz.symm).1,
    (Layer.trace d yz.symm xy.symm xz.symm).1]
  rfl

include rep
set_option maxHeartbeats 1000000 in
theorem uniform_cost (h : Uniform M s b c) : Eleven M s := by
  let x : Q := 0
  let y : Q := 1
  let z : Q := 2
  let p := M.answer x s
  let q := M.answer y s
  let r := M.answer z s
  have xy : x ≠ y := by decide
  have xz : x ≠ z := by decide
  have yz : y ≠ z := by decide
  have ac := h.2.2.1
  have bc := h.2.2.2.1
  have ab := h.2.1
  have fs := h.2.2.2.2.1
  have table := h.2.2.2.2.2.2
  have t (i : Q) {j k : Q} (jk : j ≠ k) :
      M.answer k (two M s i j) = !(M.answer j (one M s i)) := by
    have a := pull ((test (fs i) j k).trans (table j k jk).1)
    simpa [two] using a
  have cx (i : Q) : Has M s b x y z (C (X (M.answer x (one M s i)))) := by
    refine late ac bc (move (one_live M s i) x) ?_ (orbit h i x) (ncX _)
    change row M x y z (two M s i x) = _
    rw [row,t i xy,t i xz,two,rep x]
    rfl
  have cy (i : Q) : Has M s b x y z (C (Y (M.answer y (one M s i)))) := by
    refine late ac bc (move (one_live M s i) y) ?_ (orbit h i y) (ncY _)
    change row M x y z (two M s i y) = _
    rw [row,t i xy.symm,t i yz,two,rep y]
    rfl
  have cz (i : Q) : Has M s b x y z (C (Z (M.answer z (one M s i)))) := by
    refine late ac bc (move (one_live M s i) z) ?_ (orbit h i z) (ncZ _)
    change row M x y z (two M s i z) = _
    rw [row,t i xz.symm,t i yz.symm,two,rep z]
    rfl
  have cst (i : Q) :
      Has M s b x y z (A (K (M.answer i (two M s x x)))) := by
    refine constant (move (move (one_live M s x) x) i) ?_
    have bit (j : Q) : M.answer j (M.step i (two M s x x)) = M.answer i (two M s x x) := by
      by_cases e : i = j
      · subst j; exact rep _ _
      simpa using pull ((test (orbit h x x) i j).trans (table i j e).2)
    exact Prod.ext (bit x) (Prod.ext (bit y) (bit z))
  have a1 := cst x
  have a2 := cst y
  rw [two,rep x,self_answer d] at a1
  rw [t x xy,self_answer d] at a2
  have l1 := cx x
  have l2 := cy x
  have l3 := cz x
  have m1 := cx y
  have m2 := cy y
  have m3 := cz y
  have n1 := cx z
  have n2 := cy z
  have n3 := cz z
  rw [self_answer d] at l1 m2 n3
  rw [(Layer.trace d xy yz xz).1] at l2
  rw [(Layer.trace d xz yz.symm xy).1] at l3
  rw [(Layer.trace d xy.symm xz yz).1] at m1
  rw [(Layer.trace d yz xz.symm xy.symm).1] at m3
  rw [(Layer.trace d xz.symm xy yz.symm).1] at n1
  rw [(Layer.trace d yz.symm xy.symm xz.symm).1] at n2
  apply pack (x:=x) (y:=y) (z:=z) (b:=b) _ (count p q r).1
  simp only [uniformList,List.forall_mem_cons,List.not_mem_nil]
  exact ⟨origin M s b x y z,
    mid ab (one_live M s x) (one_x d xy yz xz) (fs x) (ncX _),
    mid ab (one_live M s y) (one_y d xy yz xz) (fs y) (ncY _),
    mid ab (one_live M s z) (one_z d xy yz xz) (fs z) (ncZ _),
    l1,l2,l3,m1,m2,m3,n1,n2,n3,a1,a2,fun _ no => no.elim⟩

set_option maxHeartbeats 1000000 in
theorem paired_cost (h : Paired M s x y z) : Eleven M s := by
  unfold Repeats at rep
  let b := one M s x
  let c := one M s z
  let p := M.answer x s
  let q := M.answer y s
  let r := M.answer z s
  have xy := h.xy
  have yz := h.yz
  have xz := h.xz
  have ab := Three.first d x
  have ac := Three.first d z
  have bc := h.distinct
  have yx : Same M (two M s y x) c :=
    same_trans M (stable M (same_symm M h.pair) [x]) h.bx
  have yZ : Same M (two M s y z) b :=
    same_trans M (stable M (same_symm M h.pair) [z]) h.bz
  have bxy := pull ((test (same_symm M yZ) x y).trans (d.cycle y z x yz xz.symm xy.symm).2.2)
  unfold b at bxy
  have byx := pull ((test (same_symm M h.bz) y x).trans (d.cycle x z y xz yz.symm xy).2.2)
  have bxz := pull ((test h.pair x z).trans (d.cycle y x z xy.symm xz yz).2.1)
  have byz := pull (d.cycle x y z xy yz xz).2.1
  have bzx := pull ((test h.pair z x).trans (d.cycle y z x yz xz.symm xy.symm).2.1)
  have bzy := pull (d.cycle x z y xz yz.symm xy).2.1
  have rowx := self_answer d x
  have rowy := (Layer.trace d xy yz xz).1
  have rowz := (Layer.trace d xz yz.symm xy).1
  have Rxx : row M x y z (two M s x x) = Z (!p) := by
    simp only [row,two,rep,bxy,bxz,rowx,Z,p,Bool.xor_false,Bool.xor_true,Bool.not_not]
  have Rxy : row M x y z (two M s x y) = Z p := by
    simp only [row,two,rep,byx,byz,rowy,Z,p,Bool.xor_false,Bool.xor_true,Bool.not_not]
  have Rxz : row M x y z (two M s x z) = Z (!p) := by
    simp only [row,two,rep,bzx,bzy,rowz,Z,p,Bool.xor_true,Bool.not_not]
  have stepC {t : S} {v : Bool} (live : Live M s t) (e : Same M t c) (sign : row M x y z t = Z v) :
      Has M s b x y z (C (Y v)) ∧ Has M s b x y z (C (X v)) ∧ Has M s b x y z (A (K v)) := by
    have cxy := pull ((test e x y).trans (d.cycle z x y xz.symm xy yz.symm).2.1)
    have cyx := pull ((test e y x).trans (d.cycle z y x yz.symm xy.symm xz.symm).2.1)
    have cxz := pull ((test (same_trans M e (same_symm M h.cy)) x z).trans
      (d.cycle z y x yz.symm xy.symm xz.symm).2.2)
    have cyz := pull ((test (same_trans M e (same_symm M h.cx)) y z).trans
      (d.cycle z x y xz.symm xy yz.symm).2.2)
    have czx := pull ((test (same_trans M e (same_symm M h.by')) z x).trans
      (d.cycle x y z xy yz xz).2.2)
    have czy := pull ((test (same_trans M e (same_symm M yx)) z y).trans
      (d.cycle y x z xy.symm xz yz).2.2)
    simp only [row,Z,Prod.mk.injEq] at sign
    obtain ⟨tx,ty,tz⟩ := sign
    refine ⟨late ac bc (move live x) ?_ (same_trans M (stable M e [x]) h.cx) (ncY _),
      late ac bc (move live y) ?_ (same_trans M (stable M e [y]) h.cy) (ncX _),
      constant (move live z) ?_⟩
    · simp [row,rep,cxy,cxz,tx,Y]
    · simp [row,rep,cyx,cyz,ty,X]
    · simp [row,rep,czx,czy,tz,K]
  have l (i : Q) : Live M s (two M s x i) := move (one_live M s x) i
  obtain ⟨a1,a2,a3⟩ := stepC (l x) h.bx Rxx
  obtain ⟨b1,b2,b3⟩ := stepC (l y) h.by' Rxy
  apply pack (x:=x) (y:=y) (z:=z) (b:=b) _ (count p q r).2
  simp only [pairedList,List.forall_mem_cons,List.not_mem_nil]
  exact ⟨origin M s b x y z,
    mid ab (one_live M s x) (one_x d xy yz xz) (same_refl _ _) (ncX _),
    mid ab (one_live M s y) (one_y d xy yz xz) (same_symm M h.pair) (ncY _),
    mid ab (l z) Rxz h.bz (ncZ _),
    late ac bc (l x) Rxx h.bx (ncZ _),late ac bc (l y) Rxy h.by' (ncZ _),
    a1,b1,a2,b2,b3,a3,fun _ no => no.elim⟩

theorem lower (h : AtMost M s) : Eleven M s := by
  rcases structure_of_three d h with u|⟨_,_,_,t⟩
  · exact uniform_cost d rep u
  · exact paired_cost d rep t

end ChangeQuestion.Repeat
#print axioms ChangeQuestion.Repeat.unique
#print axioms ChangeQuestion.Repeat.count
#print axioms ChangeQuestion.Repeat.pack
#print axioms ChangeQuestion.Repeat.move
#print axioms ChangeQuestion.Repeat.pull
#print axioms ChangeQuestion.Repeat.constant
#print axioms ChangeQuestion.Repeat.mid
#print axioms ChangeQuestion.Repeat.late
#print axioms ChangeQuestion.Repeat.ncX
#print axioms ChangeQuestion.Repeat.ncY
#print axioms ChangeQuestion.Repeat.ncZ
#print axioms ChangeQuestion.Repeat.origin
#print axioms ChangeQuestion.Repeat.one_live
#print axioms ChangeQuestion.Repeat.one_x
#print axioms ChangeQuestion.Repeat.one_y
#print axioms ChangeQuestion.Repeat.one_z
#print axioms ChangeQuestion.Repeat.uniform_cost
#print axioms ChangeQuestion.Repeat.paired_cost
#print axioms ChangeQuestion.Repeat.lower
