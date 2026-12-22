import Probe
namespace Access
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

theorem exactly_two (r : Net) :
    (Simple r ∧ sparse r) ↔ r = net false ∨ r = net true := by
  constructor
  · rintro ⟨g,h⟩
    have e := inverse _ g h
    cases k : r 3 4 <;> rw [k] at e
    · exact Or.inl e
    · exact Or.inr e
  · rintro (rfl|rfl)
    · exact ⟨simple _,sparse_of_order _ (same_order _)⟩
    · exact ⟨simple _,sparse_of_order _ (same_order _)⟩

def orderRead (w : Bool) := leN (net w)
theorem order_blind : orderRead false = orderRead true := by
  funext x y
  exact propext ((same_order _ _ _).trans (same_order _ _ _).symm)
theorem gap : ¬ Rec orderRead (fun w => second w false) ∧
    Rec (fun w => (orderRead w,net w 3 4)) (fun w => second w false) ∧
    Rec (fun w => (orderRead w,net w 3 4)) net := by
  simp only [fibre]
  refine ⟨fun h => (by decide : second false false ≠ second true false)
    (h false true order_blind),?_,?_⟩
  all_goals
    intro x y h
    have eq : ∀ b, net b 3 4 = b := by decide +kernel
    have e : net x 3 4 = net y 3 4 := congrArg Prod.snd h
    rw [eq,eq] at e
    rw [e]

theorem repair_iff {Y : Type} (f : Bool → Y) :
    Rec (fun w => (orderRead w,f w)) (fun w => second w false) ↔ f false ≠ f true := by
  rw [fibre]
  constructor
  · intro h e
    exact (by decide : second false false ≠ second true false)
      (h false true (Prod.ext order_blind e))
  · intro ne x y h
    have e : f x = f y := congrArg Prod.snd h
    cases x <;> cases y
    · rfl
    · exact (ne e).elim
    · exact (ne e.symm).elim
    · rfl

def robust (r : Net) (x : V) :=
  let i := r x 0
  let j := r x (if i then 4 else 2)
  let k := r x (if i then (if j then 5 else 1) else (if j then 3 else 4))
  let l := r x (if i then (if j then 6 else (if k then 2 else 6)) else 4)
  (i,j,k,l)
abbrev World := Bool × V
def goal (p : World) := mask p.1 p.2
def shared4 (p : World) := robust (net p.1) p.2
theorem four_ok : Rec shared4 goal := by
  rw [fibre]
  have h : ∀ w x v y, robust (net w) x = robust (net v) y → mask w x = mask v y :=
    by decide +kernel
  exact fun _ _ => h _ _ _ _
theorem three_fail (a : V) (b : Bool → V) (c : Bool → Bool → V) :
    ¬ Rec (fun p : World => trace (net p.1) a b c p.2) goal := by
  rw [fibre]
  intro h
  apply no_common_tree a b c
  intro w
  rw [fibre]
  intro x y g
  have eq : mask w x = mask w y := h (w,x) (w,y) g
  exact extensional w x y (fun i => by unfold net;rw [eq])

abbrev Menu := Fin 256
def sites (m : Menu) := ((List.range 8).filter fun i => m.val.testBit i).length
def observe (w : Bool) (m : Menu) (x : V) := mask w x &&& m.val
def resolves (w : Bool) (m : Menu) := ∀ x y, observe w m x = observe w m y → x = y
instance (w : Bool) (m : Menu) : Decidable (resolves w m) := by unfold resolves;infer_instance
theorem cost6 : ∀ w m, resolves w m → 6 ≤ sites m := by decide +kernel
theorem fixed_six :
    (∀ w m, Rec (observe w m) id → 6 ≤ sites m) ∧ sites 125 = 6 ∧
    Rec (fun p : World => observe p.1 125 p.2) goal := by
  simp only [fibre]
  have h : ∀ w x v y, observe w 125 x = observe v 125 y → mask w x = mask v y :=
    by decide +kernel
  exact ⟨fun w m => cost6 w m,by decide +kernel,fun _ _ => h _ _ _ _⟩

theorem occurrence_boundary :
    ¬ Rec (fun z : Bool × Bool => net z.1) Prod.snd ∧
    Rec (fun z : Bool × Bool => (net z.1,z.2)) Prod.snd := by
  simp only [fibre]
  exact ⟨fun h => Bool.false_ne_true (h (false,false) (false,true) rfl),
    fun _ _ h => congrArg (@Prod.snd Net Bool) h⟩

theorem raw_sites : ∀ i j : V, i.val < j.val →
    (net false i j ≠ net true i j ↔
      (i = 2 ∧ (j = 4 ∨ j = 6)) ∨ (i = 3 ∧ (j = 4 ∨ j = 5)) ∨
      (i = 4 ∧ (j = 5 ∨ j = 6))) := by decide +kernel

theorem row_is_not_model : ¬ Rec (fun p : World => net p.1 p.2) Prod.fst := by
  rw [fibre]
  intro h
  exact Bool.false_ne_true (h (false,0) (true,0) (funext fun y => rfl))

theorem no_order_effect_for_fixed {X A Y Z : Type} (u : X → A) (v : X → Y) (t : X → Z) :
    Rec (fun x => (u x,v x)) t ↔ Rec (fun x => (v x,u x)) t := by
  simp only [fibre,Prod.mk.injEq,and_comm]

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms exactly_two
#print axioms order_blind
#print axioms gap
#print axioms repair_iff
#print axioms four_ok
#print axioms three_fail
#print axioms cost6
#print axioms fixed_six
#print axioms occurrence_boundary
#print axioms raw_sites
#print axioms row_is_not_model
#print axioms no_order_effect_for_fixed
end Access
