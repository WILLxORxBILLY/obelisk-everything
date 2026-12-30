import Std
/- Only a symmetric, self-silent Boolean table. The closure hypothesis is
   existential on each hit. No common decoder, newness, or recovery assumed. -/
namespace Joint
structure World (X : Type) where
  D : X → X → Bool
  sym : ∀ x y, D x y = D y x
  alt : ∀ x, D x x = false

variable {X : Type} (M : World X)
def op (a b c d p q : Bool) : Bool :=
  if p then (if q then d else c) else (if q then b else a)

def Needs (x z : X) := ∃ s t, M.D x s = M.D x t ∧ M.D z s ≠ M.D z t
structure Jointly (x y z : X) : Prop where
  localRule : ∀ s t, M.D x s = M.D x t → M.D y s = M.D y t → M.D z s = M.D z t
  left : Needs M x z
  right : Needs M y z

def Closed := ∀ x y, M.D x y = true → ∃ z, Jointly M x y z
def Sum (x y z : X) := ∀ t, M.D z t = xor (M.D x t) (M.D y t)
def Meet (x y z : X) := ∀ t, M.D z t = (M.D x t && M.D y t)

variable {M} {x y z : X}
theorem encode (j : Jointly M x y z) :
    ∃ a b c d, ∀ t, M.D z t = op a b c d (M.D x t) (M.D y t) := by
  classical
  let g (p q : Bool) : Bool := decide (∃ u, M.D x u = p ∧ M.D y u = q ∧ M.D z u = true)
  have gtrue (t : X) : M.D z t = g (M.D x t) (M.D y t) := by
    apply Bool.eq_iff_iff.mpr
    simp only [g,decide_eq_true_eq]
    exact ⟨fun h => ⟨t,rfl,rfl,h⟩, fun ⟨u,a,b,h⟩ => (j.localRule u t a b).symm.trans h⟩
  refine ⟨g false false,g false true,g true false,g true true,fun t => ?_⟩
  rw [gtrue t]
  cases M.D x t <;> cases M.D y t <;> rfl

def Essential (a b c d : Bool) := (a ≠ b ∨ c ≠ d) ∧ (a ≠ c ∨ b ≠ d)
instance (a b c d : Bool) : Decidable (Essential a b c d) := by
  unfold Essential; infer_instance

theorem essential {a b c d : Bool} (j : Jointly M x y z)
    (e : ∀ t, M.D z t = op a b c d (M.D x t) (M.D y t)) : Essential a b c d := by
  constructor
  · obtain ⟨s,t,h,k⟩ := j.left
    rw [e,e,h] at k
    exact (show ∀ a b c d p q r : Bool, op a b c d p q ≠ op a b c d p r → a ≠ b ∨ c ≠ d by decide) _ _ _ _ _ _ _ k
  · obtain ⟨s,t,h,k⟩ := j.right
    rw [e,e,h] at k
    exact (show ∀ a b c d p q r : Bool, op a b c d q p ≠ op a b c d r p → a ≠ c ∨ b ≠ d by decide) _ _ _ _ _ _ _ k

theorem diagonal {a b c d : Bool} (hit : M.D x y = true)
    (e : ∀ t, M.D z t = op a b c d (M.D x t) (M.D y t)) : op a b c d b c = false := by
  have i := e x; have k := e y; have l := e z
  rw [M.alt,M.sym y x,hit] at i
  rw [hit,M.alt] at k
  change M.D z x = b at i
  change M.D z y = c at k
  rw [M.alt,M.sym x z,M.sym y z,i,k] at l
  exact l.symm

-- With a missing diagonal cell, fill it so the two entries on the
-- opposite diagonal must agree. Essentiality concerns actual probes.
theorem small (j : Jointly M x y z) (hit : M.D x y = true)
    (k : Bool) (gap : ∀ t, M.D x t = k → M.D y t ≠ k) : Sum M x y z := by
  obtain ⟨a,b,c,d,e⟩ := encode j
  have repl (v : Bool) : ∀ t, M.D z t =
      op (if k then a else v) b c (if k then v else d) (M.D x t) (M.D y t) := by
    intro t
    rw [e]
    specialize gap t
    exact (show ∀ k v a b c d p q : Bool, (p = k → q ≠ k) → op a b c d p q = op (if k then a else v) b c (if k then v else d) p q by decide) k v a b c d _ _ gap
  have hh : ∀ k a b c d p q : Bool,
        Essential (if k then a else false) b c (if k then false else d) →
        Essential (if k then a else true) b c (if k then true else d) →
        op (if k then a else false) b c (if k then false else d) b c = false →
        op (if k then a else true) b c (if k then true else d) b c = false →
        (p = k → q ≠ k) → op a b c d p q = xor p q := by decide
  intro t
  rw [e t]
  exact hh k a b c d _ _ (essential j (repl false)) (essential j (repl true))
    (diagonal hit (repl false)) (diagonal hit (repl true)) (gap t)

theorem common (all : Closed M) (edge : M.D x y = true) :
    ∃ t, M.D x t = true ∧ M.D y t = true := by
  apply Classical.byContradiction
  intro n
  obtain ⟨z,j⟩ := all x y edge
  have s := small j edge true (fun t a b => n ⟨t,a,b⟩)
  apply n; refine ⟨z,?_,?_⟩
  · rw [M.sym,s,M.alt,M.sym,edge]; rfl
  · rw [M.sym,s,edge,M.alt]; rfl

theorem full (all : Closed M) (edge : M.D x y = true)
    (cover : ∀ t, M.D x t = false → M.D y t ≠ false) : ∃ w, Sum M x y w := by
  obtain ⟨w,j⟩ := all x y edge
  exact ⟨w,small j edge false cover⟩

-- A NAND row on a hit is inconsistent if the two inputs ever both miss.
theorem noNand (all : Closed M) (edge : M.D x y = true)
    (a : X) (xa : M.D x a = false) (ya : M.D y a = false)
    (n : ∀ t, M.D z t = !(M.D x t && M.D y t)) : False := by
  have xz : M.D x z = true := by rw [M.sym,n,M.alt]; rfl
  have yz : M.D y z = true := by rw [M.sym,n,M.alt]; simp
  obtain ⟨w,l⟩ := full all xz (by intro t h; rw [n,h]; simp)
  obtain ⟨v,r⟩ := full all yz (by intro t h; rw [n,h]; simp)
  have av : M.D a v = true := by rw [M.sym,r,n,xa,ya]; rfl
  have aw : M.D a w = true := by rw [M.sym,l,n,xa,ya]; rfl
  have az : M.D a z = true := by rw [M.sym,n,xa,ya]; rfl
  have vx : M.D v x = false := by rw [r,M.sym y x,edge,M.sym z x,xz]; rfl
  have vy : M.D v y = true := by rw [r,M.alt,M.sym z y,yz]; rfl
  have vz : M.D v z = true := by rw [r,yz,M.alt]; rfl
  have vw : M.D v w = true := by rw [M.sym,l,M.sym x v,vx,M.sym z v,vz]; rfl
  obtain ⟨u,j⟩ := all a v av
  obtain ⟨i,b,c,d,e⟩ := encode j
  have ux : M.D u x = i := by rw [e,M.sym a x,xa,vx]; rfl
  have uy : M.D u y = b := by rw [e,M.sym a y,ya,vy]; rfl
  have uz : M.D u z = d := by rw [e,az,vz]; rfl
  have uv : M.D u v = c := by rw [e,av,M.alt]; rfl
  have uw : M.D u w = d := by rw [e,aw,vw]; rfl
  have k := n u; have h := l u; have g := r u
  rw [M.sym z u,M.sym x u,M.sym y u,ux,uy,uz] at k
  rw [M.sym w u,M.sym x u,M.sym z u,ux,uz,uw] at h
  rw [M.sym v u,M.sym y u,M.sym z u,uy,uz,uv] at g
  exact (show ∀ i b c d : Bool, Essential i b c d → d = !(i && b) →
    d = xor i d → c = xor b d → False by decide) _ _ _ _ (essential j e) k h g

theorem noImp (all : Closed M) (edge : M.D x y = true)
    (a : X) (xa : M.D x a = false) (ya : M.D y a = false)
    (e : ∀ t, M.D z t = (M.D x t || !M.D y t)) : False := by
  have yz : M.D y z = true := by rw [M.sym,e,edge]; rfl
  obtain ⟨v,r⟩ := full all yz (by intro t h; rw [e,h]; simp)
  apply noNand (z:=v) all edge a xa ya
  intro t
  rw [r,e]
  cases M.D x t <;> cases M.D y t <;> rfl

theorem noCorner (all : Closed M) (edge : M.D x y = true)
    (e : ∀ t, M.D z t = (M.D x t && !M.D y t)) : False := by
  have yz : M.D y z = true := by rw [M.sym,e,edge,M.alt]; rfl
  obtain ⟨t,h,k⟩ := common all yz
  rw [e,h] at k
  simp at k

theorem kinds (all : Closed M) (edge : M.D x y = true) (j : Jointly M x y z) :
    Sum M x y z ∨ Meet M x y z := by
  by_cases h : ∃ t, M.D x t = false ∧ M.D y t = false
  · obtain ⟨a,xa,ya⟩ := h
    obtain ⟨i,b,c,d,e⟩ := encode j
    have table : ∀ i b c d : Bool, Essential i b c d → op i b c d b c = false →
        (∀ p q, op i b c d p q = xor p q) ∨
        (∀ p q, op i b c d p q = (p && q)) ∨
        (∀ p q, op i b c d p q = !(p && q)) ∨
        (∀ p q, op i b c d p q = (p || !q)) ∨
        (∀ p q, op i b c d p q = (q || !p)) ∨
        (∀ p q, op i b c d p q = (p && !q)) ∨
        (∀ p q, op i b c d p q = (q && !p)) := by decide
    rcases table i b c d (essential j e) (diagonal edge e) with l|l|l|l|l|l|l
    · exact Or.inl (fun t => (e t).trans (l _ _))
    · exact Or.inr (fun t => (e t).trans (l _ _))
    · exact False.elim (noNand (z:=z) all edge a xa ya (fun t => (e t).trans (l _ _)))
    · exact False.elim (noImp (z:=z) all edge a xa ya (fun t => (e t).trans (l _ _)))
    · exact False.elim (noImp (z:=z) all ((M.sym y x).trans edge) a ya xa (fun t => (e t).trans (l _ _)))
    · exact False.elim (noCorner (z:=z) all edge (fun t => (e t).trans (l _ _)))
    · exact False.elim (noCorner (z:=z) all ((M.sym y x).trans edge) (fun t => (e t).trans (l _ _)))
  · exact Or.inl (small j edge false (fun t u v => h ⟨t,u,v⟩))

-- Any meet anywhere rules out a sum even on an adjacent edge.
theorem incompatible {u v : X} (edge : M.D x y = true) (k : M.D x u = true)
    (m : Meet M x y z) (s : Sum M x u v) : False := by
  have a : M.D x v = true := by rw [M.sym,s,M.alt,M.sym u x,k]; rfl
  have b := m v
  rw [M.sym z v,s,M.sym x z,m,M.alt,M.sym u z,m,k,a,M.sym y v,s,edge,M.sym u y] at b
  cases h : M.D y u <;> simp [h] at b

def Dark (M : World X) (x : X) := ∃ y z, M.D x y = true ∧ Meet M x y z

theorem spread (all : Closed M) (p : Dark M x) (edge : M.D x y = true) :
    (∃ z, Meet M x y z) ∧ Dark M y := by
  obtain ⟨u,v,h,m⟩ := p
  obtain ⟨w,j⟩ := all x y edge
  have g := (kinds all edge j).resolve_left (incompatible h edge m)
  exact ⟨⟨w,g⟩,x,w,(M.sym y x).trans edge,
    fun t => (g t).trans (Bool.and_comm _ _)⟩

theorem grow (all : Closed M) (p : Dark M x) (n : Nat) :
    ∃ L : List X, L.length = n ∧ L.Pairwise (fun i j => M.D i j = true) ∧
      ∀ i ∈ L, M.D x i = true := by
  induction n generalizing x with
  | zero => exact ⟨[],rfl,by simp,by simp⟩
  | succ n ih =>
    obtain ⟨y,z,h,m⟩ := p
    obtain ⟨u,a,b⟩ := common all h
    have c : M.D u z = true := by rw [M.sym,m,a,b]; rfl
    have r := (spread all (spread all (show Dark M x from ⟨y,z,h,m⟩) a).2 c).2
    obtain ⟨L,e,k,q⟩ := ih r
    have both (i : X) (f : i ∈ L) : M.D x i = true ∧ M.D y i = true := by
      have t := q i f
      rw [m,Bool.and_eq_true] at t
      exact t
    refine ⟨y::L,by simp [e], List.pairwise_cons.mpr ⟨fun i f => (both i f).2,k⟩,?_⟩
    intro i f
    rcases List.mem_cons.mp f with eq|g
    · exact eq.symm ▸ h
    · exact (both i g).1

def Bounded (M : World X) :=
  ∃ n : Nat, ∀ L : List X, L.Pairwise (fun i j => M.D i j = true) → L.length ≤ n

theorem forced (all : Closed M) (bound : Bounded M) (edge : M.D x y = true)
    (j : Jointly M x y z) : Sum M x y z := by
  rcases kinds all edge j with s|m
  · exact s
  obtain ⟨n,b⟩ := bound
  obtain ⟨L,l,p,_⟩ := grow all (show Dark M x from ⟨y,z,edge,m⟩) (n+1)
  have c := b L p
  omega

theorem recover (all : Closed M) (bound : Bounded M) (edge : M.D x y = true)
    (j : Jointly M x y z) (s t : X) (e : M.D z s = M.D z t) :
    (M.D x s = M.D x t ↔ M.D y s = M.D y t) := by
  have g := forced all bound edge j
  rw [g,g] at e
  exact (show ∀ i b c d : Bool, xor i b = xor c d → (i = c ↔ b = d) by decide) _ _ _ _ e
end Joint
#print axioms Joint.encode
#print axioms Joint.essential
#print axioms Joint.diagonal
#print axioms Joint.small
#print axioms Joint.common
#print axioms Joint.full
#print axioms Joint.noNand
#print axioms Joint.noImp
#print axioms Joint.noCorner
#print axioms Joint.kinds
#print axioms Joint.incompatible
#print axioms Joint.spread
#print axioms Joint.grow
#print axioms Joint.forced
#print axioms Joint.recover
