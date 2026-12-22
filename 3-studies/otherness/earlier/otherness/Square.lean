/-! Rows and columns of the complete 3 by 3 incidence table. No imports.
The entries of a cut are the inequalities of two lists of binary labels.
Each entry is recovered from the row parity, column parity and total parity.
If entries are unrestricted, precisely four additional bits suffice and
are necessary in each attained parity class, by a bijection. -/
namespace Otherness.Nine

structure Row where
  a : Bool
  b : Bool
  c : Bool
  deriving DecidableEq

structure Grid where
  a : Row
  b : Row
  c : Row
  deriving DecidableEq

def parity (u : Row) := xor (xor u.a u.b) u.c
def add (u v : Row) : Row := ⟨xor u.a v.a, xor u.b v.b, xor u.c v.c⟩
def const (x : Bool) : Row := ⟨x,x,x⟩
def rows (g : Grid) : Row := ⟨parity g.a, parity g.b, parity g.c⟩
def cols (g : Grid) := add (add g.a g.b) g.c
def record (g : Grid) := (rows g, cols g)
def cut (u v : Row) : Grid :=
  ⟨add (const u.a) v, add (const u.b) v, add (const u.c) v⟩
def readBack (r : Row × Row) : Grid :=
  cut r.1 (add r.2 (const (parity r.1)))

theorem recovered (u v : Row) : readBack (record (cut u v)) = cut u v := by
  obtain ⟨p,q,r⟩ := u
  obtain ⟨x,y,z⟩ := v
  decide +revert

theorem no_hidden_cut {u v w z : Row} (h : record (cut u v) = record (cut w z)) :
    cut u v = cut w z := by
  have t := congrArg readBack h
  rw [recovered, recovered] at t
  exact t

abbrev Block := Bool × Bool × Bool × Bool
def block (g : Grid) : Block := (g.a.a,g.a.b,g.b.a,g.b.b)
def fill (x y r : Bool) : Row := ⟨x, y, xor (xor x y) r⟩
def complete (s : Row × Row) (b : Block) : Grid :=
  let a := fill b.1 b.2.1 s.1.a
  let d := fill b.2.2.1 b.2.2.2 s.1.b
  ⟨a, d, add (add a d) s.2⟩

theorem block_complete (s : Row × Row) (b : Block) : block (complete s b) = b := rfl

theorem complete_block (g : Grid) : complete (record g) (block g) = g := by
  obtain ⟨⟨a,b,c⟩,⟨d,e,f⟩,⟨i,j,k⟩⟩ := g
  set_option maxRecDepth 4000 in
    set_option maxHeartbeats 1000000 in
      decide +revert

theorem record_complete (s : Row × Row) (h : parity s.1 = parity s.2) (b : Block) :
    record (complete s b) = s := by
  obtain ⟨⟨a,b1,c⟩,⟨d,e,f⟩⟩ := s
  obtain ⟨i,j,k,l⟩ := b
  set_option maxRecDepth 4000 in
    set_option maxHeartbeats 1400000 in
      decide +revert

theorem compatible (g : Grid) : parity (record g).1 = parity (record g).2 := by
  obtain ⟨⟨a,b,c⟩,⟨d,e,f⟩,⟨i,j,k⟩⟩ := g
  set_option maxRecDepth 4000 in
    set_option maxHeartbeats 1000000 in
      decide +revert

theorem sixteen (g : Grid) (b : Block) :
    ∃ h, (record h = record g ∧ block h = b) ∧
      ∀ k, (record k = record g ∧ block k = b) → k = h := by
  refine ⟨complete (record g) b, ⟨record_complete _ (compatible g) b, rfl⟩, ?_⟩
  rintro k ⟨hk,hb⟩
  rw [← hk, ← hb, complete_block]

end Otherness.Nine
#print axioms Otherness.Nine.recovered
#print axioms Otherness.Nine.no_hidden_cut
#print axioms Otherness.Nine.block_complete
#print axioms Otherness.Nine.complete_block
#print axioms Otherness.Nine.record_complete
#print axioms Otherness.Nine.compatible
#print axioms Otherness.Nine.sixteen
