import New
namespace Relational
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (aa abab e I idx)
set_option autoImplicit false
set_option maxHeartbeats 3000000
variable {X : Type} {f : W → X}
abbrev baba : W := [true,false,true,false]
abbrev aaab : W := [false,false,false,true]
abbrev aaba : W := [false,false,true,false]
def Break (f : W → X) := Future f abab ≠ Future f baba
def Turn (f : W → X) := Future f aaab ≠ Future f aaba

theorem lost (h : Doubles f) {u v : W} (q : code u=code v)
    (j : Future f u ≠ Future f v) : Escapes f := by
  intro w k eq
  have r : BoundaryFoundation.Return f := (CommonOnly.positiveReturn h).mpr ⟨w,k,eq⟩
  have t := doubleWrap h r
  exact j (BoundaryFoundation.same t (returnIdle t r) q)
theorem afterOrder (h : Doubles f) : Turn f ↔ OriginInterval.Pulse f := by
  constructor
  · intro m eq
    have j := BoundaryFoundation.right eq [false,true]
    apply m
    exact (show Future f aaab=Future f ((e++aa)++[false,true]) from
        CommonOnly.same h (by decide +kernel)).trans
      (j.symm.trans (CommonOnly.same h (by decide +kernel)))
  · intro p eq
    have a : Future (afterE f) aaab=Future f aaab :=
      (reassociate _).trans (CommonOnly.same h (by decide +kernel))
    have b : Future (afterE f) aaba=Future f aaba :=
      (reassociate _).trans (CommonOnly.same h (by decide +kernel))
    exact (by decide +kernel : code aaab ≠ code aaba)
      (((closed h).mp p _ _).mp (a.trans (eq.trans b.symm)))

theorem twoTurns (h : Doubles f) (x : Break f) (y : Turn f) : Regime f :=
  ⟨h,lost h (u:=abab) (v:=baba) (by decide +kernel) x,(afterOrder h).mp y⟩
theorem simple (paint : I → Bool) : Doubles (paint ∘ idx) := by
  intro w
  have k := CommonOnly.valid w
  exact ⟨congrArg (fun u => paint ∘ u) k.1,congrArg (fun u => paint ∘ u) k.2⟩

def witness (w : W) := decide (idx w=7 ∨ idx w=12)
theorem exampleFour : Doubles witness ∧ witness abab≠witness baba ∧ witness aaab≠witness aaba :=
  ⟨simple (fun i => decide (i=7 ∨ i=12)),by decide +kernel,by decide +kernel⟩
theorem exampleWorks : Regime witness :=
  twoTurns exampleFour.1 (fun e => exampleFour.2.1 (BoundaryFoundation.now e))
    (fun e => exampleFour.2.2 (BoundaryFoundation.now e))

def mark (i : I) (w : W) := decide (idx w=i)
theorem shortLived (i : I) (k : i.val < 9) : ¬ OriginInterval.Pulse (mark i) := by
  have off (t : W) : mark i (e++t)=false := by
    apply decide_eq_false
    intro eq
    rw [CommonOnly.initial] at eq
    have z := CommonOnly.getCore (idx t)
    rw [eq] at z
    exact Nat.not_lt_of_ge z k
  intro h
  apply h
  funext s
  simp only [Future,List.append_assoc,off]

-- The adversarial bit differs immediately, even when the stated
-- distinction on the original device requires a later suffix.
theorem oneFails (h : Doubles f) (u v : W) (j : Future f u ≠ Future f v) :
    ∃ g : W → Bool, Doubles g ∧ g u≠g v ∧ ¬ Regime g := by
  by_cases q : code u=code v
  · have ij : idx u ≠ idx v := fun eq => j (CommonOnly.same h eq)
    have cc : CommonOnly.core (idx u) = CommonOnly.core (idx v) := by
      have t : OriginInterval.Pulse idx :=
        fun eq => (by decide +kernel : idx e ≠ idx (e++aa)) (CommonOnly.now eq)
      have a := ((closed CommonOnly.valid).mp t u v).mpr q
      have b := BoundaryFoundation.now a
      simpa only [afterE,CommonOnly.initial] using b
    by_cases m : (idx u).val<9
    · exact ⟨mark (idx u),simple (fun i => decide (i=idx u)),by simp [mark,Ne.symm ij],
        fun x => shortLived _ m x.2.2⟩
    · have l : (idx v).val < 9 := by
        by_contra z
        rw [(CommonOnly.fixed _).mpr (Nat.le_of_not_lt m),
            (CommonOnly.fixed _).mpr (Nat.le_of_not_lt z)] at cc
        exact ij cc
      exact ⟨mark (idx v),simple (fun i => decide (i=idx v)),by simp [mark,ij],
        fun x => shortLived _ l x.2.2⟩
  · let paint := fun i => decide (i=code u)
    refine ⟨paint ∘ code,?_,by simp [paint,Ne.symm q],?_⟩
    · intro p
      have z := (triangle.mp instance8).1 p
      exact ⟨congrArg (fun t => paint ∘ t) z.1,congrArg (fun t => paint ∘ t) z.2⟩
    · intro bad
      apply bad.2.1 e (by decide)
      exact congrArg (fun t => paint ∘ t) ((instance8 e []).mpr (by decide +kernel))

-- For a given length at most four, ignoring BABA, the quaternion code
-- already determines the universal row.
def key (n : Nat) (q : ObeliskV6.Bridges.QuaternionClass.Q) : I :=
  match n with
  | 0 => 0
  | 1 => if q=1 then 1 else 2
  | 2 => if q=4 then 8 else if q=3 then 3 else 4
  | 3 => if q=1 then 6 else if q=2 then 5 else if q=5 then 14 else 15
  | _ => if q=0 then 9 else if q=4 then 8 else if q=3 then 16 else 12
theorem low (u : W) (n : u.length≤4) :
    idx u = if u=baba then 7 else key u.length (code u) := by
  match u with
  | [] => rfl
  | [a] => cases a <;> decide +kernel
  | [a,b] => cases a <;> cases b <;> decide +kernel
  | [a,b,c] => cases a <;> cases b <;> cases c <;> decide +kernel
  | [a,b,c,d] => cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel
  | _::_::_::_::_::_ => simp at n
theorem onlyFour (h : Doubles f) (u v : W) (n : u.length≤4) (m : u.length=v.length)
    (q : code u=code v) (j : Future f u ≠ Future f v) :
    (u=baba ∧ v=abab) ∨ (u=abab ∧ v=baba) := by
  have z : idx u ≠ idx v := fun e => j (CommonOnly.same h e)
  rw [low _ n,low _ (m ▸ n),m,q] at z
  have uniq (w : W) (h₄ : w.length=4) (t : code w=code baba) :
      w=baba ∨ w=abab := by
    match w with
    | [a,b,c,d] =>
      revert t
      cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel
    | [] | [_] | [_,_] | [_,_,_] | _::_::_::_::_::_ => simp at h₄
  by_cases a : u=baba
  · subst u
    rcases uniq v m.symm q.symm with t|t
    · exact (j (by rw [t])).elim
    · exact .inl ⟨rfl,t⟩
  · by_cases b : v=baba
    · subst v
      exact .inr ⟨(uniq u m q).resolve_left a,rfl⟩
    · simp [a,b] at z

theorem absent (d : Seed) (r : Rule) (h : Doubles (read d r)) : ¬ Break (read d r) := by
  intro b
  have k := lost h (u := abab) (v := baba) (by decide +kernel) b
  have z := (escapeAlone d r).mp k
  subst r
  exact b ((nine d _ _).mpr (by decide +kernel))
end Relational
