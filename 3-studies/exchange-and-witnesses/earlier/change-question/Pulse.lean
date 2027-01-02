import Std

/-! Three readings and three fixed deterministic updates. The letters ab
mean the change in reading b under update A. No reversibility, commutation,
or surjectivity hypothesis is needed. -/
namespace ChangeQuestion.Pulse
set_option autoImplicit false

abbrev Bits := Bool × Bool × Bool
abbrev Code := Bool × Bool
def plus (s t : Bits) : Bits := (xor s.1 t.1,xor s.2.1 t.2.1,xor s.2.2 t.2.2)
def tag (s : Bits) : Code := (xor s.1 s.2.1,xor s.1 s.2.2)
def parity (s : Bits) := xor (xor s.1 s.2.1) s.2.2

structure System (P : Type) where
  a : P → Bool
  b : P → Bool
  c : P → Bool
  A : P → P
  B : P → P
  C : P → P
  ab : Bool
  ac : Bool
  ba : Bool
  bc : Bool
  ca : Bool
  cb : Bool

variable {P : Type} (s : System P)

def row (p : P) : Bits := (s.a p,s.b p,s.c p)
def code (p : P) := tag (row s p)
def Injective := ∀ p q, code s p = code s q → p = q
def Onto := ∀ z : Code, ∃ p, code s p = z

def Rules :=
  (∀ p, row s (s.A p) = plus (row s p) (false,s.ab,s.ac)) ∧
  (∀ p, row s (s.B p) = plus (row s p) (s.ba,false,s.bc)) ∧
  (∀ p, row s (s.C p) = plus (row s p) (s.ca,s.cb,false))

def Receive := (s.ba || s.ca) ∧ (s.ab || s.cb) ∧ (s.ac || s.bc)
def Send := (s.ab || s.ac) ∧ (s.ba || s.bc) ∧ (s.ca || s.cb)
def AllSix := s.ab ∧ s.ac ∧ s.ba ∧ s.bc ∧ s.ca ∧ s.cb

private def Moves (d : Bits) := ∀ p, ∃ q, row s q = plus (row s p) d

private theorem compose {u v : Bits} (h : Moves s u) (k : Moves s v) :
    Moves s (plus u v) := by
  intro p
  obtain ⟨r,e⟩ := h p
  obtain ⟨q,f⟩ := k r
  exact ⟨q,by rw [f,e]; simp only [plus,Bool.xor_assoc]⟩

private theorem no_complement [Nonempty P] (inj : Injective s) {u : Bits}
    (h : Moves s u) : u ≠ (true,true,true) := by
  rintro rfl
  obtain ⟨p⟩ := (inferInstance : Nonempty P)
  obtain ⟨q,e⟩ := h p
  have fact (x : Bits) : tag (plus x (true,true,true)) = tag x ∧
      x ≠ plus x (true,true,true) := by
    rcases x with ⟨_|_,_|_,_|_⟩ <;> decide
  have eq := inj q p (by rw [code,code,e,(fact _).1])
  subst q
  exact (fact _).2 e

/-- The finite check is only over the six proposed update bits. -/
private theorem columns (ab ac ba bc ca cb : Bool)
    (r : (ba || ca) ∧ (ab || cb) ∧ (ac || bc))
    (x : plus (false,ab,ac) (ba,false,bc) ≠ (true,true,true))
    (y : plus (false,ab,ac) (ca,cb,false) ≠ (true,true,true))
    (z : plus (ba,false,bc) (ca,cb,false) ≠ (true,true,true))
    (t : plus (plus (false,ab,ac) (ba,false,bc)) (ca,cb,false) ≠ (true,true,true)) :
    ab = ac ∧ ba = bc ∧ ca = cb := by
  revert ab ac ba bc ca cb
  decide +kernel

private theorem moves (h : Rules s) :
    Moves s (false,s.ab,s.ac) ∧ Moves s (s.ba,false,s.bc) ∧ Moves s (s.ca,s.cb,false) :=
  ⟨fun p => ⟨s.A p,h.1 p⟩,fun p => ⟨s.B p,h.2.1 p⟩,fun p => ⟨s.C p,h.2.2 p⟩⟩

theorem both_or_neither [Nonempty P] (inj : Injective s) (h : Rules s) (r : Receive s) :
    s.ab = s.ac ∧ s.ba = s.bc ∧ s.ca = s.cb := by
  obtain ⟨a,b,c⟩ := moves s h
  exact columns _ _ _ _ _ _ r (no_complement s inj (compose s a b))
    (no_complement s inj (compose s a c)) (no_complement s inj (compose s b c))
    (no_complement s inj (compose s (compose s a b) c))

theorem all_six [Nonempty P] (inj : Injective s) (h : Rules s) (r : Receive s)
    (k : Send s) : AllSix s := by
  obtain ⟨x,y,z⟩ := both_or_neither s inj h r
  simp [Send,x,y,z] at k
  simp [AllSix,x,y,z,k]

/-- Receive alone suffices. If one update is idle, the other two compose
to the missing even flip. -/
private theorem even_moves [Nonempty P] (inj : Injective s) (h : Rules s) (r : Receive s) :
    Moves s (false,true,true) ∧ Moves s (true,false,true) ∧ Moves s (true,true,false) := by
  obtain ⟨x,y,z⟩ := both_or_neither s inj h r
  obtain ⟨a,b,c⟩ := moves s h
  simp only [Receive,x,y,z] at r a b c
  cases ha : s.ac <;> cases hb : s.bc <;> cases hc : s.cb <;>
    simp [ha,hb,hc] at r a b c
  · exact ⟨compose s b c,b,c⟩
  · exact ⟨a,compose s a c,c⟩
  · exact ⟨a,b,compose s a b⟩
  · exact ⟨a,b,c⟩

private theorem four_codes (x : Bits) (z : Code) :
    tag x = z ∨ tag (plus x (false,true,true)) = z ∨
    tag (plus x (true,false,true)) = z ∨ tag (plus x (true,true,false)) = z := by
  rcases x with ⟨_|_,_|_,_|_⟩ <;> rcases z with ⟨_|_,_|_⟩ <;> decide

theorem coverage [Nonempty P] (inj : Injective s) (h : Rules s) (r : Receive s)
    (p : P) (z : Code) : ∃ q, code s q = z ∧ parity (row s q) = parity (row s p) := by
  obtain ⟨a,b,c⟩ := even_moves s inj h r
  have par (x : Bits) :
      parity (plus x (false,true,true)) = parity x ∧
      parity (plus x (true,false,true)) = parity x ∧
      parity (plus x (true,true,false)) = parity x := by
    rcases x with ⟨_|_,_|_,_|_⟩ <;> decide
  rcases four_codes (row s p) z with e|e|e|e
  · exact ⟨p,e,rfl⟩
  · obtain ⟨q,f⟩ := a p
    exact ⟨q,by rw [code,f,e],by rw [f,(par _).1]⟩
  · obtain ⟨q,f⟩ := b p
    exact ⟨q,by rw [code,f,e],by rw [f,(par _).2.1]⟩
  · obtain ⟨q,f⟩ := c p
    exact ⟨q,by rw [code,f,e],by rw [f,(par _).2.2]⟩

theorem forced [Nonempty P] (inj : Injective s) (h : Rules s) (r : Receive s) :
    Onto s ∧ ∃ k : Bool, ∀ p, xor (xor (s.a p) (s.b p)) (s.c p) = k := by
  obtain ⟨p⟩ := (inferInstance : Nonempty P)
  constructor
  · intro z
    obtain ⟨q,e,_⟩ := coverage s inj h r p z
    exact ⟨q,e⟩
  · refine ⟨parity (row s p),fun q => ?_⟩
    obtain ⟨t,e,k⟩ := coverage s inj h r p (code s q)
    rw [inj t q e] at k
    exact k

end ChangeQuestion.Pulse
#print axioms ChangeQuestion.Pulse.both_or_neither
#print axioms ChangeQuestion.Pulse.all_six
#print axioms ChangeQuestion.Pulse.coverage
#print axioms ChangeQuestion.Pulse.forced
