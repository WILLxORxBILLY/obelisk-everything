"""The echelon lister gives the right number of subspaces (67 of Z2^4, 5 of Z2^2, 16 of Z2^3)."""
from bucket4c import echelon_subspaces
print('subspaces of Z2^4:',len(echelon_subspaces(4)),'(expect 67); of Z2^2:',len(echelon_subspaces(2)),'(expect 5); of Z2^3:',len(echelon_subspaces(3)),'(expect 16)')
