example (l : List Nat) (a : Nat) (h : a ∈ l) : (l.erase a).length = l.length - 1 := List.length_erase_of_mem h
#check @List.nodup_cons
#check @List.Nodup.sublist
#check @List.foldl_append
#check @List.sum_cons
#check @List.Subperm.length_le
#check @List.Nodup.subperm
