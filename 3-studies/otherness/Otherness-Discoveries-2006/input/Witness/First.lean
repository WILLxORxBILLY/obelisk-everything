import Std

/-! Local rigidity in a comparison table. Nothing about a composition
operation or closure of the rows is assumed. -/
set_option autoImplicit false
namespace First
variable {W : Type} {D : W → W → Bool} {a b z : W} {xs : List W}

def Full (l : List W) := l.Nodup ∧ ∀ t, t ∈ l
def Active (f : W → W → Bool) (x : W) := ∃ t, f x t = true
def Twins (f : W → W → Bool) (x y : W) :=
  ∀ t, t ≠ x → t ≠ y → f x t = f y t
def agrees (f : W → W → Bool) (x y t : W) := f x t == f y t
def differs (f : W → W → Bool) (x y t : W) := f x t != f y t
def Balanced (f : W → W → Bool) (x y : W) (l : List W) :=
  l.countP (agrees f x y) = l.countP (differs f x y)
def Margin (f : W → W → Bool) (x y : W) (rest : List W) :=
  (f x y = true → rest.countP (agrees f x y) = rest.countP (differs f x y) + 2) ∧
  (f x y = false → rest.countP (differs f x y) = rest.countP (agrees f x y) + 2)

private theorem reorder (full : Full xs) (ne : a ≠ b) :
    ∃ rest, xs.Perm (a :: b :: rest) := by
  classical
  have m : b ∈ xs.erase a := (List.mem_erase_of_ne ne.symm).mpr (full.2 b)
  exact ⟨_,(List.perm_cons_erase (full.2 a)).trans ((List.perm_cons_erase m).cons a)⟩

private theorem transfer (full : Full xs) {ys : List W} (p : xs.Perm ys) :
    Full ys := ⟨p.nodup_iff.mp full.1,fun t => p.mem_iff.mp (full.2 t)⟩

/-- Equality of counts on the full table is equivalent to the signed
two-probe margin once the two columns are deleted. -/
theorem balance_iff_margin (sym : ∀ x y, D x y = D y x)
    (diag : ∀ x, D x x = false) (rest : List W) :
    Balanced D a b (a :: b :: rest) ↔ Margin D a b rest := by
  unfold Balanced Margin
  simp only [List.countP_cons]
  cases h : D a b <;> simp [agrees,differs,sym b a,diag,h] <;> omega

/-- When all outsiders give matching answers, a positive pair has
the required margin precisely on a list of size four. -/
theorem single_pair (hit : D a b = true) (tw : Twins D a b) {rest : List W}
    (nd : (a :: b :: rest).Nodup) :
    Margin D a b rest ↔ (a :: b :: rest).length = 4 := by
  obtain ⟨ha,hb,_⟩ := (show a ∉ b :: rest ∧ b ∉ rest ∧ rest.Nodup by
    simpa only [List.nodup_cons] using nd)
  have same (t : W) (m : t ∈ rest) : D a t = D b t :=
    tw t (fun e => ha (List.mem_cons.mpr (.inr (e ▸ m)))) (fun e => hb (e ▸ m))
  have yes : rest.countP (agrees D a b) = rest.length :=
    List.countP_eq_length.mpr fun t m => by simp [agrees,same t m]
  have no : rest.countP (differs D a b) = 0 :=
    List.countP_eq_zero.mpr fun t m => by simp [differs,same t m]
  simp only [Margin,hit,yes,no,List.length_cons]
  simp

theorem clique_twins (sym : ∀ x y, D x y = D y x) (hit : D a b = true)
    (clique : ∀ x y, Active D x → Active D y → x ≠ y → D x y = true) :
    Twins D a b := by
  intro t ta tb
  by_cases h : Active D t
  · exact (clique a t ⟨b,hit⟩ h ta.symm).trans
      (clique b t ⟨a,(sym b a).trans hit⟩ h tb.symm).symm
  · have off (x : W) : D x t = false :=
      (sym x t).trans (Bool.eq_false_iff.mpr fun e => h ⟨x,e⟩)
    rw [off a,off b]

theorem edges_force_four (sym : ∀ x y, D x y = D y x)
    (diag : ∀ x, D x x = false) (live : ∃ x y, D x y = true)
    (clique : ∀ x y, Active D x → Active D y → x ≠ y → D x y = true)
    (margins : ∀ x y rest, Full (x :: y :: rest) → D x y = true →
      rest.countP (agrees D x y) = rest.countP (differs D x y) + 2)
    (full : Full xs) : xs.length = 4 := by
  obtain ⟨x,y,hit⟩ := live
  have ne : x ≠ y := by rintro rfl; simp [diag] at hit
  obtain ⟨rest,p⟩ := reorder full ne
  have f := transfer full p
  rw [p.length_eq]
  exact (single_pair hit (clique_twins sym hit clique) f.1).mp
    ⟨margins x y rest f,by simp [hit]⟩

/-- Once two probes separate the given rows, all other readings agree.
This bound involves neither an enumeration nor a finite-type hypothesis. -/
def AtMostTwo (f : W → W → Bool) (x y : W) :=
  ∀ p q, p ≠ q → f x p ≠ f y p → f x q ≠ f y q →
    ∀ t, t ≠ p → t ≠ q → f x t = f y t

def Silent (f : W → W → Bool) (x : W) := ∀ t, f x t = false

/-- A positive edge already uses the two allowed disagreements. -/
theorem edge_twins (sym : ∀ x y, D x y = D y x) (diag : ∀ x, D x x = false)
    (hit : D a b = true) (bound : AtMostTwo D a b) : Twins D a b := by
  have ne : a ≠ b := by rintro rfl; simp [diag] at hit
  exact bound a b ne (by simp [diag,sym b a,hit]) (by simp [diag,hit])

/-- The Two-Probe Theorem. Only distances from a single row are bounded.
The row has two different positive neighbors and one off-diagonal negative
neighbor. Silence follows, and uniqueness of a silent row is enough to
recover all four objects. No assumed closure, orthogonality or size. -/
theorem two_probe {c : W} (sym : ∀ x y, D x y = D y x)
    (diag : ∀ x, D x x = false) (unique : ∀ x y, Silent D x → Silent D y → x = y)
    (ab : D a b = true) (ac : D a c = true) (bc : b ≠ c)
    (az : D a z = false) (za : z ≠ a) (bound : ∀ y, AtMostTwo D a y) :
    [a,b,c,z].Nodup ∧ (∀ t, t = a ∨ t = b ∨ t = c ∨ t = z) ∧
    D b c = true ∧ Silent D z := by
  have na : a ≠ b := by rintro rfl; simp [diag] at ab
  have nb : a ≠ c := by rintro rfl; simp [diag] at ac
  have bz : b ≠ z := by rintro rfl; simp [az] at ab
  have cz : c ≠ z := by rintro rfl; simp [az] at ac
  have tb := edge_twins sym diag ab (bound b)
  have tc := edge_twins sym diag ac (bound c)
  have misses (t : W) (ta : t ≠ a) (nt : D a t = false) :
      D t b = false ∧ D t c = false := by
    have tnb : t ≠ b := by rintro rfl; simp [nt] at ab
    have tnc : t ≠ c := by rintro rfl; simp [nt] at ac
    exact ⟨(sym t b).trans ((tb t ta tnb).symm.trans nt),
      (sym t c).trans ((tc t ta tnc).symm.trans nt)⟩
  obtain ⟨zb,zc⟩ := misses z za az
  have only (t : W) (t1 : t ≠ b) (t2 : t ≠ c) : D a t = false := by
    apply Bool.eq_false_iff.mpr
    intro pos
    have tz : z ≠ t := by rintro rfl; simp [az] at pos
    have et := edge_twins sym diag pos (bound t)
    have zt : D z t = false := (sym z t).trans ((et z za tz).symm.trans az)
    have eq := bound z b c bc (by simp [ab,zb]) (by simp [ac,zc]) t t1 t2
    simp [pos,zt] at eq
  have silent (t : W) (ta : t ≠ a) (nt : D a t = false) : Silent D t := by
    obtain ⟨t1,t2⟩ := misses t ta nt
    intro u
    by_cases ub : u = b
    · exact ub.symm ▸ t1
    by_cases uc : u = c
    · exact uc.symm ▸ t2
    exact (bound t b c bc (by simp [ab,t1]) (by simp [ac,t2]) u ub uc).symm.trans
      (only u ub uc)
  have sz := silent z za az
  refine ⟨by simp [na,nb,za.symm,bc,bz,cz],?_,(tb c nb.symm bc.symm).symm.trans ac,sz⟩
  intro t
  by_cases ta : t = a
  · exact .inl ta
  by_cases t1 : t = b
  · exact .inr (.inl t1)
  by_cases t2 : t = c
  · exact .inr (.inr (.inl t2))
  exact .inr (.inr (.inr (unique t z (silent t ta (only t t1 t2)) sz)))

end First
#print axioms First.balance_iff_margin
#print axioms First.single_pair
#print axioms First.clique_twins
#print axioms First.edges_force_four
#print axioms First.edge_twins
#print axioms First.two_probe
