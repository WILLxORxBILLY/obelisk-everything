import Std
namespace Obelisk

structure Frame (V : Type) where
  add : V → V → V
  pair : V → V → Bool
  comm : ∀ a b, add a b = add b a
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  sym : ∀ a b, pair a b = pair b a
  left : ∀ a b c, pair (add a b) c = xor (pair a c) (pair b c)
  right : ∀ a b c, pair a (add b c) = xor (pair a b) (pair a c)

variable {V : Type} (F : Frame V)
def T (a v : V) : V := if F.pair a v then F.add a v else v

theorem move (a v x : V) : F.pair x (T F a v) = F.pair (T F a x) v := by
  unfold T
  cases h : F.pair a v <;> cases k : F.pair a x <;>
    simp [h,k,F.left,F.right,F.sym x a]

theorem sameCase (a b v : V) (ab : F.pair a b = true) :
    F.pair a (T F b v) = F.pair (F.add a b) v := by
  rw [move, T, F.sym b a, ab, F.comm b a]
  rfl

-- A difference separating the child always separates one parent.
theorem oldPair (a b u v : V)
    (hu : F.pair a u = F.pair a v) (hv : F.pair b u = F.pair b v) :
    F.pair (F.add a b) u = F.pair (F.add a b) v := by
  rw [F.left, F.left, hu,hv]

-- Finite local comparison/turn protocols with arbitrary conditional branching.
inductive Local (V : Type)
  | halt (bit : Bool)
  | read (s : V) (yes no : Local V)
  | act (s : V) (next : Local V)

def safe (d : V) : Local V → Prop
  | .halt _ => True
  | .read s p q => F.pair s d = false ∧ safe d p ∧ safe d q
  | .act s p => F.pair s d = false ∧ safe d p

def exec (v : V) : Local V → Bool
  | .halt a => a
  | .read s p q => if F.pair s v then exec v p else exec v q
  | .act s p => exec (T F s v) p

theorem localBlind (d : V) (p : Local V) (ok : safe F d p) (v : V) :
    exec F (F.add v d) p = exec F v p := by
  induction p generalizing v with
  | halt => rfl
  | read s p q ih jh =>
    simp only [safe] at ok
    simp [exec,F.right,ok.1,ih ok.2.1,jh ok.2.2]
  | act s p ih =>
    simp only [safe] at ok
    have ht : T F s (F.add v d) = F.add (T F s v) d := by
      cases h : F.pair s v <;> simp [T,F.right,h,ok.1,F.assoc]
    rw [exec,ht,exec,ih ok.2]

inductive Tree (V : Type)
  | leaf (v : V)
  | node (a b : Tree V)

def value : Tree V → V
  | .leaf v => v
  | .node a b => F.add (value a) (value b)

def leaves : Tree V → List V
  | .leaf v => [v]
  | .node a b => leaves a ++ leaves b

def positive : Tree V → Prop
  | .leaf _ => True
  | .node a b => positive a ∧ positive b ∧ F.pair (value F a) (value F b) = true

def build (u : V) (w : List V) := w.foldl (fun x y => T F y x) u
def travel (w : List V) (v : V) := w.foldl (fun x y => T F y x) v

theorem cat (s : V) (u v : List V) :
    build F s (u ++ v) = build F (build F s u) v := by
  simp [build]

theorem transpose (w : List V) (v x : V) :
    F.pair x (travel F w.reverse v) = F.pair (build F x w) v := by
  induction w generalizing x with
  | nil => rfl
  | cons a l ih =>
    rw [List.reverse_cons]
    have e : travel F (l.reverse ++ [a]) v = T F a (travel F l.reverse v) := by simp [travel]
    rw [e,move,ih]
    rfl

theorem appendHot (t : Tree V) (ok : positive F t) (s : V)
    (h : F.pair s (value F t) = true) :
    ∃ w : List V, w.Perm (leaves t) ∧ build F s w = F.add s (value F t) := by
  induction t generalizing s with
  | leaf a =>
    change F.pair s a = true at h
    refine ⟨[a],List.Perm.refl _,?_⟩
    simp [build,T,value,F.sym a s,h,F.comm a s]
  | node a b ih jh =>
    simp only [positive] at ok
    simp only [value,F.right] at h
    cases ha : F.pair s (value F a) with
    | true =>
      have hb : F.pair s (value F b) = false := by
        cases e : F.pair s (value F b) <;> simp_all only [Bool.true_eq_false, Bool.xor_true, Bool.not_true]
      obtain ⟨u,pu,eu⟩ := ih ok.1 s ha
      have m : F.pair (F.add s (value F a)) (value F b) = true := by rw [F.left,hb,ok.2.2]; rfl
      obtain ⟨v,pv,ev⟩ := jh ok.2.1 _ m
      refine ⟨u++v,pu.append pv,?_⟩
      rw [cat,eu,ev,F.assoc,value]
    | false =>
      have hb : F.pair s (value F b) = true := by simpa [ha] using h
      obtain ⟨v,pv,ev⟩ := jh ok.2.1 s hb
      have m : F.pair (F.add s (value F b)) (value F a) = true := by
        rw [F.left,ha,F.sym (value F b),ok.2.2]; rfl
      obtain ⟨u,pu,eu⟩ := ih ok.1 _ m
      refine ⟨v++u,(pv.append pu).trans List.perm_append_comm,?_⟩
      rw [cat,ev,eu,F.assoc,value,F.comm (value F b) (value F a)]

theorem compile (t : Tree V) (ok : positive F t) (x : V) (hx : x ∈ leaves t) :
    ∃ w : List V, (x::w).Perm (leaves t) ∧ build F x w = value F t := by
  induction t with
  | leaf a =>
    simp [leaves] at hx
    subst x
    exact ⟨[],List.Perm.refl _,rfl⟩
  | node a b ih jh =>
    simp only [positive] at ok
    simp only [leaves, List.mem_append] at hx
    rcases hx with ha | hb
    · obtain ⟨u,pu,eu⟩ := ih ok.1 ha
      obtain ⟨v,pv,ev⟩ := appendHot F b ok.2.1 _ ok.2.2
      refine ⟨u++v,pu.append pv,?_⟩
      rw [cat,eu,ev,value]
    · obtain ⟨v,pv,ev⟩ := jh ok.2.1 hb
      have hh : F.pair (value F b) (value F a) = true := by rw [F.sym,ok.2.2]
      obtain ⟨u,pu,eu⟩ := appendHot F a ok.1 _ hh
      refine ⟨v++u,(pv.append pu).trans List.perm_append_comm,?_⟩
      rw [cat,ev,eu,value,F.comm]

theorem oneRead (t : Tree V) (ok : positive F t) (x : V) (hx : x ∈ leaves t) :
    ∃ w : List V, (x::w).Perm (leaves t) ∧
      ∀ v, F.pair x (travel F w.reverse v) = F.pair (value F t) v := by
  obtain ⟨w,p,e⟩ := compile F t ok x hx
  exact ⟨w,p,fun v => by rw [transpose,e]⟩

-- The acts themselves can be the carriers. No independent seed is required.
theorem diagonal (a b : V) (h : F.pair a b = true) (silent : ∀ x, F.pair x x = false) :
    T F b a = F.add a b ∧ T F a b = F.add a b ∧
    T F b a ≠ a ∧ T F a b ≠ b := by
  have e : T F b a = F.add a b := by simp [T,F.sym b a,h,F.comm b a]
  have f : T F a b = F.add a b := by simp [T,h]
  refine ⟨e,f,?_,?_⟩
  · intro eq
    have c := congrArg (F.pair a) (e.symm.trans eq)
    simp [F.right,h,silent] at c
  · intro eq
    have c := congrArg (fun x => F.pair x b) (f.symm.trans eq)
    simp [F.left,h,silent] at c

theorem transport (a b u v : V) (h : F.pair a b = true) (e : T F b u = v)
    (cancel : ∀ x y, F.add x (F.add x y) = y) (silent : ∀ x, F.pair x x = false) :
    F.pair (F.add a b) v = F.pair a u := by
  rw [← e,move]
  have h' : F.pair b (F.add a b) = true := by
    rw [F.right,F.sym b a,h,silent]
    rfl
  have f : T F b (F.add a b) = a := by
    rw [T,h',if_pos rfl,F.comm a b,cancel]
  rw [f]

theorem activeParity (a b v : V) (silent : ∀ x, F.pair x x = false) :
    F.pair (F.add a b) v = xor (F.pair a (T F a v)) (F.pair b (T F b v)) := by
  rw [F.left,move F a,move F b]
  simp [T,silent]

#print axioms diagonal
#print axioms transport
#print axioms activeParity
#print axioms sameCase
#print axioms oldPair
#print axioms localBlind
#print axioms oneRead
end Obelisk
