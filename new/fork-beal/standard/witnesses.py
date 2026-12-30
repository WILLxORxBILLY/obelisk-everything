"""Extract the pinned source evidence separately from any fresh Lean output."""
import subprocess
from replay import FUND, PIN, REPO, digest, source

V7 = "4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/"
print("Archived witnesses at", PIN)
tree = subprocess.check_output(["git", "ls-tree", "-r", "--name-only", "-z", PIN], cwd=REPO)
panels = [p.decode() for p in tree.split(b"\0") if p.split(b"/")[-1] == b"PanelEntropy.lean"]
print("Tracked files named PanelEntropy.lean", panels)
for path, spans in [
    (FUND + "StandardComplexity.lean", [(1, 6), (346, 362), (1278, 1284), (1331, 1335), (1456, 1461)]),
    (FUND + "StandardComplexity.log", [(17, 19)]),
    (V7 + "ObeliskV6/Analysis/Record/PanelCost.lean", [(1, 3), (44, 49), (84, 87)]),
    (V7 + "WALL.md", [(131684, 131726)]),
    ("3-studies/memory-and-records/earlier/minimum-recovery/asymptotic/Asymptotic.lean", [(45, 47)]),
]:
    data = source(path)
    print("\n" + path)
    print("SHA256", digest(data))
    lines = data.decode().splitlines()
    for lo, hi in spans:
        for number in range(lo, hi + 1):
            line = lines[number - 1]
            print(f"{number:6}  {line}".rstrip())
