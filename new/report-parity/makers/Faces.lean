import Oriented

/-!
One signed coordinate per edge of the complete graph on six sites.
Each cyclic triangle may have its own orientation bit. A path of length
three through distinct sites tests compatibility of the four triangles.
-/
namespace Faces
open Oriented
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 5000000

abbrev Tri := Site → Site → Site → Bool
abbrev Tab := Edge → Edge → Edge
abbrev Signs := Site → Site → Bool
abbrev Different (i j k l : Site) :=
  i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l

structure Local (op : Tab) (f : Tri) : Prop where
  symmetric : ∀ i j k, f i j k = f j i k
  cyclic : ∀ i j k, f i j k = f j k i
  repeat0 : ∀ i j, f i i j = false
  quiet : ∀ a b, Genuine a → ¬ Active a b → op a b = a
  rule : ∀ i j k : Site, i ≠ j → j ≠ k → i ≠ k → ∀ a b,
    op (orient a (i,j)) (orient b (j,k)) = orient (a ^^ b ^^ f i j k) (i,k)

def Carries (op : Tab) :=
  ∀ c x y, Genuine c → Active x y →
    op (op x y) c = op (op x c) (op y c)

def Path (op : Tab) (r : Site) :=
  ∀ i j k, Different i j k r →
    op (op (i,j) (j,k)) (k,r) = op (i,j) (op (j,k) (k,r))

def Flat (f : Tri) (r : Site) :=
  ∀ i j k, Different i j k r → (f i j k ^^ f i k r) = (f j k r ^^ f i j r)

def Boundary (f : Tri) (s : Signs) :=
  (∀ i j, s i j = s j i) ∧
  ∀ i j k, i ≠ j → j ≠ k → i ≠ k → f i j k = (s i j ^^ s j k ^^ s i k)

def rename (s : Signs) (x : Edge) := orient (s x.1 x.2) x

variable {op : Tab} {f : Tri} {s : Signs}

theorem paths (h : Local op f) (r : Site) (a : Carries op) : Path op r := by
  intro i j k e
  obtain ⟨ij,ik,ir,jk,jr,kr⟩ := e
  have con : ∀ i j k : Site, i ≠ j → i ≠ k → j ≠ k → Active (i,j) (j,k) :=
    by decide +kernel
  have off : ∀ i j k l, Different i j k l → ¬ Active (i,j) (k,l) := by decide +kernel
  have p := a (k,r) (i,j) (j,k) kr (con _ _ _ ij ik jk)
  rw [h.quiet _ _ ij (off _ _ _ _ ⟨ij,ik,ir,jk,jr,kr⟩)] at p
  exact p

theorem path_iff (h : Local op f) (r : Site) : Path op r ↔ Flat f r := by
  have raw (i j k : Site) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) :
      op (i,j) (j,k) = orient (f i j k) (i,k) := by
    simpa [orient] using h.rule i j k ij jk ik false false
  have key (i j k : Site) (d : Different i j k r) :
      op (op (i,j) (j,k)) (k,r) = op (i,j) (op (j,k) (k,r)) ↔
      (f i j k ^^ f i k r) = (f j k r ^^ f i j r) := by
    obtain ⟨ij,ik,ir,jk,jr,kr⟩ := d
    rw [raw _ _ _ ij jk ik,raw _ _ _ jk kr jr]
    change op _ (orient false (k,r)) = op (orient false (i,j)) _ ↔ _
    rw [h.rule i k r ik kr ir,h.rule i j r ij jr ir,Bool.xor_false,Bool.false_xor]
    exact (show ∀ a b : Site, a ≠ b → ∀ u v, orient u (a,b) = orient v (a,b) ↔ u = v
      by decide +kernel) _ _ ir _ _
  exact ⟨fun p i j k d => (key i j k d).mp (p i j k d),
    fun p i j k d => (key i j k d).mpr (p i j k d)⟩

theorem cone (h : Local op f) (r : Site) (a : Flat f r) :
    Boundary f (fun i j => f i j r) := by
  refine ⟨fun i j => h.symmetric i j r,?_⟩
  intro i j k ij jk ik
  dsimp only
  by_cases ir : i = r
  · subst i
    rw [h.cyclic r j k,h.cyclic r j r,h.cyclic r k r,h.cyclic j r r,h.cyclic k r r,
      h.repeat0,h.repeat0]
    simp
  by_cases jr : j = r
  · subst j
    rw [h.symmetric i r k,h.cyclic r i k,h.cyclic i r r,h.cyclic r k r,h.cyclic k r r,
      h.repeat0,h.repeat0]
    simp
  by_cases kr : k = r
  · subst k
    rw [h.cyclic j r r,h.cyclic i r r,h.repeat0,h.repeat0]
    simp
  have eq := a i j k ⟨ij,ik,ir,jk,jr,kr⟩
  exact (show ∀ u v w z : Bool, (u ^^ v) = (w ^^ z) → u = (z ^^ w ^^ v)
    by decide) _ _ _ _ eq

theorem rename_orient (hs : Boundary f s) (a : Bool) (i j : Site) :
    rename s (orient a (i,j)) = orient (a ^^ s i j) (i,j) := by
  cases a <;> simp [rename,orient,rev,hs.1 j i]
  <;> cases s i j <;> rfl

theorem rename_twice (hs : Boundary f s) (x : Edge) : rename s (rename s x) = x := by
  obtain ⟨i,j⟩ := x
  change rename s (orient (s i j) (i,j)) = _
  rw [rename_orient hs,Bool.xor_self]
  rfl

theorem rename_active (s : Signs) (x y : Edge) :
    Active (rename s x) (rename s y) ↔ Active x y := by
  rw [activity,activity]
  unfold rename orient
  split <;> split <;> simp [reverse_gap]

theorem relabel (h : Local op f) (hs : Boundary f s) (x y : Edge) (hx : Genuine x) :
    rename s (op x y) = mul (rename s x) (rename s y) := by
  by_cases a : Active x y
  · obtain ⟨i,j,k,u,v,ij,jk,ik,rfl,rfl⟩ := triangle _ _ a
    rw [h.rule _ _ _ ij jk ik,rename_orient hs,rename_orient hs,rename_orient hs,
        signed_concat _ _ _ ij jk ik,hs.2 _ _ _ ij jk ik]
    exact congrArg (fun b => orient b (i,k)) ((show ∀ a b c d e : Bool,
      (a ^^ b ^^ (c ^^ d ^^ e) ^^ e) = ((a ^^ c) ^^ (b ^^ d)) by decide) _ _ _ _ _)
  · have nz : Genuine (rename s x) := by
      rw [← nonzero]
      unfold rename orient
      split <;> simp [reverse_gap,(nonzero _).mpr hx]
    rw [h.quiet _ _ hx a,silent _ _ nz (fun q => a ((rename_active _ _ _).mp q))]

theorem carries (h : Local op f) (hs : Boundary f s) : Carries op := by
  have inj : Function.Injective (rename s) := fun _ _ eq => by
    simpa only [rename_twice hs] using congrArg (rename s) eq
  have gen (x y : Edge) (hx : Genuine x) : Genuine (op x y) := by
    by_cases a : Active x y
    · obtain ⟨i,j,k,u,v,ij,jk,ik,rfl,rfl⟩ := triangle _ _ a
      rw [h.rule _ _ _ ij jk ik]
      unfold orient
      split
      · exact ik.symm
      exact ik
    rw [h.quiet _ _ hx a]
    exact hx
  intro c x y _ a
  obtain ⟨hx,hy⟩ := active_genuine _ _ a
  apply inj
  rw [relabel h hs _ _ (gen _ _ hx),relabel h hs x y hx,relabel h hs _ _ (gen _ _ hx),
      relabel h hs x c hx,relabel h hs y c hy]
  exact (right_transport _ _ _ ((rename_active _ _ _).mpr a)).2

/-- Four-vertex compatibility reduces to paths through a single fixed vertex. -/
theorem criterion (h : Local op f) (r : Site) :
    Carries op ↔ Flat f r :=
  ⟨fun a => (path_iff h r).mp (paths h r a),fun a => carries h (cone h r a)⟩

theorem only_names (h : Local op f) :
    Carries op ↔ ∃ s, Boundary f s :=
  ⟨fun a => ⟨_,cone h 0 ((criterion h 0).mp a)⟩,fun ⟨_,a⟩ => carries h a⟩

#print axioms paths
#print axioms path_iff
#print axioms cone
#print axioms rename_orient
#print axioms rename_twice
#print axioms rename_active
#print axioms relabel
#print axioms carries
#print axioms criterion
#print axioms only_names
end Faces
