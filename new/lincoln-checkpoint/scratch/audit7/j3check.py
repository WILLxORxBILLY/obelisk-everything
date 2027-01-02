# J3 exact: two silent pairs. Upper bound: things that read only in one pair behave as on one pair (letters of the other pair do nothing) -> 5 patterns each.
from flip import *; from all4 import bad
s=Sys(4,[(0,1),(2,3)]); print('blocked triples (readings of y as bits a,b,c,d):',bad(4,[(0,1),(2,3)],s.Y))
one=Sys(4,[(0,1),(2,3)],bad(4,[(0,1),(2,3)],s.Y)[0]+bad(4,[(0,1),(2,3)],s.Y)[1]); m,full=one.bfs(); print('questions on these 6 things alone:',m,'of 64, complete search',full,'| states',len(one.seen))
print('exact count for all 15 things: 25*2^9 =',25*512)
