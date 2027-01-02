from eng import *
E=[(0,1),(1,2),(2,3),(4,5)]                       # joined chain a-b-c-d, and a separate pair e-f
s=Sys(6,E,[32,16,48]); print('chain a-b-c-d plus separate pair e-f, asked about e, f, e+f only:',s.bfs(),'"e and f":',(0,0,1) in s.Q)
for Y in ([2,1],[2,3],[1,3]): t=Sys(2,[(0,1)],Y); print('one pair, two of its three things',Y,t.bfs())
