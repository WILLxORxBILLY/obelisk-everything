import Block
import Local
namespace Block
open Orbit
set_option autoImplicit false
variable {I V : Type} [Add V] [Zero V] {f : Form V} {e y : I → V}

def Live (f : Form V) (e : I → V) := ∀ i, ∃ k, f.B (e i) (e k) = true

/-- Orient any disagreement. The moving operand can be prepared with
at most two turns, with the same letters used on both lists. -/
theorem orient (live : Live f e) (diff : ¬ Local.Match f e y) :
    ∃ (i k : I) (w : List I), f.B (run f e w (e i)) (e k) = true ∧
      f.B (run f y w (y i)) (y k) = false := by
  by_cases pos : ∃ i j, f.B (e i) (e j) = true ∧ f.B (y i) (y j) = false
  · obtain ⟨i,j,h⟩ := pos
    exact ⟨i,j,[],h⟩
  have ex : ∃ i j, f.B (e i) (e j) = false ∧ f.B (y i) (y j) = true := by
    apply Classical.byContradiction
    intro bad
    apply diff
    intro i j
    cases p : f.B (e i) (e j) <;> cases r : f.B (y i) (y j)
    · rfl
    · exact False.elim (bad ⟨i,j,p,r⟩)
    · exact False.elim (pos ⟨i,j,p,r⟩)
    · rfl
  obtain ⟨i,j,p,r⟩ := ex
  obtain ⟨k,u⟩ := live i
  have v : f.B (y i) (y k) = true :=
    by cases n : f.B (y i) (y k) with
       | false => exact False.elim (pos ⟨i,k,u,n⟩)
       | true => rfl
  cases z : f.B (y j) (y k) with
  | true => exact ⟨i,k,[j],by simp [run,turn,p,u], by simp [run,turn,r,f.linear,z,v]⟩
  | false =>
    refine ⟨i,k,[j,i],by simp [run,turn,p,f.diag,u],?_⟩
    simp [run,turn,r,f.linear,f.diag,f.sym (y j) (y i),z,v]

def prepared (i : I) (w : List I) := w.reverse ++ [i] ++ w

theorem action (f : Form V) (e : I → V) (i : I) (w : List I) (v : V) :
    run f e (prepared i w) v = turn f (run f e w (e i)) v := by
  have add (s : List I) (a b : V) : run f e s (a+b) = run f e s a + run f e s b := by
    induction s generalizing a b with
    | nil => rfl
    | cons j s ih => rw [run,run,run,additive,ih]
  have inv : run f e w (run f e w.reverse v) = v := by
    simpa using undo f e w.reverse v
  have m := word_pair f e w (run f e w.reverse v) (e i)
  rw [inv] at m
  rw [prepared,append,append,run,run,turn,turn,m]
  split
  · rw [add,inv]
  · exact inv

def cycle (f : Form V) (a b v : V) :=
  turn f b (turn f a (turn f b (turn f a v)))

theorem off {a b : V} (h : f.B a b = false) (v : V) : cycle f a b v = v := by
  have eq : turn f b (turn f a v) = turn f a (turn f b v) := by
    have k := conjugate f a b (turn f a v)
    rw [involution,show turn f a b = b by simp [turn,f.sym b,h]] at k
    exact k
  rw [cycle,eq,involution,involution]

theorem on {a b : V} (h : f.B a b = true) : cycle f a b b = b+a := by
  have z : turn f a b = b+a := by simp [turn,f.sym b a,h]
  have u : turn f b (b+a) = a := by simp [turn,f.linear,f.diag,h,f.comm b a,cancel f]
  rw [cycle,z,u,show turn f a a = a by simp [turn,f.diag]]
  simp [turn,h,f.comm a b]

theorem switch (live : Live f e) (diff : ¬ Local.Match f e y) :
    ∃ (q : List I) (a b : V), S f e a ∧ S f e b ∧
      (∀ t, run f y q t = t) ∧ run f e q b = b+a ∧
      ∀ v, run f e q v = v ∨ run f e q v = v+a ∨
        run f e q v = v+b ∨ run f e q v = v+(a+b) := by
  obtain ⟨i,k,w,h,z⟩ := orient live diff
  let pair := prepared i w ++ [k]
  have act (s : I → V) (v) : run f s pair v = turn f (s k) (turn f (run f s w (s i)) v) := by
    unfold pair;rw [append,action]; rfl
  refine ⟨pair++pair,_,e k,stable w (.start i),.start k,?_,?_,?_⟩
  · intro t
    rw [append,act,act]
    exact off z t
  · rw [append,act,act];exact on h
  · intro v
    rw [append,act,act]
    generalize run f e w (e i) = a
    generalize e k = b
    unfold turn
    repeat' split
    all_goals
      simp [← f.assoc,cancel f,show ∀ u : V, u+b+a=u+a+b by
        intro u;rw [f.assoc,f.comm b a,← f.assoc]]

#print axioms orient
#print axioms action
#print axioms off
#print axioms on
#print axioms switch
end Block
