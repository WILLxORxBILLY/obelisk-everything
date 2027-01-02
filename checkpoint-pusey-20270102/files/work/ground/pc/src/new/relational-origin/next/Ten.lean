import Std
namespace Ten
-- Second implementation. Comparison matrix columns with low bit first.
def adj (x : Nat) : Nat :=
  (([22,41,73,134,97,146,148,104].zip (List.range 8)).foldl
    (fun a z => a ^^^ (if x.testBit z.2 then z.1 else 0)) 0)
def cross (x y : Nat) : Nat :=
  let z := adj x &&& y
  let w := z ^^^ (z >>> 4)
  let u := w ^^^ (w >>> 2)
  (u ^^^ (u >>> 1)) &&& 1
def E : List Nat := [1,2,4,8,16,32,64,128]
def U : List Nat := [14,13,11,7,16,32,64,128]
def code (x y v : Nat) :=
  let f := fun z => cross v z + 2*cross y z + 4*cross x z
  let s := f 3
  let t := f 35
  cross v x + 2*min s t + 16*max s t
abbrev Edge := Nat × Nat
abbrev Tab := List (Nat × Bool)
def trial (F : List Nat) (P : Edge) (a : Nat) : Tab :=
  ((F.filter fun v => cross v P.2 == 1).map fun v => (code P.1 P.2 v, v == a))
def valid (f : Nat → Bool) (R : Tab) := ∀ z ∈ R, f z.1 = z.2
def consistent (R : Tab) : Bool :=
  R.all fun z => R.all fun w => z.1 != w.1 || z.2 == w.2
theorem retain {f : Nat → Bool} {R : Tab} (h : valid f R) :
    consistent R = true := by
  simp only [consistent,List.all_eq_true,Bool.or_eq_true,bne_iff_ne,beq_iff_eq]
  intro z a w b
  by_cases k : z.1 = w.1
  · exact Or.inr ((h z a).symm.trans (k ▸ h w b : f z.1 = w.2))
  · exact Or.inl k

structure Node where
  left : Edge
  right : Edge
  tab : Tab

def allowed (F : List Nat) (P : Edge) := F.filter fun v =>
  (v != (P.1 ^^^ P.2)) && (cross v P.2 == 1)
def put (s : Node) (a d : Nat) : Node :=
  ⟨(s.left.2,s.left.2 ^^^ a),(s.right.2,s.right.2 ^^^ d),
    trial E s.left a ++ trial U s.right d ++ s.tab⟩
def grow (s : Node) : List Node :=
  (allowed E s.left).flatMap fun a =>
    ((allowed U s.right).map (put s a)).filter fun z => consistent z.tab
def root : Node := ⟨(7,39),(7,39),[]⟩
def reach : Nat → List Node
  | 0 => [put root 128 128]
  | n+1 => (reach n).flatMap grow

-- Every fixed predicate with these two real enabled decisions survives filtering.
theorem step {s : Node} {n a d : Nat} {f : Nat → Bool}
    (i : s ∈ reach n) (u : a ∈ allowed E s.left) (v : d ∈ allowed U s.right)
    (h : valid f (put s a d).tab) : put s a d ∈ reach (n+1) := by
  apply List.mem_flatMap.mpr
  refine ⟨s,i,?_⟩
  apply List.mem_flatMap.mpr
  exact ⟨a,u,List.mem_filter.mpr ⟨List.mem_map.mpr ⟨d,v,rfl⟩,retain h⟩⟩

def possible (f : Nat → Bool) (s : Node) (a d : Nat) :=
  a ∈ allowed E s.left ∧ d ∈ allowed U s.right ∧ valid f (put s a d).tab
inductive Run (f : Nat → Bool) : Nat → Node → Prop where
  | start : possible f root 128 128 → Run f 0 (put root 128 128)
  | advance {n s a d} : Run f n s → possible f s a d → Run f (n+1) (put s a d)
theorem included {f : Nat → Bool} {n s} (r : Run f n s) : s ∈ reach n := by
  induction r with
  | start => simp [reach]
  | advance _ h ih => exact step ih h.1 h.2.1 h.2.2

def census := (List.range 10).map fun n => (reach n).length
theorem count : census = [1,4,16,16,24,22,66,32,13,0] := by native_decide
theorem tenth : (reach 9).length = 0 := by native_decide
theorem obstruction {f : Nat → Bool} {s} (r : Run f 9 s) : False := by
  have h := included r
  have z := tenth
  cases e : reach 9 <;> rw [e] at z h <;> simp at *
def gate (x y v : Nat) :=
  cross v x == 1 && cross v y == 1 && cross v 35 != cross (x ^^^ y) 35
def path (F : List Nat) :=
  [(7,39),(39,103),(103,71),(71,7)].map fun p => F.filter (gate p.1 p.2)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
theorem square : path E = [[64],[32],[64],[32]] ∧ path U = path E := by decide +kernel

#print axioms retain
#print axioms step
#print axioms included
#print axioms count
#print axioms tenth
#print axioms obstruction
#print axioms square
end Ten
