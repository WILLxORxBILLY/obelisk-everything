import Bilateral
namespace Origin
open Recursive Recursive.Term Bilateral Complement
abbrev Table := T → T → Bool
def full (F : Table) : World → World → Bool
  | (false,x), (false,y) => internal x y
  | (true,x), (true,y) => internal x y
  | (false,x), (true,y) => F x y
  | (true,x), (false,y) => F y x
def initial (F : Table) (x : World) := fun s i => full F x (s,atom i)
def Sufficient (F : Table) := Decodes (initial F) (full F)
def Seed (F : Table) := ∀ i j, F (atom i) (atom j) = !(K i j)
def omitOne (i : I) : T :=
  if i = 0 then diff b cd else if i = 1 then diff a cd else
  if i = 2 then diff ab (atom 3) else diff ab c
def Triples (F : Table) := ∀ i j,
    F (omitOne i) (atom j) = K i j ∧ F (atom j) (omitOne i) = K i j

theorem ksym (x y : T) : internal x y = internal y x := symmetric ks _ _
theorem col (x y : T) : cross false x y = cross false y x := by
  unfold cross
  rw [ksym x y,Bool.and_comm]
theorem three : ∀ i j, internal (omitOne i) (atom j) = !(K i j) := by decide
theorem odd3 : ∀ i, grade (omitOne i) = true := by decide
theorem xorTri : Triples (cross false) := by unfold Triples; decide

theorem xorSuff : Sufficient (cross false) := by
  unfold Sufficient Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have addProbe (x : World) (s : Bool) (y z : T) :
      full (cross false) x (s,diff y z) =
      xor (full (cross false) x (s,y)) (full (cross false) x (s,z)) := by
    rcases x with ⟨u,x⟩
    cases u <;> cases s
    · exact right _ _ _
    · simpa [full,Coding.gate,Coding.enc] using (across false y z x).2
    · simpa [full,Coding.gate,Coding.enc] using (across false y z x).1
    · exact right _ _ _
  intro x y h
  funext ⟨s,t⟩
  induction t with
  | atom i => exact congrFun (congrFun h s) i
  | diff v w i j => rw [addProbe,addProbe,i,j]

theorem anchor (x : T) (i : I) : internal (omitOne i) x = cross false x (atom i) := by
  induction x with
  | atom j =>
    rw [three]
    unfold cross
    rw [show internal (atom j) (atom i) = K i j from ks j i]
    change _ = xor (K i j) true
    simp
  | diff x y h k =>
    rw [(across false x y _).1]
    unfold internal at *
    rw [right,h,k]
    simp [Coding.gate,Coding.enc]

theorem first (F : Table) (s : Seed F) (t : Triples F) (d : Sufficient F) (i : I) :
    (∀ x, F x (atom i) = cross false x (atom i)) ∧
    (∀ x, F (atom i) x = cross false (atom i) x) := by
  unfold Sufficient Decodes at d
  rw [Obelisk.recovery_iff_constant_on_fibres] at d
  have p : initial F (true,atom i) = initial F (false,omitOne i) := by
    funext u j
    cases u
    · change F (atom j) (atom i) = internal (omitOne i) (atom j)
      rw [s,three,ks j i]
    · exact (t i j).1.symm
  have q : initial F (false,atom i) = initial F (true,omitOne i) := by
    funext u j
    cases u
    · exact (t i j).2.symm
    · change F (atom i) (atom j) = internal (omitOne i) (atom j)
      rw [s,three]
  exact ⟨fun x => (congrFun (d _ _ p) (false,x)).trans (anchor x i),
    fun x => (congrFun (d _ _ q) (true,x)).trans ((anchor x i).trans (col _ _))⟩

theorem criterion (F : Table) (s : Seed F) :
    Sufficient F ∧ Triples F ↔ F = cross false := by
  constructor
  · rintro ⟨d,t⟩
    have z (x : World) : initial F x = initial (cross false) x := by
      rcases x with ⟨u,x⟩
      funext v i
      cases u <;> cases v
      · rfl
      · exact (first F s t d i).1 x
      · exact (first F s t d i).2 x
      · rfl
    apply rigidity F s
    unfold Sufficient Decodes at d
    rw [Obelisk.recovery_iff_constant_on_fibres] at d
    intro y
    obtain ⟨w,p,q⟩ := cover_xor y
    have same : initial F (true,y) = initial F (false,w) := by
      rw [z,z]
      funext u i
      cases u
      · exact (p _).trans (ksym _ _)
      · exact (q _).symm
    have h := d _ _ same
    exact ⟨w,fun x => (congrFun h (false,x)).trans (ksym _ _),
      fun u => (congrFun h.symm (true,u))⟩
  · rintro rfl; exact ⟨xorSuff,xorTri⟩
#print axioms criterion

-- Flipping all answers makes no change to any comparison between answers.
def Neutral (g : Coding.Gate) :=
  ∀ x y z, g x (g y z) = xor x (xor y z)
theorem ternary (g : Coding.Gate) : Neutral g ↔ g = xor ∨ g = Cancellation.opposite := by
  constructor
  · intro h
    have v (x y : Bool) : g x y = xor (g false false) (xor x y) := by
      have inv (u v : Bool) (e : g false u = g false v) : u = v := by
        have t := congrArg (g false) e
        rw [h,h] at t
        simpa using t
      have idg : g x y = g false (xor x y) := by apply inv; rw [h,h]; simp
      rw [idg]
      cases a : xor x y
      · simp
      · have d : g false true ≠ g false false := fun e => Bool.false_ne_true (inv _ _ e).symm
        cases b : g false true <;> cases c : g false false <;> simp [b,c] at d ⊢
    cases e : g false false
    · left; funext x y; rw [v,e]; simp
    · right; funext x y; rw [v,e]; simp [Cancellation.opposite]
  · rintro (rfl|rfl) <;> unfold Neutral <;> decide

def Fixed (f : T → Bool) := ∃ g : Coding.Gate, Neutral g ∧
    ∀ x y, f (diff x y) = g (f x) (f y)
def PerProbe (F : Table) := ∀ i, Fixed (fun x => F x (atom i)) ∧ Fixed (F (atom i))

theorem onThree (f : T → Bool) (h : Fixed f) (j : I)
    (e : ∀ i, f (atom i) = !(K i j)) (i : I) : f (omitOne i) = K i j := by
  obtain ⟨g,k,l⟩ := h
  have t : ∀ u v w, f (diff u (diff v w)) = xor (f u) (xor (f v) (f w)) := by
    intro u v w; rw [l,l,k]
  have p : ∀ u v w, f (diff (diff u v) w) = xor (xor (f u) (f v)) (f w) := by
    intro u v w; rw [l,l]
    rcases (ternary g).mp k with rfl|rfl
    · rfl
    · cases f u <;> cases f v <;> cases f w <;> rfl
  have vals : ∀ j : I,
    xor (!(K 1 j)) (xor (!(K 2 j)) (!(K 3 j))) = K 0 j ∧
    xor (!(K 0 j)) (xor (!(K 2 j)) (!(K 3 j))) = K 1 j ∧
    xor (xor (!(K 0 j)) (!(K 1 j))) (!(K 3 j)) = K 2 j ∧
    xor (xor (!(K 0 j)) (!(K 1 j))) (!(K 2 j)) = K 3 j := by decide
  have ix : ∀ u : I, u=0 ∨ u=1 ∨ u=2 ∨ u=3 := by decide
  rcases ix i with rfl|rfl|rfl|rfl
  · change f (diff (atom 1) (diff (atom 2) (atom 3))) = _
    rw [t,e,e,e]; exact (vals j).1
  · change f (diff (atom 0) (diff (atom 2) (atom 3))) = _
    rw [t,e,e,e]; exact (vals j).2.1
  · change f (diff (diff (atom 0) (atom 1)) (atom 3)) = _
    rw [p,e,e,e]; exact (vals j).2.2.1
  · change f (diff (diff (atom 0) (atom 1)) (atom 2)) = _
    rw [p,e,e,e]; exact (vals j).2.2.2

theorem fromProbes (F : Table) (s : Seed F) (h : PerProbe F) :
    Sufficient F ↔ Covered F := by
  have t : Triples F := by
    intro i j
    exact ⟨onThree _ (h j).1 j (fun k => s k j) i,
      onThree _ (h j).2 j (fun k => by rw [s,ks j k]) i⟩
  rw [coverage_iff F s,← criterion F s]
  exact ⟨fun d => ⟨d,t⟩, fun k => k.1⟩

-- A symmetric exception with no primitive gate hypothesis.
def rows (x : T) := (internal x a,internal x b,internal x c,internal x (atom 3))
def thin (x y : T) := decide (∃ i : I, rows x = rows (atom i) ∧ rows y = rows (atom i))
theorem thinSym (x y : T) : thin x y = thin y x := by
  unfold thin
  simp only [and_comm]
theorem thinSeed : Seed thin := by unfold Seed; decide
theorem roweq (x y : T) (e : rows x = rows y) (i : I) : internal x (atom i) = internal y (atom i) := by
  simp only [rows,Prod.mk.injEq] at e
  have k : ∀ u : I, u=0 ∨ u=1 ∨ u=2 ∨ u=3 := by decide
  rcases k i with rfl|rfl|rfl|rfl
  exact e.1
  exact e.2.1
  exact e.2.2.1
  exact e.2.2.2
theorem thinSame (x y : T) (e : rows x = rows y) :
    ∀ u, internal x u = internal y u ∧ thin x u = thin y u := by
  intro u
  exact ⟨(complete _ _).mp (roweq x y e) u,by unfold thin; rw [e]⟩

theorem thinZero (x y : T)
    (h : ∀ i, internal x (atom i) = thin y (atom i))
    (k : ∀ i, internal y (atom i) = thin x (atom i)) :
    ∀ u, internal x u = false ∧ thin x u = false := by
  have no : ∀ i, rows x ≠ rows (atom i) := by
    intro i ex
    have v : ∀ j, ∃ l, K j l = true := by decide
    obtain ⟨l,p⟩ := v i
    have e : thin y (atom l) = true :=
      (h l).symm.trans ((roweq _ _ ex l).trans p)
    unfold thin at e
    obtain ⟨j,ey,_⟩ := of_decide_eq_true e
    have bad : ∀ r s : I, ∃ m, K r m ≠ thin (atom s) (atom m) := by decide
    obtain ⟨m,w⟩ := bad j i
    exact w (((roweq _ _ ey m).symm.trans (k m)).trans (thinSame _ _ ex _).2)
  have none (u : T) : thin x u = false := by
    simp [thin,no]
  have zero (u : T) : internal y u = false := by
    induction u with
    | atom i => exact (k i).trans (none _)
    | diff a b p q => unfold internal at *; rw [right,p,q]; rfl
  have ny (i : I) : rows y ≠ rows (atom i) := by
    intro ey
    have v : ∀ j, ∃ l, K j l = true := by decide
    obtain ⟨l,p⟩ := v i
    exact Bool.false_ne_true ((zero (atom l)).symm.trans ((roweq _ _ ey l).trans p))
  intro u
  refine ⟨?_,none u⟩
  induction u with
  | atom i => rw [h]; simp [thin,ny]
  | diff a b p q => unfold internal at *; rw [right,p,q]; rfl

theorem thinSuff : Sufficient thin := by
  unfold Sufficient Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have eq (x y : T) (h : ∀ i, internal x (atom i) = internal y (atom i)) :
      rows x = rows y := Prod.ext (h 0) (Prod.ext (h 1) (Prod.ext (h 2) (h 3)))
  have mixed (x y : T) (e : initial thin (false,x) = initial thin (true,y)) :
      full thin (false,x) = full thin (true,y) := by
    have h (i : I) : internal x (atom i) = thin y (atom i) :=
      (congrFun (congrFun e false) i).trans (thinSym _ _)
    have k (i : I) : internal y (atom i) = thin x (atom i) := (congrFun (congrFun e true) i).symm
    funext ⟨s,u⟩
    obtain ⟨i,j⟩ := thinZero x y h k u
    obtain ⟨p,q⟩ := thinZero y x k h u
    cases s <;> simp [full,i,j,p,q,thinSym u y]
  rintro ⟨s,x⟩ ⟨t,y⟩ e
  cases s <;> cases t
  · funext ⟨v,u⟩
    obtain ⟨p,q⟩ := thinSame x y (eq x y (fun i => congrFun (congrFun e false) i)) u
    cases v <;> simp [full,p,q]
  · exact mixed x y e
  · exact (mixed y x e.symm).symm
  · funext ⟨v,u⟩
    obtain ⟨p,q⟩ := thinSame x y (eq x y (fun i => congrFun (congrFun e true) i)) u
    cases v <;> simp [full,thinSym u x,thinSym u y,p,q]

def blank := (false,false,false,false)
def matched (x y : T) := decide (rows x = rows y ∧ rows x ≠ blank)
theorem matchedSeed : Seed matched := by unfold Seed; decide
theorem observed : ∀ i, rows (atom i) ≠ blank := by decide
theorem matchOld (x : T) (i : I) : matched x (atom i) = thin x (atom i) ∧
    matched (atom i) x = thin (atom i) x := by
  have f : thin x (atom i) = true ↔ rows x = rows (atom i) := by
    unfold thin
    rw [decide_eq_true_eq]
    exact ⟨fun ⟨_,j,k⟩ => j.trans k.symm,fun h => ⟨i,h,rfl⟩⟩
  rw [thinSym (atom i)]
  by_cases e : rows x = rows (atom i)
  · simp [matched,e,observed,f.mpr e]
  · have z : thin x (atom i) = false := by cases h : thin x (atom i); rfl; exact False.elim (e (f.mp h))
    simp [matched,e,Ne.symm e,z]

theorem agreeOld : initial matched = initial thin := by
  funext ⟨s,x⟩ t i
  cases s <;> cases t
  · rfl
  · exact (matchOld x i).1
  · exact (matchOld x i).2
  · rfl

def nilTerm := diff a a

theorem matchedSuff : Sufficient matched := by
  have k := thinSuff
  unfold Sufficient Decodes at k ⊢
  rw [Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  rw [agreeOld]
  rintro ⟨s,x⟩ ⟨t,y⟩ e
  have eq := k _ _ e
  have same (u v : T) (h : ∀ w, internal u w = internal v w) : rows u = rows v :=
    Prod.ext (h a) (Prod.ext (h b) (Prod.ext (h c) (h (atom 3))))
  have mix (u v : T) (h : initial thin (false,u) = initial thin (true,v)) :
      full matched (false,u) = full matched (true,v) := by
    have l (i : I) : internal u (atom i) = thin v (atom i) :=
      (congrFun (congrFun h false) i).trans (thinSym _ _)
    have r (i : I) : internal v (atom i) = thin u (atom i) := (congrFun (congrFun h true) i).symm
    have u0 (w) := (thinZero u v l r w).1
    have v0 (w) := (thinZero v u r l w).1
    have a0 : rows u = blank := by simp [rows,u0,blank]
    have b0 : rows v = blank := by simp [rows,v0,blank]
    funext ⟨d,w⟩
    cases d <;> simp [full,matched,a0,b0,u0,v0]
  cases s <;> cases t
  · have r := same x y (fun w => congrFun eq (false,w))
    funext ⟨d,w⟩
    cases d
    · exact congrFun eq (false,w)
    · simp [full,matched,r]
  · exact mix x y e
  · exact (mix y x e.symm).symm
  · have r := same x y (fun w => congrFun eq (true,w))
    funext ⟨d,w⟩
    cases d
    · simp [full,matched,r]
    · exact congrFun eq (true,w)

theorem exceptions :
    (∀ x, rows x ≠ blank → matched x x = true) ∧
    ¬ Covered matched ∧ ¬ Decodes (full matched) side := by
  refine ⟨fun x h => by simp [matched,h],?_,?_⟩
  · rw [coverage_iff _ matchedSeed]
    intro e
    have k := congrFun (congrFun e ab) a
    contradiction
  · have k := matchedSuff
    unfold Sufficient at k
    unfold Decodes at k ⊢
    rw [Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    intro h
    have e : initial matched (false,nilTerm) = initial matched (true,nilTerm) := by
      funext s i
      have z : ∀ s i, initial matched (false,nilTerm) s i = initial matched (true,nilTerm) s i := by decide
      exact z s i
    have w := h _ _ (k _ _ e)
    contradiction
#print axioms fromProbes
#print axioms matchedSuff
#print axioms exceptions

def Sensitive (g : Coding.Gate) :=
  (∀ p, g false p ≠ g true p) ∧ (∀ p, g p false ≠ g p true)
theorem sensitivity (g : Coding.Gate) : Sensitive g ↔ Neutral g := by
  rw [ternary]
  constructor
  · rintro ⟨l,r⟩
    have h (p q : Bool) (n : p ≠ q) : q = !p := by cases p <;> cases q <;> simp_all
    have u := h _ _ (r false)
    have v := h _ _ (l false)
    have w := h _ _ (r true)
    cases e : g false false
    · left; funext i j; cases i <;> cases j <;> simp [u,v,w,e]
    · right; funext i j; cases i <;> cases j <;> simp [u,v,w,e,Cancellation.opposite]
  · rintro (rfl|rfl) <;> unfold Sensitive <;> decide

-- In the presence of sensitivity, every non-disagreement extension splits an old fibre.
theorem split (F : Table) (s : Seed F) (h : PerProbe F) (ne : F ≠ cross false) :
    ∃ x y, initial F x = initial F y ∧ full F x ≠ full F y := by
  have k : ¬ Sufficient F := fun u => ne ((coverage_iff F s).mp ((fromProbes F s h).mp u))
  unfold Sufficient Decodes at k
  rw [Obelisk.recovery_iff_constant_on_fibres] at k
  exact Classical.byContradiction fun z => k fun x y e =>
    Classical.byContradiction fun v => z ⟨x,y,e,v⟩
#print axioms sensitivity
#print axioms split
end Origin
