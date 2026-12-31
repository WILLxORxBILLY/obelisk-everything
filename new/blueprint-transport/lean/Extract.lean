import Words
namespace Blueprint19
set_option autoImplicit false
variable {r : Nat} {B : Pairing r}

theorem Form.commuting (F : Form B) (a b x : W r) (h : B a b = false) :
    turn B a (turn B b x) = turn B b (turn B a x) := by
  cases i : B a x <;> cases j : B b x <;>
    simp [turn,F.linear,i,j,F.sym b a,h,BitVec.xor_assoc,BitVec.xor_comm a b]

def clearPair (B : Pairing r) (a b x : W r) :=
  turn B a x ^^^ turn B b x ^^^ turn B (a ^^^ b) x

theorem orthogonal (F : Form B) (a b x : W r) (h : B a b = true) :
    B a (clearPair B a b x) = false ∧ B b (clearPair B a b x) = false := by
  have t : B b a = true := by rw [F.sym,h]
  cases i : B a x <;> cases j : B b x <;>
    simp [clearPair,turn,F.left,F.linear,F.alt,h,t,i,j]

theorem unchanged (F : Form B) (a b x u : W r) (p : B u a = false) (q : B u b = false) :
    B u (clearPair B a b x) = B u x := by
  cases i : B a x <;> cases j : B b x <;>
    simp [clearPair,turn,F.left,F.linear,p,q,i,j]

def project (x : W 10) := clearPair B10 256 512 (clearPair B10 64 128 x)

theorem extract (x : W 10) : project x = embed (low x) := by
  unfold project clearPair turn B10 B4 B6 dot6 dot4 mul6 mul4 embed low high
  bv_decide

theorem serial (x : W 6) :
    project (run B10 five (embed x)) = embed (D6 x) ∧
    run B10 five.reverse (run B10 five (embed x)) = embed x := by
  rw [form10.undo,five_ok,extract,(graphParts x).2.1]
  exact ⟨rfl,rfl⟩

theorem unprojectable (w : List (W 10)) (h : ∀ x, run B10 w x = project x) : False := by
  have eq : run B10 w 0 = run B10 w 64 := by rw [h,h,extract,extract]; rfl
  have h' := congrArg (run B10 w.reverse) eq
  rw [form10.undo,form10.undo] at h'
  revert h'
  decide

def cliqueClear (x : W 10) :=
  turn B10 64 x ^^^ turn B10 128 x ^^^ turn B10 448 x ^^^
  turn B10 704 x ^^^ turn B10 960 x

theorem clique : ([64,128,448,704,960] : List (W 10)).Pairwise
    (fun a b => B10 a b = true) := by decide +kernel

theorem fiveBranches (x : W 10) : cliqueClear x = embed (low x) := by
  unfold cliqueClear turn B10 B4 B6 dot6 dot4 mul6 mul4 embed low high
  bv_decide

#print axioms clique
#print axioms fiveBranches
#print axioms Form.commuting
#print axioms orthogonal
#print axioms unchanged
#print axioms extract
#print axioms serial
#print axioms unprojectable
end Blueprint19
