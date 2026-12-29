import Price
set_option autoImplicit false
namespace Price
variable {A : Type}
abbrev Word (A : Type) := List A
def Future (y z : Word A) := ∃ w, z = y ++ w
def Stable (L : Lib (Word A)) :=
  ∀ f, L f → ∀ w, L (fun p => f (p ++ w))
def Gap (L : Lib (Word A)) (k : Nat) (x y : Word A) := Sep L k x (Future y)

variable {x y z : Word A} {L : Lib (Word A)} {k r : Nat}
theorem future_trans (a : Future x y) (b : Future y z) : Future x z := by
  obtain ⟨u,rfl⟩ := a
  obtain ⟨v,rfl⟩ := b
  exact ⟨u++v, List.append_assoc ..⟩

-- Move a test from y back to x by shifting every probe by the same word.
theorem earlier (s : Stable L) (a : Future x y) (b : Gap L k y z) :
    Gap L k x z := by
  obtain ⟨u,rfl⟩ := a
  obtain ⟨l,len,h,bad⟩ := b
  refine ⟨l.map (fun f p => f (p ++ u)),by simpa using len,?_,?_⟩
  · intro f hf
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hf
    exact s g (h _ hg) u
  · intro t ht mt
    apply bad (t ++ u) (future_trans ht ⟨u,rfl⟩)
    exact fun f hf => mt _ (List.mem_map.mpr ⟨f,hf,rfl⟩)

theorem later (a : Future y z) (b : Gap L k x y) : Gap L k x z := by
  obtain ⟨l,len,h,bad⟩ := b
  exact ⟨l,len,h,fun t ht => bad t (future_trans a ht)⟩

theorem triangle (s : Stable L) (big : Gap L k x z) :
    Gap L k x y ∨ Gap L k y z := by
  obtain ⟨l,len,h,bad⟩ := big
  by_cases m : ∃ t, Future y t ∧ Matches l t x
  · obtain ⟨t,ht,mt⟩ := m
    right
    apply earlier s ht
    exact ⟨l,len,h,fun u hu e => bad u hu (fun f hf => (e f hf).trans (mt f hf))⟩
  · exact Or.inl ⟨l,len,h,fun t ht e => m ⟨t,ht,e⟩⟩

theorem path (s : Stable L) (a : Future x y) (b : Future y z) :
    Gap L k x z ↔ Gap L k x y ∨ Gap L k y z :=
  ⟨triangle s, Or.rec (later b) (earlier s a)⟩

theorem paid_path (h : Free L) (s : Stable L) (pos : 1 ≤ r)
    (a : Future x y) (b : Future y z) :
    Can r x (Future z) L k ↔ Can r x (Future y) L k ∨ Can r y (Future z) L k := by
  rw [price h pos,price h pos,price h pos]
  exact path s a b

-- The actual affine fragment on continuations has exactly these properties.
inductive Base (v : Word A → Bool) : (Word A → Bool) → Prop where
  | bit (c : Bool) : Base v (fun _ => c)
  | probe (t : Word A) : Base v (fun x => v (x ++ t))
  | add {f g} : Base v f → Base v g → Base v (fun p => f p ^^ g p)

theorem baseFree (v : Word A → Bool) : Free (Base v) :=
  ⟨.bit false,.bit true,fun _ _ => Base.add⟩

theorem baseStable (v : Word A → Bool) : Stable (Base v) := by
  intro f hf w
  induction hf with
  | bit c => exact .bit c
  | probe t =>
    simp only [List.append_assoc]
    exact .probe (w ++ t)
  | add _ _ ih jh => exact .add ih jh

#print axioms paid_path
#print axioms baseStable
end Price
