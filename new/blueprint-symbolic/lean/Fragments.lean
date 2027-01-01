import Crossing
/- Letter j contributes to letter i's guard register one comparison bit
   and one integer (for example paid length, for a cut). The complete
   quota word is accepted exactly when every guard meets its target.
   A fragment records the required internal displacements on used labels. -/
namespace Fragment26
open Signed26
variable {I : Type}
abbrev BitCut := Bool × Int
def z : BitCut := (false,0)
def plus (a b : BitCut) : BitCut := (a.1 ^^ b.1,a.2+b.2)
theorem assoc (a b c : BitCut) : plus (plus a b) c = plus a (plus b c) := by
 simp [plus, Int.add_assoc]
theorem comm (a b : BitCut) : plus a b = plus b a := by
 simp [plus, Int.add_comm,Bool.xor_comm]
theorem neutral (a : BitCut) : plus a z = a := by simp [plus,z]
theorem cancel (a b c : BitCut) (h : plus a b = plus a c) : b = c := by
 cases a; cases b; cases c
 simpa [plus, Bool.xor_right_inj] using h

structure Law (I : Type) where
 quota : I → Nat
 target : I → BitCut
 step : I → I → BitCut
 sign : I → I → Bool

variable (A : Law I)

def move : List I → I → BitCut
 | [],_ => z
 | a::s,i => plus (A.step a i) (move s i)

def need : List I → I → BitCut → Prop
 | [],_,_ => False
 | j::s,i,d => (j=i ∧ d=z) ∨ ∃ e, need s i e ∧ d=plus (A.step j i) e

def passes (s : I → BitCut) (w : List I) :=
 ∀ i d, need A w i d → plus (s i) d = A.target i

def post (s : I → BitCut) (w : List I) (i : I) := plus (s i) (move A w i)

theorem mem (w : List I) (i : I) : i ∈ w ↔ ∃ d, need A w i d := by
 induction w with
 | nil => simp [need]
 | cons j w ih =>
   simp only [List.mem_cons, ih, need]
   constructor
   · rintro (rfl|⟨d,h⟩)
     · exact ⟨z,.inl ⟨rfl,rfl⟩⟩
     · exact ⟨_,.inr ⟨d,h,rfl⟩⟩
   · rintro ⟨d,⟨rfl,_⟩|⟨e,h,_⟩⟩
     · exact .inl rfl
     · exact .inr ⟨_,h⟩

theorem displacement (u v : List I) (i : I) :
    move A (u ++ v) i = plus (move A u i) (move A v i) := by
 induction u with
 | nil => simp [move,comm z,neutral]
 | cons a s ih => simp [move,ih,assoc]

theorem merge (u v : List I) (i : I) (d : BitCut) :
    need A (u ++ v) i d ↔ need A u i d ∨ ∃ e, need A v i e ∧ d=plus (move A u i) e := by
 induction u generalizing d with
 | nil => simp [need,move,comm z,neutral]
 | cons a s ih =>
   simp only [List.cons_append,need,move,ih]
   constructor
   · rintro (h|⟨b,h|⟨c,h,e⟩,rfl⟩)
     · exact .inl (.inl h)
     · exact .inl (.inr ⟨_,h,rfl⟩)
     · exact .inr ⟨_,h,by rw [e,assoc]⟩
   · rintro ((h|⟨b,h,rfl⟩)|⟨b,h,rfl⟩)
     · exact .inl h
     · exact .inr ⟨_,.inl h,rfl⟩
     · exact .inr ⟨_,.inr ⟨_,h,rfl⟩,assoc _ _ _⟩

theorem chain (s : I → BitCut) (u v : List I) :
    passes A s (u ++ v) ↔ passes A s u ∧ passes A (post A s u) v := by
 constructor
 · intro h
   refine ⟨fun i d H => h i d ((merge A u v i d).mpr (.inl H)), ?_⟩
   intro i d H
   unfold post
   rw [assoc]
   exact h _ _ ((merge A u v i _).mpr (.inr ⟨_,H,rfl⟩))
 · intro h i d H
   rcases (merge A u v i d).mp H with g|⟨e,g,rfl⟩
   · exact h.1 _ _ g
   · rw [← assoc]
     exact h.2 _ _ g

theorem movePerm {u v : List I} (eq : u.Perm v) (i : I) :
    move A u i = move A v i := by
 induction eq with
 | nil => rfl
 | cons _ _ h => simp [move,h]
 | swap => simp only [move,← assoc]; rw [comm (A.step _ i) (A.step _ i)]
 | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem forceRequest {s : I → BitCut} {u v : List I} (p : u.Perm v)
   (a : passes A s u) (b : passes A s v) (i : I) (d : BitCut) (h : need A u i d) :
    need A v i d := by
 have hi := (mem A u i).mpr ⟨_,h⟩
 obtain ⟨e,w⟩ := (mem A v i).mp (p.mem_iff.mp hi)
 have hd := cancel (s i) d e ((a _ _ h).trans (b _ _ w).symm)
 rw [hd]; exact w

variable [DecidableEq I]
def full (w : List I) := (∀ i, w.count i = A.quota i) ∧ passes A (fun _ => z) w
def live (w : List I) := ∃ l r, full A (l ++ w ++ r)
def agree (u v : List I) := ∀ l r,
 (full A (l ++ u ++ r) ↔ full A (l ++ v ++ r)) ∧
 (full A (l ++ u ++ r) → phase A.sign (l ++ u ++ r) = phase A.sign (l ++ v ++ r))
def key (u v : List I) :=
 (∀ i, u.count i = v.count i) ∧ need A u = need A v ∧ phase A.sign u = phase A.sign v

theorem histogram {u v l r : List I}
    (a : full A (l ++ u ++ r)) (b : full A (l ++ v ++ r)) :
    ∀ i, u.count i = v.count i := by
 intro i
 have h := (a.1 i).trans (b.1 i).symm
 simp only [List.count_append] at h
 omega

theorem necessity {u v : List I} (a : live A u) (h : agree A u v) :
    key A u v := by
 obtain ⟨l,r,uok⟩ := a
 have vok := (h l r).1.mp uok
 have hist := histogram A uok vok
 have p := List.perm_iff_count.mpr hist
 have up := ((chain A _ l u).mp ((chain A _ _ r).mp uok.2).1).2
 have vp := ((chain A _ l v).mp ((chain A _ _ r).mp vok.2).1).2
 refine ⟨hist, ?_,(cancelContext _ p l r).mp ((h l r).2 uok)⟩
 exact funext fun i => funext fun d => propext
   ⟨forceRequest A p up vp i d,forceRequest A p.symm vp up i d⟩

theorem sufficient {u v : List I} (h : key A u v) : agree A u v := by
 intro l r
 have p := List.perm_iff_count.mpr h.1
 have hp : post A (fun _ => z) (l ++ u) = post A (fun _ => z) (l ++ v) :=
   funext fun i => congrArg (plus z) (movePerm A (p.append_left l) i)
 have sm (s : I → BitCut) : passes A s u = passes A s v := by
   unfold passes
   rw [h.2.1]
 refine ⟨?_, fun _ => (cancelContext _ p l r).mpr h.2.2⟩
 simp only [full,List.count_append,h.1,chain,hp,sm]

theorem exactKey {u v : List I} :
    agree A u v ↔ (¬ live A u ∧ ¬ live A v) ∨ key A u v := by
 constructor
 · intro h
   by_cases a : live A u
   · exact .inr (necessity A a h)
   · exact .inl ⟨a,fun ⟨l,r,f⟩ => a ⟨l,r,(h l r).1.mpr f⟩⟩
 · rintro (⟨x,y⟩|h)
   · intro l r
     exact ⟨iff_of_false (fun H => x ⟨_,_,H⟩) (fun H => y ⟨_,_,H⟩),
       fun H => (x ⟨_,_,H⟩).elim⟩
   · exact sufficient A h

theorem fixedLength {u v : List I} (a : live A u) (h : agree A u v) :
    u.length = v.length :=
 (List.perm_iff_count.mpr (necessity A a h).1).length_eq

end Fragment26
#print axioms Fragment26.displacement
#print axioms Fragment26.merge
#print axioms Fragment26.chain
#print axioms Fragment26.forceRequest
#print axioms Fragment26.histogram
#print axioms Fragment26.necessity
#print axioms Fragment26.sufficient
#print axioms Fragment26.exactKey
#print axioms Fragment26.fixedLength
