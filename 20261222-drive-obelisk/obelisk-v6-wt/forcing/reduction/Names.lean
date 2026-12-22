import Formal

namespace Forcing.Reconstruction.Copies

def isMark : Bag := ![1,0,0,0]
def isntMark : Bag := ![0,1,0,0]
def bothMark : Bag := ![0,0,1,0]
def neitherMark : Bag := ![0,0,0,1]

theorem names :
    extend isMark = Raw.signedMark (.here,.pair) ∧
    extend isntMark = Raw.signedMark (.pair,.here) ∧
    extend bothMark = Raw.signedMark (.here,.here) ∧
    extend neitherMark = Raw.signedMark (.here,.there) := by
  refine ⟨?_,?_,?_,?_⟩ <;> funext i <;> fin_cases i <;>
    norm_num [isMark,isntMark,bothMark,neitherMark,extend,Raw.signedMark]

def table (z : Bag) :=
  (count z isMark, count z isntMark, count z bothMark, count z neitherMark)

theorem values :
    table isMark = (0,2,1,1) ∧ table isntMark = (2,0,1,1) ∧
    table bothMark = (1,1,0,2) ∧ table neitherMark = (1,1,2,0) := by
  decide

theorem forced_example :
    token isMark - token 0 ∈ relations isMark ∧
    token bothMark - token neitherMark ∈ relations isMark ∧
    token isntMark - token isMark ∉ relations isMark ∧
    token bothMark + token neitherMark - (token isMark + token isntMark) ∈ relations isMark := by
  have nz : isMark ≠ 0 := by
    intro h; have e := congrFun h 0; norm_num [isMark] at e
  refine ⟨(distinguish nz _ _).mpr ?_,(distinguish nz _ _).mpr ?_,?_,(complete nz _).mpr ?_⟩
  · rw [count_zero]; decide
  · decide
  · rw [distinguish nz]; decide
  · obtain ⟨a,b,c,d⟩ : count isMark isMark = 0 ∧ count isMark isntMark = 2 ∧
        count isMark bothMark = 1 ∧ count isMark neitherMark = 1 := by decide
    norm_num [map_sub,map_add,size_token,value_token,a,b,c,d]

end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.names
#print axioms Forcing.Reconstruction.Copies.values
#print axioms Forcing.Reconstruction.Copies.forced_example
