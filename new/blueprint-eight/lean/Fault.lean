import Census
namespace Eight

theorem correct (u : Bool) (w : Route) (h : w ∈ routes) :
    service u (target u) (issue w) = (twist (target u) (inversion w),expected) := by
  have all : routes.all (normal u) = true := by
    cases u
    · exact normalE
    · exact normalU
  have c := List.all_eq_true.mp all w h
  unfold normal at c
  simp only [Bool.and_eq_true, beq_iff_eq] at c
  exact Prod.ext c.2 c.1.2

theorem pushThrough (x a : W) (s : Bool) :
    mul (twist x s) a = twist (mul x a) s := by
  simp only [mul,twist]
  simp only [Bool.xor_assoc, Bool.xor_comm, Bool.xor_left_comm]

theorem through (u : Bool) (x : W) (s : Bool) (w : Route) :
    service u (twist x s) w =
    (twist (service u x w).1 s, (service u x w).2) := by
  induction w generalizing x with
  | nil => rfl
  | cons i l ih =>
    have base : (twist x s).1 = x.1 := rfl
    cases he : B x.1 (actor u i).1 <;>
      simp only [service,base,he, Bool.false_eq_true,↓reduceIte,pushThrough,ih]

theorem joined (u : Bool) (x : W) (l r : Route) :
    service u x (l ++ r) =
    let p := service u x l
    let t := service u p.1 r
    (t.1,p.2 ++ t.2) := by
  induction l generalizing x with
  | nil => rfl
  | cons i l ih =>
    simp only [List.cons_append, service, ih]

-- Inject one undetected central sign mutation at any request boundary.
def injected (u : Bool) (l r : Route) (s : Bool) : W × List Bool :=
  let p := service u (target u) l
  let t := service u (twist p.1 s) r
  (t.1,p.2 ++ t.2)

theorem injectedResult (u : Bool) (w l r : Route) (s : Bool)
    (h : w ∈ routes) (atCut : issue w = l ++ r) :
    injected u l r s = (twist (target u) (inversion w ^^ s),expected) := by
  have a := correct u w h
  rw [atCut,joined] at a
  have b := congrArg (fun z : W × List Bool => (twist z.1 s,z.2)) a
  unfold injected
  simp only [through]
  simpa only [twist, Bool.xor_assoc] using b

theorem readAndRestore (u : Bool) (w l r : Route) (s : Bool)
    (h : w ∈ routes) (atCut : issue w = l ++ r) :
    let x := target u
    let y := injected u l r s
    let read := terminal (witness u) y.1 (actor u 0)
    y.2 = expected ∧ read = (0,inversion w ^^ s) ∧
      (x.2 ^^ y.1.2) = read.2 ∧ twist y.1 read.2 = x := by
  dsimp only
  rw [injectedResult _ _ _ _ _ h atCut]
  exact ⟨rfl,exactRead _ _ _,twoTime _ _ _,fix _ _ _⟩

end Eight
#print axioms Eight.correct
#print axioms Eight.through
#print axioms Eight.joined
#print axioms Eight.injectedResult
#print axioms Eight.readAndRestore

namespace Eight

theorem size (u : Bool) (x : W) (w : Route) : (service u x w).2.length = w.length := by
  induction w generalizing x with
  | nil => rfl
  | cons i l ih => simp [service,ih]

theorem refuse (u : Bool) (w : Route) (h : w ∈ routes) :
    B (service u (target u) (w.take 4)).1.1 (actor u 4).1 = false := by
  have H := correct u w h
  have len := size u (target u) (issue w)
  rw [H] at len
  have nine : (issue w).length = 9 := len.symm
  simp only [issue, List.length_append, List.length_take, List.length_drop,
             List.length_singleton] at nine
  have pre : (service u (target u) (w.take 4)).2.length = 4 := by
    rw [size,List.length_take]
    omega
  unfold issue at H
  rw [List.append_assoc,joined] at H
  have first := congrArg (fun p : W × List Bool => p.2[4]?) H
  dsimp only at first
  rw [List.getElem?_append_right (Nat.le_of_eq pre),pre] at first
  exact Option.some.inj first

theorem omitted (u : Bool) (w : Route) (h : w ∈ routes) :
    (service u (target u) (issue w)).1 = (service u (target u) w).1 ∧
    (service u (target u) (issue w)).2 ≠ (service u (target u) w).2 := by
  constructor
  · have eq := joined u (target u) (w.take 4) (w.drop 4)
    rw [List.take_append_drop] at eq
    unfold issue
    rw [List.append_assoc,joined,eq]
    simp only [List.singleton_append,service,refuse u w h,Bool.false_eq_true,↓reduceIte]
  · intro he
    have le := congrArg List.length he
    rw [size,size] at le
    simp only [issue,List.length_append,List.length_take,List.length_drop,
               List.length_singleton] at le
    omega
end Eight
#print axioms Eight.refuse
#print axioms Eight.omitted
