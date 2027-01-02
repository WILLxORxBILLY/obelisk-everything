example : True := by
  have := @List.filter_congr
  have := @List.filter_map
  trivial
#print List.filter_congr
#print List.filter_map
