import Origin
open Origin

namespace Moving
variable {V : Type} (M : Rows V)
def cross (q : V × V) : V × V := (turn M q.1 q.2, q.1)
def iter (q : V × V) : Nat → V × V
  | 0 => q
  | n+1 => cross M (iter q n)
def moves (q w : V × V) := (∃ n, iter M q n = w) ∧ cross M w ≠ w
def counts (q : V × V) (n : Nat) :=
  ∃ l : List (V × V), l.Nodup ∧ l.length = n ∧ ∀ w, w ∈ l ↔ moves M q w

theorem cycle {q : V × V} {l : List (V × V)}
    (start : q ∈ l)
    (closed : ∀ w ∈ l, cross M w ∈ l)
    (all : ∀ w ∈ l, moves M q w) (nd : l.Nodup) :
    counts M q l.length := by
  have inL (n : Nat) : iter M q n ∈ l := by
    induction n with
    | zero => exact start
    | succ n ih => exact closed _ ih
  refine ⟨l, nd, rfl, fun w => ⟨all w, ?_⟩⟩
  rintro ⟨⟨n,rfl⟩,_⟩
  exact inL n

theorem fixed (a : V) : counts M (a,a) 0 := by
  have f : cross M (a,a) = (a,a) := by simp [cross,turn,M.alt]
  have s (n : Nat) : iter M (a,a) n = (a,a) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [iter,ih,f]
  refine ⟨[], by simp, rfl, fun w => ⟨by simp, ?_⟩⟩
  rintro ⟨⟨n,rfl⟩,ne⟩
  rw [s] at ne
  exact False.elim (ne f)

theorem silent (a b : V) (ab : a ≠ b) (no : M.B a b = false) :
    counts M (a,b) 2 := by
  have f : cross M (a,b) = (b,a) := by simp [cross,turn,M.sym b a,no]
  have g : cross M (b,a) = (a,b) := by simp [cross,turn,no]
  apply cycle M (l := [(a,b),(b,a)]) (by simp)
  · intro w h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl <;> simp [f,g]
  · intro w h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl
    · exact ⟨⟨0,rfl⟩, by simp [f,Ne.symm ab]⟩
    · exact ⟨⟨1,f⟩, by simp [g,ab]⟩
  · simp [ab]

theorem positive (a b : V) (yes : M.B a b = true) : counts M (a,b) 3 := by
  let c := M.add b a
  have ac : M.B a c = true := by simp [c,right,M.alt,yes]
  have cb : M.B c b = true := by simp [c,M.lin,M.alt,yes]
  have diff (x y : V) (h : M.B x y = true) : x ≠ y := by
    intro eq
    rw [eq,M.alt] at h
    contradiction
  have ab := diff _ _ yes
  have ca := Ne.symm (diff _ _ ac)
  have bc := Ne.symm (diff _ _ cb)
  have f : cross M (a,b) = (c,a) := by simp [cross,turn,M.sym b a,yes,c]
  have g : cross M (c,a) = (b,c) := by
    simp [cross,turn,ac]
    apply M.sep
    intro w
    simp [M.lin,c]
    cases M.B a w <;> cases M.B b w <;> decide
  have j : cross M (b,c) = (a,b) := by
    simp [cross,turn,cb]
    apply M.sep
    intro w
    simp [M.lin,c]
    cases M.B a w <;> cases M.B b w <;> decide
  apply cycle M (l := [(a,b),(c,a),(b,c)]) (by simp)
  · intro w h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl|rfl <;> simp [f,g,j]
  · intro w h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl|rfl
    · exact ⟨⟨0,rfl⟩, by simp [f,ca]⟩
    · exact ⟨⟨1,f⟩, by simp [g,bc]⟩
    · exact ⟨⟨2,by simp [iter,f,g]⟩, by simp [j,ab]⟩
  · simp [ab,Ne.symm ca,Ne.symm bc]
#print axioms fixed
#print axioms silent
#print axioms positive
end Moving
