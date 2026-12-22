import Descent
namespace RecCost
variable {X : Type} {V : Bank X} {k : Nat}
def liftB (V : Bank X) : Bank (X × Bool) :=
  insert Prod.snd ((fun t => t ∘ Prod.fst) '' V)
def packed (H A : Bit X) : Bit (X × Bool) := fun p => H p.1 ^^ (A p.1 && p.2)
def plain (a : Bit (X × Bool)) : Bit X := fun x => a (x,false)
theorem form {a : Bit (X × Bool)} (h : Free (liftB V) a) :
    Free V (plain a) ∧ ∃ b : Bool, ∀ x y, a (x,y) = (plain a x ^^ (b && y)) := by
  induction h with
  | @raw a ha =>
    rcases Set.mem_insert_iff.mp ha with rfl|⟨g,hg,rfl⟩
    · exact ⟨.const false,true,by simp [plain]⟩
    · exact ⟨.raw hg,false,by simp [plain]⟩
  | const b => exact ⟨.const b,false,by simp [plain]⟩
  | @plus a b _ _ i j =>
    obtain ⟨ha,c,u⟩ := i
    obtain ⟨hb,d,v⟩ := j
    refine ⟨.plus ha hb,c ^^ d,fun x y => ?_⟩
    change (a (x,y) ^^ b (x,y)) = ((plain a x ^^ plain b x) ^^ ((c ^^ d) && y))
    rw [u,v]
    generalize plain a x = aa
    generalize plain b x = bb
    cases aa <;> cases bb <;> cases c <;> cases d <;> cases y <;> decide

theorem extractOne {H A : Bit X} {p q : X} (diff : A p ≠ A q)
    (r : Build k (liftB V) {packed H A}) :
    ∃ l, l < k ∧ ∃ t, Build l V {add H (cross A t),t} := by
  induction k generalizing V with
  | zero =>
    obtain ⟨_,b,u⟩ := form (r _ rfl)
    have eq (x : X) : A x = b := by simpa [packed,plain] using u x true
    exact (diff ((eq p).trans (eq q).symm)).elim
  | succ k ih =>
    obtain ⟨a,b,ha,hb,rest⟩ := r
    obtain ⟨pa,c,u⟩ := form ha
    obtain ⟨pb,d,v⟩ := form hb
    have kill (t : Bit X) (ht : Free V t) (zero : ∀ x, cross a b (x,t x) = false) :
        ∃ l, l < k+1 ∧ ∃ t, Build l V {add H (cross A t),t} := by
      let e : X → X × Bool := fun x => (x,t x)
      have m : ∀ g ∈ insert (cross a b) (liftB V), Free V (g ∘ e) := by
        intro g hg
        rcases Set.mem_insert_iff.mp hg with rfl|z
        · have h : cross a b ∘ e = fun _ => false := funext zero
          rw [h]
          exact .const false
        rcases Set.mem_insert_iff.mp z with rfl|⟨g,hmem,rfl⟩
        · exact ht
        · exact .raw hmem
      refine ⟨k,by omega,t,?_⟩
      have build : Build k V {packed H A ∘ e} := pull m rest
      have keep {j : Nat} {W : Bank X} (h : Free W t) (s : Build j W {packed H A ∘ e}) :
          Build j W {packed H A ∘ e,t} := by
        induction j generalizing W with
        | zero =>
          intro f hf
          rcases Set.mem_insert_iff.mp hf with rfl|hf
          · exact s _ rfl
          · rw [Set.mem_singleton_iff.mp hf]; exact h
        | succ j i =>
          obtain ⟨g,w,hg,hw,rr⟩ := s
          exact ⟨g,w,hg,hw,i (transfer (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) h) rr⟩
      have eq : packed H A ∘ e = add H (cross A t) := by funext x; simp [packed,e,add,cross_eq]
      simpa only [eq] using keep ht build
    cases c
    · cases d
      · let W := insert (cross (plain a) (plain b)) V
        have m : ∀ g ∈ insert (cross a b) (liftB V), Free (liftB W) g := by
          intro g hg
          apply Free.raw
          rcases Set.mem_insert_iff.mp hg with rfl|z
          · refine Set.mem_insert_of_mem _ ⟨_,Set.mem_insert _ _,?_⟩
            funext x
            rcases x with ⟨x,y⟩
            simp [cross_eq,u x y,v x y,plain]
          rcases Set.mem_insert_iff.mp z with rfl|⟨g,hmem,rfl⟩
          · exact Set.mem_insert _ _
          · exact Set.mem_insert_of_mem _ ⟨g,Set.mem_insert_of_mem _ hmem,rfl⟩
        obtain ⟨l,hl,t,rr⟩ := ih (move m rest)
        exact ⟨l+1,by omega,t,_,_,pa,pb,rr⟩
      · exact kill _ pb (fun x => by simp [cross_eq,v])
    · exact kill _ pa (fun x => by simp [cross_eq,u])
#print axioms extractOne
theorem composeOne {H A t : Bit X} (ha : Free V A)
    (r : Build k V {add H (cross A t),t}) :
    Build (k+1) (liftB V) {packed H A} := by
  have ext {W : Bank X} {f : Bit X} (h : Free W f) :
      Free (liftB W) (f ∘ Prod.fst) :=
    pullFree (e := Prod.fst) (W := liftB W) (V := W) (fun g hg => .raw (Set.mem_insert_of_mem _ ⟨g,hg,rfl⟩)) h
  induction k generalizing V with
  | zero =>
    have ht := ext (r t (Set.mem_insert_of_mem _ rfl))
    have hh := ext (r _ (Set.mem_insert _ _))
    let a : Bit (X × Bool) := A ∘ Prod.fst
    let b : Bit (X × Bool) := add Prod.snd (t ∘ Prod.fst)
    refine ⟨a,b,ext ha,.plus (.raw (Set.mem_insert _ _)) ht,?_⟩
    intro f hf
    rw [Set.mem_singleton_iff.mp hf]
    have eq : packed H A = add (cross a b) ((add H (cross A t)) ∘ Prod.fst) := by
      funext p
      rcases p with ⟨x,y⟩
      simp only [packed,a,b,cross_eq,add,Function.comp_apply]
      cases A x <;> cases H x <;> cases t x <;> cases y <;> decide
    rw [eq]
    exact .plus (.raw (Set.mem_insert _ _)) (transfer (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) hh)
  | succ k ih =>
    obtain ⟨a,b,pa,pb,rr⟩ := r
    have tail := ih (transfer (fun _ hx => .raw (Set.mem_insert_of_mem _ hx)) ha) rr
    refine ⟨_,_,ext pa,ext pb,move ?_ tail⟩
    intro g hg
    apply Free.raw
    rcases Set.mem_insert_iff.mp hg with rfl|⟨w,hw,rfl⟩
    · exact Set.mem_insert_of_mem _ (Set.mem_insert _ _)
    rcases Set.mem_insert_iff.mp hw with rfl|hw
    · exact Set.mem_insert _ _
    · exact Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ ⟨_,hw,rfl⟩)
#print axioms composeOne
end RecCost
