# tracker #226. Count A detail: which rates touching the corner cells are alive (conserving, n = 5).
from closing import closing_space, board
from abc_counts import count, alive
n = 5
cells, moves = board(n)
B, labels = closing_space(cells, moves, count(n, 'A'), False)
al = alive(B, labels)
for x in [(0, 0), (1, 0), (1, 1), (0, 1), (4, 4), (4, 3), (3, 3), (3, 4)]:
    print(x, "out:", sorted(l[2] for l in al if l[1] == x), " in from:", sorted(l[1] for l in al if l[2] == x))
