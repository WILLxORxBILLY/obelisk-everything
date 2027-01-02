import OriginalTrie
open CarbonHelixStudy
namespace Legacy
def eqTable : Nat → Trie20 → Trie16 → Bool
| 0, a, .leaf16 p => decide (∀ i j k l : Bool, lookupTrie20 a [i,j,k,l] = some (unpackEntry16 p (signIdx4 i j k l)))
| n+1, .branch l r, .branch u v => eqTable n l u && eqTable n r v
| _, .empty, .empty => true
| _, _, _ => false
set_option maxHeartbeats 8000000 in
theorem matched : eqTable 16 chTrie20 chTrie16 = true := by decide
end Legacy
