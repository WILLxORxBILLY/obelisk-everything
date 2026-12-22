import LivePaths

/-! Every endpoint and parity attainable without the handoff restriction
can be realized legally with any starting and final label. Use positive
alternating loops and the finite permutation property only. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

def Cancels (g : Moves) := ∀ i y z, g i y = g i z → y = z
def index (y : Point) : Fin 16 := ⟨y.1.val + 4*y.2.val,by omega⟩
theorem inj_index (a b : Point) (e : index a = index b) : a = b := by
  simp only [index,Fin.ext_iff,Prod.ext_iff] at e ⊢; omega

def power (f : Point → Point) (y : Point) : Nat → Point
  | 0 => y
  | n+1 => f (power f y n)

theorem repeat_some (f : Point → Point) (y : Point) :
    ∃ i j : Nat, i < j ∧ power f y i = power f y j := by
  apply Classical.byContradiction
  intro no
  let a (n : Fin 17) := index (power f y n.val)
  have h (i j : Fin 17) (e : a i = a j) : i = j := by
    have t := inj_index _ _ e
    by_cases l : i.val < j.val
    · exact False.elim (no ⟨_,_,l,t⟩)
    by_cases r : j.val < i.val
    · exact False.elim (no ⟨_,_,r,t.symm⟩)
    omega
  let l := (List.finRange 17).map a
  have nd : l.Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (h _ _ e)) (List.nodup_finRange 17))
  have sub : l ⊆ List.finRange 16 := fun {_} _ => List.mem_finRange _
  have k := nd.length_le_of_subset sub
  simp [l] at k

theorem periodic (f : Point → Point) (h : ∀ a b, f a = f b → a = b) (y : Point) :
    ∃ n, power f y (n+1) = y := by
  obtain ⟨i,j,l,e⟩ := repeat_some f y
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => omega
    | succ n => exact ⟨n,e.symm⟩
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j => exact ih j (by omega) (h _ _ e)

def lap (a b : Label) (w : Word) : Nat → Word
  | 0 => w
  | n+1 => a::b::lap a b w n

theorem lap_eval (g : Moves) (x : Point) (w : Word) (a d : Label) (n) :
    eval g x (lap a d w n) = power (fun z => g a (g d z)) (eval g x w) n ∧
    parity (lap a d w n) = parity w := by
  induction n with
  | zero => exact ⟨rfl,rfl⟩
  | succ n ih => simp only [lap,eval,power,parity,Bool.not_not,ih.1,ih.2,and_self]

theorem loop (p : Cancels g) (x : Point) (w : Word) (a d : Label) :
    ∃ n, eval g x (lap a d w (n+1)) = eval g x w := by
  obtain ⟨n,e⟩ := periodic (fun z => g a (g d z)) (fun u v h => p d _ _ (p a _ _ h)) (eval g x w)
  exact ⟨n,(lap_eval _ _ _ _ _ _).1.trans e⟩

theorem finish (p : Cancels g) (x : Point) (l : Goes s i w) (a : Label) :
    ∃ v, Goes s a v ∧ eval g x v = eval g x w ∧ parity v = parity w := by
  obtain ⟨d,di,ad⟩ := (by decide : ∀ i a : Label, ∃ d, d ≠ i ∧ a ≠ d) i a
  obtain ⟨n,e⟩ := loop p x w a d
  have ok (k) : Goes s a (lap a d w (k+1)) := by
    induction k with
    | zero => exact .append (.append l d di) a ad
    | succ k ih => exact .append (.append ih d ad.symm) a ad
  exact ⟨_,ok n,e,(lap_eval g x _ _ _ _).2⟩

theorem pad (p : Cancels g) (x : Point) (s : Label) (w : Word) (a : Label) :
    ∃ v, Goes s a v ∧ eval g x v = eval g x w ∧ parity v = parity w := by
  induction w generalizing a with
  | nil =>
    let d := pick s false
    have ds : d ≠ s := (distinct s false).1
    obtain ⟨n,e⟩ := loop p x [] d s
    have ok (k) : Goes s d (lap d s [] (k+1)) := by
      induction k with
      | zero => exact .append .beginAt d ds
      | succ k ih => exact .append (.append ih s ds.symm) d ds
    obtain ⟨v,l,q,t⟩ := finish p x (ok n) a
    exact ⟨v,l,q.trans e,t.trans (lap_eval g x _ _ _ _).2⟩
  | cons i w ih =>
    obtain ⟨u,l,q,t⟩ := ih (pick i false)
    obtain ⟨v,k,e,h⟩ := finish p x (l.append i (distinct i false).1.symm) a
    exact ⟨v,k,e.trans (congrArg (g i) q),h.trans (congrArg Bool.not t)⟩

#print axioms inj_index
#print axioms repeat_some
#print axioms periodic
#print axioms lap_eval
#print axioms loop
#print axioms finish
#print axioms pad
end TwistStudy.Memory.React.Formation.Handoff
