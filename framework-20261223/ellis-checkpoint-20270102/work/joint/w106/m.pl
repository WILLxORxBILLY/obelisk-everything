BEGIN { local $/; open F, 'add.lean'; $a = <F>; close F }
s/end words\n/${a}end words\n/ or die 1;
s/(#print axioms Once\.one_act_is_each_way_once\n)/$1#print axioms Once.a_round_of_any_number\n#print axioms Once.a_round_in_one_cell\n#print axioms Once.each_way_counts_once\n#print axioms Once.once_round_is_a_minus\n/ or die 2;
