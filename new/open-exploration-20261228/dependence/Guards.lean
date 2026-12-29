import Std
set_option autoImplicit false
namespace Guards

abbrev Graph (V : Type) := V → V → Bool
variable {V : Type} [DecidableEq V]

-- Native.turn, with the three-element type generalized to V.
def turn (g : Graph V) (i j x y : V) :=
  if x = y then false else if x = j then g x y ^^ g i y
  else if y = j then g x y ^^ g i x else g x y

def valid (g : Graph V) := (∀ x, g x x = false) ∧ (∀ x y, g x y = g y x)

def path (g : Graph V) : List (V × V) → Graph V
  | [] => g
  | (i,j)::w => path (turn g i j) w

def legal (g : Graph V) : List (V × V) → Prop
  | [] => True
  | (i,j)::w => g i j = true ∧ legal (turn g i j) w

/-- Endpoints are the complete permission tables. Equality is equivalent to
    equality of future legal languages, since one-letter words read all bits. -/
def keeps (g h : Graph V) :=
  ∀ u v, legal g u → legal h u → legal g v → legal h v →
    path h u = path h v → path g u = path g v

theorem domain (g h : Graph V) : legal g = legal h ↔ g = h := by
  refine ⟨fun e => ?_, fun e => by rw [e]⟩
  funext x y
  have t := congrFun e [(x,y)]
  rw [Bool.eq_iff_iff]
  simpa [legal] using t

variable {g h : Graph V} {i j k l : V}
theorem along (s : keeps g h) (x : g i j = true) (y : h i j = true) :
    keeps (turn g i j) (turn h i j) := by
  intro u v a b c d e
  exact s ((i,j)::u) ((i,j)::v) ⟨x,a⟩ ⟨y,b⟩ ⟨x,c⟩ ⟨y,d⟩ e

theorem unchanged (diag : ∀ x, g x x = false) :
    turn g i j = g ↔ ∀ k, k ≠ j → g i k = false := by
  constructor
  · intro e y hy
    have t := congrFun (congrFun e j) y
    simp [turn,Ne.symm hy] at t
    cases a : g i y <;> cases b : g j y <;> simp_all
  · intro e
    funext x y
    by_cases a : x=y
    · simp [turn,a,diag]
    by_cases b : x=j
    · subst x; simp [turn,a,e _ (Ne.symm a)]
    by_cases c : y=j
    · subst y; simp [turn,b,e _ b]
    simp [turn,a,b,c]

theorem twice (d : valid g) (ij : i ≠ j) : turn (turn g i j) i j = g := by
  funext x y
  by_cases a : x=y
  · simp [a,turn,d.1]
  by_cases b : x=j
  · subst x
    by_cases f : i=y
    · subst y; simp [turn,Ne.symm ij,d.1]
    · simp [turn,a,f,ij,Ne.symm a]
  by_cases c : y=j
  · subst y
    by_cases f : i=x
    · subst x; simp [turn,ij,d.1]
    · simp [turn,a,f,ij]
  simp [a,b,c,turn]

/-- Outside i,j,k, all remaining lights of row k can be processed
    on both graphs by exactly the same positive requests. -/
def todo (g h : Graph V) (i j k : V) (xs : List V) :=
  ∀ v, v ≠ i → v ≠ j → v ≠ k → h k v = true →
    v ∈ xs ∧ g k v = true ∧ g i v = h i v

theorem obstruction (ij : i ≠ j) (kj : k ≠ j) (ki : k ≠ i)
    (xs : List V) (g h : Graph V)
    (dg : ∀ x, g x x = false) (diag : ∀ x, h x x = false)
    (gki : g k i = true) (hki : h k i = true)
    (gik : g i k = true) (hik : h i k = true)
    (gj : g k j = true) (hj : h k j = false)
    (rest : todo g h i j k xs) : ¬ keeps g h := by
  induction xs generalizing g h with
  | nil =>
    intro keep
    have fix : turn h k i = h := by
      apply (unchanged diag).mpr
      intro v vi
      by_cases vj : v=j
      · rw [vj,hj]
      by_cases vk : v=k
      · rw [vk,diag]
      cases f : h k v
      · rfl
      · exact (List.not_mem_nil (rest v vi vj vk f).1).elim
    have e : turn g k i = g :=
      keep [(k,i)] [] ⟨gki,trivial⟩ ⟨hki,trivial⟩ trivial trivial fix
    have t := congrFun (congrFun e i) j
    simp [turn,ij,gj] at t
  | cons l xs ih =>
    by_cases work : l ≠ i ∧ l ≠ j ∧ l ≠ k ∧ h k l = true
    case neg =>
      apply ih g h dg diag gki hki gik hik gj hj
      intro v vi vj vk hv
      have r := rest v vi vj vk hv
      have vl : v ≠ l := by intro e; subst v; exact work ⟨vi,vj,vk,hv⟩
      exact ⟨(List.mem_cons.mp r.1).resolve_left vl,r.2⟩
    obtain ⟨li,lj,lk,hl⟩ := work
    obtain ⟨_,gl,same⟩ := rest l li lj lk hl
    have il := Ne.symm li
    have jl := Ne.symm lj
    have kl := Ne.symm lk
    have ik := Ne.symm ki
    -- Once i sees l, turn i on l to erase the k-l edge.
    have clear (a b : Graph V) (aki : a k i = true) (bki : b k i = true)
        (aik : a i k = true) (bik : b i k = true)
        (aj : a k j = true) (bj : b k j = false)
        (r : todo a b i j k (l::xs))
        (bl : b k l = true) (al' : a i l = true) (bl' : b i l = true) :
        ¬ keeps a b := by
      intro e
      refine ih (turn a i l) (turn b i l) (by simp [turn]) (by simp [turn]) ?_ ?_ ?_ ?_ ?_ ?_ ?_
        (along e al' bl')
      all_goals try simp [turn,ki,ik,kj,il,jl,kl,aki,bki,aik,bik,aj,bj]
      intro v vi vj vk hv
      by_cases vl : v=l
      · subst v; simp [turn,kl,bl,bik] at hv
      have z := r v vi vj vk (by simpa [turn,Ne.symm vk,kl,vl] using hv)
      exact ⟨(List.mem_cons.mp z.1).resolve_left vl,
        by simp [turn,kl,Ne.symm vk,vl,z.2.1],
        by simp [turn,il,Ne.symm vi,vl,z.2.2]⟩
    cases hli : h i l
    · intro e
      refine clear (turn g k l) (turn h k l) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
        (along e gl hl)
      all_goals try simp [turn,ki,ik,kj,il,jl,kl,gki,hki,gik,hik,gj,hj,hl,diag,same,hli]
      intro v vi vj vk hv
      by_cases vl : v=l
      · subst v
        simp [turn,kl,il,gl,same,hli,gki,hki]
        simp [dg]
      have z := rest v vi vj vk (by simpa [turn,Ne.symm vk,kl,vl] using hv)
      exact ⟨z.1,by simp [turn,kl,Ne.symm vk,vl,z.2.1],
        by simp [turn,il,Ne.symm vi,vl,z.2.2]⟩
    · exact clear g h gki hki gik hik gj hj rest hl (same.trans hli) hli

theorem dichotomy (all : List V) (fin : ∀ x, x ∈ all) (d : valid g)
    (live : g i j = true) :
    keeps g (turn g i j) ↔ turn g i j = g := by
  refine ⟨fun keep => (unchanged d.1).mpr ?_,fun e => by
    rw [e]; exact fun _ _ _ _ _ _ h => h⟩
  intro k kj
  cases e : g i k
  · rfl
  have ij : i ≠ j := by intro q; rw [q,d.1] at live; contradiction
  have ki : k ≠ i := by intro q; rw [q,d.1] at e; contradiction
  have ik := Ne.symm ki
  have f : g k i = true := (d.2 _ _).trans e
  let h := turn g i j
  have hd : ∀ x, h x x = false := by simp [h,turn]
  have hi : h i j = true := by simp [h,turn,ij,d.1,live]
  have hki : h k i = true := by simp [h,turn,kj,ij,ki,f]
  have hik : h i k = true := by simp [h,turn,kj,ij,ik,e]
  have gh : todo g h i j k all ∧ todo h g i j k all := by
    constructor <;> intro v vi vj vk vpos <;>
      simp [h,turn,kj,ij,Ne.symm vi,Ne.symm vk,vj,fin] at vpos ⊢ <;> exact vpos
  cases b : g k j
  · have rev := along keep live hi
    rw [twice d ij] at rev
    exact (obstruction ij kj ki all h g hd d.1 hki f hik e
      (by simp [h,turn,kj,b,e]) b gh.2 rev).elim
  · exact (obstruction ij kj ki all g h d.1 hd f hki e hik b
      (by simp [h,turn,kj,b,e]) gh.1 keep).elim

theorem leaf (all : List V) (fin : ∀ x, x ∈ all) (d : valid g)
    (live : g i j = true) :
    keeps g (turn g i j) ↔ ∀ k, k ≠ j → g i k = false :=
  (dichotomy all fin d live).trans (unchanged d.1)

#print axioms domain
#print axioms obstruction
#print axioms dichotomy
#print axioms leaf
end Guards
