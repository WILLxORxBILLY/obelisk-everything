import Access
namespace Directions
set_option maxHeartbeats 3000000

variable {V I : Type} (s : Space V) (r : V)
def switchAt (x : V) (a : Bool) : V := if a then s.add x r else x
def moving (x : V) := s.Q x = true ∧ s.B x r = true

theorem stays (a : Bool) (hr : s.Q r = true) {x : V} (h : moving s r x) :
    moving s r (switchAt s r x a) := by
  cases a
  · exact h
  · simp [moving,switchAt,s.pol,s.bil,s.alt,h.1,h.2,hr]

theorem cross_rule {x y : V} (u : moving s r x) (v : moving s r y) (a b : Bool) :
    s.B (switchAt s r x a) (switchAt s r y b) = (s.B x y ^^ a ^^ b) := by
  cases a <;> cases b <;>
    simp [switchAt,s.bil,bilR,s.alt,u.2,v.2,s.sym r y]

theorem differential {x y : V} (u : moving s r x) (v : moving s r y) (a b : Bool) :
    s.B (switchAt s r x a) (switchAt s r y b) ≠ s.B x y ↔ a ≠ b := by
  rw [cross_rule s r u v]
  cases a <;> cases b <;> cases s.B x y <;> decide

def along (c a : Bool) := !(c ^^ a)

theorem unique_positive {x y : V} (u : moving s r x) (v : moving s r y) (a b : Bool) :
    s.B (switchAt s r x a) (switchAt s r y b) = true ↔ b = along (s.B x y) a := by
  rw [cross_rule s r u v]
  cases a <;> cases b <;> cases s.B x y <;> decide

def tr (x y z : V) := s.B x y ^^ s.B y z ^^ s.B z x
theorem triangle {x y z : V} (u : moving s r x) (v : moving s r y)
    (w : moving s r z) (a b c : Bool) :
    tr s (switchAt s r x a) (switchAt s r y b) (switchAt s r z c) = tr s x y z := by
  unfold tr
  rw [cross_rule s r u v,cross_rule s r v w,cross_rule s r w u]
  exact (by decide : ∀ l m n i j k : Bool,
    ((l ^^ i ^^ j) ^^ (m ^^ j ^^ k) ^^ (n ^^ k ^^ i)) = (l ^^ m ^^ n)) _ _ _ _ _ _

theorem triangle_sum (x y z : V) :
    tr s x y z = s.B (s.add x y) (s.add y z) := by
  rw [s.bil,bilR,bilR,s.alt,s.sym x z]
  unfold tr
  cases s.B x y <;> cases s.B y z <;> cases s.B z x <;> rfl

def loopBit (x y z : V) (a : Bool) :=
  along (s.B z x) (along (s.B y z) (along (s.B x y) a))
theorem return_law (x y z : V) (a : Bool) :
    loopBit s x y z a = (a ^^ !(tr s x y z)) := by
  unfold loopBit tr
  cases s.B x y <;> cases s.B y z <;> cases s.B z x <;> cases a <;> rfl

def netRead (x : I → V) (a : I → Bool) : I → I → Bool :=
  fun i j => s.B (switchAt s r (x i) (a i)) (switchAt s r (x j) (a j))

theorem all_fibres (x : I → V) (h : ∀ i, moving s r (x i)) (a b : I → Bool) (o : I) :
    netRead s r x a = netRead s r x b ↔
      ∀ i, (a i ^^ a o) = (b i ^^ b o) := by
  have c : ∀ p i j u v : Bool, (p ^^ i ^^ j) = (p ^^ u ^^ v) ↔
      (i ^^ j) = (u ^^ v) := by decide
  constructor
  · intro e i
    have z := congrFun (congrFun e i) o
    unfold netRead at z
    rwa [cross_rule s r (h i) (h o),cross_rule s r (h i) (h o),c] at z
  · intro e
    funext i j
    unfold netRead
    rw [cross_rule s r (h i) (h j),cross_rule s r (h i) (h j),c]
    have t : ∀ i j u v a b : Bool, (i ^^ a) = (u ^^ b) → (j ^^ a) = (v ^^ b) →
        (i ^^ j) = (u ^^ v) := by decide
    exact t _ _ _ _ _ _ (e i) (e j)

theorem relative_only (x : I → V) (h : ∀ i, moving s r (x i)) (o : I) :
    Recover (netRead s r x) (fun a i => a i ^^ a o) ∧
    ¬ Recover (netRead s r x) id ∧
    Recover (fun a => (netRead s r x a,a o)) id := by
  simp only [fibre]
  refine ⟨fun a b e => funext ((all_fibres s r x h a b o).mp e),?_,?_⟩
  · intro d
    have e := d (fun _ => false) (fun _ => true)
      ((all_fibres s r x h _ _ o).mpr (fun _ => rfl))
    exact Bool.false_ne_true (congrFun e o)
  · intro a b e
    have c := (all_fibres s r x h a b o).mp (congrArg Prod.fst e)
    have w : a o = b o := congrArg Prod.snd e
    funext i
    have z := c i
    rwa [w,Bool.xor_left_inj] at z

abbrev ts := make tenQ
theorem ten_loops :
    ts.Q 168 = true ∧ moving ts 168 1 ∧ moving ts 168 21 ∧
    moving ts 168 35 ∧ moving ts 168 31 ∧
    (∀ a, loopBit ts 1 21 35 a = !a) ∧ (∀ a, loopBit ts 1 21 31 a = a) := by
  unfold moving
  decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms stays
#print axioms cross_rule
#print axioms differential
#print axioms unique_positive
#print axioms triangle
#print axioms triangle_sum
#print axioms return_law
#print axioms all_fibres
#print axioms relative_only
#print axioms ten_loops
end Directions
