import shutil, sys
from pathlib import Path
src = Path("/Users/will/Developer/obelisk/.claude/worktrees/agent-a59e57aa9726d6ed7")
dst = Path(sys.argv[1])
if dst.exists():
    shutil.rmtree(dst)
SKIP = {"." + "git", "node_modules", ".venv", ".arkenos", ".optimus", ".lake"}
shutil.copytree(src, dst, ignore=lambda d, names: [n for n in names if n in SKIP], symlinks=True)
print("copied", dst)
