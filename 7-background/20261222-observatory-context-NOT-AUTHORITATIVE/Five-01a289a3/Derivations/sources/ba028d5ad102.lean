import Profiles
namespace Origins
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
set_option synthInstance.maxSize 4096

def seven : List V := [1,4,8,16,32,64,128]
def eligible (x : V) := q x && pos x 128
def history (x : V) := x::seven
def walk (x : V) : List V → Bool
  | [] => x == 2
  | y::l => seven.contains y && pos x y && walk (x ^^^ y) l
def witnesses : List (V × List V) := [
  (2,[]),
  (3,[1]),
  (7,[4, 1]),
  (11,[8, 1]),
  (14,[1, 8, 4, 1]),
  (15,[8, 4, 1]),
  (18,[16]),
  (30,[16, 1, 8, 4, 1]),
  (34,[32]),
  (35,[32, 1]),
  (38,[4, 32]),
  (42,[8, 32]),
  (46,[8, 4, 32]),
  (47,[32, 8, 4, 1]),
  (50,[32, 16]),
  (54,[4, 32, 16]),
  (55,[1, 4, 32, 16]),
  (58,[8, 32, 16]),
  (59,[1, 8, 32, 16]),
  (62,[8, 4, 32, 16]),
  (66,[64]),
  (67,[64, 1]),
  (70,[4, 64]),
  (75,[64, 8, 1]),
  (82,[64, 16]),
  (86,[4, 64, 16]),
  (87,[1, 4, 64, 16]),
  (95,[8, 1, 4, 64, 16]),
  (98,[64, 32]),
  (99,[64, 32, 1]),
  (103,[4, 64, 32, 1]),
  (106,[64, 8, 32]),
  (114,[64, 32, 16]),
  (122,[64, 8, 32, 16]),
  (123,[64, 1, 8, 32, 16]),
  (127,[4, 64, 1, 8, 32, 16]),
  (130,[128]),
  (131,[128, 1]),
  (135,[128, 4, 1]),
  (139,[128, 8, 1]),
  (142,[128, 1, 8, 4, 1]),
  (143,[128, 8, 4, 1]),
  (146,[128, 16]),
  (158,[128, 16, 1, 8, 4, 1]),
  (162,[128, 32]),
  (163,[128, 32, 1]),
  (166,[128, 4, 32]),
  (170,[128, 8, 32]),
  (174,[128, 8, 4, 32]),
  (175,[128, 32, 8, 4, 1]),
  (178,[128, 32, 16]),
  (182,[128, 4, 32, 16]),
  (183,[128, 1, 4, 32, 16]),
  (186,[128, 8, 32, 16]),
  (187,[128, 1, 8, 32, 16]),
  (190,[128, 8, 4, 32, 16]),
  (194,[128, 64]),
  (195,[128, 64, 1]),
  (198,[128, 4, 64]),
  (203,[128, 64, 8, 1]),
  (210,[128, 64, 16]),
  (214,[128, 4, 64, 16]),
  (215,[128, 1, 4, 64, 16]),
  (223,[128, 8, 1, 4, 64, 16]),
  (226,[128, 64, 32]),
  (227,[128, 64, 32, 1]),
  (231,[128, 4, 64, 32, 1]),
  (234,[128, 64, 8, 32]),
  (242,[128, 64, 32, 16]),
  (250,[128, 64, 8, 32, 16]),
  (251,[128, 64, 1, 8, 32, 16]),
  (255,[128, 4, 64, 1, 8, 32, 16])]
def twentyFour : List V := [2, 3, 34, 35, 58, 59, 66, 67, 98, 99, 122, 123, 130, 131, 162, 163, 186, 187, 194, 195, 226, 227, 250, 251]

theorem path_check : witnesses.all (fun w => walk w.1 w.2) = true ∧
    (∀ i : Fin 256, (witnesses.map Prod.fst).contains (BitVec.ofFin i) =
      eligible (BitVec.ofFin i)) ∧ witnesses.length = 72 := by decide +kernel

theorem derives (x : V) (l : List V) (w : walk x l = true)
    (S : V → Prop) (c : Closed third S) (m : ∀ y ∈ seven, S y) (hx : S x) : S 2 := by
  induction l generalizing x with
  | nil =>
    have e : x = 2 := eq_of_beq w
    exact e ▸ hx
  | cons a l ih =>
    simp only [walk,Bool.and_eq_true,List.contains_iff_mem] at w
    exact ih _ w.2 (c _ _ _ hx (m a w.1.1) ⟨w.1.2,rfl⟩)

theorem outside_iff (x : V) : cl (history x) = C ↔ eligible x = true := by
  constructor
  · intro h
    have present : cl (history x) x := fun _ _ f => f _ List.mem_cons_self
    rw [h] at present
    have eq : ∀ i : Fin 256, pos (BitVec.ofFin i) 128 = bits (BitVec.ofFin i) 1 := by decide +kernel
    have test : pos x 128 = bits x 1 := eq x.toFin
    unfold eligible
    rw [test,Bool.and_eq_true]
    refine ⟨present,?_⟩
    have z : Closed third (fun y => bits y 1 = false) := by
      rintro a b _ ha hb ⟨_,rfl⟩
      unfold bits at *
      rw [BitVec.getLsbD_xor,ha,hb]; rfl
    cases v : bits x 1
    · have hx : cl (history x) 2 := h.symm ▸ (by decide +kernel : q 2 = true)
      have j : seven.all (fun y => !(bits y 1)) = true := by decide +kernel
      have no : bits 2 1 = false := by
        apply hx _ z
        intro a m
        rcases List.mem_cons.mp m with rfl|m
        · exact v
        · simpa using List.all_eq_true.mp j a m
      exact (by decide +kernel : bits 2 1 ≠ false) no |>.elim
    · rfl
  · intro h
    obtain ⟨a,p⟩ := Bool.and_eq_true _ _ |>.mp h
    have t : (witnesses.map Prod.fst).contains x = true :=
      (path_check.2.1 x.toFin).trans h
    obtain ⟨⟨y,l⟩,m,e⟩ := List.mem_map.mp (List.contains_iff_mem.mp t)
    change y = x at e
    subst y
    have w : walk x l = true := List.all_eq_true.mp path_check.1 _ m
    funext v
    apply propext
    constructor
    · intro g
      apply g _ closed_q
      intro b hb
      rcases List.mem_cons.mp hb with rfl|hb
      · exact a
      · exact List.all_eq_true.mp (by decide +kernel : seven.all q = true) b hb
    · intro hv S k inc
      have rest (y) (u : y ∈ seven) := inc y (List.mem_cons_of_mem _ u)
      have two := derives _ _ w S k rest (inc x List.mem_cons_self)
      apply sound _ _ certified _ k _ _ hv
      intro b u
      change b ∈ (1:V)::2::common at u
      rcases List.mem_cons.mp u with rfl|u
      · exact rest _ List.mem_cons_self
      rcases List.mem_cons.mp u with rfl|u
      · exact two
      · exact rest _ (List.mem_cons_of_mem _ u)

def answer (x : V) :=
  let i := pos x 1
  let j := pos x (if i then 64 else 8)
  (i,j,pos x (if i then (if j then 128 else 32) else if j then 16 else 4))

def works (x : V) := Recover (fun i : Fin 8 => answer ((history x)[i.val]!)) id
def row (x : V) := seven.map (pos x)

theorem table_test :
    (∀ i j : Fin 7, answer (seven[i.val]!) = answer (seven[j.val]!) → i = j) ∧
    (∀ a b c : Bool, (seven.map answer).contains (a,b,c) = false ↔ (a,b,c) = (true,true,true)) ∧
    (∀ i : Fin 256, twentyFour.contains (BitVec.ofFin i) = true ↔
      eligible (BitVec.ofFin i) = true ∧ answer (BitVec.ofFin i) = (true,true,true)) ∧
    (∀ i : Fin 256, eligible (BitVec.ofFin i) = true ∧ row (BitVec.ofFin i) = row 2 ↔
      (BitVec.ofFin i : V) = 2 ∨ (BitVec.ofFin i : V) = 130) ∧
    twentyFour.Nodup ∧ twentyFour.length = 24 := by decide +kernel

theorem table_iff (x : V) : works x ↔ answer x = (true,true,true) := by
  unfold works
  rw [fibre]
  have e : ∀ i : Fin 7, answer ((history x)[i.succ.val]!) = answer (seven[i.val]!) :=
    fun _ => rfl
  have distinct := table_test.1
  have avoids : ∀ i : Fin 7, answer (seven[i.val]!) ≠ (true,true,true) := by decide +kernel
  constructor
  · intro d
    have p : ∀ t : Bool × Bool × Bool, t = (true,true,true) ∨ ∃ i : Fin 7, answer (seven[i.val]!) = t := by
      rintro ⟨a,b,c⟩
      cases a <;> cases b <;> cases c <;> decide +kernel
    rcases p (answer x) with a|⟨i,v⟩
    · exact a
    · have eq : i.succ = 0 := d i.succ 0 ((e i).trans v)
      exact (Fin.succ_ne_zero _ eq).elim
  · intro h i j
    refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
    · exact fun _ => rfl
    · exact fun a => (avoids j ((e j).symm.trans (a.symm.trans h))).elim
    · exact fun a => (avoids i ((e i).symm.trans (a.trans h))).elim
    · intro a
      exact congrArg Fin.succ (distinct i j ((e i).symm.trans (a.trans (e j))))

theorem twenty_four (x : V) :
    cl (history x) = C ∧ works x ↔ x ∈ twentyFour := by
  rw [outside_iff,table_iff,← List.contains_iff_mem]
  exact (table_test.2.2.1 x.toFin).symm

theorem same_table (x : V) :
    cl (history x) = C ∧ row x = row 2 ↔ x = 2 ∨ x = 130 := by
  rw [outside_iff]
  exact table_test.2.2.2.1 x.toFin

def twin (b : Bool) : V := if b then 130 else 2
def seen (b : Bool) := (cl (history (twin b)),row (twin b),answer (twin b))
theorem hidden_bit :
    (∀ b, works (twin b)) ∧ ¬ Recover seen twin ∧
    Recover (fun b => (seen b,pos (twin b) 2)) twin := by
  have h : ∀ b, cl (history (twin b)) = C ∧ row (twin b) = row 2 :=
    fun b => (same_table _).mpr (by cases b <;> simp [twin])
  refine ⟨fun b => (table_iff _).mpr (by cases b <;> decide +kernel),?_,?_⟩
  · rw [fibre]
    intro d
    have s : seen false = seen true := by
      unfold seen
      rw [(h false).1,(h true).1,(h false).2,(h true).2]
      exact Prod.ext rfl (Prod.ext rfl (by decide +kernel))
    exact (by decide +kernel : twin false ≠ twin true) (d _ _ s)
  · rw [fibre]
    intro i j q
    have e := congrArg Prod.snd q
    cases i <;> cases j <;> first | rfl | exact (by decide +kernel : _ ≠ _) e |>.elim

theorem role_costs :
    (Adequate 136 8 ∧ ∀ i, Adequate 136 i → 8 ≤ i) ∧
    (Adequate 274176 19 ∧ ∀ i, Adequate 274176 i → 19 ≤ i) ∧
    (Adequate 24 5 ∧ ∀ i, Adequate 24 i → 5 ≤ i) ∧
    136*72*28 = 274176 ∧ 394813440 = 274176*1440 := by
  exact ⟨bit_cost _ _ (by decide) (by decide),bit_cost _ _ (by decide) (by decide),
    bit_cost _ _ (by decide) (by decide),by decide,by decide⟩


theorem exact_probe (t : V) :
    Recover (fun b => (seen b,pos (twin b) t)) twin ↔ pos 128 t = true := by
  have eq : seen false = seen true := by
    have h : ∀ b, cl (history (twin b)) = C ∧ row (twin b) = row 2 :=
      fun b => (same_table _).mpr (by cases b <;> simp [twin])
    unfold seen
    rw [(h false).1,(h true).1,(h false).2,(h true).2]
    exact Prod.ext rfl (Prod.ext rfl (by decide +kernel))
  have law : ∀ i : Fin 256, pos 128 (BitVec.ofFin i) = true ↔
      pos (twin false) (BitVec.ofFin i) ≠ pos (twin true) (BitVec.ofFin i) := by decide +kernel
  rw [fibre,law t.toFin]
  constructor
  · intro h e
    exact (by decide +kernel : twin false ≠ twin true) (h _ _ (Prod.ext eq e))
  · intro h i j e
    have k := congrArg Prod.snd e
    cases i <;> cases j
    · rfl
    · exact (h k).elim
    · exact (h k.symm).elim
    · rfl

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms path_check
#print axioms derives
#print axioms outside_iff
#print axioms table_test
#print axioms table_iff
#print axioms twenty_four
#print axioms same_table
#print axioms hidden_bit
#print axioms role_costs
#print axioms exact_probe
end Origins
