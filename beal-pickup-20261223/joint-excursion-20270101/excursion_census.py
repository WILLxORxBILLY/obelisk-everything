"""The finite reversible excursion on the actual banks (own code; data as stated in
SIMULTANEOUS-AXIS-INSTALLATION-20270101.md and its replay: comparison rows, H, banks E and U).
A turn (i, j): allowed iff b(V[i], V[j]) = 1; then V[j] ^= V[i] (actor unchanged).
Install: 5 turns after which all five H grades are present at once.  Undo: 5 further turns after which all
nine slots equal the start bank exactly.  Counts every install and every undo (not only the reverse word)."""
import json, itertools, math
ROWS = [22, 41, 73, 134, 97, 146, 148, 104]
H = [36, 67, 96, 99, 100]
BANKS = {"E": [1, 2, 4, 8, 16, 32, 64, 128], "U": [14, 13, 11, 7, 16, 32, 64, 128]}
def par(x): return bin(x).count("1") & 1
def b(x, y):
    z = 0
    for i in range(8):
        if x >> i & 1: z ^= ROWS[i]
    return par(z & y)
assert all(b(x, y) == b(y, x) for x in range(256) for y in range(256))
def moves(V):
    return [(i, j) for i in range(9) for j in range(9) if i != j and b(V[i], V[j])]
def missing(V): return sum(1 for h in H if h not in V)
def installs(start):
    out = []
    def dfs(V, path):
        left = 5 - len(path)
        if missing(V) > left: return
        if left == 0: out.append((tuple(path), tuple(V))); return
        for i, j in moves(V):
            W = list(V); W[j] ^= W[i]; dfs(W, path + [(i, j)])
    dfs(list(start), []); return out
def undos(V0, start):
    out = []
    def dfs(V, path):
        left = 5 - len(path)
        diff = sum(1 for a, c in zip(V, start) if a != c)
        if diff > left: return
        if left == 0:
            if list(V) == list(start): out.append(tuple(path))
            return
        for i, j in moves(V):
            W = list(V); W[j] ^= W[i]; dfs(W, path + [(i, j)])
    dfs(list(V0), []); return out
def main():
  res = {}
  for bank, R in BANKS.items():
      for h in H:
          start = R + [h]
          ins = installs(start)
          tot = 0; rev_only = 0; nonrev = 0; undo_counts = []
          for path, V in ins:
              us = undos(V, start)
              rev = tuple(reversed(path))
              assert rev in us, "the exact reverse must restore"
              tot += len(us); undo_counts.append(len(us)); nonrev += len(us) - 1
          res[f"{bank}{h}"] = {"installs": len(ins), "excursions (install, undo)": tot, "undos that are not the exact reverse": nonrev,
                               "undos per install (min, max)": [min(undo_counts), max(undo_counts)],
                               "record to retrieve the excursion among all of them and the stopped world (bits)": math.ceil(math.log2(tot + 1))}
          print(bank, h, res[f"{bank}{h}"], flush=True)
  json.dump(res, open("excursion_census.json", "w"), indent=1)
if __name__ == '__main__': main()
