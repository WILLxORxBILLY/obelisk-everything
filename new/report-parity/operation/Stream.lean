import Together
import Shell

namespace Stream
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together
set_option autoImplicit false
variable {V A : Type} [DecidableEq A] {F : Frame V} {ρ : Nat → V → V}

-- Individuals within each class in birth order.
def group (c : Thing V → A) (r : Rec V) (a : A) :=
  r.reverse.filter (fun u => decide (c u = a))

theorem longer (c : Thing V → A) (r : Rec V) (a : A) (u : Thing V) :
    group c (u :: r) a = group c r a ++ (if c u = a then [u] else []) := by
  simp [group,List.filter_append,List.filter_cons]

theorem lookup {c : Thing V → A} {r : Rec V} {a : A} {i : Nat} {u : Thing V}
    (m : (group c r a)[i]? = some u) : u ∈ r ∧ c u = a := by
  obtain ⟨x,y⟩ := List.mem_filter.mp (List.mem_of_getElem? m)
  exact ⟨List.mem_reverse.mp x,of_decide_eq_true y⟩

theorem older {c : Thing V → A} {r : Rec V} {a : A} {i : Nat} {u : Thing V}
    (m : (group c r a)[i]? = some u) (v : Thing V) :
    (group c (v::r) a)[i]? = some u := by
  have lt := (List.getElem?_eq_some_iff.mp m).choose
  rw [longer,List.getElem?_append_left lt,m]

theorem unique {c : Thing V → A} {r : Rec V} (nd : r.reverse.Nodup)
    {a b : A} {i j : Nat} {u : Thing V}
    (x : (group c r a)[i]? = some u) (y : (group c r b)[j]? = some u) :
    a = b ∧ i = j := by
  obtain rfl := (lookup x).2.symm.trans (lookup y).2
  have lt := (List.getElem?_eq_some_iff.mp x).choose
  have nod : (group c r a).Nodup := List.Pairwise.filter _ nd
  exact ⟨rfl,(List.Nodup.getElem?_inj lt nod).mp (x.trans y.symm)⟩

structure Plan (F : Frame V) (ρ : Nat → V → V) (A : Type) [DecidableEq A] where
  colour : Thing V → A
  pair : Nat → A × A
  visit : Nat → Nat
  output : Nat → A
  valid : ∀ n u v, colour u = (pair n).1 → colour v = (pair n).2 →
    both F ρ u v ∧ colour (made u v) = output n
  once : ∀ i j, pair i = pair j → visit i = visit j → i = j

variable (P : Plan F ρ A)

def At (r : Rec V) (n : Nat) (u v : Thing V) :=
  (group P.colour r (P.pair n).1)[(Shell.pick (P.visit n)).1]? = some u ∧
  (group P.colour r (P.pair n).2)[(Shell.pick (P.visit n)).2]? = some v

def size (r : Rec V) : Nat → A → Nat
  | 0, a => (group P.colour r a).length
  | n+1, a => size r n a + if P.output n = a then 1 else 0

def Stock (r : Rec V) :=
  ∀ n, (Shell.pick (P.visit n)).1 < size P r n (P.pair n).1 ∧
    (Shell.pick (P.visit n)).2 < size P r n (P.pair n).2

structure Good (r : Rec V) (n : Nat) (t : Rec V) : Prop where
  nd : t.reverse.Nodup
  counts : ∀ a, (group P.colour t a).length = size P r n a
  spent : ∀ u v, made u v ∈ t → ∃ i < n, At P t i u v

variable {r t : Rec V} {n : Nat}

theorem advance (s : Stock P r) (g : Good P r n t) :
    ∃ z, Good P r (n+1) z ∧ ∃ u v, At P t n u v ∧
      Allowed F (otherSide F ρ) t u v ∧ z = made u v :: t := by
  obtain ⟨i,j⟩ := s n
  rw [← g.counts] at i j
  have take {α : Type} {xs : List α} {k : Nat} (h : k < xs.length) :
      ∃ x, xs[k]? = some x := ⟨_,List.getElem?_eq_getElem h⟩
  obtain ⟨u,x⟩ := take i
  obtain ⟨v,y⟩ := take j
  obtain ⟨a,ca⟩ := lookup x
  obtain ⟨b,cb⟩ := lookup y
  obtain ⟨h,e⟩ := P.valid n u v ca cb
  have fresh : made u v ∉ t := by
    intro m
    obtain ⟨k,lt,w,z⟩ := g.spent _ _ m
    obtain ⟨l,p⟩ := unique g.nd w x
    obtain ⟨d,q⟩ := unique g.nd z y
    have eq := P.once k n (Prod.ext l d) (by
      rw [← Shell.inverse (P.visit k),p,q,Shell.inverse])
    omega
  refine ⟨made u v :: t,?_,u,v,⟨x,y⟩,⟨a,b,h.1,h.2,fresh⟩,rfl⟩
  constructor
  · have nd : t.Nodup := by
      have z := List.pairwise_reverse.mp g.nd
      exact z.imp (fun m => Ne.symm m)
    exact List.pairwise_reverse.mpr
      ((List.nodup_cons.mpr ⟨fresh,nd⟩).imp fun m => Ne.symm m)
  · intro c
    rw [longer,List.length_append,g.counts,size,e]
    split <;> rfl
  · intro a b m
    rcases List.mem_cons.mp m with eq|k
    · cases eq
      exact ⟨n,by omega,older x _,older y _⟩
    · obtain ⟨i,lt,z,w⟩ := g.spent _ _ k
      exact ⟨i,by omega,older z _,older w _⟩

theorem realize (s : Stock P r) (nd : r.reverse.Nodup) (start : ∀ u v, made u v ∉ r) :
    ∃ p, p 0 = r ∧ Runs F (otherSide F ρ) p ∧
      ∀ n, ∃ u v, At P (p n) n u v ∧ p (n+1) = made u v :: p n := by
  let build : (m : Nat) → {t : Rec V // Good P r m t} :=
    Nat.rec (motive := fun i => {t // Good P r i t})
      ⟨r,nd,fun _ => rfl,fun u v h => False.elim (start u v h)⟩
      (fun _ t => ⟨(advance P s t.property).choose,(advance P s t.property).choose_spec.1⟩)
  let p := fun i => (build i).val
  have step (i) : ∃ u v, At P (p i) i u v ∧
      Allowed F (otherSide F ρ) (p i) u v ∧ p (i+1) = made u v :: p i :=
    (advance P s (build i).property).choose_spec.2
  refine ⟨p,rfl,?_,?_⟩
  · intro m
    obtain ⟨u,v,_,g,h⟩ := step m
    exact ⟨u,v,g,h⟩
  · intro m
    obtain ⟨u,v,k,_,h⟩ := step m
    exact ⟨u,v,k,h⟩

#print axioms longer
#print axioms lookup
#print axioms older
#print axioms unique
#print axioms advance
#print axioms realize
end Stream

namespace Stream
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together
set_option autoImplicit false
variable {V A : Type} [DecidableEq A] {F : Frame V} {ρ : Nat → V → V}

theorem stable {c : Thing V → A} {r t : Rec V} {a : A} {i : Nat}
    {u : Thing V} {L : Law V} (later : Later F L r t) (m : (group c r a)[i]? = some u) :
    (group c t a)[i]? = some u := by
  induction later with
  | refl => exact m
  | act _ _ ih => exact older ih _

variable (P : Plan F ρ A)

def Complete (r : Rec V) := ∀ u v,
    Makeable F (otherSide F ρ) r u → Makeable F (otherSide F ρ) r v →
    both F ρ u v → ∀ k, ∃ n,
    P.pair n = (P.colour u,P.colour v) ∧ P.visit n = k

theorem closed {p : Nat → Rec V} (full : Complete P (p 0)) (run : Runs F (otherSide F ρ) p)
    (trace : ∀ n, ∃ u v, At P (p n) n u v ∧ p (n+1) = made u v :: p n) :
    ∀ u v, Occurs p u → Occurs p v → both F ρ u v → Occurs p (made u v) := by
  have place (x : Thing V) (m : Occurs p x) : ∃ i k : Nat, (group P.colour (p k) (P.colour x))[i]? = some x := by
    obtain ⟨k,w⟩ := m
    have h : x ∈ group P.colour (p k) (P.colour x) :=
      List.mem_filter.mpr ⟨List.mem_reverse.mpr w,by simp⟩
    obtain ⟨i,g⟩ := List.mem_iff_getElem?.mp h
    exact ⟨i,k,g⟩
  have agree {i j k : Nat} {a : A} {u v : Thing V}
      (x : (group P.colour (p j) a)[i]? = some u)
      (y : (group P.colour (p k) a)[i]? = some v) : u = v := by
    have z := stable (advances run (Nat.le_max_left j k)) x
    have w := stable (advances run (Nat.le_max_right j k)) y
    exact Option.some.inj (z.symm.trans w)
  intro u v m w b
  obtain ⟨i,k,e⟩ := place u m
  obtain ⟨j,l,d⟩ := place v w
  obtain ⟨n,g,z⟩ := full _ _ (possible run m) (possible run w) b (Shell.number i j)
  obtain ⟨a,c,here,h⟩ := trace n
  rw [At,g,z,Shell.onto] at here
  obtain rfl := agree e here.1
  obtain rfl := agree d here.2
  exact ⟨n+1,by rw [h];exact List.mem_cons_self⟩

theorem both_runs {r : Rec V} {L : Law V} (two : OnlyTwo L) (mg : ByMeaning F L)
    (nn : NoNames F L) (act : Acts F L) (inv : Same ρ)
    (s : Stock P r) (nd : r.reverse.Nodup) (start : ∀ u v, made u v ∉ r) (all : Complete P r) :
    ∃ p, p 0 = r ∧ Runs F L p ∧ Runs F L (right ρ p) ∧
      (∀ n, ∃ u v, At P (p n) n u v ∧ p (n+1) = made u v :: p n) ∧
      ∀ u v, Occurs p u → Occurs p v → both F ρ u v → Occurs p (made u v) := by
  obtain ⟨p,z,h,k⟩ := realize P s nd start
  exact ⟨p,z,left_run F ρ two mg nn act h,right_run F ρ two mg nn act inv h,k,closed P (by rw [z];exact all) h k⟩

#print axioms stable
#print axioms closed
#print axioms both_runs
end Stream

namespace Stream
set_option autoImplicit false

-- Replace N letters by full blocks. The new blocks supply N/225 copies
-- per colour. Counts 'before' and 'now' refer to the original word.
theorem reserve {N n before now seed supply k : Nat}
    (large : 202500 < N) (stage : N ≤ n) (index : k ≤ n)
    (lo : 3*n ≤ 900*now) (hi : 900*before ≤ 5*N)
    (initial : 4*N ≤ 900*seed) (balance : seed + now ≤ supply + before) :
    (Shell.pick k).1 < supply ∧ (Shell.pick k).2 < supply := by
  have enough : n ≤ 450*supply := by omega
  have many : 450 < supply := by omega
  have big : 450*supply < supply*supply :=
    Nat.mul_lt_mul_of_pos_right many (by omega)
  have small : k.sqrt < supply := by
    apply Nat.lt_of_not_ge
    intro h
    have z := Nat.mul_self_le_mul_self h
    have q := Nat.sqrt_le k
    omega
  have := (Shell.bounds k).1
  unfold Shell.pick
  split <;> simp only <;> omega

#print axioms reserve
end Stream
