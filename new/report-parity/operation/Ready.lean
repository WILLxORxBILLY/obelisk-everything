import Immediate
namespace Last
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together FiveSpace
set_option autoImplicit false
variable {p : Nat → Rec V} {u w : Thing V} {n : Nat}

theorem both_edges (h : Ten.Active p) (m : u ∈ p n) : Edge u ∧ Edge (alt u) := by
  have left : ∀ u ∈ Ten.first, Edge u := by
    intro a g
    obtain ⟨z,k,rfl⟩ := List.mem_map.mp g
    exact ⟨z.1,List.contains_iff_mem.mp (Bool.and_eq_true _ _ |>.mp
      (List.all_eq_true.mp initial z k)).1,rfl⟩
  have other : ∀ u ∈ Ten.second, Edge u := by
    intro a g
    obtain ⟨z,k,rfl⟩ := List.mem_map.mp g
    exact ⟨z.2,List.contains_iff_mem.mp (Bool.and_eq_true _ _ |>.mp
      (List.all_eq_true.mp initial z k)).2,rfl⟩
  exact ⟨remains left h.1 h.2.2.1 n u m,remains other h.2.1 h.2.2.2.1 n _ (List.mem_map_of_mem m)⟩

theorem sound {q : Nat → Rec V} (run : Runs frame openLaw q)
    (no : ∀ a b, made a b ∉ q 0) (m : made u w ∈ q n) : hit frame u w := by
  obtain ⟨i,_,e⟩ := event run (no u w) ⟨n,m⟩
  obtain ⟨a,b,g,z⟩ := run i
  rw [e] at z
  cases z;exact g.2.2.1

theorem joint (h : Ten.Active p) (m : made u w ∈ p n) : both frame Ten.changeAt u w := by
  have no (a b) : made a b ∉ p 0 := by
    rw [h.1];intro z
    obtain ⟨_,_,e⟩ := List.mem_map.mp z
    cases e
  have no' (a b) : made a b ∉ right Ten.changeAt p 0 := by
    rw [h.2.1];intro z
    obtain ⟨_,_,e⟩ := List.mem_map.mp z
    cases e
  exact ⟨sound h.2.2.1 no m,sound h.2.2.2.1 no' (n := n) (List.mem_map_of_mem m)⟩

def here (d : Bool) (x : Thing V) := if d then x else alt x
def side (d : Bool) (p : Nat → Rec V) := if d then p else right Ten.changeAt p

def Decisive (p : Nat → Rec V) (n : Nat) (d : Bool) (u w : Thing V) :=
  Allowed frame openLaw (side d p n) (here d u) (here d w) ∧
  ¬ hit frame (here (!d) u) (here (!d) w)

theorem ready (h : Ten.Active p) (a : u ∈ p n) (b : w ∈ p n)
    (d : Bool) (l : B (val u) (val w) = d) (r : B (val (alt u)) (val (alt w)) = !d) :
    Decisive p n d u w := by
  cases d with
  | true =>
    have neg : ¬ hit frame (alt u) (alt w) := fun x => Bool.false_ne_true (r.symm.trans x)
    exact ⟨⟨a,b,l,trivial,fun m => neg (joint h m).2⟩,neg⟩
  | false =>
    have neg : ¬ hit frame u w := fun x => Bool.false_ne_true (l.symm.trans x)
    refine ⟨⟨List.mem_map_of_mem a,List.mem_map_of_mem b,r,trivial,?_⟩,neg⟩
    intro m
    obtain ⟨v,k,e⟩ := List.mem_map.mp m
    change alt v = alt (made u w) at e
    have eq := congrArg (swap Ten.changeAt) e
    unfold alt at eq
    rw [back _ Ten.inverse,back _ Ten.inverse] at eq
    exact neg (joint h (eq ▸ k)).1

theorem immediate (h : Ten.Active p) (record : p 44 = bank) (le : 44 ≤ n) (m : u ∈ p n)
    (d : Bool) :
    ∃ ws : List (Thing V), ws.Nodup ∧ 7 ≤ ws.length ∧
      ∀ w ∈ ws, w ∈ p 44 ∧ Decisive p n d u w ∧ Decisive p n d w u := by
  obtain ⟨⟨a,x,e⟩,⟨b,y,f⟩⟩ := both_edges h m
  have z := List.all_eq_true.mp (List.all_eq_true.mp seven a x) b y
  refine ⟨options (val u) (val (alt u)) d,?_,?_,?_⟩
  · have base (r : Rec V) (v : (r.map shape).Nodup) : r.Nodup := by
      induction r with
      | nil => exact .nil
      | cons a l ih =>
        rw [List.map_cons,List.nodup_cons] at v
        exact List.nodup_cons.mpr ⟨fun x => v.1 (List.mem_map_of_mem x),ih v.2⟩
    exact List.Pairwise.filter _ (base bank distinct)
  · rw [e,f]
    cases d
    · exact of_decide_eq_true ((Bool.and_eq_true _ _).mp z).2
    · exact of_decide_eq_true ((Bool.and_eq_true _ _).mp z).1
  · intro w g
    obtain ⟨mem,k⟩ := List.mem_filter.mp g
    have old : w ∈ p 44 := record.symm ▸ mem
    have now := (advances h.2.2.1 le).sub frame _ old
    simp only [Bool.and_eq_true,beq_iff_eq] at k
    exact ⟨old,ready h m now d k.1 k.2,ready h now m d
      ((frame.symm _ _).trans k.1) ((frame.symm _ _).trans k.2)⟩

theorem example_runs :
    ∃ p, Ten.Active p ∧ p 44 = bank ∧
      ∀ n, 44 ≤ n → ∀ u ∈ p n, ∀ d, ∃ ws : List (Thing V), ws.Nodup ∧ 7 ≤ ws.length ∧
        ∀ w ∈ ws, w ∈ p 44 ∧ Decisive p n d u w ∧ Decisive p n d w u := by
  obtain ⟨p,h,z⟩ := active_prefix
  have record : p 44 = bank := by rw [bank,z];rfl
  exact ⟨p,h,record,fun _ le _ m => immediate h record le m⟩

#print axioms both_edges
#print axioms sound
#print axioms joint
#print axioms ready
#print axioms immediate
#print axioms example_runs
end Last
